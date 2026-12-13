#!/usr/bin/env bash
# Runs once, as root, from cloud-init on the VM's first boot. After this the agent user never
# needs sudo. Settings come from /etc/devvm/vm.env (written by cloud-init).
set -euo pipefail
exec > >(tee -a /var/log/devvm-firstboot.log) 2>&1

# shellcheck source=/dev/null
. /etc/devvm/vm.env
: "${ADMIN_USER:?}" "${AGENT_USER:?}" "${NODE_VERSION:?}" "${PNPM_VERSION:?}"

echo "== devvm firstboot $(date -Is)"

# --- sudo: only the admin user, always with a password --------------------------------------
rm -f /etc/sudoers.d/90-cloud-init-users
gpasswd -d "$AGENT_USER" sudo 2>/dev/null || true
for g in sudo adm docker libvirt kvm disk lxd; do
  if id -nG "$AGENT_USER" | tr ' ' '\n' | grep -qx "$g"; then
    echo "agent user is in group $g, refusing to continue" >&2
    exit 1
  fi
done
if grep -rqs NOPASSWD /etc/sudoers /etc/sudoers.d; then
  echo "NOPASSWD found in sudoers, refusing to continue" >&2
  exit 1
fi
chmod 0700 "/home/$ADMIN_USER" "/home/$AGENT_USER"

# --- firewall and sshd ---------------------------------------------------------------------
systemctl enable --now nftables
nft -f /etc/nftables.conf
systemctl restart ssh

# --- Node (official tarball, checked against nodejs.org SHASUMS256) -------------------------
arch=linux-x64
base="https://nodejs.org/dist/v${NODE_VERSION}"
tarball="node-v${NODE_VERSION}-${arch}.tar.xz"
work=$(mktemp -d)
curl -fsSLo "$work/$tarball" "$base/$tarball"
curl -fsSLo "$work/SHASUMS256.txt" "$base/SHASUMS256.txt"
(cd "$work" && grep " ${tarball}\$" SHASUMS256.txt | sha256sum -c -)
install -d /usr/local/lib/nodejs
tar -xJf "$work/$tarball" -C /usr/local/lib/nodejs
ln -sfn "/usr/local/lib/nodejs/node-v${NODE_VERSION}-${arch}" /usr/local/lib/nodejs/current
for b in node npm npx; do ln -sfn "/usr/local/lib/nodejs/current/bin/$b" "/usr/local/bin/$b"; done
rm -rf "$work"
node -v

# --- pnpm (npm verifies the registry's integrity hash) --------------------------------------
npm install -g --no-fund --no-audit "pnpm@${PNPM_VERSION}"
ln -sfn /usr/local/lib/nodejs/current/bin/pnpm /usr/local/bin/pnpm
ln -sfn /usr/local/lib/nodejs/current/bin/pnpx /usr/local/bin/pnpx 2>/dev/null || true
pnpm -v

# --- Tailscale (official apt repo). `tailscale up` is left to you: it needs your login -------
install -d -m 0755 /usr/share/keyrings
curl -fsSLo /usr/share/keyrings/tailscale-archive-keyring.gpg \
  https://pkgs.tailscale.com/stable/debian/trixie.noarmor.gpg
curl -fsSLo /etc/apt/sources.list.d/tailscale.list \
  https://pkgs.tailscale.com/stable/debian/trixie.tailscale-keyring.list
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y tailscale
systemctl enable --now tailscaled

# --- Claude instructions for the agent user -------------------------------------------------
install -d -m 0700 -o "$AGENT_USER" -g "$AGENT_USER" "/home/$AGENT_USER/.claude" "/home/$AGENT_USER/code"
install -m 0644 -o "$AGENT_USER" -g "$AGENT_USER" /etc/devvm/agent-CLAUDE.md "/home/$AGENT_USER/.claude/CLAUDE.md"

touch /var/lib/devvm-firstboot.done
echo "== devvm firstboot done $(date -Is)"
