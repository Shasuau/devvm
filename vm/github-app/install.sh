#!/usr/bin/env bash
# Run in the VM as the agent user (no sudo). Installs the token helper, the gh wrapper and a
# git credential helper for github.com. The App key and IDs are added separately by you.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)

install -d -m 0700 "$HOME/.local/bin" "$HOME/.config/devvm-app" "$HOME/.cache/devvm-app"
install -m 0700 "$here/gh-app-token" "$HOME/.local/bin/gh-app-token"
install -m 0700 "$here/gh" "$HOME/.local/bin/gh"

# git asks this helper for github.com credentials; it answers with a fresh installation token.
git config --global --unset-all credential.https://github.com.helper 2>/dev/null || true
git config --global --add credential.https://github.com.helper ''
git config --global --add credential.https://github.com.helper \
  '!f() { test "$1" = get || exit 0; echo username=x-access-token; echo "password=$("$HOME/.local/bin/gh-app-token")"; }; f'

# Make sure ~/.local/bin is first in PATH for login and non-login shells.
grep -q 'devvm-app PATH' "$HOME/.bashrc" 2>/dev/null ||
  printf '\n# devvm-app PATH\ncase ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) PATH="$HOME/.local/bin:$PATH" ;; esac\n' >>"$HOME/.bashrc"

echo "installed. Next: put APP_ID and INSTALLATION_ID in ~/.config/devvm-app/config and the key in ~/.config/devvm-app/key.pem"
