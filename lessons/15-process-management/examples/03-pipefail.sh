#!/usr/bin/env bash
# By default, a pipeline's exit status is the LAST command's status.
# set -o pipefail makes the pipeline fail if ANY stage fails.

echo "-- without pipefail --"
false | true
echo "exit: $?"     # 0 — masked the false

echo "-- with pipefail --"
set -o pipefail
false | true
echo "exit: $?"     # 1 — pipefail surfaced the failure
set +o pipefail

# Useful pattern: check the per-stage statuses via PIPESTATUS.
echo "-- PIPESTATUS --"
ls /no/such | wc -l
echo "ls=${PIPESTATUS[0]} wc=${PIPESTATUS[1]}"
