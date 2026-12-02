# FollowCamera::update research

The reserved `_ZN12FollowCamera6updateEf` is Thumb 0x352c79, 756 bytes,
classified game/core. Source `src/game/core/FollowCameraUpdate.cpp` is an
ordinary research candidate3. Its current LF SHA-256 is
09cede2c78349c6b60062601ece91601dd25081dcbc27e3ae25b733ff7ccf9f4.
Three object-only probes and one reviewed normal-context experiment have completed.
The complete normal756-byte result is exact, but production registration
and its full gates remain pending; research still receives zero credit.
No code, data, metadata, helper or unit credit is claimed.

Fresh actual Ghidra MCP memory equals the pinned retail image. Original
ARM mapping symbols distinguish 716 Thumb bytes (319 instructions) from
the 40-byte literal pool at 0x352f44. Fresh read-only outgoing-reference
queries cover every one of the 319 starts. Ghidra's generic function view
exposes only 76 instructions because the existing fsub nonreturn mistake
truncates the graph; no annotations were changed. Complete original bytes
and the independent mapped decode remain authoritative.

There are 39 direct static calls and ten computed calls. Eleven borrowed
bindings comprise CameraManager::getInstance84, vector normalize116,
Camera::setPosition14, Camera::setLookAt14, scene getAbsolutePosition14,
FollowCamera::_init680, and five ARM PLT imports fcmpge/fsub/fmul/fadd/f2iz.
The dependency proof uses the complete unit-spec API, asserts a nonempty
11-name result, and pins native addresses/extents/full hashes. ARM PLT
identity comes from decoded retail entry instructions and the unique
original REL JUMP_SLOT/dynsym import, with separate fresh MCP readbacks.
Ghidra's runtime external placeholders do not identify these imports.

This caller also contains a GOT reference and is outside existing default
acceptance. The word at selected +0x2cc is 0x320ef8. ADD-PC at +0x14 uses
architectural PC selected+0x18, resolving GOT origin 0x673b88. The next
literal is GOT offset 0xa24, selecting 0x6745ac, whose original anonymous
RELATIVE relocation and raw value identify Camera::s_physicAttr at
0xaa7e98. Both symtab and dynsym describe that exact four-byte GLOBAL,
OBJECT, DEFAULT symbol in SHT_NOBITS .bss. Its section starts 0x681050 and
has size 4,593,584. No effective relocation overlaps those four BSS bytes.
No synthetic zero payload, stored hash or runtime pointer value is
claimed. This storage identity is distinct from Player and Application;
no existing closed caller profile accepts it. Only a future separately
reviewed descriptor/caller/context profile could provide production
verification. Predicted object roles are not measured roles.

Fresh constructor, Camera::init and primary-table evidence confirms the
Camera target at4, position8/12/16, lookAt20/24/28, selected state bytes32
and44, previousHeight48 and Follow yaw52/pitch56. Unknown intervals and
uncalled virtual prototypes are explicitly partial views. Camera stores
the supplied LevelObject pointer directly. Character GetPosition slot92
returns a 12-byte value with hidden destination r0/this r1; getHeight148
returns float bits r0, setCameraOffset296 takes a const vector reference,
and getCameraOffset300 returns the consumed vector reference. Full fresh
Character and Camera/Follow primary tables establish these names. No
complete Character/Follow allocation or ODR-compatible shared hierarchy
is claimed.

A cold native branch converts the target Character subobject to the
Player primary pointer four bytes earlier, including null-preserving
conversion, and dispatches Player::show(false) at primary slot52. Fresh
Player constructor, Player primary table and show48 confirm this
identity. Candidate3 expresses the observed conversion through partial IMapTrackable
and Character base interfaces and static_cast; the earlier opaque view
is retained only in historical candidates. It does not establish complete
multiple-inheritance allocation sizes. Other unused Player return/prototype spellings are provisional.
The source preserves native dereferences and does not add absent null
checks. The state32 guard and scene-node word284 bit0 gate this path;
CameraManager's float at76 is compared with 0.25f. Original names for
these state/timer meanings remain unproved.

