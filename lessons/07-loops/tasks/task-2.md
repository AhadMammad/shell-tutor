# Task 2 — Count non-empty lines

Write `task-2.sh` that takes a filename and prints the number of **non-empty** lines in it (lines that contain at least one non-whitespace character).

Use a `while IFS= read -r line` loop. Don't use `wc -l`.

```
$ ./task-2.sh some-file.txt
12
```

Reject missing file argument or nonexistent file with an error message to stderr and exit code 1.
