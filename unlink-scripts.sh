#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Cleaning symlinks pointing to: $SCRIPT_DIR"

for file in "$SCRIPT_DIR"/*.sh; do
    filename=$(basename "$file")
    cmd_name="${filename%.sh}"
    target="/usr/local/bin/$cmd_name"

    # Check if the symlink exists and points to our folder
    if [ -L "$target" ]; then
        link_target=$(readlink "$target")
        if [ "$link_target" = "$file" ]; then
            sudo rm "$target"
            echo "Removed symlink: $target"
        fi
    fi
done

echo "Cleanup complete!"

