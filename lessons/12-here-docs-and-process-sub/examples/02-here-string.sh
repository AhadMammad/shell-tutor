#!/usr/bin/env bash
# <<< feeds a single string as stdin. Quicker than a heredoc for one-liners.

# Read three fields from a here-string.
read -r first last year <<< "Ada Lovelace 1815"
echo "first=$first, last=$last, year=$year"

# Pipe a here-string into another command.
grep -o 'world' <<< "hello world"

# Use <<< to test a regex with [[ =~ ]]
if [[ "ada-2024" =~ ^([a-z]+)-([0-9]+)$ ]]; then
  echo "name=${BASH_REMATCH[1]}, year=${BASH_REMATCH[2]}"
fi
