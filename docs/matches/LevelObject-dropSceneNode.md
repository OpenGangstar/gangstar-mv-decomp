# LevelObject::dropSceneNode()

The retained private normal link reproduces all 100 bytes at the original
Miami address. The dedicated production profile is under integration
against the published 140-unit baseline, commit
31d2a4353d52bba9b3def8c97fe0b2a5eff320b9. Fresh production record, rebuild,
retail-free replay, exact-commit clone, CI and publication checks are
pending. This checkpoint carries zero production credit.

## Retail extent and ownership

The selected game/world symbol is _ZN11LevelObject13dropSceneNodeEv,
Thumb 0x2a1df5, with the .text span [0x2a1df4, 0x2a1e58). Its SHA-256 is
a13687128b9aa9e461230e3cf905764ee4e8d5e01fa60a39da873ae462c686fa.
The verified Miami retail ELF SHA-256 is
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
Ghidra's live address was 0x2b1df4. The full read agrees with the retail
extent. Its 42 listed instructions cover the 90-byte recovered body.
Independent decoding includes the in-extent c046 alignment halfword and
confirms the Thumb-to-data boundary at +92. The two four-byte GOT
literals complete the symbol. The five observed direct callers are
LevelObject D1, LevelObject D2, NPC, Transformation and Vehicle
dropSceneNode. Dynamic dispatch can reach the method through LevelObject's
primary vptr +4. The captured base primary address point is
_ZTV11LevelObject +8 at 0x642d80.

The method checks the indexed unsigned pool ID at object type +0x24 and
the scene pointer at +0x10. It hides an active pooled highlight through
showHighlight(-1) if the object has a highlight pointer at +0x14 and
the highlight pool byte at +0x25 differs from 0xff. It then dispatches
setVisible(false) on the main scene node, gets the manager, rereads the
type, table and scene pointer, and requests the pool release. Only a
successful pool removal clears the main pointer. The manager recycles
pooled nodes. Highlight detach and reference-counted end-of-life cleanup
occur through separate paths.

The ISceneNode constructor establishes the primary address point at
_ZTVN6glitch5scene10ISceneNodeE +0x1c, which is 0x655d34. The selected
visibility call reads vptr +0x48, so the base-table word is 0x655d7c and
its retail target is ISceneNode::setVisible(bool) at Thumb 0x3e93f9.
The live word is 0x3f93f9 after its R_ARM_RELATIVE relocation. The
selected call remains virtual. The actual scene node receiver class
depends on runtime state. The isolated class definitions cover the
observed offsets and dispatch ordering. Complete engine and game object
layouts, uncalled method prototypes and cross-unit ODR compatibility
remain unproved. The void and bool declarations follow the native
return-use observations and pinned reference source.

## Original compiler object and dedicated link

The private C1 invocation used GNU GCC 4.4.0 with the eleven flags
retained in the profile and evidence. It exited zero with empty stdout
and stderr. Its unchanged 1,400-byte ET_REL SHA-256 is
d64618f05c84aceef863183a405966ca77b09eefe505dbadc7f31629d66de79e.
The complete selected object agrees with retail outside the originally
unresolved words below.

| Selected offset | Original REL role | Binding | Implicit addend |
| --- | --- | --- | ---: |
| +48 | R_ARM_THM_CALL | LevelObject::showHighlight(int), Thumb 0x2a1cd1 | -4 |
| +62 | R_ARM_THM_CALL | SceneNodeManager::getInstance(), Thumb 0x2b3929 | -4 |
| +76 | R_ARM_THM_CALL | SceneNodeManager::drop(int, glitch::scene::ISceneNode*), Thumb 0x2b3451 | -4 |
| +92 | R_ARM_BASE_PREL (GOTPC) | _GLOBAL_OFFSET_TABLE_ | 80 |
| +96 | R_ARM_GOT_BREL | LevelObject::s_nodePoolID | 0 |

Two context seed compilations, two metadata assemblies and one ordinary
GNU shared -Bsymbolic link resolved the calls and GOT literals. The
4,419,547-byte untouched normal ELF has SHA-256
f2531f325af6b4aab776200bd3c4e5b93b712ddde33b4f70ef6d1ec5d64e93f0.
The GNU map attributes the entire selected section at 0x2a1df4 to
level-object-drop-scene-node.o and its one selected input section.
The proof verifies the seven ordered NDK DSOs, all ten allocated sections
and their file-backed PT_LOAD joins, the complete 14,000-byte GOT,
3,656-byte PLT, 3,497 relocation roles, 3,194 named GOT joins and 310
imports. The independently reviewed private proof added no helper,
data, seed or metadata credit.

