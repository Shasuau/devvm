# Hosting and deploys (always applies)

Apps don't run on this VM. They run on the **host** (the home server, outside the VM) in Docker.
You can't reach the host. Everything done there goes through the gatekeeper (`gk`, see the
`gatekeeper` skill): it runs the request, asks the owner, or refuses it.

Every app is hosted the same way. Don't invent a different setup.

## The setup every app gets

- **Two environments:** production deploys from `main`, staging from `dev`.
- **On the host, per environment:** a folder (`~/<app>`, `~/<app>-staging`), a Docker Compose
  project, and a port on `127.0.0.1` with a `/healthz` endpoint. Each app needs its own two ports;
  ask the owner which.
- **A deploy agent:** a bash script (`<app>-deploy`) on a systemd user timer, every ~2 minutes.
  It pulls from GitHub; nothing on the host listens for GitHub. Each run, per environment:
  1. Read the branch's latest commit (`git ls-remote`).
  2. Go ahead only if that commit's CI run passed with the required jobs. With no CI run
     (docs-only or `[skip ci]`), use the newest commit that has one.
  3. Production only: take a backup.
  4. Check out the commit, run `docker compose up -d --build`.
  5. Check `/healthz`; if it fails, roll back.
  Never deploy an untested commit, never retry a failed one, never move backwards.
- **Two read-only credentials (neither can push):**
  - SSH deploy key, write access off, used through a `github-<app>` entry in `~/.ssh/config`.
  - Fine-grained token for that one repo (Actions, Contents, Metadata: read-only) in
    `~/.config/<app>-deploy/github-token`.
- **Host files:** `~/.local/bin/<app>-deploy`, `~/.config/<app>-deploy/config`,
  `~/.config/systemd/user/<app>-deploy.{service,timer}`.

## Steps to set up hosting for a project

1. **Repo (normal PRs):** Dockerfile, `compose.yml`, a `/healthz` endpoint, a CI workflow with
   named jobs, a `deploy/` folder (agent script, `<app>-deploy.conf.example`, systemd units),
   and `docs/DEPLOY.md` recording the ports and setup for this app.
2. **Ask the owner** for the two ports, and get their OK to start host setup.
3. **Host, staging first, through `gk`:** say what you'll request and why before each step;
   use a named action (`gk action ...`) when one exists, otherwise `gk shell` with exact commands.
   Create the folders, deploy key, `~/.ssh/config` entry, config file and timer.
4. **Owner's part (give exact steps):** add the deploy key's public half in the repo under
   Settings > Deploy keys (write off), and create the token and store it on the host. Never ask
   for a key or token in chat, and never pass one through `gk`.
5. **Check staging** via `gk`: `~/.local/bin/<app>-deploy --dry-run`, then
   `journalctl --user -u <app>-deploy.service -n 50` and the `/healthz` port.
6. **Production** only when the owner says, the same way.

## When deploys stop

Check through `gk` (read-only): `systemctl --user list-timers <app>-deploy.timer` and the journal.
`ci ... error` usually means the token expired: tell the owner, don't fix it yourself.

Working example if you need real files: Planner, `~/code/shared-cal-app/deploy/`.
