# AnimObject::UpdateFrame(float)

The selected Miami symbol `_ZN10AnimObject11UpdateFrameEf` is Thumb
`0x36329d`, with 140 file-backed bytes starting at `0x36329c`.
Its complete retail SHA-256 is
`eacf41d4acc26cf350290144ad3fb84c4e407c4e406b94df2479db88a6b5fd78`.
Only this selected function is submitted for new match credit.

## Source and behavior

The source is `src/game/characters/AnimObjectUpdateFrame.cpp`. Its related
implementation and storage declarations derive from West Coast Hustle
commit `69988911f45f44aa0abe5305ed57be7161e1d984`,
`src/game/characters/AnimObject.cpp` and `AnimObject.h`. The retained MIT
notice is `src/game/rendering/WCH-LICENSE.txt`. WCH's no-argument
`UpdateFrame()` is a semantic lead; its signature and frame-step expression
differ from Miami. This relationship earns no independent match credit.

Miami returns early for a null sprite or negative animation. It converts
the sprite animation duration to float, computes
`(elapsed / 50.0f) * speed + frame`, and calls `PlayPolicy_Loop` for a
nonzero frame-limit word, otherwise `PlayPolicy_Onetime`. The returned
frame is stored, clamped to `duration - 1.0f` at or beyond duration,
and clamped to zero when negative. The literal `0x42480000` is 50.0f.
Miami's Onetime callee returns its third argument, as its `mov r0,r2`
and `bx lr` establish; no policy body is supplied in this unit.

## Actual MCP and independent retail evidence

Fresh live MCP requests retrieved the target metadata, decompilation,
disassembly, callers/callees, function references, outgoing references
for every listed instruction, and all 140 raw bytes. They also retrieved
the constructor, Reset, Update, IsAnimOver, both policy callees,
ASprite::GetAnimDuration, all seven referenced ARM PLT helper entries,
and explicit trailing-code/literal memory. The local capture is
`build/update-frame-research/mcp.json` in the worker worktree.

Ghidra reports a 132-byte target body and incorrectly treats
`__aeabi_fsub` as nonreturning. Its decompilation therefore omits the
frame store at retail `0x363320`, back-branch at `0x363322`, and literal
at `0x363324`. The sized retail ELF symbol, raw MCP memory, and existing
annotated assembly establish the complete 140-byte comparison extent.
No Ghidra writes were performed by this worker. Decompiler float-register
and return-type artifacts are not adopted as source declarations.

The constructor initializes sprite at offset 40 and writes its virtual
table at offset 0. Reset sets animation at 16 to -1, frame at 20 to zero,
frame limit at 24 to zero, and speed at 28 to 1.0f. Target loads and stores
independently agree with these accessed word offsets. Update(int) converts
its integer argument to float and calls this function. The full class
layout, unused field meanings, original return declaration, and virtual
slot hierarchy remain unproved. The isolated source uses a partial storage
view and a void return supported by the observed caller behavior.

## Compiler and comparison

GCC 4.4.0 uses `-O2 -march=armv5te -mthumb -fPIC
-ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables
-fno-asynchronous-unwind-tables -mtune=xscale`.

Two bounded candidates were compiled. Baseline flags produced 140 bytes
with different scheduling after the policy calls, first differing at
symbol offset `+0x40`. The second candidate retained the same source and
added `-mtune=xscale`, a scheduling hypothesis supported by the earlier
Draw match. No output or assembly instructions were patched.

The isolated verifier, importing current main's verification tools, gave:

```text
OK _ZN10AnimObject11UpdateFrameEf: 140 bytes at 0x36329d (object relocations validated; linked bytes exact)
```

Both compiler symbol and section are 140 bytes. The linked symbol hash
equals the complete retail hash above. Raw object calls retain eleven
ordinary REL R_ARM_THM_CALL relocations and are not retail-byte exact.
Objdiff 3.8.1 reports 100.0% against the linked ELF; the raw object
comparison reports 91.465515%, which earns no separate credit.

Local reproducible evidence and proposed integration entries are in
`build/update-frame-research/candidate-2/`: `proposed-unit.json`,
`proposed-objdiff-unit.json`, `records.json`, `objdiff-linked.json`,
`objdiff-raw.json`, and the actual target/object/linked images. The local
runner is `build/update-frame-research/verify.py`; candidate logs are
preserved beside it. Main integration must independently rerun the
complete build and repository gates.

## Dependency boundary

The proposed unit pins three existing Thumb function extents:
ASprite::GetAnimDuration at `0x3638d5` (88 bytes), PlayPolicy_Onetime at
`0x36300d` (4 bytes), and PlayPolicy_Loop at `0x363255` (72 bytes).
It also pins the twelve-byte ARM PLT entries and decoded JUMP_SLOT GOT
identities for `__aeabi_i2f`, `__aeabi_fdiv`, `__aeabi_fmul`,
`__aeabi_fadd`, `__aeabi_fcmpge`, `__aeabi_fcmplt`, and `__aeabi_fsub`.
Every name/address/size/hash and PLT GOT address is in the proposed unit
and was checked against the supported SHA-pinned retail image.

GNU ld resolves the unmodified compiler calls using typed absolute
function metadata containing no allocated code. None of these dependency
bodies or PLT entries earns credit through this submission. Runtime
execution, complete translation-unit reconstruction, and original
exception/unwind metadata are outside this result.

## Coordinator reproduction

The coordinator independently retrieved complete target context through MCP
and verified all71 configured game functions,1090bytes, against the pinned
retail image. The complete new symbol extents match after normal compilation
and linking. Objdiff3.8.1 reports100percent for each configured comparison;
call-bearing units compare linked images, without claiming unresolved raw
object equality. The relocation-free Onetime body matches both stages.

All56 repository tests passed with ARM fixtures required. Dependencies receive
no duplicate game credit; game data and complete-unit credit remain zero.
Confirmed observations were synchronized through Ghidra MCP. The accepted
integer-register helper prototype view does not repair its separate false
nonreturn flag; docs/GHIDRA-SOFT-FLOAT.md records exact before/after results
and the remaining body/flow limitation. Original return declarations,
complete class/virtual layout and runtime helper internals remain provisional.
