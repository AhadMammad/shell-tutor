# Task 2 — File-type classifier

Write `task-2.sh` that takes one filename argument and prints its category by extension:

| Extension(s)                  | Category |
|-------------------------------|----------|
| `.txt`, `.md`, `.rst`         | `text`   |
| `.jpg`, `.jpeg`, `.png`, `.gif` | `image`  |
| `.mp4`, `.mkv`, `.mov`        | `video`  |
| `.tar`, `.tar.gz`, `.zip`, `.gz` | `archive` |
| anything else                 | `other`  |

Use a `case` statement with `|`-separated patterns. The script should also handle the case where no argument is given (print `usage: task-2.sh <filename>` to stderr, exit 1).
