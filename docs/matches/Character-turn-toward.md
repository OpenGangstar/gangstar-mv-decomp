# Character::turnToward vector-by-value caller

The isolated ordinary normal link reproduces all 256 bytes of
`_ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf` at Thumb0x313331.
The full selected SHA-256 is
`fcdc91cb7adfd0ed5314202ffa13eeb57b0b8474438f09c8a7b900390e87d56f`.
The unchanged original object has sixteen validated canonical call
relocations. Actual objdiff 3.8.1 reports 92.201836% on the unresolved object
and 100% on the original normal linked function, on both sides. The raw
object is not byte-exact. Registration, fresh production live/replay and
repository gates remain coordinator-owned; this inactive submission
currently earns zero game/data credit.

## Provenance and scope

The unique pinned matched WCH lead is
`_ZN9Character10turnTowardEN3irr4core8vector3dIfEEf` at 0x2f22d5,296 bytes,
in Character.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984. The source
namespace is irr and the target namespace glitch; this is a namespace-aware
selection, not a same-mangled-symbol claim. Actual SHA-256/Git blob pins
for Character.cpp, Character.h, Quaternion.h, Vector3.h and the per-unit
ai-startup-character.json are retained in wch-source-pins.json and the
inactive DB proposal. WCH is an algorithm/expression reference. Miami's
native specialized initialization ABI was reconstructed independently.

The source is `src/game/characters/CharacterTurnToward.cpp`, canonical LF
SHA-256 `10b52965ea5c2e2866e1c57c8b92a1d3296e4eb89dcabafc54003fe2b0864149`.
The WCH MIT notice is retained at src/game/world/WCH-LICENSE.txt, and the
altered Irrlicht vector notice is retained in the source. The eleven
actual GCC4.4 flags are in the unit proposal. Xscale and no-strict-aliasing
are supported by the pinned WCH unit, whose GCC4.2.1 configuration does
not establish original Miami compiler settings.

## Actual behavior and ABI

Fresh actual MCP agrees with the complete retail 256-byte extent, which
contains 244 bytes of Thumb instructions and an internal 12-byte pool.
There are 106 instruction starts, including a cold sign branch following
the main epilogue, sixteen direct calls and four virtual calls. Every
selected instruction reference was queried. No global or GOT access is
present. GetRight at slot 100 and GetFront at slot 104 use hidden 12-byte destination r0 and
receiver r1. The vector-by-value argument arrives indirectly in r1 and
the step bits in r2, because the vector has a nontrivial copy interface.

The body computes the left-associated GetRight dot product, selects +1
only for ordered positive values and -1 otherwise, then multiplies by step
and negative float radians-per-degree. It captures scene setter at slot 156 before
getter at slot 152; getter returns a quaternion const reference. A native initializer
produces the rotation temporary, native operator* returns a separate
sixteen-byte value, and the captured setter consumes it. GetFront's dot
product is compared strictly against float -0.99. No clamping, normalization
or null guard was introduced. Source2's measured call sequence matches the
native sequence, including its receiver capture across callbacks.

The scene pointer is observed at this + 16. Actual Character/LevelObject
slots 100/104 and ISceneNode/CSceneNode slots 152/156 were checked in both
original ELF and fresh MCP. Each of the eight consumed table words joins
the loader's +0x10000 relocation through a unique anonymous RELATIVE entry;
raw tables were not incorrectly compared to loaded words without rebasing.
Uncalled named virtual signatures and opaque storage spans remain partial
ABI views; no complete hierarchy, class size, metadata ownership, runtime
compatibility or cross-TU ODR claim is made.

## Private native initializer interface

The actual callee is the LOCAL Thumb
`_ZN6glitch4core10quaternion3setEfff.clone.1` at 0x313269,size 200. This compiler
specialization of public set(0,0,z) receives only this r0/Z r1, not the public
three-float registers. Its complete body writes offsets 0/4/8/12 before
normalize and never reads the object's prior state. There is no extra VTT
or hidden input. The caller ignores its native quaternion-reference result
and consumes the known fully initialized temporary.

