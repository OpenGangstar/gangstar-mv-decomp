# Looping animation play policy

The selected Miami symbol is `_Z15PlayPolicy_Loopfff`, Thumb value
0x363255, instruction address 0x363254, extent 72 bytes. Its SHA-256 is
942b142095582d35edb7f1796f09aff866421b6af82fbe63db80eca3144d9c90.
The pinned library SHA-256 is
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.

Before source reconstruction, actual Ghidra MCP on port 8084 provided the
program identity, target and FSelect signatures, disassembly, decompiler
output, incoming references, function call graphs and complete memory
spans. Ghidra loads the library at 0x10000: this target is at 0x373254.
The complete 72-byte MCP memory read equals the independently read ELF
symbol extent. The 29 instructions were independently decoded from the
retail listing, and get_xrefs_from was queried for every instruction
address, including the tail omitted by Ghidra's function-body analysis.
Four imported PLT signatures and their 12-byte bodies were also retrieved.
Raw results stay local in build/playpolicy-loop-mcp.json and
build/playpolicy-loop-related-mcp.json.

Ghidra incorrectly treats the first __aeabi_fsub call as nonreturning.
Its generic function disassembly and call graph therefore stop at that
call. Root's corrected helper prototype does not repair the flow model.
The full memory span and independent instruction decode establish the
tail; the truncated pseudocode was not used as an implementation.
There is one recorded caller, AnimObject::UpdateFrame(float), at retail
0x363302. The function saves r4-r6 and lr (16 bytes), has no additional
local stack allocation, and has no literal pool, global data accesses,
strings, jump tables, indirect calls or class storage dependencies.

The function computes duration=end-start, then tests next>=0. On a true
comparison it returns fmodf(next,duration). Otherwise it computes
wrapped=fmodf(next+duration,duration), calls
FSelect(wrapped,0.0f,duration), and adds the selected value to wrapped.
All arithmetic remains float and follows the observed helper-call order.
FSelect's separately inspected 22-byte body tests value>=0 and chooses
its second argument when true, third otherwise. NaN comparisons are
false; the negative branch is therefore also used for NaN next, and
NaN wrapped selects duration. Both signs of zero satisfy >=0. No fast
math transformation, double intermediate, or replacement with a
conditionally different remainder formula is used. fmodf behavior is
delegated to the runtime implementation selected through the pinned PLT/import
identity; that runtime implementation is not reconstructed or fingerprinted.

## Reference and dependency evidence

The readable source is adapted from gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/characters/AnimObject.cpp, lines 87-94. The reference license is
retained in src/game/rendering/WCH-LICENSE.txt and the source carries
provenance. The cross-game database supplies a symbol correspondence,
not byte identity: the WCH symbol is 80 bytes and Miami is 72 bytes.
The current catalogue labels this free function audio; source location
follows its AnimObject.cpp candidate. No attribution rule is changed.

All dependencies are normal C/C++ calls. The ELF .rel.plt
R_ARM_JUMP_SLOT entries independently establish imported identities.
The verification tool validates the actual ARM PLT stub encoding,
decoded GOT slot, extent and pinned hash before binding it.

| Symbol | Retail target | Size | GOT slot |
| --- | --- | ---: | --- |
| __aeabi_fsub | 0x27e8a4, ARM PLT | 12 | 0x673d2c |
| __aeabi_fcmpge | 0x27e97c, ARM PLT | 12 | 0x673d74 |
| __aeabi_fadd | 0x27efdc, ARM PLT | 12 | 0x673f94 |
| fmodf | 0x27ec64, ARM PLT | 12 | 0x673e6c |
| FSelect(float,float,float) | 0x362ff5, Thumb | 22 | none |

There are seven call instructions in the full body: fsub, fcmpge,
two fadd sites, two fmodf sites on different branches, and FSelect.
Hashes and GOT bindings are captured in the isolated unit proposal
build/playpolicy-loop-unit.json. Dependencies earn no additional game
credit from this experiment.

## Compilation and comparison

The isolated source is src/game/characters/PlayPolicyLoop.cpp. Candidate
1 used the established GCC 4.4.0 toolchain, without source changes or
tuning iterations:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
```

The scoped harness imports the coordinator's current validation modules,
selects only this unit, and writes build/loop without editing shared
configuration. Actual terminal output, exit status 0:

```text
OK _Z15PlayPolicy_Loopfff: 72 bytes at 0x363255 (object relocations validated; linked bytes exact)
```

The object call relocations were validated before linking at the retail
address with the pinned dependencies. The complete linked 72-byte symbol
equals the pinned library. The independently linked reference object was
also compared against the original symbol bytes before objdiff.
Objdiff 3.8.1 reports linked fuzzy match 100%, matched code 72/72 bytes,
and matched functions 1/1. The raw relocatable object report is
87.586205% fuzzy similarity because its call relocations are unresolved;
it is not a raw object-byte match. Local reports are
build/loop/linked-objdiff.json and build/loop/object-objdiff.json.
Recorded evidence is build/playpolicy-loop-records.json.

This establishes only the selected function body under the pinned
dependencies and flags. Original translation-unit boundaries, full game
linking, floating-point runtime internals, exception metadata and runtime
gameplay are not established. No shared headers, tools, configs or Ghidra
database entries were modified for this assignment.

Confirmed annotation proposals for coordinator review: mark the full
0x373254-0x37329b span as PlayPolicy_Loop(float,float,float) returning
float, restore fallthrough after the nonreturning fsub artifact, and
recognize FSelect(float,float,float) at 0x372ff4 as returning float in
the integer-register floating-point ABI. The machine-code evidence
supports ordinary returning fsub rather than the current no-return flow.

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