The selected ADD-PC uses 0x2a1e00. Adding the linked +92 word
0x003d1d88 yields the GOT at 0x673b88. The +96 word 0x1e74 selects the
actual slot 0x6759fc, containing 0x6773f8 with one R_ARM_RELATIVE. The
existing 256-byte s_nodePoolID table is initialized mutable retail
.data in the writable PT_LOAD. Its initial file SHA-256 is
bf747ad2897664e3a11507c37a46cc0699c7c20f2e7369659d69234d0322b676.
The normal output has a typed 256-byte ABS OBJECT and excludes the
table interval from its file-backed PT_LOAD ranges. It supplies zero
duplicate table payload. The initial file bytes establish no runtime
values. This separate stored-data match already has its own credit.
Vehicle's earlier external binding for LevelObject::dropSceneNode
remains an independently proved dependency.

## Diagnostics and source provenance

Objdiff 3.8.1 rejected the untouched original ET_REL on unsupported ARM
implicit relocation 25, exit 1, without a score. After exact
original-address proof, the byte-preserving linked diagnostic view
scored 100.0 on both sides against the independently assembled retail
reference. Both sides cover all 100 bytes, including the alignment
halfword and both GOT words. The separate diagnostic objcopy emitted
four retained empty-loadable-segment warnings.

The adapted body comes from matched WCH LevelObject.cpp lines 288–295 at
commit 69988911f45f44aa0abe5305ed57be7161e1d984. The WCH 100-byte Thumb
method at 0x316e1d has hash
4f9a8ff80cc0fd185e23eddf1053397736da0581495ac251804c9fa626c73f95.
The WCH source Git blob is 6eb1630938add25b35cbb179575b8a4aebb51ecb
with raw SHA-256
842e48481b2313ad66c45093e7468af6c798621ca8b92ce1fd6d2ee51a1f875d.
The WCH body tests the highlight pool at +0x30, dispatches at +0x50 and
uses a different block order. These are source-level reuse observations.
The pinned reference catalogue and level-object match configuration
establish the reference's match status. The [world MIT notice](../../src/game/world/WCH-LICENSE.txt)
retains the pinned WCH license.

The [proposed production C++](../../src/game/world/LevelObjectDropSceneNode.cpp)
has canonical LF and the tracked license reference, SHA-256
2b6c3358474a1f85f0a48967e81683829308366fa84dfba5605ab7cc2e41f942.
The compiled private C1 source has SHA-256
fd150defc00ce0869b66f619915d5a65680f4031b15c5ad99e304ca5281bde90.
Line endings, final newline and the license comment account for the
source-byte differences. The production context file pin is
814de7db4e104f1c844c5fa632202f80ac1cd58210eca2d7d3f9c60067efc14f
and the context semantic pin is
4d6ddd1e5d24cf53dd85c51226c5ece55ec1599cc3e20fd7c9879f858c0f9696.
The profile uses the existing storage identity while keeping the
Character::OnSpawn caller profile closed.

| Retained evidence | SHA-256 |
| --- | --- |
| Primary MCP capture | cbd27084e8a9d418dbc056d0f9f7e48d63af6e21c0a0a28b20ef8ce79a6c6518 |
| WCH and eligibility provenance | 20c4cd382dadb1775856420aab6308663350706e18a7760302273d13050326bd |
| Original object audit | 7c34b7ee1616f6fdfcf11a2b378f7b6428a31253a28b0057e11bcb86cc6944ae |
| Complete normal byte proof | d7f8d442e09ba34da978b1d11289199f28db7c14dfc4028f47ff0c3f826323e7 |
| Normal GNU map | 7372590b5c0b1be5e7dd24be385f4e5149d8b16e21f13ede420d9ca59a3e236c |
| Linked Objdiff report | 7429fdfed83bf7b0e53538b7b4bdb28c1010232ce7aa02ef1e3661aeed5a1325 |
| Actual private execution audit | bbafeebb0fc975ba825e80db454c1026240131aceec7654533fb45a4af0aa503 |
| Independent actual private execution audit | a42a7c2cf778eb3f70af4f5acb0e9b6aa5b07c5127753c3bcb8561f79e479547 |

The ignored research directories retain the raw artifacts and command
receipts. Pending a verified production replay, the proposed change
accounts for zero game code, game data, functions or complete units.

## Local 145-unit production checkpoint

The zero-credit status above records the earlier private-link checkpoint.

The full retail record and rebuild verified the 100-byte method extent
at its original address.
The installed retail-free replay reproduced this unit's compiler object,
normal linked ELF and diagnostic view. Its production linked ELF has
SHA-256 `f2531f325af6b4aab776200bd3c4e5b93b712ddde33b4f70ef6d1ec5d64e93f0`.

The production raw objdiff exited 1 on ARM implicit relocation 25 and
left the score `null`. The corresponding production linked report
scored 100% on both sides for every selected extent in this unit.
Its SHA-256 is `7429fdfed83bf7b0e53538b7b4bdb28c1010232ce7aa02ef1e3661aeed5a1325`.

Local database credit for this unit is 100 game-code bytes.
The source still models the observed partial class and dispatch layout. External storage, dependencies and diagnostics earn zero additional credit. The [batch checkpoint](../MATCHES.md#reviewed-contexts-local-production-checkpoint)
records the common receipt hashes and outstanding publication gates.
