# Task 1 — Validate IPv4

Write `task-1.sh` that takes one argument and prints `valid` if it looks like a dotted-quad IPv4 address (four numbers 0–255 separated by dots), `invalid` otherwise.

```
$ ./task-1.sh 192.168.1.1
valid
$ ./task-1.sh 999.0.0.1
invalid
$ ./task-1.sh hello
invalid
```

Use `[[ $arg =~ regex ]]` and `BASH_REMATCH`. Reject any number > 255.
