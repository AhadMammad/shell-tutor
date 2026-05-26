#!/usr/bin/env bash
# grep -E and sed -E enable Extended Regex (ERE) — the same family as [[ =~ ]].
# Without -E you get Basic Regex (BRE), where (), {}, +, ? need backslashes.

text=$(mktemp)
cat > "$text" <<'EOF'
2026-05-25 INFO  started
2026-05-25 WARN  slow
2026-05-25 ERROR boom
2026-05-26 INFO  hello
2026-05-26 ERROR another
EOF

echo "== grep -E: dates =="
grep -Eo '^[0-9]{4}-[0-9]{2}-[0-9]{2}' "$text" | sort -u

echo "== grep -E: alternation =="
grep -E 'WARN|ERROR' "$text"

echo "== sed -E with capture groups =="
sed -E 's/^([0-9-]+) ([A-Z]+) +(.*)$/[\2] \1: \3/' "$text"

# Common escapes that work the same in [[ =~ ]] / grep -E / sed -E:
#   .     any character (use \. for literal dot)
#   *     zero or more of previous
#   +     one or more
#   ?     zero or one
#   {n,m} between n and m
#   ^ $   start/end of line
#   \b    word boundary (in many grep builds)
#   [...] character class; [^...] negated

rm -f "$text"
