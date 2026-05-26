#!/usr/bin/env bash
# Shows what the shebang line is and how the script knows which interpreter to use.
# Demonstrates $0 (script path) and how to check execute permission.

echo "I am the script:  $0"
echo "Running under:    $BASH (bash version $BASH_VERSION)"
echo "Executable bit?   $(test -x "$0" && echo yes || echo no)"
