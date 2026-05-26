# Task 2 — Largest files

Write `task-2.sh` that takes one directory argument and prints the **5 largest regular files** inside it (recursively), one per line, in the form `<bytes>\t<path>`, largest first.

Use `find ... -type f -printf '%s\t%p\n' | sort -nr | head -5`.

Reject missing or non-directory arguments with usage to stderr and exit 1.