The static physics pointer leads to a pointer at48 whose unsigned short
at2 is tested against24573. If equal, _init(target,0) runs and state44 is
set. Road/triangle interpretation is a lead, not a recovered enum meaning.
The main body saves position.Z-previousHeight, computes the squared
position-to-target distance and converts it to signed int. Distances over
202500 conditionally replace the camera offset from getFacing and clear
state44; all other converted distances set state44. The exact signed-zero
and multiply/add cross-product expression comes from pinned WCH, rather
than a simplified horizontal vector.

When owner byte1654 and pointer1612 are nonzero, native code normalizes
ownerPosition-partnerPosition and passes that result to setCameraOffset.
Those names describe observed pointer roles, not a recovered gameplay
state. It copies the camera-offset vector before calls, reads getHeight,
and obtains targetPosition. Owner byte1110 activates another scene pointer
at744: its getAbsolutePosition result contributes a Z adjustment of
absoluteZ-targetZ-91.487701416015625f. Native order adds that adjustment to
both targetPosition.Z and previousHeight. The final setPosition uses
cameraOffset*450 + targetPosition, then restores the saved height delta;
setLookAt consumes the same targetPosition and replaces lookAt.Z with
previousHeight+180. The source preserves these separate operations.
It does not insert WCH's extra position.Z assignment or its duplicate
minimum/maximum branches, absent from the actual selected instructions.

Pinned WCH commit69988911f45f44aa0abe5305ed57be7161e1d984 provides
FollowCamera.cpp, CameraVariants.h, Camera.h, Vector3.h, LevelObject.h,
Character.h and the ai-startup-followcamera unit config. All file SHA and
Git-blob pins are retained. The per-unit no-strict-aliasing setting is a
reference-supported initial hypothesis alongside the established GCC4.4
O2/PIC Thumb ARMv5TE xscale baseline, not proof of original Miami flags.
The altered vector source retains its full Irrlicht notice; the game-body
MIT notice remains at src/game/world/WCH-LICENSE.txt.

Local ignored evidence is build/follow-camera-update: mcp.json,
full-context-mcp.json, related-layout-mcp.json, ownership-mcp.json,
player-visibility-mcp.json, plt-mcp.json, full-disassembly.json,
dependency-proof.json, wch-source-pins.json and reference-compiler-config.json.
object-proposal.json is inactive and explicitly research-only. The first
object probe, if granted, must retain original whole-object/section/
symbol/mapping/import/relocation inventory before any closed production
profile is designed. At preparation, no compiler, assembler or linker had run. The first
object-only result is recorded below; no normal/objdiff result is claimed.


## First ordinary object probe

The single authorized GCC -c invocation completed exit0 with no environment
warnings. Its original object is retained unchanged under candidate-1;
whole SHA-256 is 1d9dabe515874d5f571b4c073b400bbc727f2a0f17a6f89bc4ca098a89b06556.
The selected GLOBAL/default Thumb function is 752 bytes, not retail756,
with raw hash db6b40ae7680b354afc13cfe75a6e39dcda4d94e8b01ff9d7e152cb600cf70b2.
It is the only public definition and its752-byte text is the only nonempty
allocated section. No helpers, vtable, RTTI or dummy BSS are emitted.

All41 original REL roles have been inventoried before any call projection:
39 canonical R_ARM_THM_CALL words, R_ARM_GOTPC at712 with implicit addend688,
and R_ARM_GOT_BREL at716 for Camera::s_physicAttr with addend0. Every role
has its exact import identity, selected-section extent and original bytes.
The direct-helper multiplicities equal retail. Only afterward a copied
REL section-header view exposes the39 calls to the existing strict Thumb
validator; it passes all39 calls and the proper full-spec retail validator
passes all11 helper bindings. The original ELF and bytes remain unchanged.
This projection proves calls only and is not a rewritten object or match.

The original LDR at14 targets pool712, the ADD at20 uses architectural
PC24, and addend688 equals712-24. A second LDR at74 targets global index
pool716, consumed by the GOT load at76. These are measured original
consumer roles, not assumptions transferred from the retail pool offsets.
The generated mapping is712Thumb bytes/317instructions plus40poolbytes.
Its first code difference is the frame allocation at18:0x6c instead of
retail0x7c. High-register saves remain; later stack offsets, register
allocation and pool placement differ. No infrastructure blocker can
explain away the selected size difference.

