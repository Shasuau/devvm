#!/usr/bin/env bash
# Run INSIDE the VM (as the agent user, no sudo needed) after `tailscale up`.
#   HOST_LAN_IP=192.168.x.y HOST_TS_IP=100.x.y.z ./verify-isolation.sh
# Optional: LAN_OTHER_IP (another device on your LAN), TS_OTHER_IP (your laptop's tailnet IP).
# Every "must fail" line must say PASS. Any FAIL means stop and fix before using the VM.
set -uo pipefail

: "${HOST_LAN_IP:?set HOST_LAN_IP to the server's LAN address}"
: "${HOST_TS_IP:?set HOST_TS_IP to the server's tailnet address}"
GW=$(ip route show default | awk '{print $3; exit}')

fails=0
try() { timeout 4 bash -c "exec 3<>/dev/tcp/$1/$2" 2>/dev/null; }

must_fail() {
  local host=$1 port=$2 what=$3
  if try "$host" "$port"; then echo "FAIL  reached $what ($host:$port)"; fails=$((fails + 1))
  else echo "PASS  blocked $what ($host:$port)"; fi
}
must_work() {
  local host=$1 port=$2
  if try "$host" "$port"; then echo "PASS  reached $host:$port"
  else echo "FAIL  could not reach $host:$port"; fails=$((fails + 1)); fi
}

for p in 22 80 443 2375 5432 8443 8444; do
  must_fail "$GW" "$p" "host via bridge"
  must_fail "$HOST_LAN_IP" "$p" "host LAN address"
  must_fail "$HOST_TS_IP" "$p" "host tailnet address"
done
must_fail 169.254.169.254 80 "link-local metadata"
[ -n "${LAN_OTHER_IP:-}" ] && must_fail "$LAN_OTHER_IP" 80 "other LAN device" && must_fail "$LAN_OTHER_IP" 22 "other LAN device"
[ -n "${TS_OTHER_IP:-}" ] && must_fail "$TS_OTHER_IP" 22 "your other tailnet device"

must_work github.com 443
must_work registry.npmjs.org 443
must_work api.anthropic.com 443

if sudo -n true 2>/dev/null; then echo "FAIL  this user can sudo without a password"; fails=$((fails + 1))
else echo "PASS  no passwordless sudo"; fi
if id -nG | grep -qwE 'sudo|docker|adm'; then echo "FAIL  user is in a privileged group: $(id -nG)"; fails=$((fails + 1))
else echo "PASS  no privileged groups"; fi

echo
if [ "$fails" -eq 0 ]; then echo "ALL CHECKS PASSED"; else echo "$fails CHECK(S) FAILED"; exit 1; fi
