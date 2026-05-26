# Task 1 — Safe rename

Write `task-1.sh` that takes two arguments: a source path and a destination path. It should:

1. Reject if either argument is missing (usage to stderr, exit 1).
2. Reject if the source does not exist (`source does not exist` to stderr, exit 2).
3. Reject if the destination **already exists** (`destination exists, refusing to overwrite` to stderr, exit 3).
4. Otherwise call `mv` and print `moved <src> -> <dst>` on success.

Use `[[ ... ]]` file tests.
