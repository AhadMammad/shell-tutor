#!/usr/bin/env bash
# Slicing, joining, and reading a file into an array.

letters=(a b c d e f g h i j)

# Slice: ${arr[@]:start:length}
echo "first three : ${letters[@]:0:3}"
echo "from idx 5  : ${letters[@]:5}"
echo "last three  : ${letters[@]: -3}"   # space before -3 is required!

# Join elements with a separator using printf.
printf '%s,' "${letters[@]:0:5}"; echo

# Read a file into an array: each line becomes one element.
tmp=$(mktemp)
printf 'first\nsecond\nthird\n' > "$tmp"

mapfile -t lines < "$tmp"
echo "Line count: ${#lines[@]}"
echo "Line 2:     ${lines[1]}"

# Older equivalent using readarray (same builtin, different name).
readarray -t alt < "$tmp"
echo "alt[0] = ${alt[0]}"

rm -f "$tmp"
