#!/bin/sh
# Start the built-in Pronto WLAN driver (CONFIG_PRONTO_WLAN=y).
# Android does this from the framework: open /dev/wcnss_wlan and write
# "sta" to the wlan fwpath parameter. wcnss_service (droid side) has
# already set the MAC address from OPPO NV item 4678 by then.

TIMEOUT=30
log() { echo "wlan-pronto-start: $*" | systemd-cat -p "${2:-notice}"; }

wait_for() {
  t=0
  while [ "$t" -lt "$TIMEOUT" ]; do
    eval "$1" && return 0
    sleep 1; t=$((t + 1))
  done
  log "timed out waiting for: $1" err
  return 1
}

# /system/etc/firmware/wlan/prima/WCNSS_qcom_cfg.ini links here (refresh after system updates)
if ! cmp -s /system/etc/wifi/WCNSS_qcom_cfg.ini /data/misc/wifi/WCNSS_qcom_cfg.ini; then
  mkdir -p /data/misc/wifi
  cp /system/etc/wifi/WCNSS_qcom_cfg.ini /data/misc/wifi/WCNSS_qcom_cfg.ini
  chown 1010:1010 /data/misc/wifi /data/misc/wifi/WCNSS_qcom_cfg.ini 2>/dev/null
  chmod 0660 /data/misc/wifi/WCNSS_qcom_cfg.ini
fi

wait_for '[ -e /dev/wcnss_wlan ]' || exit 1
# wcnss_service writes the NV MAC (item 4678) here; starting the driver
# earlier gives wlan0 the Pronto default 00:0a:f5:89:89:ff, and connman
# then no longer matches the saved networks (no autoconnect).
MACF=$(ls /sys/devices/soc*/*qcom,wcnss-wlan/wcnss_mac_addr 2>/dev/null | head -1)
[ -n "$MACF" ] && wait_for '[ "$(cat $MACF)" != "00:00:00:00:00:00" ]'
wait_for '[ -e /sys/module/wlan/parameters/fwpath ]' || exit 1
# keep the device node open while loading, like the Android framework
exec 3>/dev/wcnss_wlan
echo sta > /sys/module/wlan/parameters/fwpath
wait_for '[ -e /sys/class/net/wlan0 ]'
rc=$?
exec 3>&-
[ $rc -eq 0 ] && log "wlan0 up"
exit $rc
