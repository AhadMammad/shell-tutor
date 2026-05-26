# Task 1 — Path parts

Write `task-1.sh` that accepts one path argument and prints three lines:

```
dir: <directory part>
base: <filename with extension>
ext: <extension without the leading dot, or "(none)">
```

Use parameter expansion only (`##`, `%%`, `#`, `%`). No `basename`, `dirname`, or `awk`.

Example:
```
$ ./task-1.sh /var/log/syslog.1
dir: /var/log
base: syslog.1
ext: 1

$ ./task-1.sh Makefile
dir: .
base: Makefile
ext: (none)
```
