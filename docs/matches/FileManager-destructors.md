# FileManager destructor variants

The selected Miami Thumb functions are `_ZN11FileManagerD1Ev` at `0x28201d` and `_ZN11FileManagerD2Ev` at `0x281fad`. Each has a distinct 112-byte retail extent and its own original compiler section. The installed 170-unit retail record reproduced both original compiler sections and the canonical stock linked ELF. All 224 selected code bytes match retail at their original addresses.

## Source and ABI

The [reconstruction](../../src/game/persistence/FileManagerDestructors.cpp) adapts `src/game/persistence/FileManager.cpp:164–173` and `FileManager.h` from West Coast Hustle commit `69988911f45f44aa0abe5305ed57be7161e1d984`. Both WCH symbols alias one 92-byte Thumb extent at `0x2d394d`. The retained WCH compiler section and linked retail match were checked under both names. The source adaptation retains the [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt).

Fresh Miami Ghidra MCP on the pinned ELF corroborates both 112-byte spans, 51 instructions per variant, incoming references and all six local conditional branches and five direct Thumb calls per body. Each destructor loops over 8-byte entries, releases both name arrays and clears their pointers. It then releases the entry array, clears its pointer, invokes the index's scalar deallocator unconditionally, and releases and clears the resource array at receiver offset +8. The language destructor supplies the ARM C++ ABI return of the receiver. D1 has one local caller, `FileManager::Destroy`, which separately frees the receiver. D2 has only its exported-entry reference.

Both bodies access the index pointer at +0 and the resources pointer at +8. The related queries, constructors, initializers and resource load/unload routines corroborate the signed index count, the two entry fields, the 12-byte allocation for the manager and the 16-byte resource state records. The field at receiver offset +4 and class details beyond the observed storage remain unresolved. The existing index query unit and this destructor unit each use isolated declarations for their measured storage. The singleton GOT entry and its uninitialized storage belong to the caller, and the destructor bodies directly access no globals or vtables.

The private GCC input and canonical source are byte-identical at 1,285 bytes with SHA-256 `deaba26cb625f9e8e5eaed0fbb893f6ec6a26fdf66999b3d676ef428f65c8567`. The source already had LF line endings and one final LF, and its basename is unchanged.

## Original object and default verification

The GCC 4.4.0 probe with the configured Thumb/PIC flags produced two distinct 112-byte sections. Each section contains five canonical Thumb relocations at offsets 32, 52, 76, 86 and 96. The four array calls bind to the native 10-byte `_ZdaPv` at `0x281419`, and the scalar call binds to the native 10-byte `_ZdlPv` at `0x281425`. All 92 non-relocation bytes per body match, including the four clear stores.

The first private link runner stopped after the assembler exited cleanly. It expected a different flag value from the default assembler's EABI4 declaration object. The original stop receipt and streams are retained. A separate offline check verified the original 602-byte EABI4 object and its two typed Thumb ABS symbols, zero relocations and zero allocated bytes. The subsequent LD-only continuation reused that object and the untouched GCC object. Both sections have sole GCC object ownership in the custom link map, and the explicit program-header script places them in one exact 224-byte RX interval.

One separately reviewed LD-only invocation used the existing default `tools.build.link_object` script and exact input order with the same two objects. The stock output has the same two section payloads and symbol metadata. Its RX file span also includes the ELF and program headers and 3,896 zero bytes before the first section. The GNU stack header has zero file and memory extents. The custom and stock ELFs differ in their program-header metadata and have distinct file hashes. No dedicated production verification profile is required.

| Artifact | SHA-256 |
| --- | --- |
| Original GCC object, 1,484 bytes | `23fc7456f65dac88b50369f95f6e3ecbd28b585071aa1da63f795145b122b611` |
| Retained EABI4 binding object, 602 bytes | `cf441ac682fb613f1102ba4db56d03f22d438e6a93f3ff543ab9f0196f3430e4` |
| Custom linked ELF, 5,003 bytes | `68aed77cb7773de0e3c8c0ce2e15f101a4d3d2c40977167f74e46c10bcd5f2a0` |
| Canonical stock linked ELF, 5,003 bytes | `960a5fa449b08d26b0115c2e3715344dd84be36b4f3db5680647a5ad24d74d89` |
| D1 retail and linked body | `8087aded7fcbf59716cdce431a3209e05dc08a06c53cb38dd8997667ffc7989d` |
| D2 retail and linked body | `21685f58bddedc35d4fb46fce6a06069085b31e5a4e0806ecf85727efd085309` |

## Installed record and Objdiff

The 170-unit retail record exited zero. Its preservation audit verified the 244 configured symbol records, retained all 161 previously published units, and confirmed whole-file reproduction of the original 1,484-byte GCC object and the 5,003-byte stock linked ELF. The record log reported:

```text
OK _ZN11FileManagerD1Ev: 112 bytes at 0x28201d (object relocations validated; linked bytes exact)
OK _ZN11FileManagerD2Ev: 112 bytes at 0x281fad (object relocations validated; linked bytes exact)
```

Two Objdiff 3.8.1 invocations used the installed original GCC object and stock linked ELF directly against the installed retail target. The target contains the two complete Thumb extents with a canonical `$t` mapping at each section start. Each raw D1 and D2 function scored 99.5098% on both sides, with 46 equal instructions and five call-argument differences at the original `R_ARM_THM_PC22` relocations with implicit addend -4. The linked D1 and D2 functions both scored 100% on both sides. Every linked comparison covered all 51 decoded instructions and all 112 bytes per function, with reciprocal symbol pairing. Both processes exited zero, reached zero active Job processes with signalled drivers, and retained all 157 postflight input pins.

| Installed proof or diagnostic artifact | SHA-256 |
| --- | --- |
| Retail record completion receipt | `49975294d75b6bbc51e884bce3c9441c925b5f1a9f95113e3a9f5c7b175c2726` |
| Record preservation proof | `8dc52d4bcf02775c6344ca4ac4ee289b51c32738562d99325bd66a9ac5499fe9` |
| Installed record report | `94f236341319d643ef40770e9aa040e714f5e6b42dc1dc910de36f2454bd731d` |
| Installed diagnostic retail target | `4bfce3bb798a971d34ad14db38cc27f600fcbf95480e4544479876a276af7e6b` |
| Raw Objdiff report | `70ec810895fd122fb543b6ecf925da7d28b6477744a29bed1a2d83a2282c1b7c` |
| Linked Objdiff report | `0a02465bf9b37b38086b3e0acb67f2bfd4406fc3ae8edfbfb9e630632540b5cd` |
| Objdiff terminal receipt | `2db6c3e27f10d7d1c3b947378ccfdff70db8956514a491d6a8b633c9880bd7f6` |
| Independent actual Objdiff review | `649adc10a0fe496f23482a77428b4a418e091515aee371e646cb27e87c231947` |

The attribution scope covers two distinct Miami functions and 224 game-code bytes. Native helper bodies, declaration objects, diagnostic targets and file padding earn zero attribution. Complete-unit credit is zero.
