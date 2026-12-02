# AnimObject animation completion query

Research target is _ZN10AnimObject10IsAnimOverEf, Thumb symbol 0x363141.
The pinned Miami ELF declares 128 bytes at instruction address 0x363140.
Ghidra MCP on port 8084 confirms SHA-256
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21
and loads this image at 0x10000. Its instruction body at 0x373140 has
124 bytes; the full retail extent also includes the four-byte literal at
0x3731bc. A 128-byte MCP memory read exactly equals the pinned ELF span.
The literal represents 50.0f.

Before reconstruction, MCP supplied function boundaries, exact
instructions and memory, signature, decompiler guidance, all incoming
references, call graph, and outgoing references for every instruction.
There are eight direct call sites across ScriptManager::update,
GSFailure::draw2d, GSFailure::update and Message::update.

The function reads sprite at this+40, animation at +16, frame at +20,
and speed at +28. It calls ASprite::GetAnimDuration, converts the
integer result to float, and returns false if the duration is at most 1.
Otherwise it computes next=(elapsed/50.0f)*speed+frame. Negative speed
with next<=0 yields true; positive speed yields next>=duration; zero
speed yields false. Local branches implement these cases. There are
no string references, jump tables, global data accesses or virtual calls.
The function saves r3-r7 and lr, a 24-byte stack frame with no additional
local allocation. Thumb instructions align to two bytes and the literal
aligns to four.

Related ASprite::GetAnimDuration at retail 0x3638d5 and MCP 0x3738d4,
the constructor at MCP 0x373040, and UpdateFrame(float) at 0x37329c were
inspected. The constructor stores sprite at +40, a vtable pointer at +0,
and frameStep at +36. The 12-byte AnimObject vtable was read at MCP
0x661198. The source uses a partial storage view from the reference
header, without emitting or reconstructing that vtable.

WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984 provides a related
no-argument IsAnimOver in src/game/characters/AnimObject.cpp and
AnimObject.h. That function uses stored frameStep, while Miami receives
elapsed and divides it by 50. The WCH function is a semantic lead,
without establishing cross-game implementation identity. Scalar field
types and return bool follow the related source and float helper usage.
The complete class, virtual layout and unused fields remain provisional.

## Dependencies

All destinations below were checked through MCP and the pinned ELF.
PLT entries were independently joined to their R_ARM_JUMP_SLOT relocations
and dynamic symbol names.

| Symbol | Retail target | Mode | GOT relocation slot |
| --- | --- | --- | --- |
| ASprite::GetAnimDuration(int) | 0x3638d5 | Thumb | none |
| __aeabi_i2f | 0x27ed90 | ARM PLT | 0x673ed0 |
| __aeabi_fcmple | 0x27edcc | ARM PLT | 0x673ee4 |
| __aeabi_fdiv | 0x27f0b4 | ARM PLT | 0x673fdc |
| __aeabi_fmul | 0x27f18c | ARM PLT | 0x674024 |
| __aeabi_fadd | 0x27efdc | ARM PLT | 0x673f94 |
| __aeabi_fcmplt | 0x27ebe0 | ARM PLT | 0x673e40 |
| __aeabi_fcmpgt | 0x27e838 | ARM PLT | 0x673d08 |
| __aeabi_fcmpge | 0x27e97c | ARM PLT | 0x673d74 |

The IsAnimOver body has ten call instructions; fcmple is called twice.
Ghidra's generic __thiscall and undefined function signature are
analysis labels. Its float-helper pseudocode leaves argument registers
undefined and suggests nonexistent VFP return registers in UpdateFrame.
These artifacts are not adopted as source. The machine-code helpers
establish integer-register float representation for this body.

Raw MCP results remain local in build/animobject-isover-mcp.json and
build/animobject-isover-related-mcp.json. The dependency proposal is local
in build/animobject-dependency-proposal.json. No Ghidra writes were made.

## Compile and compare

The isolated source is src/game/characters/AnimObjectIsOver.cpp. It
declares the existing storage view and expresses the comparisons,
division, multiplication and addition through ordinary C++. It uses
the current unit flags beginning -O2 -march=armv5te -mthumb -fPIC and
the same per-function and unwind settings as the verified integer units.
The first candidate compiled to all 128 expected bytes, including the
literal, after normal GNU ld resolution of the validated dependencies.
No source/flag iteration, inline assembly, absolute callable function
pointers or compiler-output editing was required.

The coordinator's updated binding validator independently proves the
Thumb dependency extent and every ARM PLT stub's bytes, decoded GOT
destination and actual dynamic-import identity. Its verifier checks
each object relocation against the declared dependency set before
linking at the retail address. The scoped invocation reports:

```text
OK _ZN10AnimObject10IsAnimOverEf: 128 bytes at 0x363141 (object relocations validated; linked bytes exact)
```

Objdiff CLI 3.8.1 reports 89.81132 percent when comparing the relocatable
compiler object with the raw reference object. Their unresolved call
displacements differ. After linking both objects at the retail address,
the reference image was independently checked against the original 128
retail bytes, and objdiff reports 100.0 percent for the linked function.
The match decision is the linked exact-byte verifier, with validated
object relocations. Raw-object similarity is not reported as 100 percent.

The complete proposed unit and dependency fingerprints are retained in
build/animobject-isover-unit.json. Verified records are in
build/animobject-isover-records.json. This isolated result earns only
the function's 128 game bytes after coordinator reproduction and integration.
It grants zero data, helper-code, or complete-unit credit.

## Coordinator reproduction

The coordinator independently retrieved target context through MCP and
rebuilt all configured units against the pinned retail image. The full
record verifies66 game functions,832bytes, preserving prior matches.
Objdiff3.8.1 reports100percent for each configured comparison; call-bearing
units compare their linked images with retail slices and do not claim
unresolved-object byte equality. All56 repository tests passed with ARM
fixtures required, including true BLX destination and rejected wrong-mode,
PLT identity, opcode, import and overlapping-relocation cases.
Confirmed observations were synchronized back through Ghidra MCP, with
partial-layout and original-source-type uncertainty preserved. Helpers,
PLT bindings, GOT slots, data and full-unit completion earn no new credit.
