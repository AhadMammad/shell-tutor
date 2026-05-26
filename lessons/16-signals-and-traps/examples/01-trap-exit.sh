#!/usr/bin/env bash
# trap registers a handler for a signal or pseudo-signal.
# EXIT is a pseudo-signal that fires when the shell is about to exit, for any reason.

# A tempfile we want to be sure is removed.
tmp=$(mktemp)
echo "created $tmp"

cleanup() {
  echo "cleanup: removing $tmp"
  rm -f "$tmp"
}

trap cleanup EXIT

# Use the file...
echo "some data" > "$tmp"
wc -c "$tmp"

# We don't have to remove it manually — the EXIT trap will.
echo "done."
