#!/usr/bin/env bash
# Docker sets the FORWARD policy to DROP, which silently breaks libvirt's NAT network.
# This lets the dev VM's traffic through Docker's chain. The real filtering is done earlier,
# by the nft table inet devvm (devvm-firewall.service), so private ranges are already dropped.
# Uses its own chain DEVVM-FWD, jumped to from DOCKER-USER right after planner-egress's jump,
# so `planner-egress verify` (jump first) still passes.
set -euo pipefail

IPT=${IPTABLES:-iptables}
CHAIN=DEVVM-FWD
BRIDGE=virbr-dev

ipt() { $IPT -w "$@"; }

remove() {
  while ipt -C DOCKER-USER -j "$CHAIN" 2>/dev/null; do ipt -D DOCKER-USER -j "$CHAIN"; done
  if ipt -S "$CHAIN" >/dev/null 2>&1; then
    ipt -F "$CHAIN"
    ipt -X "$CHAIN"
  fi
}

apply() {
  ipt -S DOCKER-USER >/dev/null 2>&1 || { echo "devvm-docker-user: no DOCKER-USER chain (is Docker running?)" >&2; exit 1; }
  ipt -N "$CHAIN" 2>/dev/null || ipt -F "$CHAIN"
  ipt -A "$CHAIN" -i "$BRIDGE" -j ACCEPT
  ipt -A "$CHAIN" -o "$BRIDGE" -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
  ipt -A "$CHAIN" -j RETURN
  if ! ipt -C DOCKER-USER -j "$CHAIN" 2>/dev/null; then
    local pos=1
    if ipt -S DOCKER-USER | sed -n 2p | grep -q -- '-j PLANNER-EGRESS'; then pos=2; fi
    ipt -I DOCKER-USER "$pos" -j "$CHAIN"
  fi
}

verify() {
  ipt -C DOCKER-USER -j "$CHAIN" && ipt -S "$CHAIN" && echo "devvm-docker-user: ok"
}

case "${1:-}" in
  apply) apply ;;
  remove) remove ;;
  verify) verify ;;
  *) echo "usage: devvm-docker-user.sh apply|verify|remove" >&2; exit 2 ;;
esac
