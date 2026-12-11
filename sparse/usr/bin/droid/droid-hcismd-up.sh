#!/bin/sh
# Bring up WCNSS Bluetooth over SMD (kernel hci_smd, built in).
#
# 1. hci_qcomm_init (Android's init.qcom.bt.sh step) reads the BD address
#    from modem NV 447 (same value as /data/opponvitems/447) and programs it
#    into the WCNSS BT core over /dev/smd3. Without it hci0 comes up with the
#    default 00:00:00:00:5A:AD.
# 2. hcismd_set=1 registers hci0. This only works once WCNSS has opened its
#    SMD channels; an early write fails (hdev freed, channel not opened), so
#    retry. A repeated "1" is a no-op once the channel is open.

TIMEOUT=30
HCISMD=/sys/module/hci_smd/parameters/hcismd_set
log() { echo "droid-hcismd-up: $1" | systemd-cat -p "${2:-notice}"; }

wait_for() {
  t=0
  while [ "$t" -lt "$TIMEOUT" ]; do
    eval "$1" && return 0
    sleep 1; t=$((t + 1))
  done
  return 1
}

wait_for '[ -e /dev/smd3 ] && [ -e $HCISMD ]' || { log "no /dev/smd3 or hci_smd" err; exit 1; }

# hci_qcomm_init needs the BT channel; release it if hci0 is already registered
if [ -e /sys/class/bluetooth/hci0 ]; then
  echo 0 > $HCISMD
  sleep 1
fi

addr=
t=0
while [ "$t" -lt 5 ]; do
  out=$(/system/bin/hci_qcomm_init -e -P 1 2>&1) && \
    addr=$(echo "$out" | sed -n 's/^BTS_ADDRESS=\([0-9a-f:]*\);.*/\1/p') && \
    [ -n "$addr" ] && break
  sleep 2; t=$((t + 1))
done
if [ -n "$addr" ]; then
  log "BD address $addr (modem NV 447)"
else
  log "hci_qcomm_init failed, hci0 will use the default address" warning
fi

t=0
while [ "$t" -lt 10 ]; do
  echo 1 > $HCISMD
  sleep 2
  if [ -e /sys/class/bluetooth/hci0 ]; then
    log "hci0 registered"
    exit 0
  fi
  t=$((t + 1))
done
log "hci0 did not appear" err
exit 1
