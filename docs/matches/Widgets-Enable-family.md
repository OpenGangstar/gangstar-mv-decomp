# Widgets Enable family

The three selected Miami UI methods have separate Thumb entries. Each was verified across its complete native function extent. The WCH addresses identify the source precedents.

| Method | Miami Thumb address | WCH Thumb address | Bytes | Instruction rows | Raw Objdiff, both sides | Linked Objdiff, both sides |
| --- | --- | --- | ---: | ---: | ---: | ---: |
| `Widgets::Statistics::Enable()` | `0x362bdd` | `0x2ed0f1` | 26 | 11 | 99.09091% | 100% |
| `Widgets::Achievements::Enable()` | `0x362bf9` | `0x2ed10d` | 16 | 6 | 98.333336% | 100% |
| `Widgets::About::Enable()` | `0x362c09` | `0x2ed11d` | 26 | 11 | 99.09091% | 100% |

## Source and partial layout

The [reconstruction](../../src/game/ui/WidgetEnableFamily.cpp) adapts `src/game/ui/MenuWidget.cpp` lines 744–755 and 1443–1448, `WidgetDialog.h` and `RenderFX.h` from West Coast Hustle commit `69988911f45f44aa0abe5305ed57be7161e1d984`. The [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt) is retained. The pinned local WCH retail ELF, matched manifest, compiler object, linked ELF and map establish all three WCH source leads. WCH MCP was unavailable during this comparison.

Fresh Miami Ghidra MCP at image base `0x10000` supplied all 68 selected bytes, full instruction listings and direct-call references. Native table pointers at vtable address point +12 identify all three overrides. On-disk RELATIVE relocation joins corroborate the table xrefs. The wrappers directly access no globals or strings. Base Enable uses `btn` to find and enable matching child controls and sets receiver byte +17.

Statistics calls the base Enable, copies the word at +96 to +20 and restarts the animation at +36. Achievements calls the base Enable and its own nonvirtual Reset. The separately verified Reset extent copies +140 to +20 and restarts the animation at +40. About calls the base Enable, clears the word at +20 and restarts the animation at +44. RenderFX is at receiver +8. The two wrappers that call GotoFrame pass frame 0 and `true`. Constructor and related UI evidence supports these offsets. The complete classes, uncertain fields and runtime animation type remain provisional. The translation unit uses isolated layout declarations and emits no vtable or helper code.

The WCH and Miami pairs have corresponding straight-line control flow and call roles. Outside the two direct BL instructions per function, Statistics agrees on 18 of 18 bytes, Achievements on 8 of 8, and About on 17 of 18. About's animation field moves from +36 in WCH to +44 in Miami. The byte at instruction offset +14 encodes that difference.

## Original object, ordinary link and Objdiff

The 2,593-byte source is identical to the private GCC 4.4.0 input, SHA-256 `505f0367ea6dbdb1291d3d46fec031285b865ff585b2c63cd14602e001c7ace2`. The compile exited zero with empty streams. The original compiler object has 44 fixed bytes and six canonical `R_ARM_THM_PC22` relocations with implicit addend -4. All three bodies call `MenuWidget::Enable()` at +4. Statistics and About call `RenderFX::GotoFrame(gameswf::character*, int, bool)` at +20. Achievements calls its Reset at +10.

The ordinary link used the existing default build path and the unchanged GCC object. Its stock binding object declares the native Thumb destinations `0x362b99` (68-byte Enable), `0x3b0a0d` (60-byte GotoFrame) and `0x35eec9` (24-byte Reset). The binding contributes zero allocated payload. The linked ELF reproduced all 68 function bytes at their original addresses and resolved all six calls. The Statistics and About code sections each include a `c046` alignment halfword beyond their 26-byte function symbol. Those four bytes were verified separately and are excluded from attribution and instruction coverage.

Objdiff compared the untouched original and the normal linked ELF with the same stock retail reference. Each raw result had two call-relocation argument differences. Statistics and About each had nine equal rows, and Achievements had four. Every linked instruction row agreed. Reciprocal function scores and report widths covered all 28 rows and 68 bytes in each direction. All reference preparation and comparison stages exited zero and reached zero active Job processes with signalled drivers. The independent review verified all 91 input pins and 32 output pins.

| Private artifact | SHA-256 |
| --- | --- |
| Original GCC object, 1,648 bytes | `cf27797d471442c2900c9e090ca3f8a17b44ee3b5238804eefee58b32a2e7a0a` |
| Stock linked ELF, 4,176 bytes | `77f577f1d29d2fb62af3871325d7443e3d70b0bec1b06ac7f5963c324459c5bb` |
| Stock binding object, 710 bytes | `4608d9d92b4132670bc27a12bc18d0a4f80c14abc3eaf4ec5fcaec49325862d7` |
| Stock retail reference | `433348f2f80c0447c70beb97e51750cb3275a1ee8f9946a4854bc27f5e2396a9` |
| Raw Objdiff report | `bae804a4cd1f33d31f3763869dff3903a5fc9b140879e13c2e74879a03369cc3` |
| Linked Objdiff report | `1e86424757451c6d257b9309be0a3bd44090d2004ea08c2beded54c3fb34b10f` |
| Completed Objdiff terminal receipt | `dfe62e48934457c5e387b5490019748b271005f3944340221cc2e80731e643a2` |
| Independent actual Objdiff review | `06c3f4108130dacf44dd50e7747610772a744af1053119848cbbe11ec11cd206` |

The proposal carries zero match credit pending the canonical retail record, whole-artifact reproduction and rebuild gates. Its scope is three Miami functions and 68 game-code bytes. Native callees, vtables, alignment, and complete translation units carry zero credit.
