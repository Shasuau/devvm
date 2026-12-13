#!/usr/bin/env bash
# Sets up the build pipeline in the current git worktree: copies run-batches.sh, land.sh and
# batch-prompt.md into <worktree>/.pipeline/ and makes git ignore .pipeline/ (through the repo's
# info/exclude, so no tracked file changes).
# usage: ~/.claude/pipeline-template/install.sh [--force]
#   --force  overwrite an existing .pipeline/batch-prompt.md (it is adapted per project)
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd)
force=no
[ "${1:-}" = "--force" ] && force=yes
top=$(git rev-parse --show-toplevel) || { echo "install.sh: run it inside a git repo" >&2; exit 1; }
cd "$top"

mkdir -p .pipeline
install -m 0755 "$src/run-batches.sh" .pipeline/run-batches.sh
install -m 0755 "$src/land.sh" .pipeline/land.sh
if [ -f .pipeline/batch-prompt.md ] && [ "$force" != yes ]; then
  echo "kept existing .pipeline/batch-prompt.md (use --force to overwrite)"
else
  install -m 0644 "$src/batch-prompt.md" .pipeline/batch-prompt.md
fi

exclude="$(git rev-parse --path-format=absolute --git-common-dir)/info/exclude"
mkdir -p "$(dirname "$exclude")"
grep -qxF '.pipeline/' "$exclude" 2>/dev/null || echo '.pipeline/' >> "$exclude"
git check-ignore -q .pipeline/batch-prompt.md || { echo "install.sh: .pipeline/ is not ignored" >&2; exit 1; }
echo "pipeline installed in $top/.pipeline (ignored by git)"
