# Task 2 — File describer

Write `task-2.sh` that takes one path argument and prints exactly one line describing it:

- `does not exist: <path>`        — if the path doesn't exist
- `directory: <path>`             — if it's a directory
- `executable file: <path>`       — if it's a regular file with the execute bit set
- `regular file: <path>`          — if it's a regular file without execute
- `other: <path>`                 — anything else (symlink to nonexistent, socket, etc.)

Use `[[ ... ]]` and the file-test operators (`-e`, `-d`, `-f`, `-x`).