A descriptive same-index comparison excludes only the original41 four-byte
relocation words:588 bytes remain,442 equal and146 differ. Different body
and pool positions make this an investigation aid, never a byte-match or
runtime-equivalence claim. No assembler, linker or normal-byte acceptance
was run. Complete section/symbol/role metadata, original disassembly,
source/flags/compiler hash and terminal logs are retained. The separate
Camera BSS profile remains unregistered, and all credit stays zero.


## Evidence-ranked second source preparation

Pure instruction alignment places the earliest substantive expression
schedule difference at retail+0xe0, after the common scalar distance work.
Retail captures the target's setCameraOffset slot296 and receiver before
the first GetPosition call, then reloads owner+1612 after that call to
obtain the partner receiver. Candidate1 cached that partner pointer and
materialized a named separation vector before looking up the setter.
That source form changes receiver lookup timing, partner reload behavior
and vector lifetime. It is not just an unexplained register permutation.
The pinned WCH body has no equivalent partner branch, so actual Miami
instructions are the primary evidence for this correction.

A second independently established correction is in the cold height path:
retail+0x276 loads absolutePosition.Z into r0 and+0x278 supplies targetPosition.Z
in r1 before fsub at+0x27c. Thus the adjustment is absoluteZ-targetZ minus
the91.4877014 constant. Candidate1 mistakenly used the reverse subtraction;
its generated operands confirm the error. Its immutable source/object
remain preserved and nonmatching. The descriptive algorithm above now
states the corrected retail operation.

Candidate2 is prepared, not compiled, in candidate-2/source.cpp with LF
SHA-256 d55035ab452daa8231c455c11f7e27aff12e2ef2ab4b3f04c1e07857f7259ba5.
It expresses the entire setter argument inline, reloads the partner in
that argument and corrects the height subtraction. No flags, type widths,
ABI declarations, offsets, helper pins or unrelated conditions change.
The expected original code should capture the setter before evaluating
the argument, reload owner+1612 after the first position call, and pass
absoluteZ-targetZ to fsub. Changed temporary lifetime may affect the16-byte
frame deficit, but no stack-size result is predicted as certain.

The first source's explicit null-preserving Player adjustment also emits
a branchless arithmetic mask where retail has two cold branches; this
remaining difference is recorded without adding another source change.
The exact proposal, preparation and source diff are retained alongside
candidate2. Source1 still remains at the ordinary src path pending a
fresh authorized compiler gate; no second compiler has been launched.


## Second ordinary object result

The second authorized GCC -c invocation completed exit0 without retry
warnings. Source d55035... is now at the ordinary src path; candidate1's
source and object hashes were verified immutable before that restore.
The second original whole-object SHA-256 is
3c506f8375e7637cb6c1b8c93d25677421ff5f227bef880011107b0998f535a5;
selected raw hash is
b4fb3e32c676daf5b84fad4a5310ef8550a175c190d08ffb5682014f1929ba37.
It remains752 bytes, one public definition and one nonempty allocated
section. All41 original roles remain39 canonical calls plus GOTPC712/A688
and GOT_BREL716/A0. The complete original inventory precedes the copied
39-call validator projection; all39 calls and11 proper full-spec retail
helper bindings pass. Original bytes are unchanged.

The expression/lifetime predictions are confirmed: the stack frame is
now0x7c, equal to retail, and setter capture and dynamic partner reload
at+0xe0 through+0xfe match the original target. The absolute-minus-target
Z subtraction is also corrected. Before the cold branch at+0x29e, all
remaining nonrelocation-byte differences are literal-load displacements
and the branch to the later init block, caused by the four-byte pool/body
placement difference. The substantive remaining cold sequence is the
Player conversion: source's null-preserving ternary becomes an arithmetic
mask, whereas retail has separate null and non-null blocks. This explains
why correct main-body allocation did not recover complete selected size.

