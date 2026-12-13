#!/usr/bin/env bash
# Host setup for the dev VM. Run on the Debian 13 server from the repo root:
#   sudo ./host/install.sh check     # read-only preflight, changes nothing
#   sudo ./host/install.sh host      # packages, firewall, network, backup timer
#   sudo ./host/install.sh vm        # download+verify image, create and start the VM
# Each phase stops at the first error. Re-running a finished phase is safe.
# The only secret is the VM admin password: you type it at the prompt, it is hashed straight
# away and only the hash goes into cloud-init (deleted again after the VM is created).
set -euo pipefail

REPO=$(cd "$(dirname "$0")/.." && pwd)
CONF="$REPO/config.env"
IMG_DIR=/var/lib/libvirt/images
IMG_URL_DIR=https://cloud.debian.org/images/cloud/trixie/latest
IMG_NAME=debian-13-genericcloud-amd64.qcow2

die() { echo "install: $*" >&2; exit 1; }
step() { echo; echo "== $*"; }

[ "$(id -u)" = 0 ] || die "run with sudo"
[ -f "$CONF" ] || die "copy config.env.example to config.env first"
# shellcheck source=/dev/null
. "$CONF"
VM_GW="${VM_SUBNET_PREFIX}.1"
VM_IP="${VM_SUBNET_PREFIX}.10"
VM_SUBNET="${VM_SUBNET_PREFIX}.0/24"

render() { # render <template> : replaces @VAR@ placeholders from the environment above
  sed -e "s|@VM_GW@|$VM_GW|g" -e "s|@VM_IP@|$VM_IP|g" -e "s|@VM_SUBNET@|$VM_SUBNET|g" \
      -e "s|@VM_PREFIX@|$VM_SUBNET_PREFIX|g" -e "s|@VM_MAC@|$VM_MAC|g" -e "s|@VM_NAME@|$VM_NAME|g" \
      -e "s|@VM_TZ@|$VM_TZ|g" -e "s|@ADMIN_USER@|$ADMIN_USER|g" -e "s|@AGENT_USER@|$AGENT_USER|g" "$1"
}

check() {
  step "preflight (read-only)"
  grep -q 'VERSION_ID="13"' /etc/os-release || die "expected Debian 13"
  [ -e /dev/kvm ] || die "/dev/kvm missing: enable VT-x in the BIOS"
  echo "ok: Debian 13, /dev/kvm present"

  if ip -4 route | awk '{print $1}' | grep -q "^${VM_SUBNET_PREFIX}\." ||
     ip -4 addr | grep -q "inet ${VM_SUBNET_PREFIX}\."; then
    if ! ip link show virbr-dev >/dev/null 2>&1; then
      die "subnet $VM_SUBNET is already in use on this host: pick another VM_SUBNET_PREFIX"
    fi
  fi
  case "$VM_SUBNET_PREFIX" in 172.30.9[0-4]) die "subnet clashes with the planner Docker networks" ;; esac
  echo "ok: $VM_SUBNET is free"

  local avail_mb
  avail_mb=$(awk '/MemAvailable/ {print int($2/1024)}' /proc/meminfo)
  echo "memory available: ${avail_mb} MB (VM takes ${VM_RAM_MB} MB)"
  [ "$avail_mb" -gt $((VM_RAM_MB + 3072)) ] || echo "WARNING: less than VM + 3 GB headroom left for prod/staging/CI"

  df -h "$IMG_DIR" 2>/dev/null || df -h /var/lib
  [ -f "$REPO/$SSH_PUBKEYS_FILE" ] || die "missing $SSH_PUBKEYS_FILE (your devices' public keys, one per line)"
  grep -Eq '^(ssh-ed25519|ecdsa-sha2-|ssh-rsa|sk-)' "$REPO/$SSH_PUBKEYS_FILE" || die "$SSH_PUBKEYS_FILE has no public keys"
  grep -q 'PRIVATE KEY' "$REPO/$SSH_PUBKEYS_FILE" && die "$SSH_PUBKEYS_FILE contains a PRIVATE key: remove it"
  echo "ok: $(grep -c . "$REPO/$SSH_PUBKEYS_FILE") public key(s)"

  if mountpoint -q /mnt/media; then echo "ok: /mnt/media mounted"; else echo "WARNING: /mnt/media not mounted (backups will skip)"; fi
  command -v docker >/dev/null && echo "docker present: DOCKER-USER fix will be installed"
  if [ -x /usr/local/sbin/planner-egress ]; then /usr/local/sbin/planner-egress verify && echo "ok: planner-egress verifies before changes"; fi
  echo; echo "preflight passed"
}

