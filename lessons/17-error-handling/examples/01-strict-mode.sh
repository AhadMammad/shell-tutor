#!/usr/bin/env bash
# "Strict mode" — three options that catch common bugs.
#   -e   exit on any unhandled command failure
#   -u   error on use of unset variables
#   -o pipefail   pipeline fails if any stage fails
set -euo pipefail

# IFS reset is a common companion — prevents word-splitting surprises.
IFS=$'\n\t'

echo "Strict mode is on."

# Demonstrate -u catching a typo.
name="Ada"
echo "Hello, $name."

# Uncomment the next line to see -u catch a typo:
# echo "Hello, $nme."          # bash: nme: unbound variable

# Demonstrate -e exiting when a command fails.
#   To opt OUT for a single command, append || true.
ls /etc > /dev/null            # ok
ls /no/such 2>/dev/null || true   # would normally exit; || true keeps us alive

# Use $(...) safely: -e is suspended INSIDE command substitution unless -eo is set
# to inherit_errexit. shopt -s inherit_errexit also makes errexit propagate in there.
shopt -s inherit_errexit
data=$(echo "ok")              # works
echo "data=$data"

echo "reached the end."
