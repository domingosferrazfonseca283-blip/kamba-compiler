# Review of the XTENSEI KJ5 community device tree

**Reviewed snapshot:** `XTENSEI/android_device_tecno_KJ5` at commit `142d0de25d37bf2c946f1519dece85eeaf2af117`.

**Target under investigation:** owner's reported TECNO Spark 20 `KJ5-OP`, Android 13 / SDK 33, build `KJ5-H6931ABCDEFGHI-T-OP-250908V2083`.

**Disposition:** reference-only. Not accepted as a KJ5-OP V2083 build configuration.

## Confirmed observations from the pinned files

### Product identity and firmware fingerprint

The product makefile `lineage_KJ5.mk` declares:

- `PRODUCT_DEVICE := KJ5`
- `PRODUCT_MODEL := TECNO Spark 20`
- `BuildFingerprint=TECNO/KJ5-OP/TECNO-KJ5:12/SP1A.210812.016/250115V1871:user/release-keys`

The fingerprint is explicitly KJ5-OP, but it describes Android 12 / build `250115V1871`, not the owner's reported Android 13 / build `250908V2083`. The product codename and variant match are not enough to establish compatibility across firmware revisions.

The tree's README describes the phone as shipping with Android 13, while the product makefile hardcodes an Android 12 fingerprint. This is an internal provenance/version discrepancy that must be resolved with the tree maintainer and matching stock firmware before reuse.

### Board configuration

The inspected `BoardConfig.mk` declares, among other things:

- MediaTek platform string `mt6768`, ARM64 primary architecture, and secondary ARM architecture.
- GKI-related configuration and boot image header version 4.
- A prebuilt kernel path under a separate KJ5 kernel directory, plus prebuilt DTB/DTBO paths.
- Vendor ramdisk and vendor module load lists.
- A/B OTA partition declarations including `vendor_boot`.
- Dynamic partition and filesystem configuration.
- Recovery resources moved to vendor boot.
- AVB enabled but configured with AOSP test keys.
- `androidboot.selinux=permissive` in the kernel command line.

These are declarations in a community build configuration, not verified properties of the owner's exact firmware.

## Security blockers

The community configuration includes permissive SELinux and AOSP test AVB keys. These are unacceptable for a production-oriented KambaOS configuration. Do not copy these settings into KambaOS, and do not treat images built with them as suitable for the personal device.

The tree also uses compatibility/workaround build flags. Their presence is not proof that the configuration is reproducible against a current AOSP/LineageOS branch.

## Android 13 boot-layout distinction

AOSP documentation distinguishes devices that **launch with Android 13** from devices that **upgrade to Android 13 from Android 12 or earlier**:

- Devices launching with Android 13 use a separate `init_boot` partition for the generic ramdisk.
- Devices upgrading from Android 12 or older can retain their earlier boot-image arrangement; the upgrade does not automatically imply a new `init_boot` partition.

Therefore, the owner's Android 13 SDK value alone does not tell us whether `init_boot` exists or how the KJ5 boot chain is arranged. The exact launch/upgrade history and matching stock firmware partition metadata are required. No partition layout is inferred from this community tree.

References:
- [AOSP generic boot partition](https://source.android.com/docs/core/architecture/partitions/generic-boot)
- [AOSP vendor boot partitions](https://source.android.com/docs/core/architecture/partitions/vendor-boot-partitions)
- [AOSP boot image header](https://source.android.com/docs/core/architecture/bootloader/boot-image-header)
- [AOSP partitions overview](https://source.android.com/docs/core/architecture/partitions)

## Decision matrix

| Item | Community tree declaration | KJ5-OP V2083 evidence | Decision |
|---|---|---|---|
| Product variant | KJ5-OP fingerprint | Owner reports KJ5-OP | Partial match only |
| Firmware version | Android 12 / V1871 fingerprint | Android 13 / V2083 | Mismatch |
| Platform | `mt6768` | Device property reported as `mt6768`; exact board identity unresolved | Not sufficient |
| Kernel | Prebuilt GKI kernel reference | Exact kernel build/source not matched | Blocked |
| DTB/DTBO | Prebuilt references | Exact board and firmware match not established | Blocked |
| Vendor modules | Load lists from external kernel directory | Module hashes/kernel release not verified | Blocked |
| AVB / SELinux | Test keys and permissive SELinux | Not acceptable for release | Rejected as-is |
| Boot layout | Header v4 / vendor_boot-oriented settings | Exact stock image metadata not verified | Blocked |

## Next evidence required

1. Ask the community tree maintainer which exact firmware fingerprint was used to generate/extract the device and vendor files, and whether V2083 was ever tested.
2. Establish whether a complete matching kernel source tree exists; a directory of prebuilt images and headers does not prove this.
3. Obtain artifact-level provenance and SHA-256 hashes from an authorized, legally usable source.
4. Determine the exact boot partition arrangement from trusted matching-firmware documentation. Do not infer `init_boot`, `vendor_boot`, or partition sizes from Android version labels alone.
5. Keep all community inputs reference-only until the KJ5-OP V2083 match is demonstrated.

No binaries were downloaded, executed, or validated during this review. No device partitions were accessed and no device changes were made.
