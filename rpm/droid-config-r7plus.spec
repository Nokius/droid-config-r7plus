# These and other macros are documented in droid-configs-device/droid-configs.inc
%define device r7plus
%define vendor oppo

%define vendor_pretty OPPO
%define device_pretty R7 Plus

# Community HW adaptations need this
%define community_adaptation 1

# Own /etc/ofono/ril_subscription.conf (Android 7 legacy RIL socket, dual SIM)
Provides: ofono-configs

# LVM layout without a factory image (fimage): hide "Reset device" in
# Settings, the initrd factory reset needs fimage. Reflash instead.
Provides: jolla-settings-system-reset

# 6" 1080p (~367 ppi)
%define pixel_ratio 1.5

%include droid-configs-device/droid-configs.inc
%include patterns/patterns-sailfish-device-adaptation-r7plus.inc
%include patterns/patterns-sailfish-device-configuration-r7plus.inc
