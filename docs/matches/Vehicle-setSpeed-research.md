# Vehicle setSpeed ordinary-source preparation

Status: bounded nonmatching object research, not linked or matched. The selected
_ZN7Vehicle8setSpeedEv, GLOBAL Thumb0x347989/980 bytes, has SHA-256
a1f4643d7ed92bd3379d7d5895ea584b9bd492768171ad1a974255b794b8c6bb.
No matching object/link/objdiff or game/data/unit credit is claimed. Six bounded
ordinary object candidates were tested, with immutable snapshots preserved. No
shared header, root file or Ghidra flow was changed. A separate closed
object/context registration is still required.

Pinned WCH69988911f45f44aa0abe5305ed57be7161e1d984 has a matched game/vehicles
same-symbol872-byte lead in Vehicle.cpp. That code and its vehicle-cleanup.json
flags supply an algorithm lead, not a Miami layout or body proof. Its mesh
geometry, three collision bodies, field offsets and speed initialization differ.
Branch-weight variants were tested explicitly as research hypotheses; none
provided a byte match.
The retained WCH MIT notice is in src/game/rendering/WCH-LICENSE.txt.

Worker1's original full inventory and DEFINED-ARM-CALL-VERIFICATION.md were
reviewed before source. Own fresh actual MCP then captured the target and
related helpers/callers, plus new hidden-result virtual targets. The local
evidence directory is build/vehicle-set-speed: mcp.json, mcp-related.json,
mcp-supplement.json, virtual-abi-mcp.json and dependency-context.json.
The copied read-only inspector independently regenerated all original ELF
mapping/instruction/dependency records against the pinned retail SHA. Its
scripts and all field observations remain local reproducible evidence.

Ghidra's selected body is incomplete because an existing nonreturn annotation
on __aeabi_fsub suppresses later flow. It reports542 bytes/256 instructions/16
calls. This limitation is retained, not repaired or hidden. Original ELF ARM
mapping symbols instead establish Thumb code0x347988..0x347c23 and
0x347c3c..0x347d53, plus24/8-byte literal pools. Full independent decoding
covers948 code bytes/431 instructions and46 calls:43 direct, three virtual.
Every encoded instruction matches actual ELF bytes. Own MCP queried outgoing
references at all431 decoded addresses, including175 beyond Ghidra's reported
body. Empty refs there do not mean the encoded calls do not exist. Complete
980-byte actual memory equals ELF, including both pools and alignment NOPs.

Five related ordinary helper/caller groups were freshly captured: spawn-speed
helper, vector normalization, defined ARM conversion, all four complete direct
callers, and observed virtual position/front implementations. Independent PLT
decoding pins uidiv, idivmod, i2f, fsub, fmul, fadd and fdiv to actual complete
ARM stubs/GOT/JUMP_SLOT import identities. Direct defined dependencies are
Vehicle::getSpawnInitialSpeed(int), vector3d<float>::normalize and
__aeabi_f2uiz, sharing its real ARM entry with __fixunssfsi. Their exact full
extents/hashes and metadata appear in dependency-context.json. No helper body
is generated. The framework normalization implementation remains borrowed
context, not game-code credit.

## Observed partial storage and behavior

The early gate is byte1019, with any nonzero value returning immediately.
Before its later road-pointer null check, the original function dereferences
this+24 and then that context's pointer at48. The source preserves this order
and adds no earlier null policy. The road-info prefix has unsigned halfwords
buffer0/triangle2. The initial neighbor byte is selected through the buffer
pointer table and narrowed unsigned triangle/3 index. Its top two bits give
lane count, with zero replaced by one.

GetFront is invoked through primary address-point slot0x68 before the state
test. State272 equal6 writes zero speed980. Otherwise the code always calls
static getSpawnInitialSpeed(0), then flags384 bit29 selects retainedSpeed668;
without that bit, the returned initial value is saved at668. The chosen value
is saved at980. Only one collision-body pointer at592 is used: its velocity
pair at64/68 receives speed times front.X/Y, then is copied to308/312. WCH's
other two collision-body writes and speed-property pointer are absent.

