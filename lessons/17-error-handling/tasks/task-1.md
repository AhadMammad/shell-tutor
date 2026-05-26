# Task 1 — Strict template

Write `task-1.sh` that:

1. Enables `set -Eeuo pipefail` and resets `IFS=$'\n\t'`.
2. Defines a `die()` function that prints its argument to stderr prefixed with `error: ` and exits with code 1.
3. Defines an `ERR` trap that prints `failed at line <LINENO>: <BASH_COMMAND>` to stderr.
4. Calls `die "intentional failure"`.

The script should print the error message and exit with code 1. The ERR trap should *not* fire for the explicit `die`, but **uncomment** a line `ls /no/such` near the end and confirm the trap fires then.
