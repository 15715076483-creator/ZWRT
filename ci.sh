#!/bin/bash
set -e

echo "开始编译 ZWRT F7005MV3"
sudo apt update
sudo apt install -y build-essential libncurses-dev bison flex libssl-dev libelf-dev git curl wget

cd ZWRT
./scripts/feeds update -a
./scripts/feeds install -a
make f7005mv3_defconfig
make -j$(nproc)
