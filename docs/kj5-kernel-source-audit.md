# KJ5 kernel repository completeness audit

**Reviewed repository:** [XTENSEI/android_device_tecno_KJ5-kernel](https://github.com/XTENSEI/android_device_tecno_KJ5-kernel)
**Reviewed snapshot:** `45e92d298e4d22e9dea9bbaafb3ad58d056d5f02` (branch `lineage-23.0`)
**Target under investigation:** owner's reported TECNO Spark 20 KJ5-OP, Android 13 / SDK 33, build `KJ5-H6931ABCDEFGHI-T-OP-250908V2083`.

**Disposition:** reference-only kernel artifacts and support files. A complete, buildable KJ5 kernel source tree has not been demonstrated. Nothing from this repository is approved for KambaOS integration.

## Public repository structure observed

The public repository listing exposes these top-level entries:

- `dtb/`
- `kernel-headers/`
- `ramdisk/`
- `vendor_modules/`
- `.gitignore`
- `Image.gz`
- `dtbo.img`

This is a small artifact/support layout, not the expected visible structure of a complete Linux kernel source checkout.

The inspected file `kernel-headers/Makefile` contains:

```make
VERSION = 5
PATCHLEVEL = 10
SUBLEVEL = 198

headers_install:
	@mkdir -p $(O)/usr
	@rsync -mrq $(shell pwd)/* $(O)/

all:
	@true
```

That Makefile identifies a 5.10.198 header package and provides header-install and no-op `all` targets. It is not a top-level Linux kernel build Makefile. The repository search did not establish the presence of a kernel build tree containing the normal top-level `Makefile`, `Kconfig`, `arch/arm64/` source, and a KJ5 defconfig. A GitHub code-search miss is not proof that a file does not exist, so this finding is limited to the inspected public listing and indexed paths.

## What the repository does and does not establish

| Component | Public evidence | Assessment |
|---|---|---|
| Kernel image | `Image.gz` is listed | Prebuilt image only; source provenance and target firmware match are unverified |
| Device tree | `dtb/` and `dtbo.img` are listed | Binary/device-tree artifacts; source DTS, board revision, build provenance, and V2083 match are unverified |
| Vendor modules | `vendor_modules/` is listed | Module files may be present, but module names, hashes, vermagic, symbol versions, dependencies, and matching kernel release are not established by the directory name |
| Ramdisk | `ramdisk/` is listed | Contents and relationship to the exact stock boot chain are not validated |
| Kernel headers | `kernel-headers/Makefile` reports Linux 5.10.198 | Header package does not establish a complete kernel source tree or a matching device kernel |
| Build configuration | No verified KJ5 defconfig/build instructions established | Reproducible kernel build is not demonstrated |

Android's kernel-module guidance requires module compatibility with the kernel and appropriate module placement; a folder name alone cannot establish ABI compatibility. See the [AOSP loadable kernel modules documentation](https://source.android.com/docs/core/architecture/kernel/loadable-kernel-modules).

AOSP also documents that DTB placement and boot-image integration depend on the device's boot architecture. The presence of files named `dtb` or `dtbo.img` does not identify the correct partition or prove compatibility with the target firmware. See [AOSP DTB images](https://source.android.com/docs/core/architecture/bootloader/dtb-images).

## Compatibility and provenance blockers

1. No artifact in this repository is tied by verified evidence to the owner's exact KJ5-OP V2083 fingerprint.
2. The reported Android version does not prove the kernel version, GKI generation, boot image header, or vendor module ABI.
3. No complete matching kernel source, defconfig, DTS/DTBO source, build toolchain record, or reproducible build instructions have been established.
4. No SHA-256 values or trusted stock-firmware extraction provenance have been independently verified for the listed binary artifacts.
5. No evidence establishes that the modules match the kernel image or the target vendor firmware.
6. No verified restoration route or authorized device-test plan exists.

## Decision

- Keep the repository pinned as a **reference-only artifact collection**.
- Do not copy `Image.gz`, DTB/DTBO files, ramdisk contents, or modules into KambaOS.
- Do not treat the 5.10.198 header package as proof of the device's running kernel version.
- Do not build or flash a kernel from these artifacts.
- Reconsider only after maintainers provide complete source provenance and matching-firmware evidence, and the kernel/module/device-tree relationship is independently verified.

No binaries were downloaded, executed, unpacked, or tested during this audit. No device partitions were accessed and no device changes were made.
