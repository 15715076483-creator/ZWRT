#!/bin/bash
set -e

# ZWRT 编译配置
TARGET_BOARD=x86_64
TARGET_PROFILE=generic

echo "开始编译 ZWRT"
sudo apt update
sudo apt install -y build-essential libncurses-dev bison flex libssl-dev libelf-dev git curl wget

# 使用ghproxy加速github拉取，避免username弹窗
git clone https://mirror.ghproxy.com/https://github.com/ZWRT/ZWRT.git
cd ZWRT
./scripts/feeds update -a
./scripts/feeds install -a
make defconfig
make -j$(nproc)
