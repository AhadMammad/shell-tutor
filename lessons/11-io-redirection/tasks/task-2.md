# Task 2 — Append a timestamped line

Write `task-2.sh` that takes any number of arguments, joins them with spaces, and **appends** a single line to a file named `events.log` in the current directory, prefixed by an ISO timestamp:

```
$ ./task-2.sh service started
$ ./task-2.sh request handled
$ cat events.log
2026-05-26T14:35:01+00:00 service started
2026-05-26T14:35:07+00:00 request handled
```

Use `>>` to append. Use `date -Is` (GNU coreutils default on Ubuntu) for the timestamp.
