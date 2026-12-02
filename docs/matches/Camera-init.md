# Camera initialization

The selected Miami game/core method is `_ZN6Camera4initEP11LevelObjecti`, Thumb350075,96 bytes. It stores owner atCamera+4, checks the shared physics pointer, calls SetIsOnGround(0,false), reloads the target field, and, when that field remains non-null, uses the retained original owner for the physics context and position. The ordinary source deliberately does not add an owner guard or cache/reload fields differently. Owner word24 is an opaque pointer consumed as a const PhysicAttributes reference; complete LevelObject size and original field names remain unknown.

The native SetPhysicInfo signature is `(const PhysicAttributes&, int, int)`, unlike the WCH lead. GetHeight receives physics-this inr0, vector-reference inr1, float10 bits inr2, integer0 inr3 and false atstack0. GetPosition virtual slot92 returns a nontrivial12-byte value with hidden result inr0/this inr1. The source retains an ordinary vector copy constructor to express that ABI. Camera::init is pure virtual with a legal out-of-line qualified-call body: the actual primary vtable slot4 remains `__cxa_pure_virtual`. An earlier undefined real virtual declaration isolates metadata ownership; no reconstructed vtable, RTTI or complete class layout is credited.

Pinned WCH commit69988911f45f44aa0abe5305ed57be7161e1d984 has no compiled Camera init counterpart. Its headers and related source are reference-interface evidence, not a transferred matched body. The standalone source SHA is25b94ec7c87535fb61da7bde75d5fadf68a32410b145335d85fc68218f848e40. The WCH MIT notice path and altered Irrlicht vector notice remain in the ordinary source. Full11 GCC4.4 O2/Thumb/PIC/xscale/noalias flags are explicit in the inactive unit proposal; they are experimental matching settings, not recovered retail compiler provenance.

One original object and one authorized normal context experiment were completed by worker1. Original object SHA2dce247896e83a6bbd2eb4f8ac85c5ab3df1e57a790bb0ef5478e67c87566681 contains unresolved symbol SHA608974da9711212d8de2ef5248b4cc4a2759a8c9c5bafd80546f618edac23d14 and all five measured relocation roles. Normal ELF SHAcb10bcfdf558396186464d81c5193f881a5672e39257a8821411a273243555b4 has complete selected96-byte retail SHA1ac89114c0bc401e8a2f2f0f1bb74ad1e3079172fdc17eded292787e62fa6df1, full original context, exact ten allocated sections and map SHAe0e967843c474cd85c9ec397c6fec4c55738958863803c1a3794dd3373043162. The inside-symbol NOP82 and three literal words are included in96; there is no outside alignment, helper or BSS credit.

The normal experiment's five commands all returned0. Captured internal Cygwin retry stderr is retained rather than described as warning-free. Its original source/object/42 inputs, generated objects, map and output remain immutable under worker1 `build/camera-follow-init/camera-context-candidate-1`; original prepared directories are historical evidence. This proposal adds portable typed source/record/tool joins rather than depending on those ignored research files in CI.

The new closed caller/profile, canonical context and pure fixtures are prepared separately. Actual-retail generation and retail-free source replay reproduce the same record; new production validators also accept the unchanged research image. Production compiler/linker execution, full root registration/regressions and any actual objdiff diagnostic remain pending. The inactive database proposal assigns zero code/data credit and distinguishes raw relocation proof from normal equality. See `docs/CAMERA-INIT-VERIFICATION-DESIGN.md` for the proof boundaries.


## Coordinator production result

The coordinator copied the exact reviewed proposal files, preserving all seven
prior context records, and passed all 47 new pure tests. Independent production
live-retail verification and recorded replay without retail input both passed.
Both reproduced original object SHA-256
`2dce247896e83a6bbd2eb4f8ac85c5ab3df1e57a790bb0ef5478e67c87566681`
and normal ELF SHA-256
`cb10bcfdf558396186464d81c5193f881a5672e39257a8821411a273243555b4`.
The selected 96 bytes, full context, seeds, all ten allocated sections, parsed
input joins and sole map contribution pass the production validators. Cygwin
internal fork warnings are retained in local logs; successful terminal status
and actual output proof establish the result.

Only after full original normal-image proof, actual objdiff 3.8.1 compared the
independent retail reference with the existing byte-preserving selected view:
both function entries are 100 percent. The original GOTPC object is unsupported
because of implicit relocation 25; the original dense normal image is
unsupported because of out-of-section symbol addresses. No original bytes were
patched and neither unsupported direct comparison is claimed as 100 percent.
Logs and immutable input/output hashes are under
`build/camera-init-integration/`. Full repository recording, rebuild, clean-clone
and CI gates remain required before publication. Only the selected 96 bytes
receive game-code credit; helper, storage, metadata and context credit is zero.


## Complete coordinator local gates

Full 99-unit retail recording and the subsequent full retail rebuild passed.
All 459 required tests, repository checks and generated-progress checks passed.
The report records 161 of 8,045 game functions and 12,908 of 918,742 code bytes
(1.40%), with zero matched data and zero complete units. All 228 report units
retain all 8,045 actual function entries. The previous 97 unit records, 173
database rows and seven context records are preserved. Independent staged
review passed; source/context Git blobs equal verified bytes and no assembly
or binary payloads are staged. Clean-clone and CI publication gates follow.
