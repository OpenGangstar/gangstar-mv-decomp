# MenuManager constructors

The private original-address link reproduces both complete 280-byte MenuManager constructors in the pinned Miami library. The two symbols are separate Thumb extents in this build.

| Symbol | ELF Thumb value | Complete retail interval | Linked and retail SHA-256 |
| --- | --- | --- | --- |
| `_ZN11MenuManagerC1Ev` | `0x355dc5` | `[0x355dc4, 0x355edc)` | `1b685031c7e1596ddc1a5a528989c4c53904b7d571ae49fdb69340a99a974d48` |
| `_ZN11MenuManagerC2Ev` | `0x355fc1` | `[0x355fc0, 0x3560d8)` | `02a8974bbc94ad580f128518b295dc83a837a6c40cf75ae374a7f11a97ae2f0d` |

## Retail analysis

Ghidra MCP provided both full memory spans, disassemblies, signatures, call graphs, and per-instruction references. The loaded entry addresses are `0x365dc4` and `0x365fc0`, with image bias `0x10000`. Each span contains 127 modeled instructions covering the first 262 bytes, one Thumb alignment halfword at +0x106, and four words mapped as data at +0x108. The pinned ELF memory agrees with both MCP reads. The ELF has zero dynamic relocations in the selected spans.

The selected bodies take the receiver in r0 and return it in r0 under the ARM C++ constructor ABI. The C1 call site is the direct Thumb call at `0x355f06` in `MenuManager::getInstance()`. Ghidra records an external-entry reference and zero modeled callers for C2. The singleton is a 520-byte ELF object at `0xaa8768`, with a four-byte guard at `0xaa8764`. Both are in NOBITS storage. The captured singleton path acquires the guard, calls C1, releases the guard and registers D1 via `__aeabi_atexit`. Related destructor and accessor observations support the interpreted buffer, widget storage and scalar offsets.

| Load offset | Literal offset | Value | Use |
| --- | --- | --- | --- |
| +0x02 | +0x108 | C1 `0x0031ddb8`, C2 `0x0031dbbc` | The ADD at +0x08 uses its architectural PC at +0x0c to derive GOT origin `0x673b88`. |
| +0x04 | +0x10c | `0x00002a20` | The indexed load at +0x0a selects GOT slot `0x6765a8`. |
| +0x1a | +0x110 | `0x3c23d70a` | Binary32 `0.01f`, written at receiver+64. |
| +0x8e | +0x114 | `0x000001db` | Offset of the byte set to 1 at receiver+475. |

The GOT slot's original word is `0x650290`. Its `R_ARM_RELATIVE` relocation yields `0x660290` in Ghidra's loaded image. The constructor installs the vtable address point `0x650298` at receiver+0. The 16-byte `_ZTV11MenuManager` object at `0x650290` has SHA-256 `c3339c21004808985cb8e782c38eda572ca24415d72fb0d156bd7da497c17cfa`. Its two leading words are zero. The two relocated Thumb entries point to D1 at `0x35697d` and D0 at `0x3569d9`.

All eight BLX sites reach the 12-byte ARM `memset` PLT entry at `0x27e958`, SHA-256 `83b87b0adab8b8c6d639a857244eeecd5d224a5327082b1c241ec071f8469eaa`. Its instructions select GOT slot `0x673d68`, joined by `R_ARM_JUMP_SLOT` to the undefined dynamic `memset` import. The pinned API 8 `libc.so` supplies the definition. The four calls in each constructor take these destinations, byte values, and lengths in order.

| Function offset | Receiver offset | Fill argument | Bytes |
| --- | ---: | ---: | ---: |
| +0xd6 | 376 | 0 | 92 |
| +0xe4 | 192 | -2 | 92 |
| +0xf2 | 284 | 0 | 92 |
| +0xfe | 160 | -1 | 16 |

The byte fill at +192 gives each of the 23 text IDs the four-byte pattern `0xfefefefe`. Text pointers begin at +284. Four 16-byte entries start at +96 and clear their fields in order +4, +0, +8, +12. The three widget-storage words begin at +488. The constructor leaves inferred padding and unknown holes in the 520-byte view untouched. The full original member types and general class alignment remain provisional.

