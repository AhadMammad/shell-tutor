#!/usr/bin/env bash
# Single vs double quotes vs no quotes.

word="bash rocks"

echo  $word        # word splits into 2 args; you see "bash rocks" but spacing was collapsed
echo "$word"       # double quotes: variables expand, no splitting -> "bash rocks"
echo '$word'       # single quotes: nothing expands -> literal $word

# Escape with backslash inside double quotes.
echo "She said \"hi\" — cost \$5"

# Newline and tab need printf or $'...' (ANSI-C quoting), not regular quotes.
echo $'line1\nline2'
printf 'name\tvalue\n'

# Adjacent quoted/unquoted pieces concatenate with no separator.
prefix="re"
echo "${prefix}""play"     # replay
