#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BR_VER="2025.02.20"
UBOOT_TAG="v2026.10"
LINUX_TAG="v6.12.122"

cd "${REPO_ROOT}"
mkdir -p upstream dl

if [ ! -d buildroot/package ]; then
    echo ">>> Fetching Buildroot ${BR_VER}..."
    wget -c "https://buildroot.org/downloads/buildroot-${BR_VER}.tar.xz" -O "dl/buildroot-${BR_VER}.tar.xz"
    mkdir -p buildroot
    tar -xf "dl/buildroot-${BR_VER}.tar.xz" -C buildroot --strip-components=1
fi

if [ ! -d upstream/u-boot/.git ]; then
    echo ">>> Shallow cloning U-Boot ${UBOOT_TAG}..."
    git clone --depth=1 --branch "${UBOOT_TAG}" https://source.denx.de/u-boot/u-boot.git upstream/u-boot
fi

if [ ! -d upstream/linux/.git ]; then
    echo ">>> Shallow cloning Linux ${LINUX_TAG}..."
    git clone --depth=1 --branch "${LINUX_TAG}" https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git upstream/linux
fi

echo ">>> Stage 2.1 源码就绪！"
