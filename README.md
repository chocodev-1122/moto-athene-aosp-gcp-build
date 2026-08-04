# 📱 Moto G4 Plus (Athene) AOSP & Kernel Build via GCP

![Build Status](https://img.shields.io/badge/build-passing-brightgreen)
![Platform](https://img.shields.io/badge/platform-GCP-blue)
![Architecture](https://img.shields.io/badge/arch-ARM64-orange)

## 🚀 Project Overview
This repository contains the build scripts, environment setup, and deployment documentation for compiling a custom 64-bit Android Open Source Project (AOSP) ROM and optimized kernel for the Motorola Moto G4 Plus (codename: Athene). 

To bypass local hardware constraints and drastically reduce compilation times, the Android source tree and custom kernel patches were compiled using Google Cloud Platform (GCP) compute instances. The resulting builds migrate the aging hardware from a 32-bit architecture to a highly optimized, lag-free 64-bit environment.

## 🛠️ System Architecture & GCP Build Process
* **Cloud Compute:** Leveraged GCP `e2-standard-16` instances running Ubuntu 22.04 LTS.
* **Source Tree:** Synced AOSP base with custom kernel modifications to mitigate the Snapdragon 617's thermal throttling limitations.
* **Build Scripts:** Automated shell scripts for environment provisioning and kernel compilation can be found in the `/build_scripts` directory.

## 📦 Beginner-Friendly Pre-Compiled Binaries
For developers and enthusiasts looking for a hassle-free experience without spinning up a GCP instance to compile from source, pre-compiled `.zip` binaries are provided. 

👉 **[Download the Latest Compiled Releases Here](#)** *(Link this to your GitHub Releases tab)*

## 📸 Deployment Screenshots
*(Add your screenshots of the bootloader, TWRP, and the final flashed OS here)*

<p align="center">
  <img src="assets/screenshots/bootloader.jpg" width="30%" />
  <img src="assets/screenshots/twrp1.jpg" width="30%" /> 
  <img src="assets/screenshots/twrp2.jpg" width="30%" />
  <img src="assets/screenshots/build1.jpg" width="30%" />
  <img src="assets/screenshots/build2.jpg" width="30%" />
  <img src="assets/screenshots/android9.jpg" width="30%" />
</p>

## ⚙️ Installation & Flashing Guide
For a comprehensive, step-by-step flashing guide, please refer to the full documentation provided in the file **"Installing LineageOS on Moto G4 Plus.pdf"** located in the `/docs` folder[cite: 1].

### Quick Start (Linux / ADB Sideload)
If you are flashing the pre-compiled binaries locally, follow this strict sequence:

1. **Unlock the Bootloader:** You must bypass Motorola's factory lock to flash unsigned partitions[cite: 1].
2. **Flash a 64-bit Recovery:** The Athene originally shipped with a 32-bit OS. You must flash a modern 64-bit TWRP recovery image to parse the 64-bit ROM code and prevent `ERROR: 255` architecture mismatches[cite: 1].
3. **Format Data:** Boot into TWRP and completely format the data partition (typing `yes` to confirm) to destroy the default factory encryption[cite: 1].
4. **ADB Sideload:** From your local Linux terminal, push the compiled ROM and the ARM64 Google Apps package directly to the device via `adb sideload`[cite: 1].
5. **Final Cleanup:** Wipe the Dalvik/ART Cache before rebooting; this forces the new OS to compile completely fresh code optimized specifically for your hardware[cite: 1].
