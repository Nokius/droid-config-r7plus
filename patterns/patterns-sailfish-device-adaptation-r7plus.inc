# Feel free to disable non-critical HA parts during devel by commenting lines out
# Generated in hadk by executing: rpm/dhd/helpers/add_new_device.sh

%package -n patterns-sailfish-device-adaptation-r7plus
Summary: Jolla HW Adaptation r7plus
Requires: droid-hal-r7plus
# hybris-initrd boot image (LVM layout). It also provides the kernel
# modules package, so no droid-hal-r7plus-kernel-modules here: without it
# build_packages.sh builds a loop (LVM) image instead of a rootfs tarball.
# Never add droid-hal-r7plus-img-recovery: its upgrade oneshot flashes
# hybris-recovery.img over TWRP in the recovery partition.
Requires: droid-hal-r7plus-img-boot
Requires: droid-hal-r7plus-detritus
Requires: droid-config-r7plus-sailfish
Requires: droid-config-r7plus-pulseaudio-settings
Requires: droid-config-r7plus-policy-settings
Requires: droid-config-r7plus-preinit-plugin
Requires: droid-config-r7plus-flashing
Requires: droid-config-r7plus-bluez5
Requires: droid-hal-version-r7plus

# aarch64 on Android 7: keep bionic TLS slots clear of glibc static TLS
Requires: r7plus-extras

# Hybris packages
Requires: libhybris-libEGL
Requires: libhybris-libGLESv2
Requires: libhybris-libwayland-egl

# Sensors: Android 7 has no HIDL sensors service, use the libhardware HAL backend.
# The generic name is also provided by -binder, which zypper may pick instead.
Requires: hybris-libsensorfw-qt5-hal

# Vibra
Requires: ngfd-plugin-native-vibrator
Requires: libngf-qt5-qtfeedback

# Needed for /dev/touchscreen symlink
Requires: qt5-plugin-generic-evdev

# Android 7 base: no HIDL, use audioflingerglue for voice call audio
Requires: pulseaudio-modules-droid
Requires: pulseaudio-modules-droid-glue

# The -dummy-af is needed for newer devices that run the main
# audiosystem-passthrough in qti mode (e.g. >=Android 9 Qualcomm),
# to fix non-responding Camera app and/or voice during a phone call:
#Requires: audiosystem-passthrough-dummy-af

# for audio recording to work:
Requires: qt5-qtmultimedia-plugin-mediaservice-gstmediacapture

# These need to be per-device due to differing backends (fbdev, eglfs, hwc, ..?)
Requires: qt5-qtwayland-wayland_egl
Requires: qt5-qpa-hwcomposer-plugin
Requires: qtscenegraph-adaptation

# For hybris devices with droidmedia, see HADK pdf for more information
Requires: gstreamer1.0-droid

# Flashlight (torch) via the Android camera HAL, toggle in Settings/top menu
Requires: droidmedia-flashlight
Requires: jolla-settings-system-flashlight
Obsoletes: gmp-droid

# This is needed for notification LEDs
Requires: mce-plugin-libhybris

# USB mode controller
Requires: usb-moded

# Modem: Android 7 base talks to rild via socket (legacy RIL plugin)
Requires: ofono-ril-plugin

# hammerhead, grouper, and maguro use this in scripts, so include for all
Requires: rfkill

# enable device lock and allow to select untrusted software
# Fingerprint (FPC1020, legacy HAL 2.0): device lock with fpd support,
# replaces jolla-devicelock-daemon-encsfa (conflicts with it)
Requires: sailfish-devicelock-fpd
Requires: sailfish-fpd-community

# Enable home encryption
#Requires: sailfish-device-encryption


# For GPS
Requires: geoclue-provider-hybris

# No FM radio hardware on the R7 Plus

# NFC support
# 1. binder plugin requires Android 8 or a newer base
# 2. pn54x plugin talks directly to pn54x driver
# These plugins are mutually exclusive, you need to pick one:
#Requires: nfcd-binder-plugin
#Requires: nfcd-pn54x-plugin

%description -n patterns-sailfish-device-adaptation-r7plus
Pattern with packages for r7plus HW Adaptation

%files -n patterns-sailfish-device-adaptation-r7plus
