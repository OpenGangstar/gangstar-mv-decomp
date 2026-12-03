# Character::OnSpawn: first complete normal-context experiment

Current local gates passed: the complete 117-unit retail record and rebuild,
592 required tests, repository checks and progress checks. The local report
contains all 228 viewer units and 8,045 function entries, with 178 matched
functions, 16,614 matched code bytes and 256 matched stored-data bytes.
Clean-clone, CI and publication gates remain pending at this checkpoint.

Actual objdiff 3.8.1 rejects the original object with
`Unsupported ARM implicit relocation 25` (exit 1); its score remains null.
After full original-image proof, the byte-preserving linked diagnostic view
scores 100 percent on both sides against an independently assembled complete
retail reference. Four GNU reference commands and two CLI comparisons were
performed without recompiling or relinking. All original object, normal ELF,
view and selected bytes remained unchanged. Evidence is retained in
`build/onspawn-objdiff-diagnostic/diagnostic-1/final-proof.json`.

Subsequent coordinator production verification also passed: live retail and
retail-free replay reproduce both the original object and complete normal
ELF hashes recorded below. The two-unit production proof is
`build/character-spawn-facing-integration/production-live-replay-proof.json`.
All 26 tool commands returned zero without an external retry. Five diagnostic
streams were retained: two BFD warnings from byte-preserving view generation
and three compiler streams containing internally recovered Cygwin fork
diagnostics. Full repository and publication gates remain separate.

The first ordinary GNU link reproduces all 152 bytes of
`_ZN9Character7OnSpawnEv` at Thumb address `0x31067d`. The selected retail and
linked bytes have SHA-256
`2118687c3686b7502c2104b542c5cb44ee043edb58d81192515e9e3deca3d6b0`.
This first research checkpoint preceded the production verification noted
above. Published credit additionally requires the repository and CI gates.

The readable source is `src/game/characters/CharacterOnSpawn.cpp`, SHA-256
`cc98c6d0e37c1791582b24f2522679abf30458935b67218f627d6c1e4e921952`.
The unchanged original compiler object has SHA-256
`2b063edbe5e9d271ec9d5df3d87717d7668b19484abb64e558cd899f2456bbcd`.
Its sole allocated 152-byte function contains one canonical Thumb-call
relocation at offset 40, GOTPC at 144 with implicit addend 132, and GOT_BREL
at 148 with implicit addend zero. The full original template and all three
roles are checked before a read-only projection exposes the direct call
to the existing Thumb validator. See the [original-object checkpoint](Character-OnSpawn-object.md).

The frozen research plan, SHA-256
`14c3034228537491ed73eacc0aa112b928d7d3dcf1f148e7e7dbf207a1ce2ec8`,
pins 83 inputs. Its seven commands comprise GCC and linker version checks,
two ordinary C++ seed compilations, two EABI5 metadata assemblies, and one
shared `-Bsymbolic` link against the seven real, individually pinned NDK
DSOs in retail dependency order. All seven commands returned zero with
empty stderr. No external retry, source adjustment, output patch or
replacement helper was used in this normal experiment.

The complete resulting ELF has SHA-256
`5f0fe23ae20e29c1990ce200aa461738e169998c720f1a7f30b932deee57f2c2`.
The inspector verifies the complete 14,000-byte GOT, 3,656-byte PLT, all
3,497 relocation roles, 310 imports and 3,194 named global joins against a
fresh full retail inventory. All ten allocated sections are inventoried;
seed instructions, relocation roles and public definitions are measured
separately. The linker map assigns all selected bytes to the canonical
`character-onspawn.o(.text._ZN9Character7OnSpawnEv)` contribution.

The table `_ZN11LevelObject12s_nodePoolIDE` remains a typed, 256-byte ABS
OBJECT binding at its real address `0x6773f8`, in both symbol tables. The
caller context allocates no table payload. The original writable PROGBITS
and stored-loader identities are independently checked; their initial
file bytes do not assert runtime values. LDR consumers at offsets 2 and 4,
ADD-PC at offset 8 using architectural PC 12, and GOT offset `0x1e74`
resolve the real table slot at `0x6759fc`. The independently verified
standalone table initializer receives no additional data credit here.

The measured semantic context digest is
`66ee569f445a9ceb4d0b586206f67ca33b098a674819c00da3ddd4900f9fb5fe`;
the canonical LF manifest digest is
`31bbf2d8fd2b80534ce918aa5ad2168cfd92510c57e765fc797932d22db59cbe`.
All nine existing context files and 36 rendered sources retain their
registered pins. Production generation, recorded replay and allocation
acceptance remained disabled during this experiment.

Local evidence is retained under
`build/onspawn-context-research/normal-candidate-1/`, including raw command
streams, terminal status, original inputs, generated objects, linker map,
normal ELF, measurements and output hashes. The root independently reran
the complete pure inspector and rechecked all 83 input hashes and output
hashes before and after inspection in `build/onspawn-root-normal-review.json`.
An earlier audit caller compared an in-memory map tuple with its JSON list
representation and raised an assertion after inspection succeeded; the
corrected pure comparison normalizes serialization. No native command or
original output was repeated for that diagnostic correction.

The [source-preparation checkpoint](Character-OnSpawn-research.md) records
the qualified WCH algorithm lead and Miami differences. Full class layout,
original translation-unit ownership, cross-unit ODR compatibility, ignored
scalar return types, null-only callback execution ABI and the semantic
identity of the secondary scene-like pointer remain unproved. This exact
isolated function comparison does not establish a standalone runnable game.
