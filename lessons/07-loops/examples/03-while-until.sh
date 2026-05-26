#!/usr/bin/env bash
# while loops while the condition is true; until loops while it's false.

i=1
while (( i <= 3 )); do
  echo "while: $i"
  (( i++ ))
done

i=5
until (( i == 0 )); do
  echo "until: $i"
  (( i-- ))
done

# Read a file line by line — the canonical safe pattern.
# IFS=  prevents leading/trailing whitespace stripping; -r prevents backslash escapes.
tmp=$(mktemp)
printf 'first line\n second line \n\tthird line\n' > "$tmp"

while IFS= read -r line; do
  echo "[$line]"
done < "$tmp"

rm -f "$tmp"
