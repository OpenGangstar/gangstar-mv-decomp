# HitWarning destructors

| Miami entry | Mode | Native symbol value | Selected bytes | Retail SHA-256 |
| --- | --- | --- | ---: | --- |
| `_ZThn4_N10HitWarningD1Ev` | ARM | `0x2ba684` | 20 | `046c33998f2a539209cef0a3a9eda134ffac2204b1c1b8d5db01eaba5248334a` |
| `_ZN10HitWarningD1Ev` | Thumb | `0x2ba699` | 44 | `ead6b7b2cd98041ce235a977987d5c5b6d471fd285a9fec621235b3862485390` |
| `_ZThn4_N10HitWarningD0Ev` | ARM | `0x2ba6c4` | 20 | `046c33998f2a539209cef0a3a9eda134ffac2204b1c1b8d5db01eaba5248334a` |
| `_ZN10HitWarningD0Ev` | Thumb | `0x2ba6d9` | 18 | `0e80e04081ad71c10de2c26f2e5ad4c37345ec0870101461665ba8ac7d635918` |
| `_ZN10HitWarningD2Ev` | Thumb | `0x2ba6ed` | 44 | `e22877ea55a3fe481de39795a85c409ae3f147bbe5f61a741f17196e79ab5def` |

D1 and D2 store three vptrs at object offsets 0, 4 and 8, then call `HudElement` D2 at `0x2ba845`. Their vtable address points are `+8`, `+84` and `+112` within the compiler-owned HitWarning table at `0x643460`. D0 calls D1 and then `operator delete(void*)` at `0x281425`. Each ARM adjustor thunk subtracts 4 from `this` and branches to its corresponding Thumb entry. The primary Ghidra capture and its supplement covered 501 read-only responses and 26 ELF-verified functions using Miami image bias `0x10000`. They also link the manager's HitWarning field at offset 192 to allocation and virtual teardown.

The empty destructor adapts the WCH implementation from `src/game/combat/HitWarning.cpp` at commit `69988911f45f44aa0abe5305ed57be7161e1d984`. The pinned WCH build shares a 44-byte D1/D2 body and inlines teardown into a 48-byte deleting destructor. Miami uses separate D1 and D2 bodies and an out-of-line D0 call to D1. The pinned Git blobs, original WCH object and normal WCH linked artifact were available locally. A read-only connection attempt to WCH Ghidra failed. The upstream MIT notice is beside the Miami source in `src/game/hud/WCH-LICENSE.txt`.

The source uses the 88-byte base and 120-byte derived extents supported by the prior Miami constructor proof and allocator observations. Some interface types and the unobserved base storage remain provisional. The ARM and Thumb entry behavior, selected byte ranges and emitted vtable slots establish the scope of this isolated translation unit. Complete class layouts and cross-unit declaration compatibility remain unverified.

## Ordinary compiler and link proof

The ordinary GCC 4.4 invocation used the constructor profile's 11 ordered flags `-O2 -fpic -fno-rtti -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mthumb -march=armv5te -mtune=xscale -ffunction-sections -fdata-sections`. The two observational dump switches from the first diagnostic were removed. GCC exited 0 and the Job signalled the driver with zero active processes. Stdout and the working-directory stackdump were empty. Stderr contained 602 bytes forming one complete recovered Cygwin heap/fork diagnostic, with no terminal `vfork` error. The original capture remains `STOPPED` under its strict diagnostics rule. A separate pure continuation and an independent audit verified that the ordinary 3,608-byte object is byte-for-byte identical to the diagnostic original.

The untouched original contains 35 input REL records. The ARM `R_ARM_REL32` records point to typed local Thumb aliases of D1 and D0. The ordinary GNU link reproduced all 146 selected code bytes and the 124-byte vtable. The map assigns those sections solely to the original compiler object. The normal proof verifies the original GOT and PLT bytes, 3,497 runtime GOT/PLT relocation roles, 25 vtable RELATIVE relocations, all 310 imports, all 303 import/veneer paths, the ordered dynamic table and complete LOAD ranges. The 124-byte vtable occupies a 128-byte compiler-owned section. The vtable, D0's two-byte NOP tail, the table's four-byte zero tail, and all helpers and linker context remain outside the selected code extents and contribute zero credit.

## Actual diagnostics and integration status

Raw Objdiff 3.8.1 refused implicit ARM relocation type 3, `R_ARM_REL32`, on the untouched original. It produced no JSON report and both raw scores are null. The separate stock linked code view preserved all five code bodies, the ARM and Thumb mapping markers, literal data and D0's original tail. Every selected function scored 100% on both sides, with 146 selected bytes and 55 instruction and literal rows per side. The vtable proof comes from the original-address link. The five Ghidra comments record these measured diagnostics and preserve their research-only status.

