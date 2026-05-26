#!/usr/bin/env bash
# Pipes send one command's stdout into the next's stdin.
# tee writes its stdin to a file AND passes it through.

# Pipeline: list, filter, count.
ls /etc | grep -c '\.conf$' | xargs -I{} echo "{} .conf files in /etc"

# tee writes to a file AND continues the pipeline.
log=$(mktemp)
echo -e "alpha\nbeta\ngamma" | tee "$log" | grep e
echo "tee captured:"
cat "$log"
rm -f "$log"

# A subtle but common bug: each piped stage runs in its own subshell, so
# assigning to a variable inside a pipeline doesn't persist outside.
count=0
seq 1 5 | while read -r n; do count=$((count + 1)); done
echo "count after pipeline (broken): $count"   # still 0!

# Process substitution avoids the subshell on the consumer side.
count=0
while read -r n; do count=$((count + 1)); done < <(seq 1 5)
echo "count using <(...) (works): $count"      # 5
