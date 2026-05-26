#!/usr/bin/env bash
# Capture a command's stdout into a variable with $(...). Prefer it over backticks.

today=$(date +%Y-%m-%d)
echo "Today: $today"

# Nesting is straightforward with $(...). With backticks it would need escaping.
files_in_home=$(ls "$HOME" | wc -l)
echo "Your home has $files_in_home entries."

# Multi-line capture: newlines are preserved.
two_lines=$(printf 'line A\nline B')
echo "Captured:"
echo "$two_lines"

# Old-style backticks still work but don't nest cleanly. Shown for recognition only.
kernel=`uname -r`
echo "Kernel: $kernel"
