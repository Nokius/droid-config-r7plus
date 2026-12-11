#!/bin/sh
# Oneshot run after droid-hal-r7plus-img-boot upgrades. Absolute eMMC path,
# so a partition labelled "boot" on an SD card can never be hit.
BOOT=/dev/block/bootdevice/by-name/boot
# Preinit runs on a bare devtmpfs (no udev, no Android ueventd links yet):
# look the partition up by name on the eMMC via sysfs.
if [ ! -e $BOOT ]; then
    P=$(grep -l "^PARTNAME=boot$" /sys/block/mmcblk0/mmcblk0p*/uevent 2>/dev/null | head -1)
    [ -n "$P" ] && BOOT=/dev/$(basename $(dirname $P))
fi

case "$(readlink -f $BOOT)" in
    /dev/block/mmcblk0p*|/dev/mmcblk0p*) ;;
    *) echo "flash-bootimg: $BOOT is not on mmcblk0, not flashing"; exit 1 ;;
esac

/usr/sbin/flash-partition $BOOT /boot/hybris-boot.img
