#!/system/bin/sh
# Read-only compatibility report for Motorola Moto G Stylus 5G 2024 (boston).
# This script does not read partition contents, change settings, or write to storage.

set +e

getprop_value() {
  key="$1"
  value="$(getprop "$key" 2>/dev/null)"
  [ -n "$value" ] || value="(not reported)"
  printf '%s=%s\n' "$key" "$value"
}

echo "=== CyberFox Boston Device Audit (READ ONLY) ==="
getprop_value ro.product.manufacturer
getprop_value ro.product.model
getprop_value ro.product.device
getprop_value ro.build.fingerprint
getprop_value ro.vendor.build.fingerprint
getprop_value ro.bootimage.build.fingerprint
getprop_value ro.build.version.release
getprop_value ro.build.version.sdk
getprop_value ro.build.version.security_patch
getprop_value ro.build.id
getprop_value ro.boot.hardware
getprop_value ro.board.platform
getprop_value ro.boot.bootdevice
getprop_value ro.boot.slot_suffix
getprop_value ro.boot.slot
getprop_value ro.virtual_ab.enabled

echo
echo "=== Kernel ==="
uname -a 2>/dev/null
getprop_value ro.kernel.version

echo
echo "=== Visible boot-critical partition links ==="
for p in boot boot_a boot_b vendor_boot vendor_boot_a vendor_boot_b dtbo dtbo_a dtbo_b recovery recovery_a recovery_b vbmeta vbmeta_a vbmeta_b vbmeta_system vbmeta_system_a vbmeta_system_b super metadata userdata; do
  for base in /dev/block/by-name /dev/block/bootdevice/by-name; do
    path="$base/$p"
    if [ -e "$path" ]; then
      ls -l "$path" 2>/dev/null
      break
    fi
  done
done

echo
echo "=== Audit complete ==="
echo "Serial numbers, IMEI, and partition contents are intentionally not collected."
