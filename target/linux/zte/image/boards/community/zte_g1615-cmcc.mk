# SPDX-License-Identifier: GPL-2.0-only
#
# ZTE ZXHN G1615 CMCC, adapted from fxfall/ZWRT for OpenONU
# (zmesh-agent/zmesh-backhaul replaced by zte-meshd/luci-app-zte-mesh).
#
define Device/zte_g1615-cmcc
  $(Device/zte-xgpon-onu-nand-ubi)
  DEVICE_VENDOR := ZTE
  DEVICE_MODEL := ZXHN G1615 CMCC
  DEVICE_DTS := zx279133-zte-g1615-cmcc
  KERNEL_SIZE := 16384k
  DEVICE_PACKAGES += \
    kmod-mt7915e \
    kmod-mt7916-firmware \
    wpad-openssl \
    zte-wlan-caldata \
    zte-meshd \
    luci-app-zte-mesh
  # sysupgrade board_name whitelist: DTS compatible first entries.
  # Do NOT add zte,133 / zte,zx279133 (SoC-wide strings would let any
  # ZX279133 board flash).
  SUPPORTED_DEVICES := zte,g1615-cmcc zte,zxhn-g1615-cmcc
endef
TARGET_DEVICES += zte_g1615-cmcc
