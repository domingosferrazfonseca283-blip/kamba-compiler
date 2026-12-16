# Comparison of public KJ5 community device trees

**Comparison snapshot A:** `XTENSEI/android_device_tecno_KJ5` at `142d0de25d37bf2c946f1519dece85eeaf2af117`.
**Comparison snapshot B:** `tecno-mt6768/lineage_device_tecno_TECNO-KJ5` at `6615f93e6bc5694afb685c285afde847a2dd9599`.
**Target under investigation:** owner's reported TECNO Spark 20 KJ5-OP, Android 13 / SDK 33, build `KJ5-H6931ABCDEFGHI-T-OP-250908V2083`.

**Disposition:** both trees remain reference-only. Neither is accepted as a build configuration for KJ5-OP V2083.

## Snapshot B: confirmed declarations

The pinned files inspected were `BoardConfig.mk`, `device.mk`, `lineage_KJ5.mk`, `AndroidProducts.mk`, and `README.md`.

### Product identity and version provenance

- The product makefile declares device `KJ5`, brand `TECNO`, and a KJ5-OP fingerprint.
- Its `BUILD_FINGERPRINT` is `TECNO/KJ5-OP/TECNO-KJ5:12/SP1A.210812.016/240607V1280:user/release-keys`, which is Android 12 / V1280, not the owner's Android 13 / V2083 build.
- The same makefile sets a build description containing Android 13 platform text (`13 TP1A.220624.014 629930`). The Android 12 fingerprint and Android 13 build-description fields are a provenance/version inconsistency; they do not establish that the tree was built or tested on V2083.
- `device.mk` sets `PRODUCT_SHIPPING_API_LEVEL := 33`. This is a build declaration, not proof that its vendor files match the owner's exact firmware.
- The README contains only a generic KJ5 heading and no firmware provenance, tested-build statement, or recovery evidence.

### Board and boot configuration

Snapshot B declares:

- `TARGET_BOARD_PLATFORM := mt6768`, ARM64 primary and ARM 32-bit secondary architecture.
- Boot image header version 2, kernel base `0x40078000`, 2048-byte kernel page size, a 32 MiB boot partition declaration, and an 8 MiB DTBO declaration.
- `BOARD_USES_RECOVERY_AS_BOOT := true`.
- A prebuilt kernel, DTB, and DTBO path, while also declaring `TARGET_KERNEL_SOURCE := kernel/tecno/KJ5` and `KJ5_defconfig`; `TARGET_FORCE_PREBUILT_KERNEL := true` means the inspected configuration selects the prebuilt path.
- Dynamic partitions with hardcoded super/group sizes marked TODO in the source.
- A/B updater declarations, but the inspected `AB_OTA_PARTITIONS` assignment is empty.
- AVB enabled with `--flags 3`; the meaning and suitability of the complete AVB configuration have not been validated against stock firmware.
- A vendor security patch declaration of 2024-05-05.

These are configuration values in a community tree, not measurements or verified metadata from the owner's V2083 firmware. In particular, the hardcoded partition sizes and image layout must not be used to create or flash images for the phone.

### Product configuration

The tree inherits virtual A/B OTA support, includes fastbootd/update-engine packages, and enables dynamic partitions. Those declarations do not prove that the owner's exact boot chain, partition metadata, vendor interface, or OTA implementation matches this tree.

## Comparison with snapshot A (XTENSEI)

| Area | Snapshot A: XTENSEI | Snapshot B: tecno-mt6768 | Assessment for KJ5-OP V2083 |
|---|---|---|---|
| Product fingerprint | Android 12 / V1871 | Android 12 / V1280 | Both differ from reported Android 13 / V2083 |
| Other version metadata | README describes Android 13, conflicting with product fingerprint | Build description says Android 13 while fingerprint says Android 12 | Both contain unresolved version/provenance concerns |
| Platform | Declares MT6768 | Declares MT6768 | Agreement is not enough to identify exact board/revision |
| Boot header | Version 4 | Version 2 | Material disagreement; neither value is accepted for the target |
| Recovery arrangement | Vendor-boot-oriented recovery configuration | `BOARD_USES_RECOVERY_AS_BOOT := true` | Material disagreement; stock image metadata is required |
| Kernel inputs | Prebuilt kernel/DTB/DTBO references in separate kernel repository | Prebuilt kernel/DTB/DTBO references; source path also declared | Neither establishes complete matching kernel source or artifact provenance |
| Partition declarations | A/B and dynamic-partition declarations including vendor_boot | A/B updater with empty partition list; hardcoded dynamic sizes marked TODO | Incompatible/uncorroborated declarations; do not transplant |
| Security configuration | Permissive SELinux and AOSP test AVB keys | AVB enabled with flags 3; SELinux policy not established by inspected files | Neither is accepted as a secure release configuration |
| Firmware evidence | No demonstrated V2083 match | No demonstrated V2083 match | Both remain blocked |

## Engineering conclusions

1. The two trees agree on the broad MT6768/KJ5 identity, but disagree materially on boot image header version, recovery arrangement, and partition declarations. This prevents treating either configuration as authoritative for the target.
2. Both product fingerprints identify Android 12 builds (V1871 and V1280), not the owner's reported Android 13 V2083 build. Snapshot B's Android 13 build-description string does not resolve its Android 12 fingerprint.
3. The second tree's declared kernel source path does not prove that a complete, matching, buildable kernel source tree is present. Its selected build path explicitly forces prebuilts.
4. Neither tree provides sufficient evidence for exact KJ5-OP V2083 compatibility, verified partition layout, artifact hashes, kernel/module matching, or a tested restoration route.
5. No configuration, image, kernel, DTB, DTBO, vendor module, or proprietary blob from either tree is approved for integration into KambaOS.

## Evidence required before reconsidering either tree

- Maintainer confirmation of the exact stock firmware fingerprint used for extraction and testing, including explicit V2083 test evidence.
- Matching stock firmware metadata for boot image header, recovery arrangement, partition names/sizes, AVB, and dynamic partitions.
- Complete kernel source, configuration, DTS/DTBO provenance, kernel release, and module ABI/hash evidence for the same firmware.
- Vendor extraction origin, exact variant, hashes, and redistribution/licensing status.
- A documented official bootloader policy and independently reviewed restoration route.

No binaries were downloaded, executed, or validated for this comparison. No device partitions were accessed and no device changes were made.

## Source references

- Snapshot A: https://github.com/XTENSEI/android_device_tecno_KJ5/tree/142d0de25d37bf2c946f1519dece85eeaf2af117
- Snapshot B: https://github.com/tecno-mt6768/lineage_device_tecno_TECNO-KJ5/tree/6615f93e6bc5694afb685c285afde847a2dd9599
