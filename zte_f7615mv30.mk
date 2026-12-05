# SPDX-License-Identifier: GPL-2.0-only
#
# ZTE ZXHN F7615MV30 (China Mobile XG-PON ONU, HW V3.0, vid=83 / 0x53):
#  - ZX279133 (dual Cortex-A53), 512 MiB DDR (32 MiB PON NPU SE-DDR @0x91000000
#    + 32 MiB Wi-Fi WOE offload @0x93000000 + EL3 patch @0x9ff70000),
#    256 MiB SkyHigh SPI-NAND (16 MiB raw FIT kernel @0x01700000 + 216 MiB
#    shared dynamic UBI @0x02700000, preserving u-boot/others/parameter tags/
#    wlan/usercfg/middle and the top 1 MiB SPI-NAND BBT region read-only).
#  - 1x 2.5G RTL8226B (C45 @ MDIO0 PHY1, gpio0.8 reset) + 3x 1G + dual USB.
#  - XG-PON GN28L9x BOSA on SoC I2C1 pads (gpio0.9/0.10), calibration
#    bob_GN28L96_gpon.bin loaded from "parameter tags"/"usercfg".
#  - MT7916 Wi-Fi 6 (PCIe0, caldata in "wlan") supported via mtwifi/mt76.
#  - LOID 5922090273829453 / SN A03E3C52 (same subscriber as SK-D748).
#
# 安装方法：放到 ZWRT fork 的
#   target/linux/zte/image/boards/community/zte_f7615mv30.mk
# 会自动被 image/Makefile 包含，无需改 Config.in 或 CI。
# 同时把 DTS 放到：
#   target/linux/zte/files/arch/arm64/boot/dts/zte/zx279133-zte-f7615mv30.dts

define Device/zte_f7615mv30
  $(Device/zte-xgpon-onu-nand-ubi)
  DEVICE_VENDOR := ZTE
  DEVICE_MODEL := ZXHN F7615MV30
  DEVICE_DTS := zx279133-zte-f7615mv30
  KERNEL_SIZE := 16384k
  SUPPORTED_DEVICES := zte,f7615mv30 zte,zxhn-f7615mv30
endef
TARGET_DEVICES += zte_f7615mv30
