# Task 2 — Argument echoer

Write `task-2.sh` that:

1. If called with **zero arguments**, prints `usage: task-2.sh <arg1> [arg2 ...]` to stderr and exits with code 1.
2. Otherwise, prints `Got N arg(s):` (where `N` is the number) and then each argument on its own indented line.

Example:
```
$ ./task-2.sh apple banana
Got 2 arg(s):
  - apple
  - banana
```
