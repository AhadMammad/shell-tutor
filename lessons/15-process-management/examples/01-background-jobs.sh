#!/usr/bin/env bash
# Background jobs with & and wait. Useful for parallel work.

echo "starting two background tasks..."

# & sends a command to the background. $! holds its PID.
( sleep 1; echo "  task A done" ) &
pid_a=$!
( sleep 2; echo "  task B done" ) &
pid_b=$!

echo "task A PID: $pid_a"
echo "task B PID: $pid_b"

# 'jobs' lists running background commands in the current shell.
jobs

# wait blocks until the named process(es) finish. wait with no args -> all of them.
wait "$pid_a"
echo "A exited with $?"
wait "$pid_b"
echo "B exited with $?"

echo "all done"
