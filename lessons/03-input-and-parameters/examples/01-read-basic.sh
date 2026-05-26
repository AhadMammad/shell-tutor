#!/usr/bin/env bash
# Interactive input with read.
# Run, then type a value and press Enter when prompted.

read -p "What's your name? " name
echo "Hello, $name!"

# -s hides the typed text (good for passwords). -t adds a timeout (seconds).
read -p "Type a secret (hidden): " -s secret
echo
echo "Your secret had ${#secret} characters."
