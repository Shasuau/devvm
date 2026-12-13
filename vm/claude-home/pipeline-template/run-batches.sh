#!/usr/bin/env bash
# Runs the build in fresh headless Claude sessions, 4 features per session, until done or stopped.
# usage: .pipeline/run-batches.sh [max_batches=10]   (run from anywhere inside the build worktree)
# Stop it any time: touch .pipeline/STOP (checked between sessions) or kill the process.
# On exit it writes "<exit code> <reason>" to .pipeline/runner-done, so the main session that
# started it knows it finished (see the feature-batches skill).
cd "$(git rev-parse --show-toplevel)" || exit 1
max=${1:-10}
log=.pipeline/batch-runner.log
status=.pipeline/batch-status
say() { echo "$(date '+%F %T') $*" | tee -a "$log"; }
finish() { say "$2"; echo "$1 $2" > .pipeline/runner-done; exit "$1"; }
# Keep a Mac awake while it runs; elsewhere just run the command.
awake() { if command -v caffeinate >/dev/null; then caffeinate -i "$@"; else "$@"; fi; }

rm -f .pipeline/runner-done
retries=0
for ((b = 1; b <= max; b++)); do
  [ -f .pipeline/STOP ] && { rm -f .pipeline/STOP; finish 0 "STOP file present - exiting"; }
  rm -f "$status"
  say "batch $b: starting fresh session"
  awake claude -p "$(cat .pipeline/batch-prompt.md)" \
    --permission-mode auto --output-format text \
    > ".pipeline/batch-$b.out" 2>&1
  rc=$?
  s=$(cat "$status" 2>/dev/null)
  say "batch $b: exit $rc, status: ${s:-<none>}"
  case "$s" in
    DONE*) finish 0 "all features done" ;;
    STOP*) finish 2 "stopped: $s" ;;
    CONTINUE*) retries=0; continue ;;
  esac
  # No status: probably hit a usage limit or crashed. Wait and retry (the session resumes from state files).
  retries=$((retries + 1))
  if ((retries > 16)); then finish 3 "no progress after 16 retries - giving up"; fi
  tail -3 ".pipeline/batch-$b.out" | tee -a "$log"
  say "no status written; sleeping 30 min before retry $retries"
  sleep 1800
  b=$((b - 1)) # a retry doesn't count as a batch
done
finish 0 "reached max batches ($max)"
