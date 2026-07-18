#!/bin/bash
if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Error: Missing arguments."
    echo "Usage: $0 <new_clone_name> <target_main_name>"
    exit 1
fi

# 1. Create the linked session group in the background
tmux new-session -t "$2" -s "$1" -d

# 2. Create a fresh, independent window inside the new session
tmux new-window -t "$1"

# 3. Attach to the newly created session and select the new window
tmux attach-session -t "$1"

