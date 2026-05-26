#!/usr/bin/env bash
# Test operators inside [ ] and [[ ]]. Whitespace around operators is required.

# ===== Numeric =====
x=10; y=20
[ "$x" -eq 10 ] && echo "x is exactly 10"
[ "$x" -ne "$y" ] && echo "x != y"
[ "$x" -lt "$y" ] && echo "x < y"
[ "$y" -ge "$x" ] && echo "y >= x"

# ===== String =====
s="hello"
[ "$s" = "hello" ]   && echo 'string equality with ='
[ -z "" ]            && echo 'empty string is -z (zero length)'
[ -n "$s" ]          && echo 'non-empty string is -n'

# ===== File =====
[ -e "$0" ] && echo "$0 exists"
[ -f "$0" ] && echo "$0 is a regular file"
[ -r "$0" ] && echo "$0 is readable"
[ -x "$0" ] && echo "$0 is executable"
[ -d "/tmp" ] && echo "/tmp is a directory"
