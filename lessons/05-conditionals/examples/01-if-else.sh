#!/usr/bin/env bash
# Basic if / elif / else.

read -p "Enter a number: " n

if [ "$n" -gt 0 ]; then
  echo "$n is positive"
elif [ "$n" -lt 0 ]; then
  echo "$n is negative"
else
  echo "$n is zero"
fi

# if can test any command's exit status — not just [ ... ].
if grep -q '^root:' /etc/passwd; then
  echo "This system has a root account."
fi
