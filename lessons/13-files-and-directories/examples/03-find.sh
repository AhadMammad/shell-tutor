#!/usr/bin/env bash
# find walks the directory tree applying filters and actions.

# Stage a tiny test tree.
root=$(mktemp -d)
mkdir -p "$root/sub"
touch "$root/a.txt" "$root/b.log" "$root/sub/c.txt"
echo "hello" > "$root/big.txt"

echo "== all entries =="
find "$root"

echo "== files only =="
find "$root" -type f

echo "== directories only =="
find "$root" -type d

echo "== *.txt only =="
find "$root" -type f -name '*.txt'

echo "== larger than 1 byte =="
find "$root" -type f -size +1c

echo "== modified within the last hour =="
find "$root" -type f -mmin -60

# -exec runs a command on each match. {} is the placeholder. + batches; \; runs once per file.
echo "== wc on each .txt =="
find "$root" -type f -name '*.txt' -exec wc -l {} +

# Safer iteration over filenames that might contain spaces or newlines:
# use -print0 + read -d ''.
echo "== safe iteration =="
while IFS= read -r -d '' f; do
  echo "  found: $f"
done < <(find "$root" -type f -print0)

rm -rf "$root"