host() {
  check
  step "packages"
  DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    qemu-system-x86 qemu-utils libvirt-daemon-system libvirt-clients virtinst nftables \
    dnsmasq-base ovmf curl ca-certificates

  step "host firewall for the VM (nft table inet devvm)"
  install -d -m 0755 /etc/devvm
  install -m 0600 "$CONF" /etc/devvm/config.env
  render "$REPO/host/devvm-firewall.nft.in" >/etc/devvm/devvm-firewall.nft
  nft -c -f /etc/devvm/devvm-firewall.nft
  install -m 0644 "$REPO/host/devvm-firewall.service" /etc/systemd/system/
  systemctl daemon-reload
  systemctl enable devvm-firewall.service
  systemctl restart devvm-firewall.service
  nft list table inet devvm >/dev/null && echo "ok: table inet devvm loaded"

  if command -v docker >/dev/null; then
    step "let VM traffic through Docker's FORWARD chain"
    install -m 0755 "$REPO/host/devvm-docker-user.sh" /usr/local/sbin/devvm-docker-user
    install -m 0644 "$REPO/host/devvm-docker-user.service" /etc/systemd/system/
    systemctl daemon-reload
    systemctl enable --now devvm-docker-user.service
    /usr/local/sbin/devvm-docker-user verify
    if [ -x /usr/local/sbin/planner-egress ]; then /usr/local/sbin/planner-egress verify; fi
  fi

  step "libvirt network devnet"
  systemctl enable --now libvirtd.service 2>/dev/null || true
  if ! virsh net-info devnet >/dev/null 2>&1; then
    tmp=$(mktemp); render "$REPO/host/devnet.xml.in" >"$tmp"
    virsh net-define "$tmp"; rm -f "$tmp"
  fi
  virsh net-autostart devnet
  virsh net-info devnet | grep -q 'Active: *yes' || virsh net-start devnet
  virsh net-info devnet

  step "backup timer"
  install -m 0755 "$REPO/host/devvm-backup.sh" /usr/local/sbin/devvm-backup
  install -m 0644 "$REPO/host/devvm-backup.service" "$REPO/host/devvm-backup.timer" /etc/systemd/system/
  systemctl daemon-reload
  systemctl enable --now devvm-backup.timer

  echo; echo "host phase done. Next: sudo ./host/install.sh vm"
}

b64() { base64 -w0 "$1"; }

