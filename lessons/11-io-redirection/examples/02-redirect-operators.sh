#!/usr/bin/env bash
# Operators reference:
#   >  FILE      overwrite (truncate) FILE with stdout
#   >> FILE      append stdout to FILE
#   < FILE       read stdin from FILE
#   2> FILE      send stderr to FILE
#   2>&1         send stderr to wherever stdout is going
#   &> FILE      send both stdout AND stderr to FILE  (bash-only shorthand)
#   >&-          close stdout
#   >/dev/null   discard

f=$(mktemp)

echo "first"  >  "$f"
echo "second" >> "$f"
echo "third"  >> "$f"
echo "After three writes, $f contains:"
cat "$f"

# Discard everything noisy.
ls /no/such/path > /dev/null 2>&1
echo "ls had exit $?"     # 2

# Merge stderr into stdout for inspection.
{ echo "ok"; echo "boom" >&2; } 2>&1 | sed 's/^/    /'

rm -f "$f"
