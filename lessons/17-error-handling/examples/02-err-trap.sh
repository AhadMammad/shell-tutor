#!/usr/bin/env bash
# An ERR trap fires whenever a command would have exited via set -e.
# Combine with $LINENO and $BASH_COMMAND for self-locating diagnostics.

set -Eeuo pipefail        # -E makes ERR trap inherit into functions/subshells

on_err() {
  local exit_code=$?
  local line=$1
  echo "ERROR: line $line: exit $exit_code while running:"
  echo "       $BASH_COMMAND"
}

# Pass $LINENO at trap-registration time so it expands at each fire.
trap 'on_err $LINENO' ERR

echo "starting..."
ls /etc > /dev/null
ls /no/such/directory     # triggers ERR; -e then exits
echo "this line never runs"