vm() {
  virsh net-info devnet >/dev/null 2>&1 || die "run the host phase first"
  if virsh dominfo "$VM_NAME" >/dev/null 2>&1; then die "VM $VM_NAME already exists"; fi
  local disk="$IMG_DIR/$VM_NAME.qcow2"
  [ -e "$disk" ] && die "$disk already exists; move it away first"

  step "Debian 13 cloud image (verified against SHA512SUMS)"
  local work; work=$(mktemp -d); chmod 0700 "$work"
  trap 'rm -rf "$work"' EXIT
  curl -fSLo "$work/$IMG_NAME" "$IMG_URL_DIR/$IMG_NAME"
  curl -fsSLo "$work/SHA512SUMS" "$IMG_URL_DIR/SHA512SUMS"
  (cd "$work" && grep " ${IMG_NAME}\$" SHA512SUMS | sha512sum -c -)
  qemu-img convert -O qcow2 "$work/$IMG_NAME" "$disk"
  qemu-img resize "$disk" "${VM_DISK_GB}G"
  chmod 0600 "$disk"

  step "VM admin password for '$ADMIN_USER' (used for sudo and the serial console)"
  local p1 p2 hash
  read -rs -p "password: " p1; echo
  read -rs -p "again:    " p2; echo
  [ "$p1" = "$p2" ] || die "passwords differ"
  [ "${#p1}" -ge 12 ] || die "use at least 12 characters"
  hash=$(printf '%s' "$p1" | openssl passwd -6 -stdin)
  unset p1 p2

  step "cloud-init seed"
  local keys
  keys=$(grep -E '^(ssh-ed25519|ecdsa-sha2-|ssh-rsa|sk-)' "$REPO/$SSH_PUBKEYS_FILE" | sed 's/^/      - /')
  printf 'ADMIN_USER=%s\nAGENT_USER=%s\nNODE_VERSION=%s\nPNPM_VERSION=%s\n' \
    "$ADMIN_USER" "$AGENT_USER" "$NODE_VERSION" "$PNPM_VERSION" >"$work/vm.env"
  render "$REPO/vm/sshd-devvm.conf.in" >"$work/sshd.conf"
  # The hash goes through the environment (readable by root only), never a command line.
  render "$REPO/vm/user-data.yaml.in" |
    DEVVM_HASH="$hash" awk '{ gsub(/@ADMIN_HASH@/, ENVIRON["DEVVM_HASH"]); print }' |
    sed -e "s|@B64_VM_ENV@|$(b64 "$work/vm.env")|" \
        -e "s|@B64_FIRSTBOOT@|$(b64 "$REPO/vm/firstboot.sh")|" \
        -e "s|@B64_NFT@|$(b64 "$REPO/vm/nftables.conf")|" \
        -e "s|@B64_SSHD@|$(b64 "$work/sshd.conf")|" \
        -e "s|@B64_AGENT_MD@|$(b64 "$REPO/vm/agent-CLAUDE.md")|" |
    DEVVM_KEYS="$keys" awk '/^@SSH_KEYS@$/ {print ENVIRON["DEVVM_KEYS"]; next} {print}' >"$work/user-data"
  unset hash
  printf 'instance-id: %s-1\nlocal-hostname: %s\n' "$VM_NAME" "$VM_NAME" >"$work/meta-data"
  grep -q '@[A-Z_0-9]*@' "$work/user-data" && die "unrendered placeholder in user-data"

  step "create VM"
  local osinfo=debian13
  virt-install --osinfo list 2>/dev/null | grep -qw debian13 || osinfo=linux2024
  virt-install \
    --name "$VM_NAME" --memory "$VM_RAM_MB" --vcpus "$VM_VCPUS" --cpu host-passthrough \
    --osinfo "$osinfo" --import \
    --disk "path=$disk,format=qcow2,bus=virtio,cache=none,discard=unmap" \
    --network "network=devnet,model=virtio,mac=$VM_MAC" \
    --cloud-init "user-data=$work/user-data,meta-data=$work/meta-data" \
    --memballoon none --rng /dev/urandom \
    --channel unix,target.type=virtio,target.name=org.qemu.guest_agent.0 \
    --graphics none --console pty,target.type=serial \
    --noautoconsole
  virsh schedinfo "$VM_NAME" --config --live --set "cpu_shares=$VM_CPU_SHARES" >/dev/null
  virsh autostart "$VM_NAME"

  echo
  echo "VM created and booting. First boot installs packages, Node, pnpm and Tailscale (5-10 min)."
  echo "Watch it:   sudo virsh console $VM_NAME    (log in as $ADMIN_USER; leave with Ctrl+])"
  echo "Done when:  test -f /var/lib/devvm-firstboot.done   (log: /var/log/devvm-firstboot.log)"
}

case "${1:-}" in
  check) check ;;
  host) host ;;
  vm) vm ;;
  *) echo "usage: sudo ./host/install.sh check|host|vm" >&2; exit 2 ;;
esac
