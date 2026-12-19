# dev-vm

An always-on KVM dev VM on the home server, reached over Tailscale from your phone, PC and laptop.
Claude runs inside it as `claude`, a user with no sudo. The VM can reach the internet and
nothing else. That means no host, prod, staging, LAN or other tailnet devices.

**Who runs what:** every `sudo` step and every secret is yours. Claude prepared these files and
never gets root on the host.

## Layers of isolation

| Layer | What it blocks |
| --- | --- |
| `host/devvm-firewall.nft.in`, the host nft table `inet devvm` | VM to the host (any address), LAN, Docker networks, tailnet ranges, IPv6; new connections into the VM |
| libvirt NAT network `devnet` | The VM isn't on your LAN at all; it has no port forwards |
| `tailscale/policy.hujson` (`tag:devvm`, no grant as src) | VM to any tailnet node; the ACL tests refuse a save that breaks this |
| `vm/nftables.conf` (inside the VM) | All inbound except SSH, mosh and Vite on `tailscale0` |
| `claude` user: no sudo, no privileged groups, no Docker | Agent can't change any of the above from inside the VM |
| GitHub rulesets on `dev`/`main` (`github/`) | Token can't push `dev`/`main`; `dev` only takes green PRs; `main` only takes PRs |

## Steps

### 0. On your Mac (no sudo)

1. `cp config.env.example config.env`, then check the subnet and user names. The names
   `owner`/`claude` are also hard-coded in `tailscale/policy.hujson`, so change both together.
2. `cat ~/.ssh/id_ed25519.pub > authorized_keys`, then add your PC's and laptop's **public**
   keys (one per line).
3. Copy the repo to the server, for example
   `rsync -a --exclude .git ./ <server>:dev-vm/`. Config and keys travel with it but stay out of git.

### 1. Host (on the server, as your user, using sudo)

```sh
cd ~/dev-vm
sudo ./host/install.sh check   # read-only preflight
sudo ./host/install.sh host    # packages, firewall, Docker fix, devnet, backup timer
sudo ./host/install.sh vm      # image (SHA512-checked), prompts for the VM admin password, creates the VM
```

Read each script before you run it. After `host`, check that prod and staging still answer and
that `sudo /usr/local/sbin/planner-egress verify` still passes.

First boot takes 5 to 10 minutes. Watch it with `sudo virsh console devvm` (log in as `owner`;
`Ctrl+]` leaves). It's done when `/var/lib/devvm-firstboot.done` exists; the log is
`/var/log/devvm-firstboot.log`. Then run `sudo ./host/install.sh finish`. It ejects and deletes
the seed CD, which holds the password hash.

If the VM creation goes wrong, `sudo ./host/install.sh reset` deletes the VM and its disk (it
asks you to type the name first), and you can run `vm` again.

### 2. Tailscale

1. Admin console, Access controls: paste `tailscale/policy.hujson` over the whole policy. It
   refuses to save if its tests fail.
2. In the VM console, as `owner`: `sudo tailscale up --ssh --advertise-tags=tag:devvm`, then
   open the login link on your phone. No auth key is ever typed. Tagged nodes don't expire.
3. In the admin console, check the server doesn't advertise subnet routes or act as an exit node.

From here on, connect from any device:

- **Tailscale SSH:** `ssh claude@devvm` (or `owner@devvm`). It asks you to confirm in the
  browser about every 12 h.
- **OpenSSH fallback:** `ssh -p 2222 claude@devvm` with your key.
- **mosh** for flaky phone links: `mosh --ssh="ssh -p 2222" -p 60000:60010 claude@devvm`.

### 3. Check the walls (in the VM, as `claude`)

```sh
HOST_LAN_IP=<server LAN ip> HOST_TS_IP=<server tailnet ip> \
LAN_OTHER_IP=<router or other LAN device> TS_OTHER_IP=<laptop tailnet ip> \
  bash verify-isolation.sh
```

Copy `vm/verify-isolation.sh` across first (`scp -P 2222 ...`). Every line must say PASS.
Don't use the VM until it does.

### 4. GitHub (on your Mac, as you)

Rulesets and auto-merge on a **private** repo need GitHub Pro. Check your plan first.

```sh
gh api -X PATCH repos/Shasuau/shared-cal-app -F allow_auto_merge=true -F delete_branch_on_merge=true
gh api -X POST repos/Shasuau/shared-cal-app/rulesets --input github/ruleset-dev.json
gh api -X POST repos/Shasuau/shared-cal-app/rulesets --input github/ruleset-main.json
```

Do this only **after** the planner CI change is on `dev`, the one that adds `pull_request: [main, dev]`
to `ci.yml`. Before that, PRs into `dev` get no `ci` check and would never merge.

Then make the token (Settings, Developer settings, Fine-grained tokens):

- Repository access: only `shared-cal-app`; expires in 90 days.
- Permissions: **Contents** read/write, **Pull requests** read/write, **Metadata** read.
- Nothing else. In particular **not** Workflows, Actions, Secrets, Variables or Administration.
  That way the agent can't edit CI or the `CI_RUNNER` variable.

### 5. Agent setup (in the VM, as `claude`)

```sh
gh auth login --with-token      # paste the token, Enter, Ctrl+D (nothing is echoed)
gh auth setup-git
git config --global user.name "<you> (dev VM agent)"
git config --global user.email "<your GitHub noreply address>"
git clone https://github.com/Shasuau/shared-cal-app.git ~/code/shared-cal-app
cd ~/code/shared-cal-app && pnpm install && pnpm typecheck && pnpm test
curl -fsSL https://claude.ai/install.sh | bash   # Claude Code, installed to ~/.local; no sudo
tmux new -s planner                              # then `claude`, and run /login yourself
```

`gh` keeps the token in `~/.config/gh/hosts.yml` (mode 600, readable only by `claude`).
`~/.claude/CLAUDE.md` (installed at first boot) tells Claude to work on `agent/*` branches and
open auto-merging PRs into `dev`.

Reattach from any device with `tmux attach -t planner`.

Optional, for looking at a UI from the VM (localhost or a staging site through `gk access`, never
production): a headless browser for `claude`, no sudo. See [`vm/browser/README.md`](vm/browser/README.md).

### 6. Your Mac

The planner clone already lives outside iCloud, at `~/Dev/Shared-Cal-App`; `~/Desktop/Dev-Stuff`
only holds a link to it. `Random-Spending-Idea` and `Website-Test` are still real folders on the
iCloud Desktop. If they're git repos, move them to `~/Dev` too. The empty `Shared-Cal-App 2`
folder is an iCloud leftover and can be deleted. Git is the sync.

## Backups

`devvm-backup.timer` runs nightly at about 03:40. It takes a live `virsh backup-begin` to the
NVMe, then copies it to `$BACKUP_ROOT` on `/mnt/media`, keeping 7 daily and 4 weekly copies. It
skips if `/mnt/media` isn't mounted. Run it now with `sudo systemctl start devvm-backup`. The
log is in `journalctl -u devvm-backup`.

**Restore:** shut the VM down, copy `vda.qcow2` over `/var/lib/libvirt/images/devvm.qcow2`,
and start the VM.

## Undo

```sh
sudo virsh destroy devvm; sudo virsh undefine devvm --remove-all-storage
sudo virsh net-destroy devnet; sudo virsh net-undefine devnet
sudo systemctl disable --now devvm-backup.timer devvm-docker-user.service devvm-firewall.service
```

Then remove the node and the `tag:devvm` lines in Tailscale, and revoke the GitHub token.

## Parked

- An approval broker, so the agent can run single root commands after you approve each one on
  your phone with a passkey.
