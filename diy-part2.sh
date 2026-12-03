#!/bin/bash
# 在 feeds install 之后、make defconfig 之前执行（见 zx279133_guard.yml）
# 用途：修正 linkeasefeed 里 fastnet 的下载地址（原 Makefile 指向已失效的 0.7.2）

FASTNET_MK="feeds/nas/network/services/fastnet/Makefile"

if [ -f "$FASTNET_MK" ]; then
    echo "=== 修正 fastnet 依赖版本 0.7.2 -> 0.8.10 ==="
    sed -i 's/PKG_SOURCE_DATE:=0.7.2/PKG_SOURCE_DATE:=0.8.10/g' "$FASTNET_MK"
    sed -i 's/PKG_HASH:=aa8c0a3aa6885536d0ab9efc25df4191de78e3d0bc1077607874f64100d82f98/PKG_HASH:=7201986d9b01b83ba6eb3fd0080916caf31a01fb26a0fcc216c53a6e6297b8ba/g' "$FASTNET_MK"
    sed -i 's#http://dl.istoreos.com/binary/fastnet/#https://dl.istoreos.com/binary/fastnet/#g' "$FASTNET_MK"
    # 新版 tar.gz 内二进制为 FastNet.aarch64，Makefile 写的是 fastnet.$(ARCH)
    sed -i 's#$(INSTALL_BIN) $(PKG_BUILD_DIR)/fastnet.$(PKG_ARCH_FASTNET)#$(INSTALL_BIN) $(PKG_BUILD_DIR)/FastNet.aarch64#g' "$FASTNET_MK"
    grep -E "PKG_SOURCE_DATE|PKG_HASH|INSTALL_BIN.*FastNet|FastNet.aarch64" "$FASTNET_MK"
else
    echo "::warning::fastnet Makefile not found at $FASTNET_MK, skip patch"
fi
