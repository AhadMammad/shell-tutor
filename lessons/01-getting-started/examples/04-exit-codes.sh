#!/usr/bin/env bash
# A script's exit code tells the caller whether it succeeded.
# Convention: 0 = success, anything 1..255 = failure.
# Run, then check: echo $?

echo "About to exit with code 42 (just to demonstrate)."
exit 42