The late road branch reloads buffer/triangle and neighbor flags. wrongWay is
(flags>>4)&3. If nonzero, edge is wrongWay%3; otherwise it is
((flags&3)+1)%3. The latter path contains an observed signed-negative-remainder
early exit. The readable candidate keeps that guard explicitly, while its
meaning remains unresolved because the masked inputs normally imply a
nonnegative result. It is not presented as a recovered safety policy.

Heightmap indices are per-buffer arrays of unsigned16-bit vertex indices.
The separate position pointer addresses global packed six-byte records of
three signed halfwords. Both branches convert X/Y after multiplication by
four, but Z is converted without scaling. The source uses defined int
multiplication on the bounded signed-short values, rather than undefined
negative signed shifts. No WCH mesh methods or absolute-position subtraction
are copied.

For wrongWay, direction subtracts vertex edge+1 from edge after modular
advance; otherwise it subtracts edge from edge+1. The position offset subtracts
the respective second vertex from virtual GetPosition. Direction is normalized
once through the actual external vector method. The dot product divided by
500.0f plus1.0f is converted through the observed unsigned helper and narrowed
to a halfword at road-info86. A fresh pointer/value reload replaces zero by
one and clamps the stored result to the earlier lane count. Array bounds,
coordinate meanings, corruption behavior and field names beyond these offsets
are not established.

## Hidden-result ABI and source limits

Actual Vehicle vtable0x64fe30/424 bytes holds primary slot0x5c pointing at
LevelObject::GetPosition0x29fb11/14 and0x68 at GetFront0x29f835/38, with actual
RELATIVE identities. All three selected virtual call sites place a twelve-byte
result destination in r0 and this in r1. Fresh target instructions corroborate
that contract. Ghidra's misleading stdcall/pointer-return decompilations are
not copied as prototypes. Ordinary three-float return-by-value declarations
model the observed hidden-result ABI.

The standalone source nonmatching/vehicles/VehicleSetSpeed.cpp contains only
the selected method, inline arithmetic and declaration-only dependencies. Its
opaque spans encode observed offsets rather than invented original members.
Placeholder virtual names only occupy unknown preceding slots; they have no
bodies and do not recover the complete Vehicle hierarchy. Only the two observed
virtual signatures are used. Static assertions constrain packed-position stride,
vector result size and the observed output offset. No runtime Vehicle allocation,
complete shared header, full object size, inheritance or ODR compatibility is
claimed. Pointee qualifiers, original signedness choices and floating-expression
evaluation/load order remain provisional until original compiler output exists.

## Still unsupported verification context

The three PhysicAttributes pointer globals are actual GLOBAL OBJECT/default
four-byte NOBITS symbols: neighborsWrongWay0xaa19bc/GOT0x675b10,
heightmapIndex0xaa19cc/GOT0x67604c and heightmapPosition0xaa19d0/GOT0x676094.
Actual section, no-touch relocation and PT_LOAD zero-fill-tail metadata are
pinned in the inventory. This proves initial ELF storage identity, not runtime
array contents. No zero-byte payload hash or allocated substitute is supplied.
The existing gApplication registration does not authorize these names.

Defined ARM helper0x376e2c/84 has its own closed interworking prerequisite,
reviewed by worker1/coordinator. Ordinary casts must produce the real calls;
no absolute function-pointer cast or helper stub appears in this source. A
future full-context mode must also distinguish canonical complete metadata
from the zero-sized absolute binding declaration used by isolated call tests.

Current fixed profiles do not authorize this method or these three globals.
Actual object inventories now establish each candidate's GOTPC/GOT relocation
locations/addends/import metadata and emitted section extents. None matches
the complete retail body. Decoded retail literals do not replace that object
evidence or authorize a context profile. A future
closed object proof, three-global NOBITS registration, full GOT/PLT/import/join
proof, canonical real normal-link/map/input provenance and all980 original
linked bytes are required before any code credit. Diagnostic views cannot
replace those layers.