A descriptive same-index comparison, excluding only the original41
relocation words, now has522 equal and66 differing bytes among588 checked.
This is an investigation aid, not credit or masked comparison acceptance.
There is still no normal linking, objdiff result, new descriptor, context
profile or production unit. Complete original2 inventory, strict role
proof, disassembly, exact flags/command and terminal are retained under
candidate-2. Further probes require a fresh explicit gate.


## Grounded base-cast preparation

Fresh PlayerC1 instructions at329f14 store a primary interface vptr using
STM r0!, which advances the constructor pointer by4 before CharacterC2.
Later writes install the Player primary address point at offset0 and the
Character secondary address point at offset4. The actual Player vtable's
secondary header at+0xb0 has signed offset-to-top -4 and a zero typeinfo
word. Actual IMapTrackable vtable64f098/12 and pinned IMapTrackable.h
establish a single getMarkerType virtual, without an interface destructor.
Player/Character typeinfo names are absent. This is constructor/table
storage evidence; no complete RTTI metadata or full class size is claimed.

Pinned WCH PlayerTest.h explicitly derives from IMapTrackable, Character.
That names-distinct class is a base-order reference lead, not a symbol or
complete-layout transfer to Miami Player. Added SHA/blob pins are recorded
in candidate-3/preparation.json; actual fresh MCP is
player-base-cast-mcp.json. The actual Player primary show method remains
slot52 and its bool argument ABI remains unchanged.

Candidate3 uses only these partial base interfaces and the language
static_cast<Player*>(target)->show(false). It replaces source2's opaque
null-preserving arithmetic conversion, without explicit branch control,
attributes, registers, stack storage or manual vtable loads. Source LF
SHA-256 is09cede2c78349c6b60062601ece91601dd25081dcbc27e3ae25b733ff7ccf9f4.
All source2 body corrections, flags and borrowed helper pins are unchanged.
A standard nonvirtual base downcast preserves null; this may produce the
retail split null/non-null cold blocks rather than the arithmetic mask,
but that remains an untested compiler hypothesis. Unused virtual return
prototypes and complete class extents remain provisional; no class is
instantiated. Source3 is prepared only in its candidate directory. Source2
and both original output snapshots remain unchanged; no third compiler
has run.


## Third ordinary object result: full-size prerequisite

The single candidate3 GCC-c invocation completed exit0 without retry
warnings. Original source1/object1 and object2 hashes were confirmed
unchanged first; the ordinary source now exactly matches source3 LF hash
09cede2c78349c6b60062601ece91601dd25081dcbc27e3ae25b733ff7ccf9f4.
Original object3 SHA-256 is
7c01d405cd127361ea1316f0cae01676f4611de0bd7ac9979d88d06e8117157f;
raw selected SHA-256 is
30e9706f1a28a4375539322e0eba3c797f728837b76767f76e4efb7298cdd51d.
The sole public definition and sole nonempty allocated section are756
bytes. There are no helper bodies, metadata or dummy BSS definitions.

The ordinary partial-base downcast reproduces the retail null/non-null
cold paths. The entire original mapped code is716bytes/319instructions
plus the original40-byte pool; the stack frame is0x7c. All592 bytes outside
the41 original four-byte relocation words agree at identical retail
indices. Those164 relocation bytes remain unresolved. This establishes
an object prerequisite, NOT a complete selected-function match or code
credit. No normal linker or assembler was run.

All41 original roles are independently inventoried:39 canonical REL10
calls at the exact retail offset/name identities, GOTPC at716 with
implicit addend692, and GOT_BREL at720 for Camera::s_physicAttr with
addend0. Only after this full proof is a copied section-header view used
to validate the39 calls. Proper full-spec retail checking validates all11
borrowed bindings; the original ELF is confirmed unchanged. The literal
LDR at14 selects716, ADD at20 uses PC24, and692 equals716-24. The second
LDR at74 selects720 for GOT load76. Original raw evidence is retained in
candidate-3/original-inventory.json, original-role-proof.json and
original-disassembly.json, with exact source/flags/command/terminal.

