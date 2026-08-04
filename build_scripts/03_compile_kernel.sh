#!/bin/bash
# ==============================================================================
# Script: 03_compile_kernel.sh
# Purpose: Compiles the custom kernel and generates the flashable ZIP
# ==============================================================================

set -e

WORKSPACE_DIR="$HOME/android/lineage"
DEVICE_CODENAME="athene"
BUILD_TYPE="userdebug"

cd $WORKSPACE_DIR

echo "[*] Configuring Compiler Cache (ccache) to optimize subsequent builds..."
export USE_CCACHE=1
export CCACHE_EXEC=/usr/bin/ccache
ccache -M 50G # Allocate 50GB for cache on GCP persistent disk

echo "[*] Initializing build environment..."
source build/envsetup.sh

echo "[*] Targeting device: $DEVICE_CODENAME ($BUILD_TYPE)..."
lunch lineage_${DEVICE_CODENAME}-${BUILD_TYPE}

echo "[*] Cleaning previous build artifacts..."
make clean

echo "[*] Initiating kernel and boot image compilation..."
# Using 'mka' (Make Android) to automatically utilize all available CPU cores
mka bootimage

echo "[*] Generating full flashable OTA ZIP for deployment..."
mka bacon

echo "[*] Compilation successful!"
echo "[*] Output artifacts located in: $WORKSPACE_DIR/out/target/product/$DEVICE_CODENAME/"
