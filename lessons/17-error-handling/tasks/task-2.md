# Task 2 — Conditional xtrace

Write `task-2.sh` that:

1. If the environment variable `DEBUG` is set to any non-empty value, enables `set -x` with a friendly `PS4` showing file and line number.
2. Defines a function `factorial` (recursive) and prints `factorial 5 = 120`.

So `./task-2.sh` runs silently, and `DEBUG=1 ./task-2.sh` shows the trace.
