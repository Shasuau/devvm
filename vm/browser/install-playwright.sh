#!/usr/bin/env bash
# Installs Playwright and its headless Chromium for the `claude` user only. No sudo, nothing
# system-wide; safe to re-run (it repairs or updates to the pinned version).
#   Playwright (npm, pinned in package.json + package-lock.json) -> ~/.local/lib/devvm-browser
#   Chromium headless shell                                      -> ~/.cache/ms-playwright
# Only for looking at localhost or a staging site opened through an approved `gk access` tunnel,
# never production. See README.md next to this script.
#
# Run it from `main` (the reviewed version), exported to a temp folder:
#   git -C ~/code/devvm fetch -q origin && t=$(mktemp -d) &&
#     git -C ~/code/devvm archive origin/main vm/browser | tar -x -C "$t" &&
#     bash "$t/vm/browser/install-playwright.sh" && rm -rf "$t"
set -euo pipefail

src=$(cd "$(dirname "$0")" && pwd)
dst="$HOME/.local/lib/devvm-browser"
export PLAYWRIGHT_BROWSERS_PATH="$HOME/.cache/ms-playwright"
min_age_days=14

die() { echo "install-playwright: $*" >&2; exit 1; }

[ "$(id -u)" -ne 0 ] || die "run as the claude user, not root"
command -v node >/dev/null || die "node is missing"
command -v npm >/dev/null || die "npm is missing"
node -e 'process.exit(+process.versions.node.split(".")[0] >= 20 ? 0 : 1)' || die "node 20 or newer is needed"
[ -f "$src/package.json" ] && [ -f "$src/package-lock.json" ] || die "package.json or package-lock.json missing next to the script"

# 1. Every pinned package must have been published at least $min_age_days days ago.
python3 -I - "$src/package-lock.json" "$min_age_days" <<'PY'
import json, subprocess, sys
from datetime import datetime, timedelta, timezone
lock, days = json.load(open(sys.argv[1])), int(sys.argv[2])
cutoff = datetime.now(timezone.utc) - timedelta(days=days)
bad = []
for path, meta in lock["packages"].items():
    if not path:
        continue
    name, ver = path.split("node_modules/")[-1], meta["version"]
    if not meta.get("integrity"):
        bad.append(f"{name}@{ver}: no integrity hash in the lockfile")
        continue
    out = subprocess.run(["npm", "view", f"{name}@{ver}", "time", "--json"],
                         capture_output=True, text=True, check=True).stdout
    published = json.loads(out)[ver]
    when = datetime.fromisoformat(published.replace("Z", "+00:00"))
    if when > cutoff:
        bad.append(f"{name}@{ver}: published {published[:10]}, under {days} days ago")
    else:
        print(f"ok  {name}@{ver} (published {published[:10]})")
if bad:
    sys.exit("install-playwright: refusing:\n  " + "\n  ".join(bad))
PY

# 2. Playwright itself, exactly as locked, without running package scripts.
mkdir -p "$dst"
install -m 0644 "$src/package.json" "$src/package-lock.json" "$dst/"
npm ci --prefix "$dst" --ignore-scripts --no-audit --no-fund --loglevel=error
pw="$dst/node_modules/.bin/playwright"
echo "ok  playwright $("$pw" --version | awk '{print $2}') in $dst"

# 3. The headless Chromium that matches this Playwright version (skipped if already there).
#    Never --with-deps: that runs apt as root.
"$pw" install --only-shell chromium
echo "ok  chromium headless shell in $PLAYWRIGHT_BROWSERS_PATH"

# 4. System packages Chromium needs. Installing them takes root, so this script only checks and,
#    if something is missing, prints the exact command for the owner (Debian 13 package names).
apt_pkgs="libnspr4 libnss3 libx11-6 libxcb1 libxcomposite1 libxdamage1 libxext6 libxfixes3 \
libxrandr2 libxkbcommon0 libgbm1 libasound2t64 libatk1.0-0t64 libatk-bridge2.0-0t64 \
libatspi2.0-0t64 fonts-liberation"
rev=$(python3 -I -c 'import json,sys; print(next(b["revision"] for b in json.load(open(sys.argv[1]))["browsers"] if b["name"] == "chromium-headless-shell"))' \
  "$dst/node_modules/playwright-core/browsers.json")
shell_bin="$PLAYWRIGHT_BROWSERS_PATH/chromium_headless_shell-$rev/chrome-headless-shell-linux64/chrome-headless-shell"
[ -x "$shell_bin" ] || die "headless shell not found at $shell_bin"
missing_libs=$({ ldd "$shell_bin" || true; } | awk '/not found/ {print $1}' | sort -u | tr '\n' ' ')
fonts=$({ find /usr/share/fonts -type f \( -name '*.ttf' -o -name '*.otf' \) 2>/dev/null || true; } | head -1)
if [ -n "$missing_libs" ] || [ -z "$fonts" ]; then
  echo "install-playwright: Chromium can't run yet. The VM needs system packages, which take root." >&2
  [ -n "$missing_libs" ] && echo "  missing libraries: $missing_libs" >&2
  [ -z "$fonts" ] && echo "  no fonts installed (pages would render text as empty boxes)" >&2
  echo "Ask the owner to run, in the VM as an admin user, then re-run this script:" >&2
  echo "  sudo apt-get install --no-install-recommends $apt_pkgs" >&2
  exit 1
fi
echo "ok  system libraries and fonts present"

# 5. Smoke test: launch, render a page, close.
if ! NODE_PATH="$dst/node_modules" node -e '
  const { chromium } = require("playwright");
  (async () => {
    const b = await chromium.launch();
    const p = await b.newPage();
    await p.setContent("<title>devvm-ok</title>");
    if ((await p.title()) !== "devvm-ok") throw new Error("page did not render");
    await b.close();
  })().catch((e) => { console.error(e.message.split("\n")[0]); process.exit(1); });
'; then
  die "Chromium did not start (error above)"
fi
echo "ok  headless Chromium starts and renders a page"
echo "done. Use it with: NODE_PATH=$dst/node_modules node <script.cjs>"
