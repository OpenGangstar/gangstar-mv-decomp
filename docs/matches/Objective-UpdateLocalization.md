# Widgets::Objective::UpdateLocalization()

## Production status

The 145-unit integration based on main @31d2a4353d52bba9b3def8c97fe0b2a5eff320b9 stages objective-update-localization through miami_objective_localization_v1. The installed source is src/game/ui/MenuWidget.cpp, SHA-256 007ad346eb8d58cf1a30822c42547b4c662a9e19941f13b7f66cca3214621104. The Git blob hash computed from the installed bytes is fe21d9f625f02172538378561a78771f7f5c3858. The closed config/android-arm-objective-localization-context.json record has SHA-256 2afc13960defc2892c53a62199130778066f848617cea63d1d8c6f5e0bfe5520.

Canonical production recording is in progress. The installed unit's native compiler invocation, original compiler object, normal GNU-linked ELF and map, actual context provenance, full retail build, retail-free replay and repository gates remain pending in this note. The private research proof below is complete for its separately pinned artifacts. This pending record carries zero production code, data, dependency or complete-unit credit.

## Retail behavior and reference

The selected Miami symbol is _ZN7Widgets9Objective18UpdateLocalizationEv, Thumb 0x35e865. Its full 100-byte ELF extent begins at 0x35e864 and has SHA-256 a737e3edf47361f7db174c52e35b4d8c7537cd5e8e9197519f3ef62346d77f49. Fresh primary Ghidra MCP memory supplied the same entire extent at load address 0x36e864, including the final alignment nop and five in-symbol literal words beyond Ghidra's 78-byte recovered body. There are 80 Thumb bytes and 20 in-symbol data bytes. Exact decoded calls, per-instruction references and related constructor, producer, vtable and literal reads are retained locally.

The function calls the qualified base localization body, then MenuManager::getInstance() even though its return is discarded. That helper can initialize the singleton. The selected caller gets the StringManager pointer from Application+0x179e0 and reads the Objective's RenderFX pointer at +8 and text ID at +20. It updates the objective text only when the ID differs from -1. It always updates the button with localization ID 0x103d. The seven direct Thumb calls resolve to five pinned definitions.

| Native method | Retail Thumb | Call offsets |
| --- | --- | --- |
| MenuWidget::UpdateLocalization() | 0x35e02d | 0x04 |
| MenuManager::getInstance() | 0x355edd | 0x08 |
| Application::GetInstance() | 0x282409 | 0x0c |
| StringManager::getString(int) const | 0x366971 | 0x22, 0x3a |
| RenderFX::SetText(const char*, const char*, bool) | 0x3b19d9 | 0x30, 0x48 |

The Objective vptr's primary address point is 0x650f90, with localization at +0x18. Objective::OnEvent dispatches through that slot on its incoming Objective. MenuManager::updateLocalization uses the same slot on visible MenuWidget instances. Ghidra shows no direct code caller. The selected function's base call is direct. The partial C++ declarations retain the observed slot order, known field offsets, native name qualification and const StringManager receiver. The complete class layouts, original non-mangled return declarations and runtime call preconditions remain unestablished.

The WCH reference is the matched 96-byte Thumb routine at 0x2edc1d, SHA-256 79116474b03b27c91f769c642b06218510ccd494994b7b0e3e482a3915ef9840, from commit 69988911f45f44aa0abe5305ed57be7161e1d984. Its source is src/game/ui/MenuWidget.cpp lines 837–838 and 850–861, blob 0eef2062e75f7db4da101309318720a8f277f74a, raw SHA-256 703c10615fc2a787863bc7cc86c50771900be898d9e6c224960d642ccbec160b. The implementation transfers the same ordered calls, sentinel branch and two Flash paths. Miami uses a different Application field offset and localization constant from WCH's +0x44 and 0x1038. The pinned WCH ELF and Git files supply the reference evidence. The source retains the MIT contribution notice at src/game/rendering/WCH-LICENSE.txt.

## Private compiler and normal-link evidence

