#!/usr/bin/env bash
# Nightly live backup of the dev VM's disk to the USB drive.
# The backup is written to the NVMe first, then copied to /mnt/media, so libvirt's AppArmor
# profile never needs write access to the USB drive. If /mnt/media is not mounted it does
# nothing (an unplugged drive must never fill the NVMe through an empty mount point).
set -euo pipefail

CONF=/etc/devvm/config.env
# shellcheck source=/dev/null
. "$CONF"

VM=${VM_NAME:?}
ROOT=${BACKUP_ROOT:?}
KEEP_DAILY=${BACKUP_KEEP_DAILY:-7}
KEEP_WEEKLY=${BACKUP_KEEP_WEEKLY:-4}
STAGE=/var/lib/libvirt/images/${VM}-backup-stage.qcow2
DISK=/var/lib/libvirt/images/${VM}.qcow2

log() { echo "devvm-backup: $*"; }

mountpoint -q /mnt/media || { log "/mnt/media is not mounted, skipping"; exit 0; }
case "$ROOT" in /mnt/media/*) ;; *) log "BACKUP_ROOT must be under /mnt/media"; exit 1 ;; esac
install -d -m 0700 "$ROOT"

name=$(date +%F)
[ "$(date +%u)" = 7 ] && name="${name}-weekly"
dest="$ROOT/$name"
if [ -e "$dest" ]; then log "$dest already exists, skipping"; exit 0; fi

rm -f "$STAGE"
state=$(virsh domstate "$VM" 2>/dev/null || echo missing)
if [ "$state" = running ]; then
  xml=$(mktemp)
  trap 'rm -f "$xml"' EXIT
  cat >"$xml" <<EOF
<domainbackup mode='push'>
  <disks>
    <disk name='vda' type='file'>
      <driver type='qcow2'/>
      <target file='$STAGE'/>
    </disk>
  </disks>
</domainbackup>
EOF
  virsh backup-begin "$VM" --backupxml "$xml"
  # backup-begin is asynchronous: wait for the job to finish.
  while virsh domjobinfo "$VM" | grep -q 'Job type: *Unbounded\|Job type: *Bounded'; do sleep 10; done
  virsh domjobinfo "$VM" --completed | grep -q 'Job type: *Completed' || { log "backup job did not complete"; exit 1; }
elif [ "$state" = "shut off" ]; then
  qemu-img convert -O qcow2 "$DISK" "$STAGE"
else
  log "VM state is '$state', skipping"; exit 1
fi

tmp="$dest.partial"
install -d -m 0700 "$tmp"
cp --sparse=always "$STAGE" "$tmp/vda.qcow2"
virsh dumpxml "$VM" >"$tmp/domain.xml"
virsh net-dumpxml devnet >"$tmp/devnet.xml"
(cd "$tmp" && sha256sum vda.qcow2 >SHA256SUMS)
mv "$tmp" "$dest"
rm -f "$STAGE"
log "wrote $dest"

# Retention: newest KEEP_DAILY plain days, newest KEEP_WEEKLY weekly ones.
prune() {
  local pattern=$1 keep=$2
  find "$ROOT" -mindepth 1 -maxdepth 1 -type d -name "$pattern" -printf '%f\n' | sort -r |
    tail -n +"$((keep + 1))" | while read -r d; do rm -rf -- "${ROOT:?}/$d"; log "pruned $d"; done
}
prune '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]' "$KEEP_DAILY"
prune '*-weekly' "$KEEP_WEEKLY"
find "$ROOT" -mindepth 1 -maxdepth 1 -type d -name '*.partial' -mtime +1 -exec rm -rf -- {} +
