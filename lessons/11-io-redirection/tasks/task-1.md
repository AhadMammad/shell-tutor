# Task 1 — Split stdout and stderr

Write `task-1.sh` that:

1. Prints `hello stdout` to standard output.
2. Prints `oops stderr` to standard error.
3. Prints `again stdout` to standard output.

Test it like this:

```
./task-1.sh > out.log 2> err.log
cat out.log    # should show hello stdout / again stdout
cat err.log    # should show oops stderr
rm out.log err.log
```
