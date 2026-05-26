# Task 2 — Slugify

Write `task-2.sh` that takes a single string argument and prints a "slug" suitable for use in a URL or filename:

1. Lower-case everything.
2. Replace every space with a single `-`.
3. Strip every character that isn't a–z, 0–9, or `-`.

```
$ ./task-2.sh "Hello, World! (2024)"
hello-world-2024
```

Use parameter expansion (`${var,,}` and `${var//pat/repl}`). Don't call `tr` or `sed`.

Hint: `${var//[!a-z0-9-]/}` strips everything that is NOT in the class.