| Retained artifact | SHA-256 |
| --- | --- |
| Ordinary and diagnostic compiler objects | `3943ce53ab38a2afeb3c84e3378a86c9d00a8e03fb3977e6c7b6b8edeb1a0c22` |
| Ordinary capture terminal | `696508867f2c9383234941cc8428ddc8127bba3dff7024a5f44469d21548be6b` |
| Pure ordinary object continuation | `c589ef9a49df3122de040d78656bd257033eeda8b0b227a0291e3368c87e7ffe` |
| Independent ordinary object audit | `23c310bf1844cf9389fb94f9e3f62923d26642c5ef83f0ce9036b4ee4b91d14f` |
| Original-address linked ELF | `280562f15e2b4ce44ed05b6cffe1142538fb3b38d8d2bb817af1a15673f121ee` |
| Independent normal-link audit | `524df8b8c460642382e7af5fc91ab999a3dfd6fbf2c829092b1385960fa56e9b` |
| Linked Objdiff report | `44b2dfec12aeeb6706fad27aad04de4a0ef4f2c095278a59efffd6209bb0824a` |
| Independent actual Objdiff audit | `737905381926526cbb64c1d321e4872cccdecc7967321e09b756e986ba687757` |
| Ghidra comment readback | `4f740b4cf8d0aa530efcfeda38225a796d737d2ae51ce1bebe27448cc1b1e1b7` |

The dedicated `miami_hit_warning_dtors_v1` profile and context are registered locally for the `hit-warning-destructors` unit. Eight focused tests passed with native subprocess creation disabled.

A focused live-retail gate then ran the installed canonical `retail_records`, `prepare_targets` and `verify` operations with only this unit selected in memory. All five selected records, totaling 146 code bytes, passed. The compiler object and ordinary ELF reproduced the complete hashes above. The generated diagnostic target and linked view also matched the earlier actual Objdiff inputs byte-for-byte, so the existing measured report applies to those exact artifacts. The native worker exited zero with all 28 Job processes quiescent. The terminal receipt is `5d524fcb91f5fb4d353fa6b40fa6d1fc01c9358bec953b288833ce30f10a405a`. This focused gate wrote only private outputs and did not update the public evidence or progress.

The independent focused audit is `6a65167010c4cb1b011ac6c6163581a0a5d4800c391237bffb0732888f50abdd`. It verified all 557 input pins and 70 output pins, all 14 successful native commands, the complete normal-link roles and map, and the unchanged public evidence. Five expected BFD empty-LOAD warnings occurred only while creating the stock linked diagnostic copy. There were no retries or additional Objdiff CLI calls.

The full 174-unit canonical retail record subsequently passed. Its accepted terminal is `78c239dfd5c3d83d89f5366d9d781f9e8a3aca482dd2822dcfad14fc47b892d6`; the independent preservation review is `00f7f02bdc07c5a065aafc649c83cece95264e3cceada21d3dd6a6f44dbc55f9`. The audit preserved all 173 predecessor unit records and 8,045 game-function identities and admitted exactly these five code spans totaling 146 bytes. It checked all 566 inputs and 4,218 outputs. All 1,361 logical native commands succeeded; six bounded retries retained their diagnostics and unchanged inputs. The Job reached zero active processes.

The recorded evidence is `28d57aeca026792d8c54aded4008fda6859febd5ce9aaf97a28d0563d321893a`. The actual report is `f9879835289037b436c27395a837097ae8e07209a7c1415da1ab36198b6181ff`: 252 matched functions, 27,576 code bytes, 3.00%, and unchanged 256 matched data bytes across 466 groups. The preservation check verifies row multiplicity, prior source/group/category ownership, and the exact new source owner. It grants no table, padding, dependency or complete-unit credit. All four production artifacts reproduce the focused and earlier actual Objdiff inputs byte-for-byte. Catalogue and progress regeneration changed only the five function rows and the generated README percentages.

The full regression suite passed all 764 tests with zero skips, errors or failures, including the eight destructor cases and required ARM comparison modules. Its terminal is `53118a81628b6d93da1fb9ffde374ae83e6a09d06e3eeee656fa5e0f5f36b1a0`. The subsequent canonical 174-unit retail rebuild also passed, with terminal `2760e7d9847ff21789a2fd99bf06f22fadcb4f76de1b37918107b7dade284a1f`. Its report and evidence hashes remain exactly the values above. Independent combined audit `65bf44089f25730c7d96ec7dd7277a934692c7cfaf3d229081b6e67eb5b87f30` checked all 563 rebuild inputs and 4,209 outputs, 560 regression inputs and 224 outputs, all successful command vectors, and both quiescent Jobs. All four complete artifacts reproduced the accepted record and measured diagnostic inputs byte-for-byte; there were no new Objdiff CLI measurements.

Installed retail-free replay passed with `retail=None`, reproducing all five selected functions and the complete original object, normal ELF and linked diagnostic copy. Its terminal is `d48025133c1d19c9d48d15e99789ee35e4b0ea32d1c0f2d6d92b1c4d361b50cc`; independent audit `0ad2c3eec7f16b954e8b112f3ef1c1de37747d68cfb92c366768dc8d5d27c85e` verified 562 input pins, 45 outputs and eight successful native vectors without retries. The Job reached zero active processes. The guard recorded 1,912 Python opens and checks recognized explicit native file operands; this is not an operating-system filesystem sandbox claim. Public evidence and report bytes remained unchanged.

The cross-game database preserves its 301 predecessor rows and adds these five verified entries, totaling 306 rows. Final database review `821adfc52707e63e85e80cc79fcdfa2adeea24d2b1162a29df2b927004e6f14e` binds the completed record, rebuild, regression, replay and actual Objdiff provenance without granting auxiliary credit. Clean-clone verification and hosted CI remain pending before publication.
