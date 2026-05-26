#!/usr/bin/env bash
# Process substitution presents a command's input or output as a file path,
# typically /dev/fd/NN.
#   <(cmd)   the command's stdout looks like a readable file
#   >(cmd)   stdin to the command looks like a writable file

# diff between two on-the-fly listings.
diff <(ls /etc/cron.daily) <(ls /etc/cron.hourly) | head -10

# Feed a loop without forking a pipeline (no subshell counter bug from lesson 11).
count=0
while read -r line; do (( count++ )); done < <(seq 1 5)
echo "lines counted: $count"

# Tee into multiple downstream readers.
echo -e "alpha\nbeta\ngamma" | tee >(wc -l > /tmp/count.txt) >(grep e > /tmp/has-e.txt) > /dev/null
sleep 0.1   # give the >(...) processes a moment to finish
echo "line count: $(cat /tmp/count.txt)"
echo "lines with e: $(cat /tmp/has-e.txt)"
rm -f /tmp/count.txt /tmp/has-e.txt
