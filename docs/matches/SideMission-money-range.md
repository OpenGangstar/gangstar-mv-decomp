# Side mission money and checkpoint range matches

Two pending game/missions methods are reserved:
_ZN11SideMission14calculateMoneyEN6glitch4core8vector3dIfEES3_ii,
Thumb0x2e4105/160 bytes, and
_ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint,
Thumb0x2e401d/152 bytes. Both are GLOBAL/default. Exact complete original
hashes and unique reference relationships are in provenance.json and
elf-context.json. Pinned WCH69988911f45f44aa0abe5305ed57be7161e1d984 has
matched game SideMission.cpp counterparts168/146 bytes, with irr instead
of glitch in the actual mangled names. Those names remain distinct in the
machine-readable provenance. Source/header/Vector3/Checkpoint/Transformation/
LevelObject and the exact per-unit config blobs were independently checked.
The retained MIT game-source notice is src/game/rendering/WCH-LICENSE.txt.

Fresh actual MCP read both complete extents, metadata, flow and callers.
The existing __aeabi_fsub nonreturn annotation truncates reported flow after
eleven instructions for money and fourteen for range. No Ghidra state was
changed. Original ARM mapping and complete decoding establish62 instructions
plus a four-byte literal for money, and63 instructions without a literal
pool for range. All125 actual instruction references were retrieved through
supplemental MCP, along with the nine complete actual PLT/GOT contexts and
224-byte Checkpoint table. Complete original memory equals the pinned ELF;
missing later Ghidra flow is not interpreted as absence of those instructions.

Money has sixteen direct ARM PLT call sites. It receives two nontrivial
by-value vector copies indirectly in r0/r1 and signed baseRate/multiplier in
r2/r3. Three signed float differences, their float squared sum and double
sqrt followed by float narrowing produce distance. The result is
float(baseRate)*(distance/100000.0f)*float(multiplier), returned as float bits
in r0. The sole pool word47c35000 is exactly100000.0f. The existing212-byte
time match independently corroborates this static method/vector/math ABI;
no time-source artifact was modified for this proposal.

Range receives the indirect vector address in r0 and Checkpoint* in r1,
returning normalized bool in r0. It unconditionally obtains the checkpoint's
position through primary virtual slot0x5c, using a twelve-byte hidden result
area in r0 and checkpoint this in r1. Original _ZTV10Checkpoint at0x64e8c0,
224 bytes, resolves that slot through R_ARM_RELATIVE to
_ZNK14Transformation11GetPositionEv, Thumb0x32fb19/14, SHA-256
7a92d09c5330fa061df4e37685dab5cf5a0b0997136fcdab179eae39a1a36b39.
Its fresh complete instructions copy three float words44/48/52 into the
result. This is the Transformation override, not LevelObject's different
position getter or a pointer/reference return.

The checkpoint radius is a signed int at76. Range loads it, calls i2f and
compares the converted radius >= computed float distance with fcmpge.
The source preserves that ordinary ordered relation; NaN does not become an
invented success case. WCH's inline getter uses an integer radius at84, so its
offset is not copied. Fresh Checkpoint constructor48 clears76, and Load42
copies a serialized word into76, corroborating the field independently. The
range body has thirteen direct PLT call sites plus the one computed virtual
call, no selected global/GOT data load, no null check and no new bound policy.

All nine actual runtime imports are pinned by complete12-byte ARM PLT stubs,
decoded GOT addresses and original .rel.plt JUMP_SLOT/.dynsym identities:
fsub, fmul, fadd, f2d, sqrt, i2f, d2f, fdiv and fcmpge. Exact pins are in
each selected context and the proposed unit. No helper body, static global,
absolute call cast or new context profile is needed. MCP import GOT cell
values may be external-resolution placeholders; original ELF identities
remain authoritative rather than those substituted display values.

All ten unique direct callers were freshly captured in full. Money's six
Ambulance/Delivery/Taxi pickUp/begin callers pass vector temporary addresses
and integer rates/levels through the same general registers as the time
method. Range also has Ambulance dropOff316, Delivery dropOff48, Taxi
dropOff224 and isInCheckpointsRange80 callers, sharing two pickUp callers.
Full caller extents/hashes and the actual callsites are retained. This
distinguishes vector copy/value ABI, float money return and byte bool range
return without adopting Ghidra's truncated void prototypes or hard-float
VFP assumptions.

Own src/game/missions/SideMissionMoneyRange.cpp uses ordinary scalar math,
a declaration-only nontrivial-copy vector prefix and a real named Checkpoint
virtual prefix through slot0x5c. That prefix follows the actual table: grab,
drop, setup, two destructor slots, AI/property methods, lifecycle/spawn-type,
material/triangle and GetPosition. Known method identities are not replaced
with fabricated padding methods. Only GetPosition's called signature is
independently proved here; unused prototype return types remain explicitly
provisional. The actual first undefined grab method owns the declared key
function; no metadata, destructor or helper body is defined. Object output
must still be checked rather than suppressing metadata with flags.

