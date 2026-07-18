#!/bin/bash
# 1. Trace the symlink back to its actual physical directory
TARGET_FILE="${BASH_SOURCE[0]}"
while [ -L "$TARGET_FILE" ]; do
    TARGET_DIR="$(cd -P "$(dirname "$TARGET_FILE")" && pwd)"
    TARGET_FILE="$(readlink "$TARGET_FILE")"
    [[ $TARGET_FILE != /* ]] && TARGET_FILE="$TARGET_DIR/$TARGET_FILE"
done
SCRIPT_DIR="$(cd -P "$(dirname "$TARGET_FILE")" && pwd)"

echo "Checking scripts in real folder: $SCRIPT_DIR"

for file in "$SCRIPT_DIR"/*.sh; do
    filename=$(basename "$file")
    cmd_name="${filename%.sh}"
    target="/usr/local/bin/$cmd_name"

    # Make sure the source file is executable
    chmod +x "$file"

    # Check if target already exists
    if [ -e "$target" ] || [ -L "$target" ]; then
        # If it's a symlink, check if it points here
        if [ -L "$target" ] && [ "$(readlink "$target")" = "$file" ]; then
            continue # Already correctly linked, silent skip
        fi
        echo "Skipping: $cmd_name already exists in /usr/local/bin/"
    else
        sudo ln -s "$file" "$target"
        echo "Linked new script: $cmd_name -> $filename"
    fi
done
echo "Done!"

