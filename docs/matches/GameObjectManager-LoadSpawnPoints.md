# GameObjectManager::LoadSpawnPoints

The isolated Miami `GameObjectManager::LoadSpawnPoints(char const*)` reconstruction matches all 224 bytes in its private ordinary GNU link. The Thumb symbol `_ZN17GameObjectManager15LoadSpawnPointsEPKc` is at `0x29f029`, with the complete mapped extent at `[0x29f028, 0x29f108)`. The extent contains 198 instruction bytes, a two-byte alignment NOP, and six four-byte literal words. Its SHA-256 is `861d5abb579c89a570434dd3cb0b61b429c5a9b8d0b8d80625f97646db6bec59`.

## WCH provenance and Miami behavior

The [isolated C++ source](../../src/game/world/GameObjectManagerLoadSpawnPoints.cpp) adapts the matched WCH implementation in `src/game/world/GameObjectManager.cpp`, lines 456 through 467, at `69988911f45f44aa0abe5305ed57be7161e1d984`. The WCH Thumb function is at `0x315c61`. Its independently compared 224-byte linked and retail span has SHA-256 `9bcb5ac1a0dd5fbf2c764e6ae1c1087631160101ce5a3af02b22e6c96be2a783`. The adapted partial declarations draw on WCH `GameObjectManager.h`, `ResStream.h`, `BufferStream.h`, `DataStream.h`, and `Stream.h` from the same commit. [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt)

Both implementations read a signed record count and the length of each record, then seek to the declared record boundary if the current position differs. WCH passes endian mode 1 and dispatches tag 9. Miami passes mode 0, which disables byte swapping in the pinned little-endian constructor, and dispatches tags 12 and 13. The Miami dispatch callee identifies them as `SpawnPoint` and `SpawnZone`. The caller reads its filename from `WorldDescriptor+4` in `World::AddFromDescriptor`. The selected function calls `LoadGameObject` directly and ignores its result.

The wrapper starts at final `sp+4` and the resource stream at `sp+0x14`. The measured stack positions support the 16-byte wrapper and 1,056-byte resource stream used by the reconstruction. The wrapper uses a non-owning stream pointer, and its inlined cleanup restores the `Stream` address point before `ResStream` destruction. `ResStream` construction writes byte `0x41d`. The meaning of that byte, the complete manager and stream class identities, and the original unwind settings remain unresolved. The local declarations are scoped to this isolated translation unit. The production source SHA-256 `96ee1d18602516e3d29163d567b69941912910d08be36996543607e9d9d10c60` differs from the private source SHA-256 `78e6372a4dde1b2abd47a191a43303ca1c9c9e6a2329513bea318a91199e6e78` by normalization of the final line ending.

## Primary evidence and private verification

The Miami retail ELF SHA-256 is `ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`. The read-only Ghidra research recorded 270 responses across the selected, related, and data captures, using image base `0x10000`. The full selected span, 15 complete related Thumb extents, and the ARM failure PLT stub were independently checked against the ELF. The production handoff also recaptured the program identity, `0x2af028` function, complete 224-byte memory range, and 88-instruction disassembly. That four-response capture has SHA-256 `85fb50a6454ce404bca312114a64b7f698c2a7fa5357d3eb1fa93b67229be098`.

GCC 4.4.0 produced the untouched 1,856-byte original object at SHA-256 `15423a1cdea772f33997b203647bc5cc81b5184628c7d82a0bbc0f3db518385f`. Its 168 bytes outside the 14 canonical REL words agree with retail. The Thumb calls at offsets 52, 62, 68, 82, 96, 108, 116, 124, 138 and 156 resolve to eight defined Thumb dependencies. The offset-194 call resolves directly to ARM `__stack_chk_fail` through its actual `0x27e850` PLT entry and `0x673d10` `JUMP_SLOT`. The remaining three REL words establish these bindings.

