# CyberFox Recovery Command Center — Motorola Moto G Stylus 5G 2024

**Target device:** Motorola Moto G Stylus 5G 2024  
**Codename:** `boston`  
**Build status:** Experimental port / beta

This repository is being retargeted from the Pixel 6a (`bluejay`) to the Motorola Moto G Stylus 5G 2024 (`boston`). Pixel-specific boot images, vendor boot images, partition assumptions, kernel binaries, DTB/DTBO data, fstab entries, and device configuration must not be reused on Boston.

## Build workflow

Open **Actions → CyberFox Boston Recovery Build → Run workflow**.

Defaults are set to the Boston TWRP device tree:

- Manifest: `https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp.git`
- Manifest branch: `twrp-12.1`
- Device tree: `https://github.com/PizzaG/android_device_motorola_boston.git`
- Device-tree branch: `TWRP`
- Device path: `device/motorola/boston`
- Lunch target: `twrp_boston-eng`
- Default build target: `recovery`

The workflow can also build `boot` or `vendorboot` images, but those outputs are experimental and must be validated against the exact firmware currently installed on the phone.

## Important porting status

This repository previously contained only a short README; it did not contain a Pixel device tree, recovery source tree, kernel, or a working build workflow. The new workflow establishes a Boston-specific build path using the known Boston TWRP tree. It is a build scaffold, not proof of a bootable CyberFox recovery.

The Boston TWRP tree currently declares `prebuilt/kernel` as its prebuilt kernel, but that file is zero bytes; it also contains a separate `prebuilt/kernel-FULL` file. The format and firmware compatibility of `kernel-FULL` have not been verified, so the workflow now deliberately stops instead of packaging an image with an empty kernel. This kernel input must be validated and correctly installed before a successful build can be expected. The prior Boston recovery image inspection also reported a 128 MiB image with a v4 header, a zero-byte kernel field, and a ramdisk; treat it as incomplete/unbootable unless a matching, verified boot chain is produced and tested.

## Safety

- Do not flash any `bluejay` image to `boston`.
- Do not flash an image solely because GitHub Actions completed successfully.
- Do not flash `boot`, `vendor_boot`, or `recovery` until image header, kernel, ramdisk, DTB/DTBO, partition destination, slot behavior, and compatibility with the installed PixelOS build have been verified.
- Preserve the stock boot and vendor_boot images and a tested restore path before any device-side experiment.
- The first validation stage should be image inspection and recovery boot testing where supported, not writing partitions.

## Next engineering work

1. Verify the Boston tree's current branch, dependencies, partition definitions, fstab, and kernel/prebuilt inputs.
2. Match the recovery build to the exact PixelOS firmware installed on the phone.
3. Port CyberFox branding and interface assets without replacing Boston-specific low-level configuration.
4. Validate touch, display, decryption, ADB, MTP, USB, slot handling, backups, and restore behavior.
5. Publish a flashable package only after the image is independently verified and successfully tested on Boston.
