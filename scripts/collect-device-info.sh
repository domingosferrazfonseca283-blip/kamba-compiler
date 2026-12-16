#!/data/data/com.termux/files/usr/bin/bash
# Read-only KambaOS device information collector.
# This script does not unlock, flash, erase, format, or modify device partitions.

set -u

getprop_value() {
  local key="$1"
  local value
  value="$(getprop "$key" 2>/dev/null || true)"
  if [ -z "$value" ]; then
    value="(not exposed)"
  fi
  printf '%-42s %s\n' "$key" "$value"
}

echo "===== KambaOS / TECNO KJ5 READ-ONLY REPORT ====="
date 2>/dev/null || true
echo
echo "===== DEVICE ====="
for key in \
  ro.product.manufacturer \
  ro.product.model \
  ro.product.device \
  ro.product.name \
  ro.product.vendor.device \
  ro.hardware \
  ro.board.platform \
  ro.boot.hardware \
  ro.boot.product.hardware.sku
do
  getprop_value "$key"
done

echo
echo "===== ANDROID / BUILD ====="
for key in \
  ro.build.version.release \
  ro.build.version.sdk \
  ro.build.version.security_patch \
  ro.build.display.id \
  ro.build.version.incremental \
  ro.build.fingerprint \
  ro.product.cpu.abi \
  ro.product.cpu.abilist
do
  getprop_value "$key"
done

echo
echo "===== TREBLE / PARTITIONS / BOOT STATE ====="
for key in \
  ro.treble.enabled \
  ro.vndk.version \
  ro.vndk.lite \
  ro.boot.dynamic_partitions \
  ro.build.ab_update \
  ro.boot.slot_suffix \
  ro.boot.verifiedbootstate \
  ro.boot.flash.locked \
  ro.bootmode
do
  getprop_value "$key"
done

echo
echo "===== STORAGE (READ ONLY) ====="
df -h /data /storage/emulated/0 2>&1 || true

echo
echo "===== OPTIONAL ANDROID SERVICES ====="
if command -v cmd >/dev/null 2>&1; then
  cmd -l 2>/dev/null | grep -iE 'dsu|dynamic' || true
fi

echo
echo "===== END — NO DEVICE CHANGES MADE ====="
