#!/usr/bin/env bash
# Catch SIGINT (Ctrl-C) so we can clean up before exiting.
# To test, run the script and press Ctrl-C during the countdown.

on_interrupt() {
  echo
  echo "Caught Ctrl-C — cleaning up and bailing."
  # If you want the script to actually exit (not just resume), do it here.
  exit 130           # 128 + signal number 2 (SIGINT) is the conventional code
}

trap on_interrupt INT

for i in {10..1}; do
  echo "  countdown: $i"
  sleep 1
done

echo "Finished without interruption."