The successful source directly declares this native entry as a quaternion
value initializer with its exact assembler label. ARM's sixteen-byte value
return places the hidden destination in r0 and angle in r1, matching the
measured machine interface. This is explicitly a reconstruction-only
machine-ABI adapter; the native member-reference return and source value
return are different language prototypes. It is not a recovered SDK API,
a public set(float,float,float) declaration, wrapper implementation or synthetic helper.
The original object calls the exact real clone symbol with destination
sp + 16 and angle r1; operator* uses a separate destination sp + 0 and left/right
references r1/r2. Both declaration lowering and complete normal caller
bytes have now been measured.

The unchanged default validator accepts six complete real dependencies:
four independently decoded ARM PLT imports and the exact native clone and
quaternion operator*. No verifier/schema change, dependency body or
metadata repair is required. Ghidra's false floating-subtraction no-return
annotation truncates the operator* display; full original ELF 282 bytes,
113 mapped instruction starts and their actual MCP references are retained
instead. None of these engine/helper bytes receives game credit.

## Two bounded source probes and normal proof

Candidate 1 source 9a0547/object a95cf3 had 256 bytes and all 192 non-call bytes
correct, but GCC4.4 ignored the constructor assembler-label declaration
and emitted nonexistent retail constructor C1 at call offset130. Strict
verification correctly rejected it. That source/object/commands remain
immutable, and candidate1 was never linked or scored. Candidate 2 changed
only that declaration/interface and its nested expression; flags and six
bindings stayed identical. Both version and GCC-c commands completed with exit 0
with empty stderr and no retries. The canonical source was promoted only
under the separately granted second probe.

The successful original object is
`ae202967ee0302af2282f8734457dc1c01b288994f53a0edc0af5fd2dffadfd3`;
its raw selected-symbol hash is
`93ec7eff2e52c2702e7e0fce071e91b519b1d2f1e3fd1266542bb1bcdb3e3b4e`.
It has sole 256-byte ALLOC text, one public definition, data mapping at offset 244 and
sixteen canonical R10 calls; no extra metadata or tail is credited. All 27
actual second-probe inputs were checked after the compiler. The authorized
canonical-source replacement means the first probe's old canonical path
hash is historical; its saved source and object remain exact.

The coordinator's separate experiment used the original second object
and normal build.link_object with its six bindings, then independent
retail reference construction and real objdiff. Six binutils and two CLI
commands completed with exit 0; no GCC or output patch was used. The original normal
ELF SHA-256 is
`8a1dcf8ab107029fbe909113c3775bb62f7e885307b84cb3852112818d84383a`.
It has no remaining relocation and its complete selected body agrees with
the pinned original image at 0x313330. This is original ELF comparison,
not a rewritten diagnostic view or self-comparison. Only the selected 256
bytes, including their internal pool, are eligible; dependency/data credit
stays zero.

## Retained evidence

Own build/character-turn-toward retains claim, exact references, full MCP,
independent mappings, raw/loaded table joins, initializer proof, both source
diffs and original probes. Candidate 2 retains original-object-proof,
original-disassembly, input-pins, commands, terminal, object-comparison and
post-probe-review JSON. Preliminary source-readiness 17 and second-probe 27
inputs remain unchanged except the explicitly authorized historical source
replacement. The final package is written outside those frozen paths.

Coordinator normal artifacts are under root build/tt-normal: input-pins,
commands, normal-proof, final-proof, objdiff-object and objdiff-linked JSON,
plus original object-independent reference construction and outputs. The
final-submission folder contains inactive unit/DB proposals and their
hash ledger. All current files retain useful reproducibility or research
value; no obsolete file was identified and nothing was deleted.


## Coordinator integration

Independent coordinator production live-retail recompilation and retail-free
replay reproduce the original object and complete normal ELF hashes above.
The source is copied byte-for-byte, with the reviewed baseline compiler settings.
Ghidra MCP annotation write/readback is confirmed. Full108-unit recording passes
at170 functions /15,262 code bytes. All prior106 settings and evidence groups,
184 DB rows and nine caller contexts remain unchanged. The first506-test run
failed only on a fixture compiler terminal Cygwin vfork error; the original log
is retained and an unchanged full506-test retry passed. Repository/progress
checks passed. Full retail build, clean-clone and CI publication gates follow.


Full108-unit retail build passed, confirming170 of8,045 game functions and
15,262 of918,742 code bytes. All506 required tests passed on the documented
unchanged retry, with repository/progress and independent integration reviews.
Clean-clone and exact-head CI publication gates remain pending.
