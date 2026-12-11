# Feel free to disable non-critical HA parts during devel by commenting lines out
# Generated in hadk by executing: rpm/dhd/helpers/add_new_device.sh

%package -n patterns-sailfish-device-configuration-r7plus
Summary: Jolla Configuration r7plus
Requires: patterns-sailfish-device-configuration-common-r7plus
Requires: patterns-sailfish-device-adaptation-r7plus

# For devices with cellular modem. Those without one, please comment out:
Requires: patterns-sailfish-cellular-apps

# Development images: porting/R&D tools force USB developer mode (RNDIS
# network + telnet/SSH), which is the only remote access on this device.
# Drop for release images (keep busybox-static for /init-debug and
# zypper for the kickstart and package management).
Requires: patterns-sailfish-device-tools
Requires: busybox-static
Requires: zypper

Requires: sailfish-content-graphics-z%{icon_res}

# Dual SIM
Requires: jolla-settings-networking-multisim

# For devices which support NFC
#Requires: jolla-settings-system-nfc
#Requires: nfcd-dbuslog-plugin
#Requires: nfcd-mce-plugin

# Introduced starting Sailfish OS 2.0.4.x:
# 3rd party accounts like Twitter, VK, cloud services, etc
Requires: jolla-settings-accounts-extensions-3rd-party-all

# Introduced starting Sailfish OS 2.1.1.26
# Required for Jolla Store Access
Requires: patterns-sailfish-consumer-generic

# For Mozilla location services (online)
Requires: geoclue-provider-mlsdb

# Devices with 2G or more memory should also include this booster
# to improve camera startup times and the like
Requires: mapplauncherd-booster-silica-qt5-media

%description -n patterns-sailfish-device-configuration-r7plus
Pattern with packages for r7plus configurations

%files -n patterns-sailfish-device-configuration-r7plus
