# Task 1 — Generate a config file

Write `task-1.sh` that uses a here-doc to write the following content to a file `out.conf` in the current directory, with `$USER` and `$(hostname)` expanded:

```
# generated for <USER> on <hostname>
listen = 0.0.0.0:8080
log_level = info
```

Then `cat out.conf` so the user sees the result.
