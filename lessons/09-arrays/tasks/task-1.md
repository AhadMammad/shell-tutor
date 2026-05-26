# Task 1 — Reverse an array

Write `task-1.sh` that defines an array `nums=(10 20 30 40 50)` and prints its elements in reverse order, one per line:

```
50
40
30
20
10
```

Use indexed-array iteration with `"${!nums[@]}"` — do not call `tac` or similar external tools.
