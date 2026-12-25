# Trail Update: default-mode reconstruction research

## Update 2026-12-25: matched

Byte-exact (264 bytes, 0x2e2430) in `src/game/world/Trail.cpp` without hints, 2 attempts in this visit, at least 12 in total.

The block order of retail needs a probability between 30 and 45 percent for the mapped-buffer arm. The profile dump of the saved
form gave 63: 73 for a comparison with `> 0`, 61 from the early return heuristic and 29 from the call heuristic. Without the first one the
other two give 39. A single `const bool visible = activeIndexCount > 0;` that is both tested and passed to `setVisible` has two uses,
so the comparison is not moved into the condition before the probabilities are set, and `visible != 0` has no prediction of its own.
The dominator pass later replaces the value by the constants 0 and 1 on the two paths, which gives retail's instructions.

The first attempt had equal instructions but called `__aeabi_f2uiz` for the alpha; retail calls `__aeabi_f2iz`, so the value is
converted through `int` (second attempt).

`nonmatching/world/TrailUpdate.cpp` is kept because `cross-game-functions.json` names it. The later source
`TrailUpdatePersistCore.cpp` was removed; its note is the section "Later form" at the end.
The text below is the earlier history.

Status: six-candidate bounded investigation complete; best264-byte
near match, zero game/data/unit credit. No retail-linked equality claimed.

The reserved pending game/world method `_ZN5Trail6UpdateEv` is GLOBAL/default
Thumb0x2e2431/264. Pinned WCH has a matched same-symbol Trail.cpp:422 body
at0x3485f1/324. WCH supplies lifetime/alpha/visibility algorithm only:
Miami replaces its mesh-index copy path with a mapped IBuffer and mesh-buffer
control fields, so the WCH engine implementation/layout is not reused.
MIT notice is retained in src/game/world/WCH-LICENSE.txt.

## Complete actual context

Fresh selected MCP includes the full264 original bytes, all122 reported
instructions and outgoing references, the sole named caller TrailMgr::Update,
and all call records. Original mapping/raw bytes also include the natural
NOP at function+258 and float192.0 literal at+260 (00004043). Their inclusion
is not inferred from Ghidra's code-only instruction count. There are seven
direct call sites and one computed call; no selected GOT/global accesses or
effective relocations. Fresh related MCP covers full real IBuffer map118,
its const overload180 (distinguished), SMapBufferWriteD1 weak68,
TrailMgr::Update40, CreateMeshSceneNode1168, ISceneNodeC1 428 and
ISceneNode::setVisible32. Both full scene-node vtables300/308 are captured.
All original bodies and calls are distinct from loader-relocated addresses.

Four ARM PLT bindings are independently decoded/pinned through unique
JUMP_SLOT identities: i2f27ed90/GOT673ed0 (twice), fdiv27f0b4/GOT673fdc,
fmul27f18c/GOT674024, f2iz27e994/GOT673d7c. Two real Thumb callees are
IBuffer::map(E_BUFFER_MAP_ACCESS)42b531/118/hash
7ef4f2ff741c4608073e757c1d2a763271e1a12962802ce828f0af0a8c8b9802
and SMapBufferWriteD1 2e1e8d/68/hash
109e9e9f80ff18c335c772db920397fd19fe65a3c0df230456c48a3ff0a6ab2f.
Existing default verifier accepts all six bindings and seven original
canonical REL10 roles; no infrastructure extension is needed. Borrowed
engine/runtime functions and dispatch tables earn no matching credit.

## Observed algorithm and partial ABI

Life/count/point/active offsets24/16/36/44 and stride28 corroborate completed
ModifyLife research. Update decrements and clamps each visited life to zero,
stops at the first now-nonpositive life and counts only surviving records.
When activeCount*6-6 is positive, buffer pointer at80 receives indexCount20,
firstVertex24=0 and vertexCount28 from Trail+28. Otherwise only final
visibility is false. Miami does not copy WCH's index-array loop.

The mapped-buffer source at Trail+76 is copied to an eight-byte stack
SMapBufferWrite view: its first pointer owns a temporary reference increment
at buffer+4, its second word holds map(5)'s result. Actual code rereads the
source Trail pointer after the increment, so candidate2 represents the
constructor source as a reference to that pointer. The inline constructor
parameter spelling is a hypothesis, not a recovered external constructor
ABI; the real destructor identity and two fields are independently observed.
The source defines no destructor, drop/unmap implementation or metadata.

Each point's life and lifetime4 convert signed-intÃƒÆ’Ã‚Â¢ÃƒÂ¢Ã¢â€šÂ¬Ã‚Â ÃƒÂ¢Ã¢â€šÂ¬Ã¢â€žÂ¢float; quotient multiplies
by float192, converts through actual signed f2iz, then low8bits are written
to mapped alpha bytes27 and63 per72-byte pair (36-byte vertex stride).
The opaque bytes surrounding alpha are literal observed storage extents,
not invented semantic vertex members or instruction-padding buffers.
No clamp or unsigned conversion helper is substituted for signed f2iz.

