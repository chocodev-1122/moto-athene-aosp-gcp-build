#!/bin/bash
# ==============================================================================
# Script: 01_gcp_env_setup.sh
# Purpose: Provisions a fresh GCP Ubuntu 22.04 LTS instance for AOSP compilation
# Target: Moto G4 Plus (Athene) - 64-bit Architecture
# ==============================================================================

set -e # Exit immediately if a command exits with a non-zero status

echo "[*] Initializing GCP Instance Provisioning..."

echo "[*] Updating system repositories and upgrading existing packages..."
sudo apt-get update -y && sudo apt-get upgrade -y

echo "[*] Installing AOSP build dependencies..."
sudo apt-get install -y bc bison build-essential ccache curl flex g++-multilib \
    gcc-multilib git gnupg gperf imagemagick lib32ncurses5-dev lib32readline-dev \
    lib32z1-dev liblz4-tool libncurses5 libncurses5-dev libsdl1.2-dev libssl-dev \
    libxml2 libxml2-utils lzop pngcrush rsync schedtool squashfs-tools xsltproc \
    zip zlib1g-dev python3 python-is-python3 openjdk-11-jdk

echo "[*] Setting up Google 'repo' tool for source synchronization..."
mkdir -p ~/bin
curl https://storage.googleapis.com/git-repo-downloads/repo > ~/bin/repo
chmod a+x ~/bin/repo

# Export binary path for current session
export PATH=~/bin:$PATH

echo "[*] Configuring Git environment..."
# Note: Update these with your actual GitHub credentials before running
git config --global user.name "GCP_Build_Bot"
git config --global user.email "buildbot@gcp.local"

echo "[*] Environment provisioning complete. Please reboot or source ~/.profile."
