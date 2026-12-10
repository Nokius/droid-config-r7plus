#!/bin/sh
# Bring up WCNSS Bluetooth over SMD (kernel hci_smd, built in).
# The BD address is OPPO NV item 447 (6 bytes, little endian).

TIMEOUT=20
log() { echo "droid-hcismd-up: $*" | systemd-cat -p "${2:-notice}"; }

wait_for_path() {
  t=0
  while [ "$t" -lt "$TIMEOUT" ]; do
    [ -e "$1" ] && return 0
    sleep 1; t=$((t + 1))
  done
  log "timed out waiting for $1" err
  return 1
}

wait_for_path /dev/smd3 || exit 1
wait_for_path /sys/module/hci_smd/parameters/hcismd_set || exit 1

NV=/data/opponvitems/447
if [ -s "$NV" ]; then
  addr=$(od -An -tx1 -N6 "$NV" | awk '{for (i = NF; i > 0; i--) printf "%s%s", $i, (i > 1 ? ":" : "\n")}')
fi
if [ -n "$addr" ] && [ "$addr" != "00:00:00:00:00:00" ]; then
  mkdir -p /var/lib/bluetooth
  echo "$addr" > /var/lib/bluetooth/board-address
  log "BD address $addr"
else
  log "no BD address in $NV" warning
fi

echo 1 > /sys/module/hci_smd/parameters/hcismd_set
log "Bluetooth initialized"
