# Shell Tutor

A complete, hands-on Bash scripting tutorial that takes you from "what is a shebang?" to building a real backup-and-monitoring tool. Twenty lessons, each with annotated example scripts, practice tasks, reference solutions, and a self-contained HTML doc.

Designed and verified to work on a stock **Ubuntu 22.04 / 24.04** VM.

## Quick start (Ubuntu)

```bash
# 1. Clone or copy the project to your VM
cd shell-tutor

# 2. Make every example/solution executable
find lessons -name '*.sh' -exec chmod +x {} +
chmod +x run-all.sh

# 3. Open the HTML tutorial in a browser
xdg-open docs/index.html       # or just open the file from your file manager

# 4. Try running a lesson's first example
./lessons/01-getting-started/examples/01-hello.sh

# 5. Optional: smoke-test every non-interactive example
./run-all.sh
```

If you want static analysis on every script:

```bash
sudo apt-get install -y shellcheck
find lessons -name '*.sh' -exec shellcheck {} +
```

## How to use this tutorial

1. **Read the lesson's HTML doc** in `docs/NN-<lesson>.html`. Each doc explains every Bash concept introduced in that lesson, walks you through the example scripts in order, and lists the practice tasks.
2. **Run each `examples/*.sh` script** and compare its output to what the doc predicts. Open the scripts in an editor and read the inline comments.
3. **Attempt the tasks** in `lessons/NN-<lesson>/tasks/`. Write your own solution first.
4. **Compare with the reference solution** in `lessons/NN-<lesson>/solutions/` only after attempting.

## Curriculum

| #  | Lesson                                  | Folder                                                        | Doc |
|----|-----------------------------------------|---------------------------------------------------------------|-----|
| 01 | Getting Started                         | [lessons/01-getting-started/](lessons/01-getting-started/)    | [docs](docs/01-getting-started.html) |
| 02 | Variables & Quoting                     | [lessons/02-variables-and-quoting/](lessons/02-variables-and-quoting/) | [docs](docs/02-variables-and-quoting.html) |
| 03 | User Input & Positional Parameters      | [lessons/03-input-and-parameters/](lessons/03-input-and-parameters/) | [docs](docs/03-input-and-parameters.html) |
| 04 | Arithmetic                              | [lessons/04-arithmetic/](lessons/04-arithmetic/) | [docs](docs/04-arithmetic.html) |
| 05 | Conditional Statements                  | [lessons/05-conditionals/](lessons/05-conditionals/) | [docs](docs/05-conditionals.html) |
| 06 | Case Statements & Pattern Matching      | [lessons/06-case-statements/](lessons/06-case-statements/) | [docs](docs/06-case-statements.html) |
| 07 | Loops                                   | [lessons/07-loops/](lessons/07-loops/) | [docs](docs/07-loops.html) |
| 08 | Functions                               | [lessons/08-functions/](lessons/08-functions/) | [docs](docs/08-functions.html) |
| 09 | Arrays                                  | [lessons/09-arrays/](lessons/09-arrays/) | [docs](docs/09-arrays.html) |
| 10 | String Manipulation                     | [lessons/10-string-manipulation/](lessons/10-string-manipulation/) | [docs](docs/10-string-manipulation.html) |
| 11 | I/O & Redirection                       | [lessons/11-io-redirection/](lessons/11-io-redirection/) | [docs](docs/11-io-redirection.html) |
| 12 | Here Documents & Process Substitution   | [lessons/12-here-docs-and-process-sub/](lessons/12-here-docs-and-process-sub/) | [docs](docs/12-here-docs-and-process-sub.html) |
| 13 | File & Directory Operations             | [lessons/13-files-and-directories/](lessons/13-files-and-directories/) | [docs](docs/13-files-and-directories.html) |
| 14 | Text Processing (grep, sed, awk)        | [lessons/14-text-processing/](lessons/14-text-processing/) | [docs](docs/14-text-processing.html) |
| 15 | Process Management                      | [lessons/15-process-management/](lessons/15-process-management/) | [docs](docs/15-process-management.html) |
| 16 | Signals & Traps                         | [lessons/16-signals-and-traps/](lessons/16-signals-and-traps/) | [docs](docs/16-signals-and-traps.html) |
| 17 | Error Handling & Debugging              | [lessons/17-error-handling/](lessons/17-error-handling/) | [docs](docs/17-error-handling.html) |
| 18 | Regular Expressions                     | [lessons/18-regular-expressions/](lessons/18-regular-expressions/) | [docs](docs/18-regular-expressions.html) |
| 19 | getopts & Robust CLI Arguments          | [lessons/19-getopts/](lessons/19-getopts/) | [docs](docs/19-getopts.html) |
| 20 | Capstone: Backup & Monitoring Tool      | [lessons/20-capstone/](lessons/20-capstone/) | [docs](docs/20-capstone.html) |

## Requirements

- Ubuntu 22.04 LTS or newer (any modern Linux with `bash` 4.3+ should work).
- `bash`, `coreutils`, `grep`, `sed`, `gawk`, `findutils` — all installed by default on Ubuntu.
- The capstone (lesson 20) additionally uses `tar`, `gzip`, `flock`, `du`, `df`, `free` — also default.

That's it. No package installs needed beyond what Ubuntu ships.
