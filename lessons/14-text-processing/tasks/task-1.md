# Task 1 — Top error lines

Write `task-1.sh` that takes one log-file argument and prints the **3 most frequent** lines containing the word `ERROR`, in the form:

```
<count> <line>
```

Sort by count descending, ties broken however `sort` decides.

```
$ ./task-1.sh app.log
12 2026-05-25 ERROR database connection lost
7 2026-05-25 ERROR slow query
3 2026-05-25 ERROR auth failure
```

Use a `grep | sort | uniq -c | sort -nr | head -3` pipeline. Reject missing arg with usage to stderr.
