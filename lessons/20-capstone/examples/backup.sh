#!/usr/bin/env bash
# backup.sh — capstone: a real backup tool that combines every concept from the
# previous 19 lessons.
#
# Features:
#   * tar+gzip a source directory into a timestamped archive
#   * write a structured log to BACKUP_LOG (default: /tmp/backup.log)
#   * single-instance via flock — refuses to run twice in parallel
#   * --keep N retention: prunes oldest backups beyond N
#   * --exclude PATTERN can be repeated; passed to tar --exclude
#   * --dry-run prints what would happen without writing anything
#   * --verbose enables tar -v and extra log detail
#   * EXIT trap cleans up partial archives on failure
#
# Usage:
#   ./backup.sh --src /etc --dst /tmp/backups
#   ./backup.sh --src ~/projects --dst /tmp/backups --keep 5 --exclude '*/node_modules/*' --verbose
#   ./backup.sh --src /etc --dst /tmp/backups --dry-run

set -Eeuo pipefail
shopt -s inherit_errexit
IFS=$'\n\t'

# ---------- defaults ----------
SRC=""
DST=""
KEEP=7
VERBOSE=0
DRY_RUN=0
EXCLUDES=()
LOCK_FILE="${BACKUP_LOCK:-/tmp/backup.lock}"
LOG_FILE="${BACKUP_LOG:-/tmp/backup.log}"

# ---------- helpers ----------
die() { echo "error: $*" >&2; exit 1; }

log() {
  local level=$1; shift
  local ts; ts=$(date -Is)
  local msg="$ts [$level] $*"
  echo "$msg" | tee -a "$LOG_FILE" >&2
}

usage() {
  cat <<EOF
usage: ${0##*/} --src DIR --dst DIR [--keep N] [--exclude PATTERN]... [--verbose] [--dry-run] [--help]

Required:
  --src DIR        directory to back up
  --dst DIR        directory to store archives in (created if missing)

Optional:
  --keep N         keep at most N most recent backups in --dst (default: 7)
  --exclude PAT    tar exclusion pattern (repeatable)
  --verbose        verbose tar output and log lines
  --dry-run        show actions but don't write anything
  --help           show this help

Environment:
  BACKUP_LOG       log file (default: /tmp/backup.log)
  BACKUP_LOCK      lock file (default: /tmp/backup.lock)
EOF
}

# ---------- argument parsing (long options, by hand) ----------
while [ $# -gt 0 ]; do
  case "$1" in
    --src)         SRC=$2; shift 2 ;;
    --src=*)       SRC=${1#--src=}; shift ;;
    --dst)         DST=$2; shift 2 ;;
    --dst=*)       DST=${1#--dst=}; shift ;;
    --keep)        KEEP=$2; shift 2 ;;
    --keep=*)      KEEP=${1#--keep=}; shift ;;
    --exclude)     EXCLUDES+=("$2"); shift 2 ;;
    --exclude=*)   EXCLUDES+=("${1#--exclude=}"); shift ;;
    --verbose|-v)  VERBOSE=1; shift ;;
    --dry-run)     DRY_RUN=1; shift ;;
    --help|-h)     usage; exit 0 ;;
    *)             die "unknown option: $1" ;;
  esac
done

[[ -n $SRC && -n $DST ]] || { usage >&2; die "--src and --dst are required"; }
[[ -d $SRC ]] || die "source directory does not exist: $SRC"
[[ $KEEP =~ ^[0-9]+$ ]] || die "--keep must be a non-negative integer"

# ---------- single-instance via flock ----------
# Open fd 9 on the lock file and try to acquire an exclusive non-blocking lock.
# If a sibling backup is already running, exit quietly with code 0.
exec 9>"$LOCK_FILE"
if ! flock -n 9; then
  log INFO "another backup is already running; exiting"
  exit 0
fi

# ---------- temp + cleanup ----------
TMP_TAR=""
cleanup() {
  local rc=$?
  if [[ -n $TMP_TAR && -e $TMP_TAR ]]; then
    log WARN "removing partial archive $TMP_TAR (exit $rc)"
    rm -f "$TMP_TAR"
  fi
}
trap cleanup EXIT
trap 'log ERROR "trap ERR: line $LINENO: $BASH_COMMAND"' ERR

# ---------- main ----------
mkdir -p "$DST"
ts=$(date +%Y%m%d-%H%M%S)
src_base=${SRC%/}
src_base=${src_base##*/}
archive="$DST/${src_base}-${ts}.tar.gz"
TMP_TAR="${archive}.part"

log INFO "backup start: src=$SRC dst=$DST keep=$KEEP excludes=${#EXCLUDES[@]} dry_run=$DRY_RUN"

# Build tar argument list.
tar_args=(--create --gzip --file "$TMP_TAR")
(( VERBOSE )) && tar_args+=(--verbose)
for pat in "${EXCLUDES[@]}"; do
  tar_args+=(--exclude="$pat")
done
tar_args+=(--directory "$(dirname "$SRC")" "$(basename "$SRC")")

if (( DRY_RUN )); then
  log INFO "(dry-run) would run: tar ${tar_args[*]}"
else
  log INFO "creating archive: $archive"
  tar "${tar_args[@]}"
  mv "$TMP_TAR" "$archive"
  TMP_TAR=""  # mark as finished so the EXIT trap doesn't unlink it
  size=$(du -h "$archive" | cut -f1)
  log INFO "archive ready: $archive ($size)"
fi

# ---------- retention ----------
# List existing backups for this source, oldest first, keep the latest KEEP.
mapfile -t existing < <(find "$DST" -maxdepth 1 -type f -name "${src_base}-*.tar.gz" -printf '%T@ %p\n' \
                        | sort -n | awk '{print $2}')
total=${#existing[@]}
log INFO "existing archives: $total"

if (( total > KEEP )); then
  to_delete=$(( total - KEEP ))
  log INFO "pruning $to_delete old archive(s) (keeping newest $KEEP)"
  for (( i = 0; i < to_delete; i++ )); do
    victim=${existing[$i]}
    if (( DRY_RUN )); then
      log INFO "(dry-run) would delete: $victim"
    else
      rm -f -- "$victim"
      log INFO "deleted: $victim"
    fi
  done
fi

# ---------- disk usage report ----------
if command -v df >/dev/null; then
  dst_free=$(df -h "$DST" | awk 'NR==2 {print $4}')
  log INFO "free space on destination: $dst_free"
fi

log INFO "backup done"