The coordinator's private GCC 4.4.0 command compiled build/research_localization_sol/ObjectiveUpdateLocalizationC1.cpp, raw SHA-256 0a80e648626ac711c61407b62f723658afaceb648f796b8b85afd0926d552b61. Its full argv and working directory are pinned by first/invocation.json, SHA-256 98a250ae142114a8993347d82fddc9199f42ccaf24103be9624d29e1bf77ca8c, under the private research directory. It used this complete flag list:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale
```

The private compiler exited zero with empty stdout and stderr. Its 1,856-byte object has SHA-256 02682ddd922e2d022db2013e041d34a8e239de7eb252fd4536e8324796d6057f and its unresolved selected 100 bytes have SHA-256 0a2d1e07f77022c8c36da286977d1f095954992033395e41162037d2381792ac. Sixty bytes outside the ten proven four-byte REL records equal retail. The installed file retains the same source body and adjusts the attribution comment to the repository-relative MIT notice. Production uses the installed source path and its own compiler receipt. Its whole ELF can differ in source-file metadata.

| Original role | Offset | Addend |
| --- | --- | --- |
| Seven R_ARM_THM_CALL RELs | 0x04, 0x08, 0x0c, 0x22, 0x30, 0x3a, 0x48 | -4 each |
| R_ARM_GOTPC | 0x50 | 0x36 |
| R_ARM_GOTOFF32 to .LANCHOR0 and .LANCHOR1 | 0x58, 0x60 | 0 each |

The private compiler owns two original readonly sections. They contain 21 NUL-inclusive path bytes and 3 zero padding bytes at 0x5c3e00, then 34 NUL-inclusive path bytes and 2 zero padding bytes at 0x5c3e18. Their full SHA-256 hashes are 7f1e3af8fabbe71d15b14672a732f03fc883b284be56576bf92dc22eb584d6d5 and 392b166813d72b07b10548c2403736684f7506e0aea2fef4700c7fa419cdbac6 respectively. The linked high-register ADD uses PC+4 at instruction 0x35e87a to obtain the real GOT base 0x673b88. The two signed GOTOFF literals resolve to the readonly array starts. The unchanged original object supplies all three selected output sections in the map, with exclusive file-backed PT_LOAD ownership. No separate retail data-object credit is attributed to the strings, padding or literal words.

The ordinary GNU ld 2.19 link exited zero with empty streams. Its retained 4,419,844-byte normal ELF has SHA-256 9a147ba0aeefd5bc10563cf9c89b3e5d235027210ccfefa110a860baf98119cf. The original V2 verifier failed on the linked .seeds hash, which borrowed another caller's veneer order. Its failure and outputs remain frozen. A separate pure successor validated that same normal ELF and map. The two compiler seed objects, linked global seed, exact map partition and 1,212-byte zero tail passed. Each of the 303 original import RELs was traced through its Thumb BLX, unique mapped ARM veneer and exact named retail PLT entry. The first call's veneer address differs from the predecessor while both reach the same asinf PLT entry. The successor proved the selected 100 bytes, both pools, all seven native calls, full GOT/PLT, 3,497 normalized GOT relocations, 310 dynamic imports, 3,194 named global references and the ordered seven real API 8 DSOs.

The genuine raw Objdiff 3.8.1 attempt on the untouched private compiler object rejected ARM implicit relocation 25 and produced no score. Only after the full original-address successor proof passed, a separate actual linked-view Objdiff process compared the byte-preserving linked view with a pinned retail slice. It returned 100% for both 100-byte function entries. That diagnostic adds no independent credit.

## Private receipts

| Receipt | SHA-256 |
| --- | --- |
| Primary and related MCP context | d6a2199dfbcbd885f7f53699f65f9761b6e92bc6058f6145594f6f21f8cd6770 |
| Supplementary context and WCH provenance | b820ea43f0321648383538c2541c8b72e7eae8a9b242617e553837c0b1b0e0af |
| Original C1 object audit | 12fecb208a34ce30b8c64dfabb79f17c9037a0c16fc745e9c5865c02af15fc40 |
| Frozen V2 run | 273b4ced92bba8c40749144e45ab6de71f1c226d9de0ab4d5d509b09f3c61b67 |
| Normal link map | 2730a9bd13a415c73ca08101d18aae90f0a40d98bda6ed5bef0c59b97bb20718 |
| Seed diagnosis | 0a151003c111d34dead303320ffc3ad94ad66664feb494018907b4820a5a4c78 |
| Pure successor full linked proof | ec81a3cde7e0a4e929644aeb470f0fc31f24ae9b28bef37ae150535cd6e91737 |
| Actual linked Objdiff report | d59f63389a908e2d65ba1086d705059d5f13ccc7ab033a72ad098182250e5e78 |
| Actual linked diagnostic receipt | bab77bbe0a91b6f375bceec0f97572eb4a79000e6c0385b5fb4d1816a44117e9 |
| Portable production-overlay replay | 0963a8f9d1059d6aea15f7eed591b1d4df93175aeb7035f84e9b5327749262ef |

The portable overlay rechecked the retained private object, normal ELF and context and reproduced the same live and recorded-context source recipes. Its four pure tests passed. The normal production checks define eligibility for only the selected 100 code bytes. The context, helpers, seed code, arrays and diagnostics receive zero additional code or data credit.

## Local 145-unit production checkpoint

The earlier private V2 failure and the pure successor audit remain part of the research record.

The full retail record and rebuild verified the 100-byte method extent
at its original address.
The installed retail-free replay reproduced this unit's compiler object,
normal linked ELF and diagnostic view. Its production linked ELF has
SHA-256 `f5353873e780487f21a7fa4216490631e72aa49b1e94afdb81fa7898c95006cf`.

The production raw objdiff exited 1 on ARM implicit relocation 25 and
left the score `null`. The corresponding production linked report
scored 100% on both sides for every selected extent in this unit.
Its SHA-256 is `053a7e6c8b8dba550945ba8e444670ffeafaa09122a1333c7a6bb32cbcb4654c`.

Local database credit for this unit is 100 game-code bytes.
The installed-source receipt and production artifacts are separate from the private experiment. The two readonly arrays, their padding and the context earn zero additional data or dependency credit. The [batch checkpoint](../MATCHES.md#reviewed-contexts-local-production-checkpoint)
records the common receipt hashes and outstanding publication gates.