The radius field follows an opaque observed prefix ending at76. This is not
a complete Checkpoint inheritance/storage declaration or an allocation-ready
header; the constructor/Load access later fields. Likewise, the vector copy
constructor is only declared to retain the observed indirect by-value ABI,
with no framework implementation or runtime object instantiated. Actual first-candidate object inspection confirmed return-value copy elision
without an emitted vector constructor or additional import. Whole-library ODR compatibility and
running-game mission behavior remain outside this isolated body proposal.

Both methods are listed by pinned config/matches/ai-startup-sidemission.json,
which explicitly supplies -fno-strict-aliasing as WCH GCC4.2.1 reference
evidence. Initial Miami settings are the existing GCC4.4.0/O2/Thumb ARMv5TE
PIC/xscale baseline plus that supported flag. Other reference flags are not
automatically adopted, and this is not original Miami compiler provenance.

Own evidence is build/sidemission-money-range: mcp.json, related-mcp.json,
supplement-mcp.json, elf-context.json, checkpoint-context.json,
related-function-pins.json, provenance.json, wch-source-pins.json,
reference-compiler-config.json, inspect_context.py, read-only MCP drivers and
proposed-unit.json. The coordinator explicitly granted a serialized first-candidate gate. Both
isolated normal linked bodies now match; independent coordinator registration
and project gates remain separate. No data/helper/completed-unit credit is
assigned.

## First-candidate terminal proof

The unchanged first ordinary source compiled with its recorded baseline plus
pre-pinned WCH -fno-strict-aliasing. Current main tools accept all twenty-nine
original canonical R_ARM_THM_CALL roles, sixteen for money and thirteen for
range, against nine complete actual ARM PLT/import pins. Each original role
has full Thumb BL bytesfff7feff and implicit addend-4. Normal GNU ld resolves
all calls at the fixed retail addresses without an object/output patch.
Both complete selected symbol bodies equal original retail bytes.

| Method | Raw symbol SHA-256 | Normal linked symbol SHA-256 | Real raw/linked objdiff |
| --- | --- | --- | --- |
| Money160 |973df7855c1c55bc1327b29647bd871a2becc2e645c821e656c61ba10f8cc0ff |ec0e76356c068911c68a1997945f15ce765c2107832ed49b7809bcda2d64097a |84.7619% /100% |
| Range152 |c1ff63751649dc58d979556463959aa76bff6673e5772aac26c14964005dd27f |5ddbd2d1ad82f10133a89afd7a58c6d6cdf23cde7b3548076deae72182622c4f |87.61905% /100% |

Raw equality is false because original call words are unresolved. Actual
objdiff3.8.1 comparisons use the original object and original normal ELF
separately against independent original-retail reference artifacts, with no
rewritten view. Complete linked equality, not the raw diagnostic percentage,
establishes these isolated matches. Whole original object SHA-256 is
483fa52656996c39048b8427142c80e14f13217db4131685d979ef51a77eaf6f;
whole normal linked ELF SHA-256 is
4cdf55e8b3e8061fac6403e3372ad467dc065df0d15c2426444916e70aeafdff.

The sole two public object definitions and nonempty allocated sections are
the selected152/160-byte methods. Generic text/data/BSS remain empty; no
Checkpoint vtable, destructor, vector copy constructor, framework helper or
other metadata/payload was emitted. No outside alignment bytes are counted.
The runtime helper bindings are typed ARM absolute declarations of size0,
with zero allocated bytes. The same selected source reproduces the hidden
position result, actual virtual slot, signed radius conversion and indirect
vector parameter ABI without source-generated helper implementations.

Evidence under candidate-1 includes source.cpp, config.json, evidence.json,
complete-object-proof.json, actual objdiff-object.json/objdiff-linked.json
and original base/target artifacts. complete-object-proof.json is the
authoritative exhaustive two-function inventory with all sections/symbols,
original roles, flags, source and full file/symbol hashes. The initial local reporting loop displayed only the last symbol; that
historical JSON is archived as legacy-last-symbol-report.json. The local
harness now aggregates by unit/symbol/stage, and actual-byte-report.json
was regenerated for both symbols directly from unchanged original artifacts,
without a compiler run. Neither strict per-symbol verification was affected.
No source or compiler-flag variant was required. Canonical LF source SHA-256
remains899019488266560814702947f2f7ee373503dddea9482e1ad6647692f2ee05ea.
All compiler/linker/objdiff/report processes are terminal and the serialized
gate was released immediately. Full class/ODR and running-game mission
limits remain unchanged; isolated byte proof does not establish those claims.


Coordinator validation: full retail record and rebuild pass at 149/8,045
functions and 9,640/918,742 code bytes. All 329 tests pass with required
ARM comparison fixtures. All 85 prior unit definitions/evidence and 156
preceding database records remain unchanged; the five existing contexts
retain their pins. Independent original-object, linked-byte, ABI and
source/provenance reviews found no actionable issues. Clean-clone and CI
publication gates are recorded separately when completed. Confirmed facts
were appended through live Ghidra MCP and read back.
