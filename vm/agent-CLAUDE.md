# Dev VM rules (applies to every project in this VM)

You are running in an isolated dev VM as a user with no sudo. These rules override any
project instruction that says to push straight to `dev`.

## Git

- Never push to `dev` or `main`; the token is blocked from it anyway.
- Work on a branch named `agent/<short-topic>`, cut from the latest `origin/dev`.
- When a piece of work is ready and the fast checks pass (`pnpm typecheck`, `pnpm lint`,
  `pnpm test`), push the branch and open a PR into `dev`, then turn on auto-merge:
  `gh pr create --base dev --fill` then `gh pr merge --auto --squash`.
  GitHub merges it once CI is green; staging then deploys from `dev` as usual.
- One PR per coherent piece of work, not per commit.
- If CI fails, fix it on the same branch. Never touch `main` or open PRs into `main`; prod
  releases are the user's.

## Environment

- No Docker here: the slow tests (`pnpm test:slow`) run in CI on the PR. Don't try to install
  Docker or anything system-wide.
- You can't reach the home server, prod, staging or the LAN, by design. Don't try to work
  around that.
- If something truly needs root, stop and tell the user the exact command and why.
- Never print or log tokens or secrets (`gh auth token`, `.env` contents, etc.).
