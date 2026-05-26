# Task 2 — Graceful Ctrl-C

Write `task-2.sh` that loops forever printing `tick <n>` once a second, where `n` increments from 1.

When the user sends `SIGINT` (Ctrl-C), the script should:

1. Print a blank line.
2. Print `received interrupt after <n> ticks`.
3. Exit with status code `130`.

Use `trap` for `INT`. Use `set -m` is **not** needed.
