# Task 1 — Self-cleaning tempdir

Write `task-1.sh` that:

1. Creates a temporary directory with `mktemp -d` and stores the path in a variable.
2. Registers an `EXIT` trap that removes that directory.
3. Writes a couple of files into the tempdir.
4. Runs `ls "$tempdir"` to prove the files exist.
5. Exits normally.

After the script exits, the tempdir must be gone. Verify with a second invocation that captures the path:

```
$ tmp=$(./task-1.sh | head -1); ls "$tmp" 2>&1
ls: cannot access '...': No such file or directory
```