A distinct closed Camera BSS storage identity, caller validator and normal
full-context proof are still required. Existing Player/Application modes
must not accept this caller, and no production mode was added. All code,
data, metadata, helper and unit credit remains zero. Candidate1's incorrect
Z sign and all earlier failures remain explicitly historical and immutable.


## Actual normal-context proof and diagnostic comparison

The single reviewed normal context experiment completed all five ordinary
seed/metadata/link commands with exit0. It reused the immutable original3
object; no selected object was recompiled, patched or reconstructed from
expected bytes. The original normal ELF SHA-256 is
00376d63c8f55dc82d008cf438c750cf53f38d6d11409807a0e4c234bb82863a.
All756 selected bytes hash to
41b91cbbf78801695961905338eb5aa46a2aa12b604692a2bcec3f0b8d04aee5,
equal to the complete pinned retail extent. Actual full GOT14000 and
PLT3656 bytes, all3497 normalized relocation roles,310 imports and3194
named global joins pass. Camera remains typed ABS context in symtab and
dynsym; no allocated BSS or data payload is supplied. The sole756-byte map
contribution and all ten allocated sections were measured from this real
output, with complete seed and zero-allocated metadata proof. The first
seed compile emitted one Cygwin internal fork/retry warning, then exited0;
there was no manually repeated command or candidate. All command evidence
and before/after input hashes remain in context-candidate-1.

Only after that original proof, a separate diagnostic gate assembled a
full756-byte retail reference and made the existing byte-preserving
selected-symbol view of the original normal image. Real objdiff3.8.1 gives
100% for reference versus view. The original compiler object is unsupported
by objdiff because of ARM implicit relocation25; the original dense normal
ELF is unsupported because of out-of-section symbol addresses. Neither
original file is patched and no raw/original-direct100% score is claimed.
Diagnostic commands, versions, ABI/byte-preservation provenance and all
original input/output hashes are retained in diagnostic-1.

The proposed closed production profile is described separately in
../FOLLOW-CAMERA-UPDATE-VERIFICATION-DESIGN.md. It is isolated in the worker
worktree and its proposed unit/database row remain inactive. Full actual
production record/build/retail-free replay and coordinator registration
are still required; selected game credit remains zero at this stage.


## Coordinator production integration

The reviewed additive `miami_follow_camera_update_v1` profile is now registered
as `follow-camera-update`. The coordinator independently ran the ordinary
production verifier with the pinned retail image and then replayed the same
record without passing a retail image. Both executions completed successfully,
reproducing original object SHA-256
`7c01d405cd127361ea1316f0cae01676f4611de0bd7ac9979d88d06e8117157f`
and normal linked-image SHA-256
`00376d63c8f55dc82d008cf438c750cf53f38d6d11409807a0e4c234bb82863a`.
The full selected 756-byte extent and the complete closed context passed.
The production run retained Cygwin internal fork warnings; successful terminal
status and actual output verification establish the result. No source or
compiler-output patch was used. Logs, live/replay records and hash joins are
under `build/follow-camera-update-integration/` locally.

All 53 new pure regression tests pass in the coordinator worktree. Peer review
also passed 94 existing boundary tests. The new profile rejects bool/float
aliases in recorded typed metadata while leaving the prior six modes unchanged.
Only the selected 756 bytes are eligible for game-code credit. Camera storage,
borrowed dependencies, seed bodies, metadata, linker stubs and context sections
receive no code or data credit. Full repository, clean-clone and CI gates remain
required before publication; the preceding proposal sections describe their
historical stages.


## Complete coordinator local gates

The full 97-unit retail record and subsequent full retail build both passed.
All 412 required tests, tracked-file checks and generated-progress checks passed.
The resulting report contains 159 matched functions and 12,576 code bytes
(1.37%), zero matched data and zero complete units. All 228 report units contain
the full 8,045 classified function entries. All 95 prior unit records and six
prior context records are unchanged. The isolated 20-byte wrapper and 756-byte
update are the only added credited functions; the retained 680-byte _init
candidate remains uncredited. Ghidra MCP annotations were written and read back.
Source/context Git blobs equal verified disk bytes. Independent staged review
found no issues and no binaries or unrelated assembly were staged. Clean-clone
and CI publication gates follow this local integration result.