build/vehicle-set-speed/source-proposal.json records source-only status,
six candidates/zero credit and exact actual dependencies. The initial flag hypothesis
is established GCC4.4.0 Thumb ARMv5TE PIC baseline with xscale and no strict
aliasing; WCH used GCC4.2.1 and additional documented flags. No claim is made
about original flags. The coordinator explicitly serialized the six bounded object candidates; that
gate has been released. No normal link was attempted.

## Bounded object results

The first compile exposed a mechanical duplicate identifier between an opaque
member and an unused placeholder virtual declaration. The member was renamed
unobservedStorage28 before obtaining candidate1; no ABI slot or offset changed.
The candidate-log.json file records exact flags/commands/source hashes and
object hashes for every hypothesis. Each candidate-N directory retains source.cpp,
object-report.json, original vehicle-set-speed.o and full instruction-diff.txt.
All objects are ET_REL/ARM40/EABI5 flags0x05000000. The only nonempty allocated
section is the selected function; .text/.data/.bss remain zero-sized, with no
extra definitions or allocated global storage. Full symbol and section tables,
all mapping symbols, every relocation/import identity and every decoded
instruction are retained in object-report.json.

| Candidate | Meaningful change | Object function bytes | REL count |
| --- | --- | ---: | ---: |
| 1 | Initial readable conversion/subtraction expressions | 940 | 50 |
| 2 | Reuse converted vertex after virtual call; unsigned lane locals | 816 | 43 |
| 3 | Restore repeated loads; branch hints and WCH extra flags | 944 | 50 |
| 4 | Sequential X/Y/Z conversion assignments | 944 | 50 |
| 5 | Sequential X/Y/Z subtraction assignments | 932 | 49 |
| 6 | Candidate5 plus WCH-documented stack protector | 932 | 49 |

Candidate6 initially produced no object because Cygwin exhausted fork retries.
The coordinator authorized an exact unchanged retry, which succeeded on its
first invocation. Its complete object is identical to candidate5. Retry command,
stdout, stderr, source hash and exit0 are retained under candidate-6/environment-
retry-1.*. The first failure is an environment failure, not a completed
compiler test. Six hypotheses were ultimately compiled successfully; no
additional variant or retry is planned.

The retained readable source uses candidate5's sequential arithmetic. Its
original snapshot whole-object SHA-256 is
e8148682dee3adfdf4b8a6272608be983fe21dd3be1459724363a700fee5ba77;
its complete 932-byte raw symbol hash is
4ed9adc0b0e637a2fb6cae193c2f049eb4c977a4d3d696a42f00b5e671397063.
The current research source differs from its immutable source.cpp snapshot only
in the leading status comment. The object has45 ordinary R_ARM_THM_CALL sites,
one R_ARM_BASE_PREL GOTPC role and three R_ARM_GOT_BREL global roles. Three
computed virtual calls bring its total to48, whereas retail has43 direct and
three virtual calls. The nine float-subtraction sites match retail's count;
integer-to-float sites remain18 versus16. Candidate1 has17 integer-to-float and
11 float-subtraction sites, showing that expression ordering and compiler tail
merging remain material, rather than explaining the mismatch solely as GOT
relocation words. The source's 68-byte stack reservation agrees with retail,
but its lane branch, register allocation, merged tails, literal placement and
complete extent do not match.

The original retail reference slice was assembled independently with original
ARM mapping symbols solely for diagnosis. Real objdiff3.8.1 rejected the
original candidate2 object with Unsupported ARM implicit relocation25. No
numeric objdiff score or rewritten-object comparison is claimed. Full original
retail and object instruction rows and differences are preserved independently
of the relocation inventories; no masked bytes or diagnostic comparison count
as proof. No linked ELF, normal context/map, completed unit, global payload,
helper body or game-data credit exists. The current three-BSS/defined-ARM GOT
context remains unregistered and must be proved separately before any future
full980-byte matching claim.
