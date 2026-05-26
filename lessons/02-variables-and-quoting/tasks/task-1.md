# Task 1 — Greet the host

Write `task-1.sh` that prints a single line:

```
<USER> on <hostname>, kernel <kernel-version>
```

- `<USER>` comes from the `USER` env var.
- `<hostname>` is the output of `hostname`.
- `<kernel-version>` is the output of `uname -r`.

Use double quotes and command substitution. Do not use `echo -e`.
