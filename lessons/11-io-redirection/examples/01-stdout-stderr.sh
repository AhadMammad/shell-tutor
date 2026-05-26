#!/usr/bin/env bash
# Three standard streams: 0=stdin, 1=stdout, 2=stderr.
# Each can be redirected independently.

echo "this goes to stdout (fd 1)"
echo "this goes to stderr (fd 2)" >&2

# Redirect each to a file separately.
tmp_out=$(mktemp); tmp_err=$(mktemp)

{
  echo "normal line"
  echo "error line" >&2
} > "$tmp_out" 2> "$tmp_err"

echo "captured stdout:"; cat "$tmp_out"
echo "captured stderr:"; cat "$tmp_err"

rm -f "$tmp_out" "$tmp_err"
