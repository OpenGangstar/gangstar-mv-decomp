# Touch region press query bounded research

The reserved pending game/input method is
_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE,
GLOBAL/default Thumb0x3674a9/148 bytes, SHA-256
d117d4b8fa45cd64f763ac24f12fef4a7c2ce0e4274319dfad24514138973e60.
The pinned WCH69988911f45f44aa0abe5305ed57be7161e1d984 counterpart is the
unique matched game TouchScreenBase.cpp symbol with irr instead of glitch
namespace,146 bytes, SHA-256
e7d208c7fc657fb2f87cf05086c48bb770e7fa67ef6fb3f7cdd6d50d09df276a.
This namespace relationship and source algorithm are leads; the cached
instruction similarity0.577778 is not body equality evidence. Source/header/
Point2D/rectangle blobs were checked against the pinned commit. MIT notice
is retained in src/game/rendering/WCH-LICENSE.txt.

Fresh actual MCP captured all148 original bytes/68 instructions, every
outgoing instruction reference, metadata, callers and six direct ARM PLT
calls. Memory equals the pinned ELF. There is no selected global/GOT load,
literal pool, computed call or effective dynamic relocation. Existing strict
Thumb-call/PLT support fits this selected body without a new context profile.
Three initial source candidates and a separately authorized flag test produced
identical nonmatching bodies;
no code/data/helper/unit credit is claimed.

The signed slot count is loaded from this468. Each visited slot is56 bytes,
beginning at this8. Its current point has signed short x/y at slot12/14,
giving this20/22 for the first slot. Has-points is byte32 and active is byte44,
giving this40/52. These facts are independently corroborated by fresh full
constructor140, getTouchPoint36, getNumPoints34 and touchBegan152 captures.
The constructor initializes eight slots at stride56, including three point
prefixes and both flags, then clears count468. Prior verified clear methods
also use the same active-byte stride; this new proof does not alter them.

The query tests each current point against a four-float rectangle in order:
x>=left, y>=top, x<=right, y<=bottom, then hasPoints and active. Comparisons
are inclusive; unordered floating comparisons fail. Signed point coordinates
convert to float through i2f. It returns true for the first qualifying slot,
otherwise false, with a signed count loop and no extra normalization or
global state. The actual method ABI has this in r0 and rectangle-reference
pointer in r1; bool returns in r0. There is no hidden rectangle or point
result. The two complete8-byte Android/iPhone wrappers were freshly captured
and call this exact base method. The96-byte actual TouchScreenBase vtable and
its normalized identities are retained as context, not generated metadata.

All three complete actual12-byte ARM PLT entries were freshly read and
independently checked through decoded GOT/JUMP_SLOT/import identities:
i2f0x27ed90/GOT0x673ed0, fcmpge0x27e97c/GOT0x673d74 and
fcmple0x27edcc/GOT0x673ee4. Exact full hashes are in elf-context.json and
proposed-unit.json. The six static sites use two conversions, two lower-bound
and two upper-bound comparisons. No runtime helper implementation or
absolute-function-pointer cast is supplied by the source.

Own nonmatching/input/TouchRegionPressed.cpp adapts the WCH short-circuit helper
using an ordinary observed point prefix, aligned56-byte slot and four-float
rectangle storage view. Opaque bytes include unaccessed vtable/point/time
storage; they do not identify complete original members. The class declares
only this selected method, with no constructor or virtual implementation.
The observed primitive fields establish offsets, not complete class/ODR or
allocation-ready shared-header compatibility. Rectangle field names describe
the tested values, not a recovered full framework template implementation.
Only the selected game method is proposed; actual object allocation and
helper/metadata emission must still be inspected before any matching claim.

Evidence under build/touch-region-pressed includes mcp.json,
related-mcp.json, callers-mcp.json, dependency-data-mcp.json, elf-context.json,
provenance.json, wch-source-pins.json, proposed-unit.json and read-only capture
drivers. The initial flags are the established GCC4.4.0/O2/Thumb ARMv5TE
PIC/xscale baseline. Full original object roles, normal fixed-address linked bytes and actual
objdiff were inspected under an explicit serialized compiler gate; results
remain nonmatching as detailed below.

## Bounded terminal results

Three valid hypotheses were compiled with unchanged baseline flags: candidate1
uses direct rectangle bounds and an observed point prefix; candidate2 uses
WCH's explicit local bound variables; candidate3 uses nested rectangle corners
and a declaration-only virtual Point2D prefix corroborated by constructor
context. All produced the same complete148-byte original function body. The
three-identical-output stop applies; no further register-order variants are
authorized without independent evidence. Candidate3's internal Cygwin fork
retry warnings ended in a valid object, not an untested source hypothesis.

