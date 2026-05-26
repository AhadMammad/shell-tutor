#!/usr/bin/env bash
# A grab-bag of small Unix tools that pair well in pipelines.

text=$(mktemp)
cat > "$text" <<'EOF'
banana
apple
banana
cherry
apple
date
banana
EOF

echo "== sort and dedupe =="
sort "$text" | uniq

echo "== count occurrences (sort -> uniq -c -> sort -nr) =="
sort "$text" | uniq -c | sort -nr

echo "== cut: take field 1 (space-delimited) =="
echo "alpha beta gamma" | cut -d' ' -f1

echo "== cut: take chars 1-3 =="
echo "ABCDEF" | cut -c1-3

echo "== tr: lower to upper =="
echo "Hello, World!" | tr 'a-z' 'A-Z'

echo "== tr -d: delete chars =="
echo "1.2.3.4" | tr -d '.'

echo "== wc: lines/words/chars =="
wc -l "$text"
wc -w "$text"

echo "== xargs: build commands from stdin =="
echo "alpha beta gamma" | xargs -n1 echo "->"

echo "== xargs -I: placeholder for each token =="
echo "alpha beta" | xargs -n1 -I{} echo "name: {}"

rm -f "$text"
