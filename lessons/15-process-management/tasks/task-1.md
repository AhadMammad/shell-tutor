# Task 1 — Parallel sleeps

Write `task-1.sh` that starts three background sleeps (1s, 2s, 3s) and waits for all of them. Each child should print `child <n> done` when it finishes. The script should print `all children done` after `wait` returns, and the whole script should take ~3 seconds, not ~6.

Verify with `time ./task-1.sh`.