## West Coast Hustle source

The WCH catalogue marks both constructors at Thumb `0x2e477d` as matched aliases of the same 280-byte extent `[0x2e477c, 0x2e4894)`. Its SHA-256 is `145053ac1cf0bc7abb4f2d1c63971fef529c84be8cb03c36bd9f757231b82e84`. The source lead is WCH commit `69988911f45f44aa0abe5305ed57be7161e1d984`, `src/game/ui/MenuManager.cpp:544–574`, selected by `config/matches/menu-manager-helpers.json`. The constructor starts at line 561. The source blob is `2640ecfc37835a7fcaf40c830b7bd012a4730f26`, SHA-256 `e3ffa48ceb9012225263f2dccbe65349e671e25a28dce74bde28491b1c8542c4`. The associated header `src/game/hud/MenuManager.h` has blob `58193252e5d6f170073e126aaecc9446865e8ee0` and SHA-256 `86a0b967977dc9c3983247fba7cdb4596d4055dd325d3c6323197acfd83997c3`. The licence remains in [WCH-LICENSE.txt](../../src/game/rendering/WCH-LICENSE.txt).

The transfer preserves the observed member-initialization and fill order while adapting the WCH 17-element data arrays, buffer flags, and other initial values to Miami's observed storage and 23-element arrays. The shared WCH constructor extent and the two separate Miami extents have distinct byte fingerprints. The Miami [constructor source](../../src/game/ui/MenuManagerConstructors.cpp) uses an isolated declaration and an out-of-line virtual destructor declaration as its key function, letting GCC emit the vptr assignment. The existing accessor translation unit uses a separate partial declaration. Their declarations require reconciliation before use in a combined C++ library. The isolated build verifies the two constructors, while the complete class ABI and original RTTI/build choices remain provisional.

## Original compiler object and normal link

One GCC 4.4.0 Thumb PIC compile exited 0 with empty stdout and stderr. The unchanged 1,920-byte object has SHA-256 `6f2ae83f42a6e453281587c6b00a31a1bc0e63b922a5761e6c9ca3cef68c2145`. GCC emitted separate global C1/C2 sections. Each agrees with 256 retail bytes outside its six relocation slots. The original relocation checker validates all twelve REL records, including instruction locations, symbol identities, and implicit addends.

| Offsets per constructor | Relocation | Target | Implicit addend |
| --- | --- | --- | ---: |
| +0xd6, +0xe4, +0xf2, +0xfe | `R_ARM_THM_CALL` (10) | `memset` | -4 |
| +0x108 | `R_ARM_GOTPC` (25) | `_GLOBAL_OFFSET_TABLE_` | 252 |
| +0x10c | `R_ARM_GOT_BREL` (26) | `_ZTV11MenuManager` | 0 |

The ordinary shared link consumed the unchanged compiler object, two ordinary seed objects, zero-allocation early and late metadata, and the genuine NDK API 8 DSOs. The ordered libraries are `libc.so`, `libGLESv2.so`, `libGLESv1_CM.so`, `libstdc++.so`, `libm.so`, `libdl.so`, and `liblog.so`. The map attributes each complete constructor section to its original compiler input section. The context audit checked eleven allocated section fingerprints, five file-backed load segments, the complete retail GOT and PLT bytes, 3,497 GOT relocations, 3,194 slot-ordered named bindings, 303 PLT imports and 310 ordered dynamic imports. The external vtable appears as typed absolute object metadata. Backed load segments carry no vtable payload. Both position-dependent GOT words and all eight PLT calls resolve correctly in the linked output.

| Actual diagnostic | Exit | Result |
| --- | ---: | --- |
| Raw compiler object | 1 | `Unsupported ARM implicit relocation 25`. The raw score is `null`. |
| Byte-preserving linked view against independent retail reference | 0 | 100% for each symbol on both sides. |

The raw diagnostic's stderr was 224 bytes. The independent retail reference and linked diagnostic view each preserve exactly 560 selected bytes, with matching mapping and section boundaries. The actual linked CLI report SHA-256 is `2368de57ea9591c1557e84e7be6e6f214e22c0ac58d5ec5a1a895cfe9dd2ac89`. These diagnostics supplement the complete original-address byte comparison.

