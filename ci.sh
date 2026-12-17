#!/bin/bash
set -e

echo "开始编译 ZWRT F7005MV3"
export TERM=vt100
sudo apt update
sudo apt install -y build-essential libncurses-dev bison flex libssl-dev libelf-dev git curl wget

cd ZWRT
# 打印目录结构，方便排查路径
ls -la
ls -la target/

./scripts/feeds update -a
./scripts/feeds install -a

# 删除存在循环依赖的包，解决Kconfig递归报错
rm -rf feeds/packages/net/softethervpn*
rm -rf feeds/packages/net/tinyfecvpn
rm -rf feeds/packages/net/uanytun

# 直接调用项目自带的defconfig，不再手动cp文件
make f7005mv3_defconfig
make -j$(nproc)
