# Widgets::Statistics constructors

| Constructor | Retail Thumb address | Size | Complete linked SHA-256 |
| --- | --- | ---: | --- |
| C1 | `0x360021` | 100 | `041a332954f8b82ba2fbcbbbc833e14584c2274ddd5c217ad4a2fd4776628ce4` |
| C2 | `0x360085` | 100 | `d44b8805524942fa2b2fab001c276296f54cd8ac93b75b3b18594d5eff33e5f9` |

Fresh read-only Ghidra MCP established the full retail spans, Thumb/data boundaries, instruction references, calls, and real GOT and vtable joins. The compiler emits distinct complete-object and base-object bodies from the ordinary C++ constructor. Thumb code ends with an alignment NOP, and the literal pool starts at byte 84. The only observed direct C1 caller is inside `MenuManager::setup()`, which requests 356 bytes from `CustomAlloc`. Ghidra reports no direct caller for C2. Both constructor epilogues return the incoming `this` in `r0`.

The source adapts the WCH MIT-licensed implementation at commit `69988911f45f44aa0abe5305ed57be7161e1d984` and `src/game/ui/MenuWidget.cpp:676`, with `WidgetDialog.h` and `RenderFX.h` as declaration references. The WCH C1/C2 symbols alias one 104-byte body there. Miami's pair has distinct encodings and independent original-address evidence. The local class declarations capture the measured constructor layout and primary virtual sequence. Complete class layout and equivalence of isolated declarations across translation units remain unresolved.

The compiler input has two 100-byte Thumb sections and two readonly arrays, with no other nonempty allocated sections. Each constructor contains four canonical call relocations, one GOTPC, one vtable GOT_BREL, and two GOTOFF32 records. The GOTOFF32 targets are local `STT_NOTYPE` anchors at the same offsets as the sole named `STT_OBJECT`s owning the arrays. The context preserves their full 20-byte and 24-byte sections at `0x5c4164` and `0x5c4178`, including terminators and padding. They are context for this code unit and earn zero data credit.

Both native `RenderFX` targets and the base constructor use their original Thumb addresses. The `memset` call resolves to its original ARM PLT stub, whose GOT slot has the correct `R_ARM_JUMP_SLOT`. The constructor's slot `0x674dec` identifies the real Statistics table at `0x650d30`, with address point `0x650d38`. The table is a symbolic linker input with exactly seven relocatable virtual entries, independently measured against the pinned retail ELF. These inputs and the complete GOT, PLT, imports, context seeds and ordered DSOs are required by the dedicated closed profile and receive zero credit.

The first private ordinary link reproduced both constructor spans, strings and vtable, while a full GOT gate caught seven adjacent order swaps. The retained failed attempt was traced to GNU ld's eager exact-file script selector loading. Deferring the context filenames with wildcard selectors while preserving the exact selected-object selectors and existing native inputs produced complete original-address equality for the two code sections and the full ordered GOT. The independently reviewed second link used one normal GNU link and two diagnostic calls. The untouched raw object produced an Objdiff relocation-25 parser error and has no raw percentage. Two byte-preserving views of the verified normally linked and retail spans scored 100% for both symbols on both sides. The views do not supply the production proof.

The verification unit reuses the existing immutable AnimObject context record for the shared whole GOT/PLT/import inventory. Its independent manifest pins the declaration delta and generated source recipe, original shape, native helpers, owned readonly arrays, and the actual symbolic vtable. Live recording independently uses the retail ELF. Recorded replay uses the checked-in manifests and real toolchain and DSOs. The usual repository recording, live build, retail-free replay, and reporting/CI gates determine production admission for the unit.

## Local 145-unit production checkpoint

The private GOT-order failure and its corrected second link remain part of the research record.

The full retail record and rebuild verified the two 100-byte constructor extents
at their original addresses.
The installed retail-free replay reproduced this unit's compiler object,
normal linked ELF and diagnostic view. Its production linked ELF has
SHA-256 `378e61f31577098540cb1dedefc29adb226afb243fbfbec4b0a45b7676a2ec1a`.

The production raw objdiff exited 1 on ARM implicit relocation 25 and
left the score `null`. The corresponding production linked report
scored 100% on both sides for every selected extent in this unit.
Its SHA-256 is `16ef099e0bb8b6790189611f53cf7917034f10c1bdce23c80e314e2f91f61182`.

Local database credit for this unit is 200 game-code bytes.
The partial class and virtual declarations retain their earlier qualifications. The arrays, vtable and context earn zero additional data or dependency credit. The [batch checkpoint](../MATCHES.md#reviewed-contexts-local-production-checkpoint)
records the common receipt hashes and outstanding publication gates.
