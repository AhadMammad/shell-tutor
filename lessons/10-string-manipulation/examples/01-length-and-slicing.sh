#!/usr/bin/env bash
# Length, substrings, and case conversion via parameter expansion.

s="Hello, world!"

echo "Length         : ${#s}"             # 13

# Substring: ${var:offset:length}  (length optional => to end)
echo "First 5        : ${s:0:5}"          # Hello
echo "From idx 7     : ${s:7}"            # world!
echo "Last 6 chars   : ${s: -6}"          # world!   (space before -6)

# Case conversion (bash 4+).
echo "Upper          : ${s^^}"            # HELLO, WORLD!
echo "Lower          : ${s,,}"            # hello, world!
echo "First upper    : ${s^}"             # already capital
echo "First lower    : ${s,}"             # hello, world!
