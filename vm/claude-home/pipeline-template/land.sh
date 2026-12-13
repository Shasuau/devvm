#!/usr/bin/env bash
# usage: land.sh <num> <slug> "<title>" "<score note>"
# Lands one feature as a pull request (dev is protected: PRs only, CI must pass):
#   new branch agent/feat-<NN>-<slug> from the current HEAD (latest origin/dev), commit, push,
#   PR into $BRANCH (default dev) with auto-merge (squash), mark the feature DONE in
#   build-state.md with the PR number, archive the pipeline files, bump state.md.
# It prints the PR URL on its last line. GitHub merges the PR once CI is green; the caller then
# waits for that (CI WATCH in batch-prompt.md).
# NOTE: `git add -A` - never run other agents in this same working tree.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
base=${BRANCH:-dev}
[ $# -eq 4 ] || { echo 'usage: land.sh <num> <slug> "<title>" "<score note>"' >&2; exit 2; }
n=$1; slug=$2; title=$3; note=$4
[[ $n =~ ^[0-9]+$ ]] || { echo "land.sh: <num> must be a number" >&2; exit 2; }
[[ $slug =~ ^[a-z0-9][a-z0-9-]{0,40}$ ]] || { echo "land.sh: <slug> must be lowercase letters, digits, dashes" >&2; exit 2; }
# GitHub skips CI for a commit whose message contains one of these markers, and then the PR can
# never merge (dev requires CI). Refuse them in the title, which becomes the commit message.
t=$(printf '%s' "$title" | tr '[:upper:]' '[:lower:]')
for m in "[skip ci]" "[ci skip]" "[no ci]" "[skip actions]" "[actions skip]" "skip-checks:"; do
  case "$t" in *"$m"*) echo "land.sh: title must not contain '$m' (GitHub would skip CI)" >&2; exit 2 ;; esac
done
nn=$(printf %02d "$n")
br="agent/feat-$nn-$slug"

git add -A
if git diff --cached --quiet; then echo "land.sh: nothing to commit" >&2; exit 1; fi
git switch -q -c "$br"
git commit -q -m "feat: $title"
git push -q -u origin "$br"
url=$(gh pr create --base "$base" --head "$br" --title "feat: $title" \
  --body "Feature $n from the build pipeline. Review score: $note.")
gh pr merge "$url" --auto --squash
pr=${url##*/}

# BSD (macOS) and GNU sed differ on -i.
if sed --version >/dev/null 2>&1; then SEDI=(sed -i); else SEDI=(sed -i ''); fi
"${SEDI[@]}" "s/^- $n\. \(.*\) — PENDING/- $n. \1 — DONE $note PR #$pr/" .pipeline/build-state.md
d=.pipeline/history/$nn-$slug; mkdir -p "$d"
mv .pipeline/spec.md .pipeline/changes.md .pipeline/score.md .pipeline/review.md "$d"/ 2>/dev/null || true
printf 'feature: %s\niteration: 1\n' $((n + 1)) > .pipeline/state.md
grep "^- $n\." .pipeline/build-state.md || true
echo "$url"
