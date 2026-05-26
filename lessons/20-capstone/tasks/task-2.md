# Task 2 — Compose `backup.sh` and `monitor.sh`

Write `solutions/task-2.sh` that:

1. Runs `examples/backup.sh --src /etc --dst /tmp/shell-tutor-backups --keep 2 --dry-run` (or any small directory you can read).
2. Captures its exit code.
3. Runs `examples/monitor.sh --json` and saves the JSON output.
4. Prints a single summary line in the form:

```
backup=<exit-code> system=<json>
```

If the backup step exits non-zero, the wrapper should also exit non-zero.

Use proper error handling — `set -Eeuo pipefail`, an ERR trap, and avoid `cd` (use absolute paths).
