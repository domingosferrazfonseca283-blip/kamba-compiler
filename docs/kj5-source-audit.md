# KJ5 upstream source audit

**Audit date:** 2026-12-16  
**Target reported by the owner:** TECNO Spark 20, product `KJ5-OP`, build `KJ5-H6931ABCDEFGHI-T-OP-250908V2083`.

## Executive result

Public community work specifically naming the TECNO KJ5 exists. This is useful research evidence, but it is **not** proof that a safe, reproducible build exists for the owner's exact KJ5-OP V2083 firmware.

The audit found:
- a community Android device tree for KJ5;
- a community vendor tree for KJ5;
- a repository described as a KJ5 kernel tree, whose visible top-level contents include a prebuilt `Image.gz`, `dtbo.img`, DTB files, ramdisk modules, and kernel headers;
- a separate generated TWRP device tree described as untested.

No exact KJ5-OP V2083 build/test record, verified full stock-firmware package checksum, official KJ5 kernel-source archive, or confirmed restoration procedure was established in this audit. Public OTA metadata also shows that the KJ5-OP and KJ5-IN product variants are distinct; the incremental OTA record whose source build is `250908V2083` identifies its precondition fingerprint as KJ5-IN, not the owner's KJ5-OP fingerprint. It is therefore not evidence of an update package for this phone.

## Source inventory

| Source | What the public listing or inspected file indicates | Assessment |
|---|---|---|
| [XTENSEI/android_device_tecno_KJ5](https://github.com/XTENSEI/android_device_tecno_KJ5) | Community LineageOS device configuration. The inspected `BoardConfig.mk` targets `mt6768`, refers to a separate KJ5 kernel directory, and uses prebuilt kernel/DTB/DTBO inputs. | Relevant community device configuration; not independently validated for KJ5-OP V2083. |
| [XTENSEI/android_vendor_tecno_KJ5](https://github.com/XTENSEI/android_vendor_tecno_KJ5) | Community vendor tree. The inspected `Android.bp` declares prebuilt vendor libraries and camera tuning files. | Potentially useful for source auditing; provenance, extraction firmware, licensing, and exact variant match remain unverified. Do not redistribute proprietary files without permission. |
| [XTENSEI/android_device_tecno_KJ5-kernel](https://github.com/XTENSEI/android_device_tecno_KJ5-kernel) | Public listing describes a KJ5 kernel tree. Visible files include `Image.gz`, `dtbo.img`, `dtb/`, `ramdisk/`, `vendor_modules/`, and `kernel-headers/`. | The visible inventory is not evidence of a complete, buildable kernel source tree. Treat the prebuilt images and modules as untrusted until their origin, hashes, kernel release, and matching firmware are established. |
| [tecno-mt6768/lineage_device_tecno_TECNO-KJ5](https://github.com/tecno-mt6768/lineage_device_tecno_TECNO-KJ5) | Public device-tree repository; inspected README identifies it as an Android device tree for KJ5. | Additional community reference; build status and exact firmware compatibility not established. |
| [TKJ5Dev/twrp_KJ5](https://github.com/TKJ5Dev/twrp_KJ5) | Generated TWRP device tree for KJ5. Its public description labels listed features as untested. | Not evidence of a tested recovery image or a safe recovery route. Do not install it. |
| [TECNO kernel-source mirror index](https://github.com/isus203/TECNO_Kernel_OpenSource) | A community mirror describing releases from TECNO's open-source portal. The index visible during this audit lists other device families/SoCs, not a KJ5-specific Android 13 archive. | No matching KJ5 source archive was confirmed from this index. This does not prove that TECNO has never published one elsewhere. |

## Critical review findings

1. The inspected community `BoardConfig.mk` selects a prebuilt kernel and prebuilt DTB/DTBO inputs rather than demonstrating a complete kernel build from matching source.
2. That same configuration contains permissive SELinux and test AVB-key settings. These are development shortcuts, not acceptable production security settings. Do not copy them into a device build or use resulting images on a personal phone.
3. Community device/vendor trees may target a different KJ5 software revision or regional variant. A matching codename alone does not establish compatibility with product `KJ5-OP` build `250908V2083`.
4. The existence of a generated recovery tree does not establish that recovery can boot, decrypt data, mount the correct partitions, or restore the exact stock firmware.
5. A repository label such as “kernel tree” is not proof that it contains the complete corresponding kernel source or that its binary artifacts match the owner's installed kernel.
6. The inspected community `BoardConfig.mk` sets `androidboot.selinux=permissive` and uses AOSP test AVB keys. These settings weaken the security model and are not suitable as a release configuration.
7. Public device-specification references disagree on the precise MediaTek identifier (`mt6768` platform versus MT6769-family SoC naming). This reinforces that the exact board/SoC identity must come from authoritative device/kernel evidence, not a generic marketing or property string.
8. An OTA catalogue lists separate KJ5-OP and KJ5-IN update tracks. The observed `250908V2083` → `260112V2115` incremental record has a KJ5-IN precondition even though its partition metadata includes KJ5-OP-labelled partitions. This mixed metadata must not be interpreted as an installable KJ5-OP update; incremental OTAs require an exact source state and are not full stock firmware.

## Variant and firmware evidence

- [OTAChecker KJ5 device index](https://otachecker.com/device/TECNO/TECNO-KJ5) lists KJ5-OP and KJ5-IN as separate product tracks. This is a third-party OTA catalogue, not an official TECNO download portal.
- [OTAChecker OTA record](https://otachecker.com/ota/9719/TECNO-KJ5-250908V2083-to-260112V2115) records an incremental update whose precondition is `TECNO/KJ5-IN/.../250908V2083`, while some postcondition partition entries are labelled KJ5-OP. This mixed metadata is insufficient to establish applicability to the owner's KJ5-OP device.
- [Public KJ5 device specification](https://specdeviceinfo.com/devices/tecno/tecno-kj5-108188/) reports `mt6768` as platform and an MT6769-family SoC identifier. This is secondary-source information and does not replace authoritative board identification.

Do not download or apply an incremental OTA based on a shared build-number substring. The complete source fingerprint, product variant, partition state, and vendor build must match exactly.

## Current decision

**Research may continue; device flashing/build deployment remains blocked.**

Do not import these repositories wholesale into KambaOS yet. Before considering source integration, obtain:
- exact upstream commit IDs and full source inventories;
- documented source firmware/build identifiers for the device, vendor, kernel, DTB/DTBO, and modules;
- hashes and provenance for all binary inputs;
- confirmation that the target is specifically KJ5-OP and not only a generic KJ5 or KJ5-IN variant;
- a legally usable vendor-component extraction/provenance record;
- an official bootloader policy and a verified stock restoration route.

No image from these repositories should be flashed to the phone based on this audit.

## References and limitations

This is a repository/source inventory audit, not a hardware test. Public repository metadata and selected text files were inspected on the audit date. No binaries were downloaded, executed, or validated; no firmware was flashed; no device partitions were accessed. Repository contents and branches can change after this date.
