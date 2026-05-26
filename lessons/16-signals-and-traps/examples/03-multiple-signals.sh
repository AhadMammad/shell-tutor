#!/usr/bin/env bash
# A single handler can be registered for multiple signals.

workdir=$(mktemp -d)
echo "workdir: $workdir"

cleanup() {
  local rc=$?
  echo
  echo "cleanup running (last status: $rc)"
  rm -rf "$workdir"
}

trap cleanup EXIT INT TERM

# Ignore SIGHUP entirely.
trap '' HUP

# Reset/clear a handler with - or by name.
# trap - INT     # restore default INT behavior

# Stage some work.
echo "data 1" > "$workdir/a"
echo "data 2" > "$workdir/b"
ls "$workdir"

# Demonstrate that ERR fires on a failing command (only if errexit is on, or you set it here).
set -E   # makes ERR trap inherit into functions/subshells (handy when -e is on)
trap 'echo "ERR trap on line $LINENO"' ERR
false || echo "(ignored false in chain — ERR did NOT fire because of ||)"