| Private evidence | SHA-256 |
| --- | --- |
| Selected Ghidra capture | `9fb7a7bd73291b260ab717162dc3d369b3a0e32d05aee6d18aa5204977e2ccff` |
| Related Ghidra capture | `d2542eb326c81d65f2aabeb0848646cdab81a7c2f08ae0a5124f4e7346a12fec` |
| Original compiler object audit | `9cd7f0c66ad5c75233bee4a20261098a3d881f7dd802f729ae4a7ffd5764d8e0` |
| Private normal linked ELF | `9ea8e43926e014faffc3c6fe6efd142350aef9b26fb47d7fffd7543cc344c013` |
| Normal proof | `5f0e1443272b3f3aac3a51fbc5ab36408855f72e5f2306ffd0e6864140ca710f` |
| Independent normal audit | `206badd149ad0c07158f76a69a8f5e4426dd00e9179726ff1a9ca5d2f8da6db4` |
| Raw objdiff stderr | `1991a494781fc6a0d0b1fe34ae6b332763669f2e383dced934ee9e3af367d68f` |

## Production verification

The closed `miami_menu_manager_ctor_v1` profile registers only this constructor pair, the genuine `memset` binding, and the external vtable descriptor. The proposal pins [the context record](../../config/android-arm-menu-manager-ctor-context.json) at SHA-256 `5af9f0e36da57f7cb017841ff8c8bf72928ab326f75a80adfa6e062ca44843dc` and the constructor source at SHA-256 `cbbf0858d6c2e9784cabfc82d30134208bb743da19c97a262fe80b5be49ae474`. Production regenerates the seed and metadata objects from pinned sources and validates the original object before the normal link. It emits the byte-preserving objdiff view after verifying the complete linked extents.

The canonical 145-unit retail record and rebuild, installed retail-free replay, and production diagnostics are pending in the integration batch based on main `31d2a4353d52bba9b3def8c97fe0b2a5eff320b9`. The private proof establishes the two exact linked extents on its retained inputs. The eligible increment after production verification is two functions and 560 UI code bytes. The vtable binding, loader tables, seed code, metadata, library imports, alignment and literal data as separate data records, and diagnostic artifacts earn zero additional credit.

## Local 145-unit production checkpoint

The pending status above records the earlier private-link checkpoint.

The full retail record and rebuild verified the two 280-byte constructor extents
at their original addresses.
The installed retail-free replay reproduced this unit's compiler object,
normal linked ELF and diagnostic view. Its production linked ELF has
SHA-256 `9ea8e43926e014faffc3c6fe6efd142350aef9b26fb47d7fffd7543cc344c013`.

The production raw objdiff exited 1 on ARM implicit relocation 25 and
left the score `null`. The corresponding production linked report
scored 100% on both sides for every selected extent in this unit.
Its SHA-256 is `d54f8983bc55be512b88ff63346f2f6d9e6dd81c4af7fff75e4f8f1a7448786e`.

Local database credit for this unit is 560 game-code bytes.
The isolated class declaration and the separate accessor declaration still require reconciliation for a combined C++ library. The [batch checkpoint](../MATCHES.md#reviewed-contexts-local-production-checkpoint)
records the common receipt hashes and outstanding publication gates.

## ByteMatch source view

The ByteMatch parser at `37153b5d1b30531d4410d5a595592080962ce883`
rejects periods in the constructor’s initializer list. The source spells
the two float literals as `5e-1f` and `1e-2f`, preserving the values of
`0.5f` and `0.01f`. A local run of that parser extracts C++ lines 107–121
for both C1 and C2. Each query uses the same source definition.

A coordinator GCC 4.4.0 compile with the accepted flags reproduced the
entire 1,920-byte compiler object byte for byte. Its SHA-256 is
`6f2ae83f42a6e453281587c6b00a31a1bc0e63b922a5761e6c9ca3cef68c2145`.
This source-view repair adds zero match credit. Live source delivery
remains pending ingestion and verification of the repair.
