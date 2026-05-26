# Task 2 — Detect pipeline failure

Write `task-2.sh` that:

1. Enables `set -o pipefail`.
2. Runs the pipeline `ls /no/such/path | wc -l` (`ls` will fail).
3. Captures and prints the array `PIPESTATUS[@]` so the user sees both the `ls` and `wc` exit codes.
4. Exits with code 1 if **any** stage of the pipeline failed.
