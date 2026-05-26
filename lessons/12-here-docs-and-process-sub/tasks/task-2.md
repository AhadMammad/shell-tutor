# Task 2 — Compare two listings

Write `task-2.sh` that takes two directory arguments and prints the file names that exist in the first but **not** in the second.

Use process substitution `<(...)` with `comm -23` (which prints "lines only in file 1"). Sort each listing first.

```
$ ./task-2.sh /etc/cron.daily /etc/cron.hourly
0anacron
apt-compat
...
```

Reject missing or invalid directory arguments with a usage message to stderr.
