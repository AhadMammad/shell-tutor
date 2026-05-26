#!/usr/bin/env bash
# A reusable function that describes a path using file-test operators.

describe() {
  local p=$1
  [[ ! -e $p ]] && { echo "$p: does not exist"; return; }

  local kind="other"
  [[ -f $p ]] && kind="file"
  [[ -d $p ]] && kind="directory"
  [[ -L $p ]] && kind="symlink"
  [[ -p $p ]] && kind="fifo"
  [[ -S $p ]] && kind="socket"

  local size; size=$(stat -c '%s' "$p" 2>/dev/null || echo "?")
  local owner; owner=$(stat -c '%U' "$p" 2>/dev/null || echo "?")
  local mode; mode=$(stat -c '%a' "$p" 2>/dev/null || echo "?")

  echo "$p"
  echo "  kind  : $kind"
  echo "  size  : $size bytes"
  echo "  owner : $owner"
  echo "  perms : $mode"
  [[ -r $p ]] && echo "  read  : yes"
  [[ -w $p ]] && echo "  write : yes"
  [[ -x $p ]] && echo "  exec  : yes"
}

describe "$0"
echo "---"
describe "/etc"
echo "---"
describe "/no/such/path"
