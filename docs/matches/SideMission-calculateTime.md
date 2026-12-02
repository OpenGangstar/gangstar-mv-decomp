# Side mission time calculation match

The selected game/missions function is
_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii,
GLOBAL/default Thumb0x2e41a5/212 bytes, SHA-256
64f6612e598c63782fb56d28457f934de49f17012644ff33c28d36a8071363e4.
Pinned WCH69988911f45f44aa0abe5305ed57be7161e1d984 supplies the unique
matched game SideMission.cpp reference
_ZN11SideMission13calculateTimeEN3irr4core8vector3dIfEES3_ii,
224 bytes, SHA-256
ec7e9e72f1eb5033a083d2dc787890a7f9bbada9036f543a5fb2620bbc6b4e89.
The actual irr/glitch symbol names remain distinct in provenance.json.
Source, header, Vector3 and per-unit compiler config were independently
checked against the pinned git blobs. The MIT game-source notice remains
src/game/rendering/WCH-LICENSE.txt; no vector/framework body is credited.

Fresh actual MCP read all212 original bytes, metadata, reported disassembly,
calls and callers. Its existing nonreturn annotation on __aeabi_fsub truncates
Ghidra flow after eleven instructions and one reported callee. No flow repair was performed. Coordinator comments later record confirmed
facts without claiming that the Ghidra flow was repaired. Original ELF mapping independently establishes192 Thumb
code bytes containing76 instructions, followed by20 literal bytes. Complete
original decoding identifies twenty direct BLX sites and nine import names.
Every encoded instruction's outgoing references, all nine actual PLT/GOT
memory spans and the whole literal pool were then retrieved through real MCP.
Missing later Ghidra references remain an explicit flow limitation, not
evidence that the encoded instructions or calls are absent.

The body has no selected global/GOT data access, virtual call or dynamic
relocation overlap. All helpers are actual ARM PLT imports, independently
decoded and validated through real GOT/JUMP_SLOT identity by the existing
production decoder: fsub, fmul, fadd, f2d, sqrt, i2f, d2f, fdiv and f2iz.
Complete12-byte stubs, addresses, hashes and slot discriminators are recorded
in elf-context.json and proposed-unit.json. Existing default strict-call
verification can represent this selected code without a new context mode.
No helper body, global allocation or absolute call cast is proposed.

The selected method is static and returns a signed int in r0. Its two vector
parameters are by-value C++ objects but use indirect copy addresses in r0/r1;
time-per-kilometer and level are signed ints in r2/r3. Actual loads read three
float words at0/4/8 from each vector pointer. It is not a trivial aggregate
passed as three floating registers, a member-this argument, a hidden return
or a hard-float VFP parameter convention. The WCH Vector3 header's user-defined
copy constructor supports this nontrivial-copy ABI lead. The partial source
declares that copy constructor without defining or calling it inside the
selected body; the actual compiled object and complete linked proof confirm that ABI for
this isolated method.

All six complete callers were freshly captured: Ambulance pickUp340/begin296,
Delivery pickUp256/begin150 and Taxi pickUp404/begin292. Each passes vector
temporary addresses in r0/r1, mission-rate constants in r2 and a level value
in r3, then consumes the scalar r0 result. Exact caller metadata and full
hashes appear in elf-context.json. This independently corroborates the
parameter alignment, static signature, indirect value ABI and integer return
without adopting Ghidra's incomplete void/pointer prototype.

Arithmetic subtracts coordinates in X/Y/Z order, sums their squared float
differences, promotes that sum to double for sqrt, and narrows the double
result back to float. It divides distance by100000.0f and multiplies by the
signed rate converted to float. The level factor is
(float(level)*-2.5f+100.0f)*0.01f; the scaled time converts through signed
f2iz. Seconds below30 return30000; otherwise the original integer result
is multiplied by1000. This preserves the observed float/double roundings,
operation order and lower bound rather than adding saturation or a new
out-of-range policy. Pool words are47c35000,c0200000,42c80000,3c23d70a,
00007530, matching those exact float/int constants. Twenty helper sites and
the final integer comparison/multiply are included in the complete extent.

Own src/game/missions/SideMissionCalculateTime.cpp is ordinary readable C++
with scalar arithmetic, a declaration-only three-word vector ABI and static
method declaration. No full mission object, engine template implementation,
copy constructor body, runtime metadata or layout beyond the observed vector
prefix is recovered. The source uses an explicit12-byte extent check; isolated
ABI declarations do not establish complete shared-header or ODR compatibility.
The original by-value method mangling remains intact rather than replacing it
with a pointer signature to force code generation.

