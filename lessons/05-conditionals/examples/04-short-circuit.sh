#!/usr/bin/env bash
# && and || chain commands by exit status. Use them as a terse if/else.

# Run the second command only if the first succeeded.
mkdir -p /tmp/shelltutor-demo && echo "directory ready"

# Run the second command only if the first failed.
grep -q '^nope$' /etc/passwd || echo "no user named nope"

# Chained: act on success, then on failure.
ping -c1 -W1 127.0.0.1 >/dev/null 2>&1 \
  && echo "loopback up" \
  || echo "loopback DOWN"

# Cleanup
rmdir /tmp/shelltutor-demo
