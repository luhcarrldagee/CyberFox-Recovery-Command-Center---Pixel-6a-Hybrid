# CyberFox Recovery Command Center — Boston Edition

**Target:** Motorola Moto G Stylus 5G (2024)  
**Codename:** `boston`  
**SoC platform:** Qualcomm Parrot  
**Project:** CyberFox Boston Beta  
**Status:** Device-tree port and build pipeline in progress; not yet boot-tested.

This repository is being retargeted from Google Pixel 6a (`bluejay`) to Motorola Moto G Stylus 5G 2024 (`boston`). Pixel-specific kernel, DTB/DTBO, boot image, vendor_boot image, fstab, partition map, and flashing instructions are not valid for Boston and must not be reused.

## Boston build configuration

The GitHub Actions workflow uses:

- Manifest: `https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp.git`
- Manifest branch: `twrp-12.1`
- Device tree: `https://github.com/PizzaG/android_device_motorola_boston.git`
- Device-tree branch: `TWRP`
- Device path: `device/motorola/boston`
- Product: `twrp_boston`
- Lunch target: `twrp_boston-eng`
- Build target: `recoveryimage`
- Platform check: `TARGET_BOARD_PLATFORM := parrot`

Run **Actions → CyberFox Boston Recovery Build → Run workflow**. The workflow is recovery-only; it does not offer generic boot or vendor_boot builds.

## Current compatibility blockers

The upstream Boston device tree identifies the correct device family and platform, but its product configuration describes an Android 12 firmware baseline:

`boston-user 12 U2UBS34.44-57-6 c77dd4 release-keys`

Its `BoardConfig.mk` points `TARGET_PREBUILT_KERNEL` to `prebuilt/kernel`, which is zero bytes in the upstream tree. A separate `prebuilt/kernel-FULL` file exists, but its image format, source revision, module ABI, DTB/DTBO pairing, and compatibility with the phone's currently installed PixelOS build have not been verified.

**The workflow intentionally stops when the configured kernel is missing or empty.** It does not silently substitute `kernel-FULL`, because using an unverified kernel could produce a recovery image that will not boot or will lack working touch, storage, USB, or decryption.

The user has previously reported that the phone is running PixelOS Unofficial and was on slot B. The exact installed build fingerprint and matching boot/vendor_boot images are not yet available in this repository. That firmware information is required before finalizing the kernel and recovery ramdisk.

## Read-only device audit

To collect the minimum compatibility information directly on the phone, download and run:

In Termux, run:

```sh
curl -L -o boston-device-audit.sh https://raw.githubusercontent.com/luhcarrldagee/CyberFox-Recovery-Command-Center---Pixel-6a-Hybrid/main/tools/boston-device-audit.sh
sh boston-device-audit.sh
```

It reads Android build properties, kernel version, active slot, boot-device identifiers, and visible partition names. It does not write to partitions or change device settings. Review the output before sharing it; it intentionally omits serial number and IMEI.

## Boston-specific recovery requirements

Before a release can be called compatible, it must be checked on the exact Boston firmware for:

1. Correct boot header version, kernel image, ramdisk compression, DTB/DTBO and boot/vendor_boot layout.
2. Correct A/B slot handling, active-slot detection, and partition mapping.
3. Display, touch, brightness, and hardware input.
4. USB gadget, ADB, MTP, and sideload.
5. Dynamic partitions, super, EROFS, F2FS, metadata encryption, and data decryption.
6. Backup and restore of the device's actual boot-critical partitions.
7. Recovery reboot, normal boot, and recovery persistence behavior.

The upstream tree includes Boston-specific partition entries and Qualcomm USB initialization. Those entries still require validation against the exact firmware installed on this phone; a matching codename alone is not sufficient.

## Safety

- Never flash a `bluejay` image to `boston`.
- Do not flash the current experimental output.
- Do not flash `kernel-FULL`, `boot.img`, `vendor_boot.img`, or `recovery.img` until each has been verified against the exact installed firmware and partition layout.
- Keep the phone's original boot and vendor_boot images and a tested restore route.
- A successful GitHub Actions build proves compilation only; it does not prove that the image boots or that data decryption works.

## Branding direction

The final Boston build retains the CyberFox Command Center identity and UI direction. Branding and interface customization must remain separate from Boston's low-level hardware configuration so that visual changes cannot overwrite kernel, fstab, USB, encryption, or partition settings.
