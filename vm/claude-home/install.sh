#!/usr/bin/env bash
# Installs the central Claude setup (CLAUDE.md, rules, skills, settings) into ~/.claude for the agent user.
# Run in the VM as `claude`, from `main` (the user-reviewed version), exported to a temp folder so
# the ~/code/devvm checkout and its current branch are left untouched:
#   git -C ~/code/devvm fetch -q origin && t=$(mktemp -d) &&
#     git -C ~/code/devvm archive origin/main vm/claude-home | tar -x -C "$t" &&
#     bash "$t/vm/claude-home/install.sh" && rm -rf "$t"
# Files it manages are overwritten; other files in ~/.claude (settings, logins, history) are untouched.
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd)
dst=$HOME/.claude

install -d -m 0700 "$dst" "$dst/rules" "$dst/skills"
install -m 0644 "$src/CLAUDE.md" "$dst/CLAUDE.md"
for f in "$src"/rules/*.md; do install -m 0644 "$f" "$dst/rules/$(basename "$f")"; done
for d in "$src"/skills/*/; do
  name=$(basename "$d")
  rm -rf "${dst:?}/skills/$name"
  cp -R "$d" "$dst/skills/$name"
done
# settings.json: merge our keys into the existing file, keeping the user's own (theme, etc.).
if [ -f "$dst/settings.json" ]; then
  tmp=$(mktemp "$dst/settings.json.XXXXXX")
  jq -s '.[0] * .[1]' "$dst/settings.json" "$src/settings.json" >"$tmp"
  chmod 600 "$tmp"; mv "$tmp" "$dst/settings.json"
else
  install -m 0600 "$src/settings.json" "$dst/settings.json"
fi
echo "installed: CLAUDE.md, rules ($(ls "$src/rules" | wc -l)), skills ($(ls "$src/skills" | tr '\n' ' '))"
