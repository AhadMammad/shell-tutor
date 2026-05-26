#!/usr/bin/env bash
# sed — stream editor. Most common use is substitution: s/pat/repl/flags.

# In-place edits with -i create a temporary file then move it back.
# Always pass an empty string after -i on macOS; GNU sed (Ubuntu) doesn't need it.

src=$(mktemp)
cat > "$src" <<'EOF'
host = localhost
port = 8080
mode = dev
debug = false
EOF

echo "== original =="
cat "$src"

# Substitute one match per line (s/pat/repl/).
sed 's/dev/prod/' "$src"

# Substitute all occurrences on a line (g flag).
echo "aa bb cc bb" | sed 's/bb/XX/g'

# Delete lines matching a pattern (d command).
sed '/^debug/d' "$src"

# Print only lines matching a pattern, suppress others (-n + p).
sed -n '/port/p' "$src"

# Apply only to a line range.
sed '1,2 s/= /-> /' "$src"

# Extended regex with -E (parentheses without backslashes, etc.).
sed -E 's/^([a-z]+) = (.*)$/key:\1  value:\2/' "$src"

# In-place edit (irreversible — work on a copy!).
copy=$(mktemp)
cp "$src" "$copy"
sed -i 's/8080/9090/' "$copy"
echo "== after sed -i =="
cat "$copy"

rm -f "$src" "$copy"
