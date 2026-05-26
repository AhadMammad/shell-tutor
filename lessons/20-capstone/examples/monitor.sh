#!/usr/bin/env bash
# monitor.sh — companion: prints a one-line system health summary.
#
# Useful as a cron job after backup.sh to record system state alongside the backup log.
#
# Usage:
#   ./monitor.sh                 # human readable
#   ./monitor.sh --json          # one-line JSON
#   ./monitor.sh --threshold 80  # exit code 2 if any usage exceeds 80%

set -Eeuo pipefail
IFS=$'\n\t'

JSON=0
THRESHOLD=100

while [ $# -gt 0 ]; do
  case "$1" in
    --json)        JSON=1; shift ;;
    --threshold)   THRESHOLD=$2; shift 2 ;;
    --threshold=*) THRESHOLD=${1#--threshold=}; shift ;;
    --help|-h)
      cat <<EOF
usage: ${0##*/} [--json] [--threshold PERCENT]
EOF
      exit 0 ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
done

[[ $THRESHOLD =~ ^[0-9]+$ ]] || { echo "threshold must be 0-100" >&2; exit 2; }

# ---- gather ----
hostname=$(hostname)
uptime_secs=$(awk '{print int($1)}' /proc/uptime)
load=$(cut -d' ' -f1-3 < /proc/loadavg)

# Memory: /proc/meminfo is the most portable source.
mem_total_kb=$(awk '/^MemTotal:/ {print $2}'    /proc/meminfo)
mem_avail_kb=$(awk '/^MemAvailable:/ {print $2}' /proc/meminfo)
mem_used_kb=$(( mem_total_kb - mem_avail_kb ))
mem_pct=$(awk -v u="$mem_used_kb" -v t="$mem_total_kb" 'BEGIN{printf "%.0f", (u/t)*100}')

# Root filesystem usage.
disk_pct=$(df --output=pcent / | tail -1 | tr -d ' %')
disk_used=$(df -h --output=used / | tail -1 | tr -d ' ')
disk_size=$(df -h --output=size / | tail -1 | tr -d ' ')

# Number of processes.
procs=$(ls /proc | grep -cE '^[0-9]+$')

# ---- output ----
if (( JSON )); then
  printf '{"host":"%s","uptime_s":%d,"load":"%s","mem_pct":%d,"disk_pct":%d,"procs":%d}\n' \
    "$hostname" "$uptime_secs" "$load" "$mem_pct" "$disk_pct" "$procs"
else
  printf 'host=%s  uptime=%ds  load=%s  mem=%d%%  disk=%d%% (%s/%s)  procs=%d\n' \
    "$hostname" "$uptime_secs" "$load" "$mem_pct" "$disk_pct" "$disk_used" "$disk_size" "$procs"
fi

# ---- threshold check ----
if (( mem_pct > THRESHOLD || disk_pct > THRESHOLD )); then
  echo "ALERT: mem=${mem_pct}% disk=${disk_pct}% exceeds threshold ${THRESHOLD}%" >&2
  exit 2
fi
