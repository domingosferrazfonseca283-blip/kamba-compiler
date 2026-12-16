# KJ5 component acceptance checklist

**Target under investigation:** TECNO Spark 20, product `KJ5-OP`, reported build `KJ5-H6931ABCDEFGHI-T-OP-250908V2083`.

**Status:** no candidate component is accepted for integration. This document defines evidence required before a source or binary can enter a KambaOS build.

## 1. Source snapshot and provenance

The following upstream commit IDs were visible during the GitHub repository review. They identify snapshots for repeatable review; they do **not** certify quality, ownership, compatibility, or safety.

| Repository | Reviewed commit | Required follow-up |
|---|---|---|
| [XTENSEI/android_device_tecno_KJ5](https://github.com/XTENSEI/android_device_tecno_KJ5) | `142d0de25d37bf2c946f1519dece85eeaf2af117` | Inspect full tree, history, board configuration, and referenced kernel paths. |
| [XTENSEI/android_vendor_tecno_KJ5](https://github.com/XTENSEI/android_vendor_tecno_KJ5) | `dd3546037a51a3507cf5b8a8f09b9cfdd7511c01` | Establish extraction origin, file inventory, licenses, and firmware fingerprint. |
| [XTENSEI/android_device_tecno_KJ5-kernel](https://github.com/XTENSEI/android_device_tecno_KJ5-kernel) | `45e92d298e4d22e9dea9bbaafb3ad58d056d5f02` | Determine whether complete source exists; inventory prebuilt artifacts and provenance. |
| [tecno-mt6768/lineage_device_tecno_TECNO-KJ5](https://github.com/tecno-mt6768/lineage_device_tecno_TECNO-KJ5) | `6615f93e6bc5694afb685c285afde847a2dd9599` | Compare board assumptions and supported firmware with the exact KJ5-OP target. |
| [TKJ5Dev/twrp_KJ5](https://github.com/TKJ5Dev/twrp_KJ5) | `af7cb8a8f2ca1f11fc56478458274eefe34dce6f` | Treat as an unvalidated recovery project; no device use is authorized by this listing. |

Re-check upstream history before relying on these snapshots. A commit hash pins repository content, but does not establish the origin of binary blobs or the firmware from which they were extracted.

## 2. Acceptance gates by component

### Device configuration

- [ ] Exact product and board identifiers are evidenced for KJ5-OP, not inferred from the KJ5 codename alone.
- [ ] Every kernel, DTB/DTBO, vendor, and firmware reference resolves to a pinned revision or documented artifact.
- [ ] Partition names, sizes, boot header version, slot behavior, and dynamic-partition groups are sourced from trusted matching-firmware evidence.
- [ ] No permissive SELinux setting, test AVB key, or disabled verified-boot check is carried into a release configuration.

### Kernel and device tree

- [ ] Complete corresponding kernel source is available, or the project explicitly documents that only a prebuilt kernel exists.
- [ ] Kernel release, build configuration, compiler/toolchain expectations, and source revision are recorded.
- [ ] DTB/DTBO provenance and matching board revision are recorded.
- [ ] Kernel modules are inventoried with hashes, module metadata, dependencies, and the exact kernel build they target.
- [ ] Module placement and loading behavior match the device's actual partition layout and Android release.

### Vendor components

- [ ] Each proprietary component has a documented source firmware fingerprint and extraction method.
- [ ] KJ5-OP / KJ5-IN identity is explicit and matches the target.
- [ ] Redistribution rights or applicable license terms are documented; otherwise blobs remain outside this repository.
- [ ] Required HALs, firmware files, permissions, init services, and module dependencies are inventoried.
- [ ] No vendor file is accepted solely because its filename or device codename looks similar.

### Firmware and recovery evidence

- [ ] A complete stock firmware package for the exact KJ5-OP variant and source build is identified through an authoritative channel.
- [ ] Package integrity is verified with a published or independently trusted checksum.
- [ ] A restoration procedure is documented and independently reviewed before any future device-side test.
- [ ] Bootloader policy is confirmed through an official source; a greyed-out OEM unlock toggle is not treated as authorization.
- [ ] No incremental OTA is treated as a full firmware package or selected by build-number substring alone.

## 3. Evidence record template

Create one record per candidate artifact:

| Field | Required value |
|---|---|
| Component | device tree / kernel source / kernel binary / DTB / DTBO / module / vendor blob / firmware |
| Upstream URL | Canonical repository or official vendor source |
| Immutable revision | Commit hash or version identifier |
| Target product | Exact product string, expected `KJ5-OP` |
| Source firmware | Full fingerprint and build number |
| Artifact hash | SHA-256 for each binary artifact |
| License/provenance | Source, extraction origin, and redistribution status |
| Validation | Static checks and exact test environment |
| Decision | pending / rejected / accepted for build-only research |
| Reviewer notes | Mismatches, unknowns, and supporting evidence |

An artifact may be marked **accepted for build-only research** only after its provenance and target match are established. This is not permission to boot or flash it on a physical phone.

## 4. Current disposition

- Community device/vendor/kernel repositories remain **reference-only**.
- No prebuilt kernel, DTB/DTBO, module, recovery, or vendor blob is approved for KambaOS integration.
- No exact KJ5-OP V2083 stock package checksum or verified restoration route is established.
- Physical-device deployment remains out of scope until the device's official bootloader policy and a safe, reviewed recovery path are confirmed.

## 5. Technical basis

AOSP documentation describes the bootloader's role in validating and loading boot-related images, device-tree overlays, and slot-aware boot state. It also specifies constraints for kernel modules and their placement in verified partitions. Therefore, matching a SoC label or device codename is insufficient evidence for component compatibility.

- [AOSP bootloader overview](https://source.android.com/docs/core/architecture/bootloader)
- [AOSP device tree overlays](https://source.android.com/docs/core/architecture/dto)
- [AOSP loadable kernel modules](https://source.android.com/docs/core/architecture/kernel/loadable-kernel-modules)
- [AOSP vendor boot partitions](https://source.android.com/docs/core/architecture/partitions/vendor-boot-partitions)
