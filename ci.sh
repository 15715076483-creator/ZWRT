#!/bin/bash
set -e

echo "开始编译 ZWRT F7005MV3"
# 设置终端类型，解决 TERM=unknown
export TERM=vt100
sudo apt update
sudo apt install -y build-essential libncurses-dev bison flex libssl-dev libelf-dev git curl wget

cd ZWRT
./scripts/feeds update -a
./scripts/feeds install -a

# 【关键】删除有循环依赖的软件包，跳过损坏Kconfig
rm -rf feeds/packages/net/softethervpn*
rm -rf feeds/packages/net/tinyfecvpn
rm -rf feeds/packages/net/uanytun

# 加载F7005MV3配置，改用conf非交互式加载，避免menuconfig(mconf)
cp target/ZX279133/profiles/f7005mv3.config .config
make olddefconfig

# 开始编译固件
make -j$(nproc)
