#!/usr/bin/env bash
# grep — search for patterns. Default is fixed-string-ish BRE; -E enables ERE.

# Stage a small log file.
log=$(mktemp)
cat > "$log" <<'EOF'
2026-05-25 10:00:00 INFO  started
2026-05-25 10:00:01 INFO  listening on 8080
2026-05-25 10:01:12 WARN  slow query (1200ms)
2026-05-25 10:02:00 ERROR database connection lost
2026-05-25 10:02:01 INFO  reconnecting
2026-05-25 10:02:03 INFO  connected
2026-05-25 10:03:55 ERROR auth failure for user=ada
EOF

echo "== all ERROR lines =="
grep 'ERROR' "$log"

echo "== count of WARN+ERROR (-cE) =="
grep -cE 'WARN|ERROR' "$log"

echo "== line numbers (-n) and only the match (-o) =="
grep -nEo 'user=[a-z]+' "$log"

echo "== invert: lines that are NOT INFO (-v) =="
grep -v INFO "$log"

echo "== case-insensitive (-i), whole word (-w) =="
grep -iw 'info' "$log" | head -2

# Quiet mode: just sets the exit code, useful in conditionals.
if grep -q ERROR "$log"; then
  echo "(found errors)"
fi

rm -f "$log"
