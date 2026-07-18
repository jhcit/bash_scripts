#!/bin/bash
if [ -z "$1" ]; then
    echo "Error: Please provide a session name."
    echo "Usage: $0 <session_name>"
    exit 1
fi

tmux new-session -s "$1"
