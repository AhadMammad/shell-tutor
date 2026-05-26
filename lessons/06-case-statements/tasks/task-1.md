# Task 1 — Service controller

Write `task-1.sh` that accepts one argument (`start`, `stop`, `restart`, `status`) and prints:

| Arg     | Output |
|---------|--------|
| start   | `Service started.` |
| stop    | `Service stopped.` |
| restart | `Service stopped.` then `Service started.` (on two lines) |
| status  | `Service is running.` |
| (other) | `usage: task-1.sh {start|stop|restart|status}` to stderr, exit 2 |

Use a `case` statement. Use `;&` fallthrough for `restart`.
