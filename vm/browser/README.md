# Headless browser for the agent

Playwright and its headless Chromium, installed for the `claude` user only, so a session can see
a UI the way the user does: open pages, click through them, take screenshots.

**Only for `localhost` (an app running on this VM) or a staging site opened through an approved
`gk access` tunnel. Never production.** Sign in only with a staging test account. It is not for
running test suites: those run in CI on the PR.

## What it installs (no sudo, nothing system-wide)

| What | Where |
| --- | --- |
| `playwright` 1.65.2, exact, from `package.json` + `package-lock.json` (integrity-checked, no package scripts run) | `~/.local/lib/devvm-browser` |
| Chromium headless shell matching that version | `~/.cache/ms-playwright` |

The script refuses to install any locked package published less than 14 days ago, never uses
`npm -g`, and never runs `playwright install --with-deps` (that needs root). It ends with a smoke
test that starts Chromium and renders a page.

## Install or repair (as `claude`, re-runnable)

From `main`, exported to a temp folder so the `~/code/devvm` checkout is untouched:

```sh
git -C ~/code/devvm fetch -q origin && t=$(mktemp -d) &&
  git -C ~/code/devvm archive origin/main vm/browser | tar -x -C "$t" &&
  bash "$t/vm/browser/install-playwright.sh" && rm -rf "$t"
```

### One-time system packages (owner, with sudo)

Chromium needs some shared libraries and a font that a fresh VM doesn't have, and installing
them takes root. The script checks for them and, if any are missing, stops and prints this
command (Debian 13 names) for the owner to run in the VM as an admin user. Then re-run the script.

```sh
sudo apt-get install --no-install-recommends libnspr4 libnss3 libx11-6 libxcb1 libxcomposite1 \
  libxdamage1 libxext6 libxfixes3 libxrandr2 libxkbcommon0 libgbm1 libasound2t64 \
  libatk1.0-0t64 libatk-bridge2.0-0t64 libatspi2.0-0t64 fonts-liberation
```

These are only the libraries the headless shell links against, plus one font family; not
Playwright's `install-deps` list (91 packages, including an X server), which is for visible
browser windows. Claude must not try to work around this step.

## Use

Write a CommonJS script (`.cjs`) and run it with `NODE_PATH` pointing at the install:

```js
// shot.cjs
const { chromium } = require("playwright");
(async () => {
  const browser = await chromium.launch();
  const page = await browser.newPage({ viewport: { width: 1280, height: 800 } });
  await page.goto("http://localhost:5173/");
  await page.screenshot({ path: "shot.png", fullPage: true });
  await browser.close();
})();
```

```sh
NODE_PATH=~/.local/lib/devvm-browser/node_modules node shot.cjs
```

A project that pins its own `@playwright/test` uses its own version instead; its browser goes to
the same `~/.cache/ms-playwright`.

## Updating the version

Pick a release published at least 14 days ago, set it in `package.json`, regenerate the lockfile
with `npm install --package-lock-only --ignore-scripts` in this folder, and open a PR. After it
reaches `main`, re-run the install command above.
