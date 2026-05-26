#!/usr/bin/env bash
# Search-and-replace within a variable.
#   ${var/pat/repl}    replace first match
#   ${var//pat/repl}   replace ALL matches
#   ${var/#pat/repl}   replace only if pat is at the start
#   ${var/%pat/repl}   replace only if pat is at the end

s="banana bread"

echo "first 'a' -> X    : ${s/a/X}"          # bXnana bread
echo "all 'a'   -> X    : ${s//a/X}"         # bXnXnX breXd
echo "prefix replace    : ${s/#banana/apple}" # apple bread
echo "suffix replace    : ${s/%bread/loaf}"   # banana loaf

# Combined with case conversion to normalize.
title="  hello world  "
trimmed=${title#"${title%%[![:space:]]*}"}    # strip leading whitespace
trimmed=${trimmed%"${trimmed##*[![:space:]]}"} # strip trailing whitespace
echo "trimmed: [$trimmed]"

# Default values inside parameter expansion.
greeting=${UNSET_VAR:-"hello"}     # use "hello" if UNSET_VAR is empty/unset
echo "greeting = $greeting"
echo "param-or-default: ${name:-anonymous}"
: "${count:=0}"                    # := also ASSIGNS the default if unset
echo "count = $count"
