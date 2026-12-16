# TECNO Spark 20 KJ5 — device support dossier

## Confirmed from the owner's device reports

| Property | Reported value |
|---|---|
| Product model | TECNO KJ5 |
| Product device | TECNO-KJ5 |
| Product name | KJ5-OP |
| Vendor device | TECNO-KJ5 |
| Android release | 13 |
| SDK | 33 |
| CPU ABI | arm64-v8a (also armeabi-v7a, armeabi) |
| Hardware string | mt6768 |
| Treble | true |
| VNDK version | 31 |
| Dynamic partitions | true |
| A/B update property | true |
| Current slot suffix | _b |
| Verified Boot state | green |
| Bootloader locked property | 1 |
| Incremental build | 250908V2083 |
| Display build ID | KJ5-H6931ABCDEFGHI-T-OP-250908V2083 |
| Build fingerprint | TECNO/KJ5-OP/TECNO-KJ5:13/TP1A.220624.014/250908V2083:user/release-keys |

These values were copied from Termux `getprop` output supplied during the project discussion. They have not been independently validated against factory documentation.

## Important unknowns

- Exact SoC variant and board configuration; `mt6768` alone is not a complete board identity.
- Exact partition map, sizes, filesystem types, and logical partition metadata.
- Whether the bootloader offers an authorized unlock path for this exact regional build.
- KJ5 kernel source, kernel config, device tree (DTB/DTBO), and matching vendor modules.
- Vendor interface compatibility and required proprietary components.
- Whether DSU is exposed and enabled by this firmware.
- Whether any public device tree/recovery/ROM project targets this exact KJ5-OP V2083 build.
- A verified stock firmware package and tested restoration procedure.

## Compatibility rule

ARM64 + Treble + VNDK 31 do **not** establish that an arbitrary GSI or another phone's ROM is compatible. Device-specific boot, vendor, kernel, camera, modem, audio, display, and power support must be validated.

## Evidence to collect next

1. Official TECNO/Carlcare confirmation of bootloader policy for KJ5-OP V2083.
2. Official or otherwise verifiable stock firmware package, including checksum and exact build match.
3. Public KJ5 kernel source and device configuration, if available.
4. Read-only bootloader capability information obtained through an authorized connection.
5. Documented successful tests from owners using the same KJ5 variant and firmware revision.
