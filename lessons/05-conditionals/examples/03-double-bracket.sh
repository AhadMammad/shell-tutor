#!/usr/bin/env bash
# [[ ... ]] is bash's safer, more capable test. Prefer it over [ ... ] in bash scripts.

s="Hello World"

# No quoting traps. Inside [[ ]] word-splitting does not occur.
if [[ $s == "Hello World" ]]; then
  echo "exact match"
fi

# Glob pattern matching with ==
if [[ $s == Hello* ]]; then
  echo "starts with Hello"
fi

# Regex matching with =~  (covered in detail in lesson 18)
if [[ $s =~ ^[A-Z][a-z]+ ]]; then
  echo "starts with a capitalized word"
fi

# Logical operators inside [[ ]] use && and ||
n=15
if [[ $n -gt 10 && $n -lt 20 ]]; then
  echo "$n is between 10 and 20"
fi

# String comparison < > use lexical order inside [[ ]]
[[ "apple" < "banana" ]] && echo "apple sorts before banana"
