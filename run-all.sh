#!/usr/bin/env bash
# run-all.sh — smoke-test every non-interactive example script.
#
# Scripts that call `read` (and therefore expect a human) are skipped.
# Scripts that loop forever (waiting for Ctrl-C) are skipped.
# Each remaining script is run with a 15-second timeout; any non-zero exit
# (other than 42 from the deliberate exit-code demo) is reported as a failure.

set -uo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
cd "$root"

# Scripts that need interactive input or run indefinitely.
declare -A SKIP=(
  [lessons/03-input-and-parameters/examples/01-read-basic.sh]=1
  [lessons/03-input-and-parameters/examples/02-read-multi.sh]=1
  [lessons/05-conditionals/examples/01-if-else.sh]=1
  [lessons/06-case-statements/examples/01-basic-case.sh]=1
  [lessons/07-loops/examples/04-select-menu.sh]=1
  [lessons/16-signals-and-traps/examples/02-trap-int.sh]=1
  [lessons/19-getopts/examples/01-getopts-short.sh]=1
  [lessons/19-getopts/examples/02-long-opts-manual.sh]=1
  [lessons/20-capstone/examples/backup.sh]=1
  [lessons/20-capstone/examples/monitor.sh]=1
)

# Scripts whose successful exit is non-zero by design.
declare -A EXPECTED_EXIT=(
  [lessons/01-getting-started/examples/04-exit-codes.sh]=42
  [lessons/17-error-handling/examples/02-err-trap.sh]=1
)

passed=0
failed=0
skipped=0
declare -a failures=()

mapfile -d '' -t scripts < <(find lessons -type f -name '*.sh' -print0 | sort -z)

for script in "${scripts[@]}"; do
  rel=${script#./}
  if [[ -n "${SKIP[$rel]:-}" ]]; then
    printf '  SKIP   %s\n' "$rel"
    (( skipped++ ))
    continue
  fi

  if [[ ! -x "$script" ]]; then
    chmod +x "$script"
  fi

  output=$(timeout 15 "$script" 2>&1)
  rc=$?

  expected=${EXPECTED_EXIT[$rel]:-0}

  if [[ "$rc" -eq "$expected" ]]; then
    printf '  OK     %s (exit %d)\n' "$rel" "$rc"
    (( passed++ ))
  else
    printf '  FAIL   %s (exit %d, expected %d)\n' "$rel" "$rc" "$expected"
    failures+=("$rel (exit $rc): ${output:0:200}")
    (( failed++ ))
  fi
done

echo
echo "------------------------------------------------------------"
echo "passed=$passed  failed=$failed  skipped=$skipped"
echo "------------------------------------------------------------"

if (( failed > 0 )); then
  echo
  echo "Failures:"
  for f in "${failures[@]}"; do
    echo "  - $f"
  done
  exit 1
fi
