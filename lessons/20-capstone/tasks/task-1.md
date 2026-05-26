# Task 1 — Add `--encrypt` to `backup.sh`

Extend the capstone `backup.sh` to optionally encrypt the resulting archive with `gpg`.

Add a flag `--encrypt RECIPIENT` (where RECIPIENT is a GPG key ID or email).

When `--encrypt` is given:

1. Pipe the tar output through `gpg --encrypt --recipient RECIPIENT --output ARCHIVE.tar.gz.gpg` so the on-disk artifact is `<name>.tar.gz.gpg` (not plain `.tar.gz`).
2. Log `INFO encrypted archive for <RECIPIENT>`.
3. Retention pruning should match the new extension.

Write the solution to `solutions/task-1.sh`. The script should still work without `--encrypt` (no behavior change).

Hint: since this isn't installed on every test VM, you can skip a real GPG run and instead implement the logic so the flag *would* work — pipeline structure with `gpg` as the encryption step is the key piece.
