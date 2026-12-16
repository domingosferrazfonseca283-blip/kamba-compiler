# KambaOS — TECNO Spark 20 (KJ5)

KambaOS is an experimental, device-focused operating-system project for researching a maintainable Android-based system for the **TECNO Spark 20, model KJ5**.

> **Status: research/scaffolding only. This repository does not contain a bootable ROM.**
>
> The device currently reports Android 13 (SDK 33), ARM64, MediaTek MT6768, Treble enabled, VNDK 31, dynamic partitions, A/B slots, and a locked bootloader. The reported build is `KJ5-H6931ABCDEFGHI-T-OP-250908V2083`.

## Project direction

The practical first target is an Android Open Source Project (AOSP)-based build or GSI research—not a from-scratch Linux port. A working device build requires verified KJ5-specific kernel sources, device configuration, vendor interface details, proprietary vendor components where legally obtainable, and a tested recovery path.

## Safety boundary

- No partition flashing, formatting, bootloader unlocking, or verified-boot changes are part of this repository's setup.
- Never use images made for another device or for a different KJ5 firmware revision without evidence of compatibility.
- Keep a verified stock firmware package and a tested restoration procedure before any future device modification.
- Treat all device properties collected from Android as clues, not proof that a ROM will boot.

## Repository layout

- `docs/device-support.md` — known device facts and unknowns.
- `docs/kj5-source-audit.md` — public KJ5 community source inventory, findings, and unresolved compatibility/safety gates.
- `docs/component-acceptance.md` — pinned source snapshots and acceptance gates for device, kernel, DTB/DTBO, modules, vendor components, and firmware.
- `docs/community-tree-review.md` — pinned review of the XTENSEI KJ5 tree, including the Android 12/V1871 versus owner Android 13/V2083 mismatch.
- `docs/community-tree-comparison.md` — comparison of two pinned community trees; records boot-layout disagreements and why neither is accepted for KJ5-OP V2083.
- `docs/kj5-kernel-source-audit.md` — review of the public KJ5 kernel repository; distinguishes prebuilt artifacts/header package from demonstrated complete kernel source.
- `docs/v2083-firmware-evidence.md` — third-party OTA/factory-index evidence for the exact KJ5-OP V2083 build, with explicit provenance, checksum, and partition-layout limitations.
- `device/kj5/source-lock.json` — machine-readable record of reviewed upstream commit pins and blocked integration status.
- `docs/roadmap.md` — staged development plan and acceptance criteria.
- `docs/build-host.md` — host requirements and technical gates for AOSP compilation.
- `docs/termux-workflow.md` — clone, update, and use the project from Termux.
- `scripts/collect-device-info.sh` — read-only diagnostic collector for Termux/Android.
- `scripts/collect-device-info-to-file.sh` — saves a private local report under the Git-ignored `reports/local/` directory.
- `scripts/check-build-host.sh` — read-only preflight for a Linux AOSP build host (run with `bash`).

See `docs/termux-workflow.md` for the phone-side workflow.

## First milestone

Build a reliable, reproducible device research dossier. Do not attempt to build or flash images until the required KJ5-specific sources and recovery procedure are verified.

## Contributions

Record source URLs, exact firmware versions, checksums, and test conditions for every technical claim. Do not commit proprietary firmware blobs, keys, personal data, or unlicensed vendor files.
