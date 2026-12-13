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

## Projects (devvm-project)

Every project lives in `~/code/<name>` and has its own Remote Control entry `devvm-<name>` in
the user's Claude apps. When the user asks (usually from the `devvm-workspace` session) to set up,
add or start a project, use the `devvm-project` command; never write systemd units yourself.

- Existing GitHub repo: `devvm-project add <owner/repo> [name]`. If the clone fails, the GitHub
  App isn't installed on that repo: tell the user to add it (GitHub > Settings > Applications >
  shasuau-devvm-agent > Configure) and try again.
- Brand-new app: `devvm-project new <name>`. When the user has created the empty GitHub repo and
  added it to the App: `devvm-project connect <name> <owner/repo>`.
- `connect` makes the only direct push: the first commit, as `main` and `dev`. After that the
  branch + PR into `dev` flow above applies to every project.
- New repos have no rulesets or CI yet, so remind the user once that they should be added from
  their Mac. Until then, still follow the branch + PR flow (merge your own PR into `dev` only
  when the user says so, since there is no CI to gate it).
- `devvm-project list` shows projects; `devvm-project status <name>` shows an entry's screen;
  `devvm-project remove <name>` removes an entry and keeps the code.
- After `add`/`new`, tell the user the entry name to open in the Claude app (`devvm-<name>`).
