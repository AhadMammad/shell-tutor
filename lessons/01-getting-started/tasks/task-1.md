# Task 1 — Personal banner

Write a script `task-1.sh` that prints a 3-line banner with:

1. A separator line of exactly 30 `=` characters.
2. The text `Hello from <username>!` where `<username>` is the value of the `USER` environment variable.
3. Another separator line of 30 `=` characters.

**Acceptance:** running the script prints exactly 3 lines, and `echo $?` afterwards reports `0`.

Hint: `printf '=%.0s' {1..30}` repeats `=` thirty times without a newline.
