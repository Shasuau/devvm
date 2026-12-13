# Hosting and deploys (always applies)

Apps don't run on this VM. They run on the **host**, the home server outside the VM, in Docker.
You can't reach the host from here. Everything you need done there goes through the gatekeeper
(`gk`, see the `gatekeeper` skill), which runs it, asks the owner, or refuses it.

## The reference: Planner

Planner (`~/code/shared-cal-app`) is the working example of how an app is hosted. When a project
needs hosting, copy its approach instead of inventing a new one. Read its `docs/DEPLOY.md`
(sections "GitHub credentials", "Deploy agent", "Staging") and its `deploy/` folder first.

How it works:

- **Two environments per app.** Production deploys from `main`, staging from `dev`. Each has its
  own folder on the host (`~/<app>` and `~/<app>-staging`), its own Docker Compose project, and
  its own port on `127.0.0.1` with a `/healthz` endpoint. Planner uses ports 8390 and 8391; a new
  app needs its own pair. Ask the owner which to use and record them in the project's docs.
- **Pull-based deploy agent.** A small bash script (`<app>-deploy`) runs on a systemd user timer
  about every 2 minutes. It asks GitHub for the latest commit on each branch; GitHub never calls
  the host, and nothing on the host listens for it. For each environment it:
  1. reads the branch's latest commit (`git ls-remote`);
  2. deploys only if that commit's CI run passed with the required jobs (Planner: `ci` and
     `docker`); with no CI run (docs-only or `[skip ci]`), it uses the newest commit that has one;
  3. in production, takes a backup first;
  4. checks out the commit and runs `docker compose up -d --build`;
  5. checks `/healthz`, and rolls back on its own if that fails.

  It never deploys an untested commit, never retries a failed one, and never moves backwards.
- **Two read-only credentials per app, neither can push.**
  - An SSH deploy key (repo Settings > Deploy keys, write access off), used through a
    `github-<app>` entry in the host's `~/.ssh/config`, to fetch the code.
  - A fine-grained GitHub token for that one repo (Actions, Contents, Metadata: read-only),
    stored in `~/.config/<app>-deploy/github-token`, to read CI results.
  Tokens expire. If deploys stop and the agent logs `ci ... error`, an expired token is the most
  likely cause: tell the owner; don't try to fix it yourself.
- **Files on the host:** `~/.local/bin/<app>-deploy`, `~/.config/<app>-deploy/config`,
  `~/.config/systemd/user/<app>-deploy.{service,timer}`.

## Setting up hosting for a project

1. **In the repo first**, through normal PRs: Dockerfile, compose file, a `/healthz` endpoint,
   a CI workflow with named jobs, a `deploy/` folder (agent script, config example, systemd units,
   adapted from Planner) and `docs/DEPLOY.md`.
2. **Then on the host, through `gk`.** Say what you'll request and why before each step. Use a
   named action (`gk action ...`) when one exists; otherwise `gk shell` with the exact commands.
   Set up staging first; production only when the owner says.
3. **The owner handles GitHub-side secrets**: adding the deploy key in repo settings and creating
   the token. Give them the exact steps. Never ask for a key or token in chat, and never pass
   one through `gk`.

To check on deploys, ask through `gk` (read-only commands, e.g.
`systemctl --user list-timers <app>-deploy.timer`, `journalctl --user -u <app>-deploy.service -n 50`,
`~/.local/bin/<app>-deploy --dry-run`). Don't assume the host still matches the docs: check.