| Offset | Original relocation | Verified linked identity |
| ---: | --- | --- |
| 200 | `R_ARM_BASE_PREL`, addend 176 | GOT origin `0x673b88` |
| 204 | `R_ARM_GOT_BREL`, addend 0 | Undefined object `__stack_chk_guard` and `GLOB_DAT` at `0x676a50` |
| 216 | `R_ARM_GOT_BREL`, addend 0 | `RELATIVE` slot `0x675ed0` for `_ZTV6Stream` at `0x651610` |

The frame reserves `0x43c` bytes and stores the stack guard word at final `sp+0x434`. The inline cleanup uses the restored virtual address point at `_ZTV6Stream+8`. The isolated link verifies the typed binding and the dependent retail vtable bytes and relocation identities. It allocates only the compiler-owned selected code and the documented context sections. The map identifies the original compiler object as the sole owner of the selected span.

The preserved private link verified the complete 14,000-byte GOT and 3,656-byte PLT with 3,497 relocation records, 310 dynamic imports, and 3,194 named GOT joins. Its linked ELF SHA-256 is `e60bb60d67d2217ebd1ac838d8dbad387911fb07d977233d845e27d1ddc8de39`. The independent link review SHA-256 is `55ec2a66d4701bee4ed87dea8b819a8dc3670b4ea26c1aa6b88010ba17c79ca0`.

Actual Objdiff rejected the untouched original object with `Unsupported ARM implicit relocation 25` and exited 1. The raw score is `null`. Separate selected-byte views from the normal linked ELF and the retail ELF scored 100% on both sides. The linked diagnostic report SHA-256 is `3455d2a9d7ff03e3ea905da17eb7770f75b9e1a164423c30aaea1f36ed382978`. The independent diagnostic review SHA-256 is `461da47e0c97e267febef576d229e9db07b6e5daa6c89ee504631d6c328c8d25`.

## Installed production record

The `game-object-manager-load-spawn-points` unit passed the full retail record and rebuild under the closed `miami-load-spawn-points-v1` profile. Production uses the canonical LF source with SHA-256 `96ee1d18602516e3d29163d567b69941912910d08be36996543607e9d9d10c60`. The 1,856-byte original compiler object and complete normal linked ELF are byte-identical to the private artifacts, at SHA-256 `15423a1cdea772f33997b203647bc5cc81b5184628c7d82a0bbc0f3db518385f` and `e60bb60d67d2217ebd1ac838d8dbad387911fb07d977233d845e27d1ddc8de39`. The independent live record review has SHA-256 `28275468ca4f9c9ee8682df9c0b8b9afaceaafa9e8c9bbc0e4ea8ad96d41a13f`.

The record and rebuild emitted byte-identical reports with SHA-256 `0da12d820d4c5ab36e9d6cbda57e1b2bf0b98b89c320b01037ff6a197cd198b4`. All 149 predecessor unit specifications and evidence records were preserved. The catalogue still assigns exactly one owner to each of its 8,045 function identities. Ownership stayed the same for the 8,044 other functions, including all 214 previously matched functions. The build has 150 configured compiler units, and the report has 440 groups. It records 215 matched game functions, 22,704 matched code bytes, 256 matched data bytes, and zero complete units. The Windows record and rebuild retried two and one Cygwin `vfork` failures respectively with identical command arguments. The successful reports and reviewed selected artifacts match exactly.

A fresh installed replay forbade opening `libGangster2.so` and verified the one selected 224-byte function in ten successful native calls out of ten attempts. Its proof has SHA-256 `d2335f9d9ebf4e11290df2bab2abc1591069c0eca7f27fc21106383235eac31b`. The replay compiler object and linked ELF have the same hashes as the live record. The selected function adds 224 game code bytes. The dependency context, including the GOT, PLT and Stream vtable binding, carries zero separate code, data, or complete-unit credit.

The full suite passed 645 tests with zero skips, errors, or failures. All 28 native calls succeeded. The first suite run found a stale ownership expectation that counted 41 functions in the old manager group instead of 40 after the new unit claimed `LoadSpawnPoints`. The rerun passed after updating the expected progress and ownership values. The passing suite summary has SHA-256 `d8ece47774f7ba18a389794ff73c719e1abcdd7370a36a72f4014fe3f53c22a9`.
