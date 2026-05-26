# Task 1 — Greet with options

Write `task-1.sh` using `getopts` that accepts:

- `-n NAME`   the name to greet (required)
- `-g GREETING` greeting word (default: `Hello`)
- `-u`         upper-case the output
- `-h`         help / usage

It prints `<GREETING>, <NAME>!` and applies upper-casing if `-u` was given.

```
$ ./task-1.sh -n Ada
Hello, Ada!
$ ./task-1.sh -n Linus -g Hej -u
HEJ, LINUS!
```

Reject missing `-n` with a usage message to stderr and exit 2.
