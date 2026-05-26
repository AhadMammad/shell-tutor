# Task 2 — Extract emails

Write `task-2.sh` that takes a filename and prints every email address it finds, one per line, deduplicated and sorted.

Use `grep -Eo` with a reasonable email regex (`[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}`), then `sort -u`.

Reject missing/invalid file with usage to stderr and exit 1.