Scene pointer84 dispatches setVisible(bool) through its primary vptr+72.
Actual ISceneNode and CMeshSceneNode address points are table+28, not the
usual assumption table+8. Their first19 real function slots, including the
two destructor entries, establish serialize/deserialize, destructor pair,
onRegister/onAnimate/onUpdate, render, getRenderVertexCount, getName,
two setName overloads, getBoundingBox/getTransformedBoundingBox,
get/setAbsoluteTransformation, get/setRelativeTransformation and setVisible.
Source declares those actual names rather than phantom virtual padding.
Unused return declarations remain provisional WCH/actual-name leads;
only called setVisible(bool)'s ABI is consumed here. The view does not
reconstruct virtual inheritance, original RTTI, object allocation, complete
class extents, original typedefs or whole-program ODR-safe headers.

## Preserved candidates and next bounded hypothesis

Candidate1 used direct mesh member writes, mapped-copy raw pointer input and
visibility calls in both branches. It emitted268 bytes with seven supported
roles; size check rejected it before link. Candidate2 captures the actual
mesh pointer and vertex count before the three stores, uses a source-pointer
reference for map setup, and makes visibility one common final virtual call.
It emits264 bytes and links normally, but differs from retail at+20; its
normal linked body is not verified. Both source snapshots, flags and
original objects are retained immutably. Candidate2 includes normal ELF.

In retail, common false/visibility/return code is the early fallthrough
before the larger positive map/alpha block. Candidate2 places positive
work early and common visibility late; the first count guard becomes an
extra far-branch sequence. The matched local mesh stores, map-copy reference
operations, signed conversions and alpha loop support the source hypotheses,
but similar operation counts do not establish complete equivalence.
Candidate2 has231 differing linked bytes after layout/address changes.
Real objdiff3.8.1 reports79.379036% original object and81.879036% normal
linked candidate; both are diagnostics, not masked/credited matches.

The coordinator granted the compiler gate again for the next bounded tests.
All three new commands terminated with valid objects and no environment
retry. No original source/output snapshot was overwritten:

| Candidate | Grounded change | Result |
| --- | --- | --- |
| 1 | Initial ordinary map/mesh/visibility source |268, size mismatch |
| 2 | Captured mesh inputs/reference-map input/common visibility call |264, normal linked mismatch |
| 3 | Candidate2 unchanged source, disable branch-probability guessing |244, changed registers/loop layout, size mismatch |
| 4 | Candidate2 flags, ordinary inactive early return before positive work |260, separate visibility-call tails, size mismatch |
| 5 | Candidate2 unchanged source, disable block reordering |252, loop/exit layout differs, size mismatch |

Candidate3 directly tested the hypothesis that branch guessing alone caused
the observed placement; it changed register pressure and loop layout beyond
the desired block order. Candidate4's equivalent early-out form did not
retain the actual single shared visible/return block. Candidate5's directly
related block-layout pass test made initial loop layout less similar. These
are unsuccessful hypotheses, not inferred original flags or source forms.
The best candidate remains2. Its source is restored exactly to its immutable
snapshot hash below; later failure snapshots remain separate. Five valid
candidates are retained, with no sixth attempt planned without new source,
type/lowering or original-compiler evidence. The six-candidate ceiling is
not a requirement to consume an ungrounded final attempt. Existing verified
ModifyLife evidence supports offsets/alias behavior, not an arbitrary branch
hint, compiler schedule or runtime branch-frequency claim.

No unsupported branch hints, goto-address scaffolding, assembly, barriers,
volatile accesses, source padding, helper replacements or output changes
were introduced. No production tool or configuration was modified. The gate
was explicitly released after all candidate commands were terminal;
there is no live compiler/linker process and no future compile authorized by
this document. The default-mode verifier supports the measured dependencies;
remaining source/compiler matching uncertainty is separate from verifier
infrastructure limitations. All candidates earn zero credit. A later separately authorized final reference-source test is recorded below.

Preserved nonmatching source is nonmatching/world/TrailUpdate.cpp.
The immutable compiled candidate2 source remains separately pinned below. Ignored evidence and scripts
are under build/trail-update: fresh/related/scene/vtables/plt MCP captures,
retail-proof.json, proposed-units.json and candidate-summary.json. Candidate2
source SHA256a5b60be1eca626e0cae1def362688893f7e3cadd3e05d101978788d3a8e8432d.
complete-object-proof.json records complete original metadata/relocation
roles and exact linked difference offsets. Only one selected sized definition
and one264-byte nonempty allocated text section exist; no metadata, helper,
data/BSS or extra allocation is emitted. No successful terminal proof or
active production unit is created. ModifyLife and HUD artifacts are untouched.


