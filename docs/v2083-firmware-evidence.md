# KJ5-OP V2083 firmware evidence review

**Target reported by owner:** TECNO Spark 20 KJ5-OP, Android 13 / SDK 33, build `KJ5-H6931ABCDEFGHI-T-OP-250908V2083`.

**Disposition:** the exact build is corroborated by multiple third-party firmware/OTA indexes, but no authoritative TECNO firmware package, cryptographic checksum, or provenance chain has been verified. This is identification evidence only, not authorization to download, unpack, restore, or flash firmware.

## Evidence found

### OTA metadata index

The third-party OTAChecker device index lists separate KJ5-OP and KJ5-IN tracks. It lists KJ5-OP build `250908V2083` as Android 13 and identifies a 2025-09-08 incremental transition from `250722V2072` to `250908V2083`.

A separate OTAChecker record for OTA #1886 reports the KJ5-OP postcondition fingerprint:

```text
TECNO/KJ5-OP/TECNO-KJ5:13/TP1A.220624.014/250908V2083:user/release-keys
```

This agrees with the owner's reported product variant, Android release, platform build ID, and incremental build.

**Important limitation:** the same OTA record contains partition-state entries with other build identities, including a generic ARM64 boot entry and different product/system component build identifiers. These third-party metadata fields are not a reliable substitute for the exact stock firmware package or a partition map. Do not infer boot layout, partition names, sizes, or image compatibility from this record.

### Factory firmware index

A third-party firmware catalog lists a factory-image entry named `KJ5-H6931ABCDEFGHI-T-OP-250908V2083`, describes it as Android 13, and reports an archive size of approximately 4.97 GB.

This is useful as a lead that a package with the matching name may be indexed publicly. It does **not** establish that the package is an unmodified TECNO release, that its contents match the phone, that its download is safe, or that its checksum/signature is valid. No package was downloaded or inspected and no checksum was verified.

### Variant separation

The OTAChecker index separately labels KJ5-OP and KJ5-IN. Its later `250908V2083 → 260112V2115` listing is associated with KJ5-IN, not established as an update for KJ5-OP. The shared KJ5 codename and incremental string do not make these variants interchangeable.

Do not use KJ5-IN packages, OTA metadata, or partition artifacts to fill gaps in KJ5-OP evidence.

## Evidence quality matrix

| Question | Current evidence | Status |
|---|---|---|
| Does the reported V2083 fingerprint exist in a public OTA index? | Exact KJ5-OP postcondition fingerprint in OTA #1886 | Corroborated by third-party metadata |
| Is KJ5-OP distinct from KJ5-IN? | Separate product tracks in OTA index | Corroborated by third-party metadata |
| Is a matching full factory package indexed? | Third-party catalog lists matching filename and approximate size | Lead only; authenticity not verified |
| Is the package an authoritative TECNO release? | No official source/provenance chain established | Unknown |
| Is its SHA-256 verified? | No trusted checksum verified | No |
| Is its partition map known? | OTA metadata has mixed component build identities | No |
| Does it prove kernel/DTB/DTBO compatibility? | No matching artifact hashes or source provenance | No |
| Does it establish a safe restoration procedure? | No validated procedure | No |

## Required next evidence

1. Obtain firmware provenance from TECNO or an authorized service/support channel for the exact KJ5-OP V2083 build.
2. Verify a vendor-published or otherwise trusted SHA-256/signature for the exact package before treating it as a source artifact.
3. Establish that the package is for product KJ5-OP, not KJ5-IN or KJ5n.
4. Have qualified reviewers inspect package metadata offline and document exact partition and boot-image metadata without writing anything to the phone.
5. Match kernel release, kernel configuration, DTB/DTBO, vendor modules, and vendor files to the same firmware build.
6. Keep the official bootloader policy and a verified restoration route as independent gates.

## Safety and handling decision

- No firmware archive or OTA payload was downloaded, unpacked, executed, or verified.
- No checksum is claimed.
- No partition names, sizes, or boot layout are inferred from OTA metadata.
- No flashing, bootloader change, or device-side test is authorized by this research.
- The KambaOS integration status remains blocked pending authoritative provenance, exact variant matching, and independent technical review.

## References

- [OTAChecker KJ5 device index](https://otachecker.com/device/TECNO/TECNO-KJ5)
- [OTAChecker OTA #1886: KJ5-OP V2072 to V2083](https://otachecker.com/ota/1886/TECNO-KJ5-250722V2072-to-250908V2083)
- [OTAChecker OTA #9719: V2083 to V2115, listed as KJ5-IN](https://otachecker.com/ota/9719/TECNO-KJ5-250908V2083-to-260112V2115)
- [FWAtlas TECNO Spark 20 firmware index](https://fwatlas.com/tecno/spark-20)

All OTA and firmware catalog observations above are third-party index data, not direct TECNO confirmation.
