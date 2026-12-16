# KambaOS development roadmap

## Phase 0 — Research scaffold (current)

- [x] Record the device properties reported by the owner.
- [x] Establish a strict no-flash/no-format safety boundary.
- [x] Add a read-only Termux diagnostic script.
- [x] Document the Termux clone/update workflow and private report collection.
- [x] Ignore local device reports and firmware archives in Git.
- [x] Inventory public KJ5 community device, vendor, kernel-artifact, and recovery repositories; document evidence gaps.
- [x] Record reviewed upstream commit IDs and define component provenance/acceptance gates (`docs/component-acceptance.md`).
- [x] Add machine-readable source snapshot manifest (`device/kj5/source-lock.json`); all community sources remain reference-only.
- [x] Review pinned XTENSEI product/board configuration and record the V1871 Android 12 fingerprint mismatch against the owner's V2083 Android 13 build (`docs/community-tree-review.md`).
- [x] Compare the pinned alternate KJ5 tree; document conflicting boot header/recovery/partition declarations and retain both trees as reference-only (`docs/community-tree-comparison.md`).
- [x] Audit the public KJ5 kernel repository; document that its visible contents are prebuilt artifacts/support files and a kernel-header package, not demonstrated complete buildable source (`docs/kj5-kernel-source-audit.md`).
- [x] Corroborate the exact KJ5-OP V2083 fingerprint against third-party OTA indexes and document why this does not verify firmware authenticity, checksums, or partition layout (`docs/v2083-firmware-evidence.md`).
- [ ] Verify source history, provenance, and checksums for candidate source and binary inputs.

Exit criterion: device facts and unknowns are clearly separated.

## Phase 1 — Device enablement research

- [x] Identify public community repositories that claim KJ5 device/vendor/kernel/recovery support; record that their exact KJ5-OP V2083 compatibility is unverified (`docs/kj5-source-audit.md`).
- [x] Document the KJ5-OP vs KJ5-IN variant distinction and the OTA metadata mismatch; prohibit assumptions based only on the shared incremental build string.

- [ ] Identify the exact MTK platform/board variant from reliable sources.
- [ ] Locate matching KJ5-OP V2083 stock firmware and verify its provenance and checksum.
- [ ] Locate complete matching kernel source, kernel config, DTS/DTBO, and vendor module sources; keep prebuilt-only artifacts explicitly unapproved.
- [ ] Determine boot image layout and dynamic partition metadata from trusted documentation or authorized read-only inspection.
- [ ] Confirm the official bootloader unlock policy.

Exit criterion: a complete, version-matched device source and recovery dossier exists.

## Phase 2 — Build environment and source integration

- [ ] Select an AOSP branch compatible with the device's vendor interface.
- [ ] Create a KJ5 device tree only from verified hardware facts.
- [ ] Integrate a matching kernel and required vendor components under their licenses.
- [ ] Add reproducible build manifests and build instructions.
- [ ] Run static checks and build in an isolated environment.

Exit criterion: reproducible artifacts are produced; no installation is attempted.

## Phase 3 — Validation

- [ ] Validate image metadata and partition compatibility.
- [ ] Review boot and verified-boot requirements.
- [ ] Establish a documented recovery route using exact stock firmware.
- [ ] Obtain expert review before any device-side test.
- [ ] Test incrementally only when the bootloader policy and recovery path are confirmed.

Exit criterion: documented evidence supports a controlled test plan.

## Phase 4 — Device testing and maintenance

- [ ] Boot validation on the exact KJ5-OP variant.
- [ ] Test display, touch, storage, Wi-Fi, Bluetooth, audio, cameras, sensors, telephony, charging, and suspend/resume.
- [ ] Track regressions by exact firmware and hardware revision.
- [ ] Publish known issues and release checksums.

## Non-goals

- Guessing partition names or sizes.
- Flashing images intended for another model.
- Bypassing bootloader, secure-boot, or carrier restrictions.
- Distributing proprietary firmware or keys without permission.