The unit initially uses the established GCC4.4.0/O2/Thumb ARMv5TE PIC/xscale
baseline plus -fno-strict-aliasing, explicitly supported by the pinned reference
config/matches/ai-startup-sidemission.json. That config uses GCC4.2.1 and also
contains other flags; those are reference evidence, not proof of original
Miami compiler settings or automatic permission to copy all options. The
exact config and blob hashes are recorded before compiling. No metadata
suppression or register-forcing setting is introduced.

Own ignored evidence is build/sidemission-calculate-time: mcp.json,
callers-mcp.json, supplement-mcp.json, elf-context.json, provenance.json,
wch-source-pins.json, reference-compiler-config.json, proposed-unit.json and
read-only MCP capture drivers. The coordinator granted a serialized first-candidate gate. The complete
isolated linked body now matches, while coordinator registration/publication
remain separate gates. No data/helper or completed-unit credit is assigned.

Ghidra import resolution has replaced the viewed GOT cell contents with
external-placeholder addresses. Those observed MCP values are retained in
elf-context.json but are not retail payload or helper-identity pins. Complete
PLT code and selected literal memory match original ELF bytes; original ELF
.rel.plt JUMP_SLOT/dynsym identity and decoded stub slot addresses remain
authoritative for imports. No inferred external placeholder or Ghidra-fixed
cell is substituted into the source, proposal or binary comparison.

## First-candidate terminal proof

The unchanged first source compiled with the recorded baseline plus the
pre-pinned WCH-supported -fno-strict-aliasing. Current main tools validated
all twenty original canonical R_ARM_THM_CALL roles against nine actual ARM
PLT import identities, then normal GNU ld linked at0x2e41a4. Every original
relocation has full Thumb BL bytesfff7feff and implicit addend-4. Counts are
three fsub, seven fmul, three fadd, one f2d, one sqrt, two i2f, one d2f,
one fdiv and one f2iz. No call word, return flag, instruction or compiled
object was rewritten. Complete212 linked bytes equal the retail hash above.

Raw original symbol SHA-256 is
65e9cbbd8ceb13198f06dceb2c3ec55416d2e467f118ed107a1a4c77c3fa3844;
its unresolved call words differ from retail, so raw equality is false.
Whole original object SHA-256 is
743c82809df9ff993ac4eba5b9db9e4a282dffa066bc878e9a45062c815c627d;
whole normal linked ELF SHA-256 is
676229c8e5d2199937c3f4c5ca2e0ad65d6404f95b2d9d94bd31eef8cf2fd227.
Real objdiff3.8.1 reports85.18519% for the original object and100% for the
original normal linked ELF against independent original-retail references.
The raw percentage is diagnostic and never presented as byte equality.
No diagnostic view or transformed verification input is needed.

The sole public object definition and nonempty allocated section are the
selected212-byte function, including its original20-byte internal pool.
Generic text/data/BSS sections are empty. No vector copy constructor,
destructor, framework helper body, vtable, RTTI or unrelated payload was
emitted. The normal linker bindings are typed ARM absolute function
declarations of size0 with zero allocated bytes. There is no outside
alignment-tail or game-data credit. This independently confirms the intended
indirect by-value vector ABI without importing a full engine class body.

All first-candidate evidence is under candidate-1: source.cpp, config.json,
evidence.json, actual-byte-report.json, complete-object-proof.json, real
objdiff-object.json/objdiff-linked.json and original base/target artifacts.
complete-object-proof.json contains exact source/flags/header, full object
section/symbol tables, all twenty original roles, binding metadata and
complete original raw/linked hashes. Source canonical LF SHA-256 remains
375c318a69bb23ca609fd6ec67ba320d6c776573231bb85f02c822c5778f034b.
All compiler/linker/report processes terminated successfully and the gate
was immediately released. No additional candidate was necessary. Isolated
byte equality does not claim complete mission/vector runtime metadata or
whole-library ODR compatibility, and does not test the mission in-game.


Coordinator validation: full retail record and rebuild pass at 145/8,045
functions, 8,618/918,742 code bytes and zero game-data bytes. All 329 tests
pass with required ARM comparison fixtures. Independent integration review
confirms all 83 prior unit settings/evidence, five context files and 152
earlier database records remain unchanged. Near-source comment-only changes
and their immutable original source hashes are explicitly distinguished.
Repository, clean-clone and CI publication gates are recorded separately
when executed. Confirmed facts were appended through live MCP and read back.