The retained source is candidate1's ordinary readable algorithm, with only
the leading license-location comment changed after moving into nonmatching.
Its historical compiled source.cpp, source pin, flags and actual original
object/normal ELF remain immutable. Exact selected flags are -O2
-march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale with GCC4.4.0. No compiler flag forces metadata suppression or
register allocation. WCH's namespace remains irr in provenance; the Miami
selected definition uses glitch. Their actual full mangled names are retained
separately in provenance.json and research-status.json.

All candidate1 selected instructions/control flow and helper destinations
agree apart from high-register permutations at byte offsets16,18,30,40,62,
76,90,140 (hex10,12,1e,28,3e,4c,5a,8c). Retail keeps region in r8, count
in r9 and cached left bound in r10; the candidate uses r9, r10 and r8
respectively. No masked register bytes or partial equality are credited.
Normal linked equality fails across the full148-byte symbol.

The strict original-object validator accepts all six canonical REL10 calls
and complete actual PLT/import pins; each original call bytesfff7feff has
implicit addend-4. The object has only the selected sized public definition
and148-byte allocated text section; no extra metadata, vtable, destructor,
helper, data/BSS or outside alignment payload exists. Six resolved linked
call instructions differ naturally from raw object words; raw equality is
not claimed either. Real objdiff3.8.1 reports94.117645% for the original
object and99.411766% for the original normal linked ELF, never100%. No
rewritten diagnostic view or output patch was used.

Raw symbol SHA-256 is
914c80c9bf8a8269ad4d3be46c445adda8711c7ae44089d8623bc92c879f8a8b;
normal linked symbol SHA-256 is
148cd873fddbfe3adfacea459ead4df9229acd9f0daab73fc20f7bc71a5535d0.
Whole original object SHA-256 is
6c1c676c27c4ce1d6dd3e682f0ebbf18af1470bf86514be70c2a24898704744e;
whole normal ELF SHA-256 is
7d733cded4700fc037fc37eed99d28ad751e0f7ab1dfa37f82951810b33db74e.

Evidence includes candidate-summary.json with four complete original
inventories and research-status.json with verification unit null and all
credits0. Each candidate directory preserves source.cpp, config/retailrecord,
complete-object-proof.json and original base outputs. Candidate1 additionally
has the full original instruction-diff.txt, original reference artifacts and
real objdiff-object.json/objdiff-linked.json. All toolchain/report processes
are terminal and the compiler gate is released. Current evidence is useful
input research, not an active game-code unit or complete runtime type proof.

## Separately authorized per-unit flag test

A subsequent independent review identified concrete unit-specific compiler
evidence absent from the initial source pins: pinned WCH
config/matches/string-startup-touchscreenbase.json explicitly lists the
reference isRegionPressed symbol and -fno-strict-aliasing under GCC4.2.1.
The exact commit blob has SHA-256
fc538c2ec96d06ee8f24d0715a9bcf684fd9b06a85ac6378d2944a2d6bf60f3d,
now recorded in wch-source-pins.json and wch-unit-config-evidence.json. This
is WCH reference evidence, not original Miami compiler provenance. The
initial three source-form hypotheses all used strict baseline aliasing.

The coordinator authorized preparing a separately bounded fourth hypothesis:
byte-identical immutable candidate1 source plus only -fno-strict-aliasing.
Candidate4/source.cpp is byte-identical to the immutable first source.
No other reference flag was authorized or automatically adopted. All prior
artifacts remain unchanged and nonmatching.

After the explicit compiler grant, this one additional hypothesis completed
actual compilation and normal linking. Its entire selected raw and linked
function bytes are identical to candidate1; the same eight register-encoding
byte differences remain. Existing strict validation again accepts six original
canonical call relocations and actual helper pins, with only the148-byte
selected allocation and no extra metadata/data/RTTI/vtables. Real objdiff
remains94.117645% raw and99.411766% normal-linked. Both equality flags and
all code/data/unit credits remain false/zero. No more flags or source variants
were attempted or authorized after this completed test.

Candidate4's whole original object SHA-256 is
595b05d7a4088a341070e4d7fcda0f584a4e979e37649b364112ae0e5e7355fa;
whole normal ELF SHA-256 is
75f8b4b8dcefc35c1e8b7f3efd5311e368f1cbf919b6879606ed127958c01db6.
Whole-file metadata differs because the preserved exact source copy is named
source.cpp; complete selected function hashes above are unchanged. Candidate4
retains source.cpp, proposed-unit/config/evidence, complete-object-proof.json,
both actual objdiff reports and original base outputs. The three original
source hypotheses and new reference-config flag hypothesis are distinguished
in the machine-readable summary/status. All compiler/linker/report processes
are terminal and the gate is released. The retained first source remains
zero-credit research; the aliasing hypothesis is now tested rather than
left pending.
