---
name: devvm-project
description: Add, create, connect, list or remove projects on the dev VM, each with its own Remote Control entry in the user's Claude apps. Use when the user asks to set up, add, start, connect or remove a project or repo.
---

# Managing projects with `devvm-project`

Every project lives in `~/code/<name>` and gets a Remote Control entry `devvm-<name>` that starts
at boot. Always use the `devvm-project` command; never write systemd units or tmux sessions
yourself.

| User wants | Command |
| --- | --- |
| Work on an existing GitHub repo | `devvm-project add <owner/repo> [name]` |
| Start a brand-new app | `devvm-project new <name>` |
| Link a new app to its (empty) GitHub repo | `devvm-project connect <name> <owner/repo>` |
| See projects | `devvm-project list` |
| See what an entry's screen says | `devvm-project status <name>` |
| Remove an entry (keeps the code) | `devvm-project remove <name>` |

Names: lowercase letters, digits and dashes, max 40, not `workspace`.

## When `add` or `connect` fails

The GitHub App isn't installed on that repo. Tell the user:
"Add it to the bot: GitHub > Settings > Applications > shasuau-devvm-agent > Configure > add the
repo > Save", then try again. You cannot create GitHub repos yourself; the user creates them
(private, empty, no README).

## After `add`/`new`

- Tell the user the entry to open in the Claude app: `devvm-<name>` (Code tab; a refresh may be
  needed).
- For a brand-new project, offer the `new-project` skill to plan it before building.
- New repos have no rulesets or CI yet: remind the user once that those get added from their Mac.
  Until then, follow the branch + PR flow and merge your own PR into `dev` only when the user says.
- `connect` makes the only direct push (the first commit, as `main` and `dev`).
