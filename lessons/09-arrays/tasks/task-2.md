# Task 2 — Word frequency

Write `task-2.sh` that takes any number of word arguments and prints each unique word with how many times it appeared, sorted alphabetically by word.

```
$ ./task-2.sh apple banana apple cherry banana apple
apple 3
banana 2
cherry 1
```

Use an associative array (`declare -A`). Sort the keys with `printf '%s\n' "${!arr[@]}" | sort` to get alphabetical order.
