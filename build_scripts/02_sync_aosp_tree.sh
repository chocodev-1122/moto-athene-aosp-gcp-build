#!/bin/bash
# ==============================================================================
# Script: 02_sync_aosp_tree.sh
# Purpose: Initializes and syncs the Android source tree and device trees
# ==============================================================================

set -e

WORKSPACE_DIR="$HOME/android/lineage"
MANIFEST_URL="https://github.com/LineageOS/android.git"
BRANCH="lineage-17.1" # Android 10 (64-bit base for Athene)

echo "[*] Creating workspace directory at $WORKSPACE_DIR..."
mkdir -p $WORKSPACE_DIR
cd $WORKSPACE_DIR

echo "[*] Initializing repository manifest for $BRANCH..."
repo init -u $MANIFEST_URL -b $BRANCH --depth=1

echo "[*] Cloning local manifest for Athene device trees and custom kernel..."
mkdir -p .repo/local_manifests
cat <<EOF > .repo/local_manifests/athene.xml
<?xml version="1.0" encoding="UTF-8"?>
<manifest>
  <!-- Device Tree -->
  <project name="LineageOS/android_device_motorola_athene" path="device/motorola/athene" remote="github" />
  <!-- Kernel Tree (64-bit) -->
  <project name="LineageOS/android_kernel_motorola_msm8952" path="kernel/motorola/msm8952" remote="github" />
  <!-- Vendor Blobs -->
  <project name="TheMuppets/proprietary_vendor_motorola" path="vendor/motorola" remote="github" />
</manifest>
EOF

echo "[*] Syncing source tree across GCP network (Multi-threaded)..."
# Utilizing 16 concurrent threads to maximize GCP bandwidth and compute
repo sync -c -j16 --force-sync --no-clone-bundle --no-tags

echo "[*] Source synchronization complete. Tree is ready for compilation."