## Sixth and final reference-max test

After the coordinator's separate grant, candidate6 used the exact pinned
Geometry.h:22 reference-returning `max_` template (`a < b ? b : a`) in
place of candidate2's named integer temporary/value ternary. Its original
Irrlicht notice is retained in the candidate source. The exact commit blob
and prepared source/provenance were recorded before the compiler gate.
No flags or other code changed from candidate2.

Candidate6's compiler and normal linker terminated normally without retry.
It emitted264 bytes with seven supported canonical REL10 roles, but still
failed the complete retail check at+20 (same layout boundary). The original
object hash is0115bb55b8746ccabf3a54257b35c4a6647a50685cf46779200cb36226541ea3;
raw symbol hash8ddf393c45993f665452c4dedaffd075fd52b755e50e05b650596cc66d370fbe.
Actual objdiff3.8.1 remains79.379036% raw and81.879036% linked; the normal
linked candidate differs in231 bytes. These are diagnostic comparisons,
not verified matches. Original candidate6 source/object/ELF, call roles,
complete differences and objdiff reports remain under candidate-6-reference-max.

The six authorized hypotheses are complete. Best candidate2 remains the
source selected for nonmatching preservation; its exact a5b60be1...8432d
source bytes are restored, and its original snapshots are unchanged.
No seventh attempt or compiler launch is planned. This is a source/compiler
matching limitation, not missing support for the six existing dependency
bindings. Only independent new source/type/compiler evidence could justify
a future explicitly bounded investigation. Current game/data/unit credit
is zero, and the compiler gate was handed back immediately after final
candidate6's gcc/as/ld were terminal. Diagnostic objdiff ran separately
without toolchain invocation.


## Nonmatching source preservation

The committed-source proposal is nonmatching/world/TrailUpdate.cpp with
canonical Git LF SHA25634f7e2f232ee18aa73505401ea86520554e73221f2ce171d6d44dedd681af727. It prepends only two status/license-path
clarification comments to the complete immutable candidate2 source bytes.
The compiled-source SHA remainsa5b60be1eca626e0cae1def362688893f7e3cadd3e05d101978788d3a8e8432d;
new comments are not claimed independently compiled. The original body,
original comments and all candidate artifacts remain unchanged. The MIT
notice resolves to ../../src/game/world/WCH-LICENSE.txt from this path.
No active unit/configuration or code/data/unit credit is proposed.

Machine-readable final source/flags/size/raw and linked hashes, exact
231-byte difference count, actual raw79.379036/linked81.879036 diagnostics,
all six candidate pointers, provenance distinction and zero credit fields
are in build/trail-update/nonmatching-proposal.json.

## Later form (TrailUpdatePersistCore)

Source: `TrailUpdatePersistCore.cpp`, intended as a generic GOT unit. The
older `TrailUpdate.cpp` research file on main is kept unchanged. This one
is adapted
from WCH Trail::Update, with glitch buffers (`IBuffer::map` through an
`SMapBufferWrite` whose destructor is out of line).

Best result (local opcode diff only; the harness was not run): 123
against 123 instructions, with a 40-line diff that is block layout only.
The instruction stream is the same apart from the PLT `blx`/`bl` pairs.
- Retail places the shared `setVisible(visible)` tail (with the epilogue)
  straight after the live-count test, and the mapped-buffer block after
  it.
- We place the mapped-buffer block first. The first
  `trailPointCount <= 0` test is also inverted (`bgt` plus `b`, instead
  of `ble`).

Needed to reach this point:
- an inline `SPrimitiveStream::setRange(count, 0, vertexCount)`, so the
  stream pointer is loaded once;
- a single `bool visible` passed to one `setVisible` call.

Tried, without effect: `__builtin_expect` either way on the index-count
test and on the loop condition (worse), and an early-return form.

### Attempt count: at least 10 (limit 6)

Trail-Update-research.md lists six candidates and this note implies at least four more.

### Diagnosis, round 21 (r21-d6, no new attempt)

The saved form was recompiled unchanged.

Simulation of block reordering (`rollout/bbro-sim`, which gives the real order for the saved form) gives retail's order
when the mapped-buffer arm of `activeIndexCount > 0` has a probability between 30 and 45 percent and the block
frequencies follow from it. The saved form has 85 percent in the final CFG: 73 for `> 0`, 61 for an early return. No
source form that lowers it is known.

Free recheck 2026-12-25 (not counted): `TrailUpdatePersistCore.cpp` in today's `tu-trail`: 264/264 bytes, 205 differing bytes.
