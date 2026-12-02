# Driving HUD show verification

`CDrivingHud::show`, `_ZN11CDrivingHud4showEv`, reproduces its complete
664-byte Thumb extent at `0x2b4f35`. The retail body SHA-256 is
`3707672b9660f9e73b740ff2ce91631630a7a3cfa9d73262378700afe03df3d8`.
Independent isolated live and fresh retail-free production API runs produce
identical normal linked ELFs. Full-project publication gates are recorded
separately below when executed. Only the selected game function can earn
credit; all external context remains uncredited.

## Source and actual Miami context

The implementation adapts matched WCH `src/game/hud/CDrivingHud.cpp` at
commit `69988911f45f44aa0abe5305ed57be7161e1d984`. Source/header/configuration
blob pins remain in the local driving HUD provenance captures. The MIT
notice is retained in `src/game/rendering/WCH-LICENSE.txt`. WCH's compiler
settings are reference evidence, not proof of Miami's original build flags.

Fresh Ghidra MCP captures cover all 664 bytes, 322 reported instructions,
33 call sites, all instruction references, both caller/callee directions,
the four complete direct dependencies, Player getter and related vtables.
Root independently recaptured the complete body. Original bytes agree with
the SHA-pinned retail ELF; no Ghidra flow repair is claimed.

The caller sets visibility at offset 4 and tests logical flag words at 8/12.
Manager storage is at 16. Child show dispatch uses the observed primary
vtable slot 16. Miami's second flag word and component offsets are adapted
from actual instructions, rather than copied as a complete WCH layout.
Player's virtual getter at primary slot `0x44` is called twice: a null test,
then retrieval for `LevelObject::GetMetatype`. Accepted metatype values are
74, 242 and 5, differing from WCH. Application control storage is observed
at `0x179e4`, followed by handler pointer offset 8.

| Direct dependency | Thumb address | Complete bytes |
| --- | --- | ---: |
| activateAccelerometer(bool) | 0x2b4f19 | 28 |
| Application::GetInstance() | 0x282409 | 20 |
| DrivingControlHandler::enableAccelerometer() | 0x2c16f1 | 6 |
| LevelObject::GetMetatype() | 0x2a1ca1 | 48 |

All complete hashes are pinned in the verification unit. Helpers receive no
additional credit. The real undefined hide declaration establishes isolated
key-function ownership; no phantom methods, class metadata or helper bodies
are defined. Uncalled virtual return types, full class sizes, inheritance,
original enum typedefs, metadata ownership and ODR-safe shared headers remain
unproved. No objects are instantiated using these partial declarations.

## Bounded source hypotheses and original object

| Candidate | Hypothesis | Result |
| --- | --- | --- |
| 1 | Ordinary adapted source with unsigned metatype view | 664 bytes; comparison constants at offsets 200/206 reversed |
| 2 | WCH-supported signed metatype declaration/local | Identical original object; return signedness does not explain ordering |
| 3 | Reverse the first two pure equality predicates in the equivalent set-membership expression | Complete original relocation roles and normal linked bytes exact |

The third form remains ordinary readable C++. It changes neither the set of
accepted values nor call side effects. No register constraints, volatile
accesses, assembly, source padding or compiler-output rewriting are used.
All candidates use the configured GCC 4.4.0 O2/ARMv5TE/Thumb/PIC/xscale
baseline; exact flags are in `config/android-arm.json`.

The original object has one public sized definition and one nonempty
allocated section, both 664 bytes, with `$t` at 0 and `$d` at 652. Four
canonical REL10 call sites at 152/156/166/196 contain implicit BL addend -4.
REL25 at 652 names the GOT with implicit addend 640; REL26 at 660 names only
Player's static pointer with implicit addend 0. The word at 656 is the
unrelocated Application offset `0x179e4`, not a GOT relocation.

Literal LDR at 2 reaches 652, and ADD-PC at 8 uses the function-relative PC
anchor 12. The second literal LDR at 172 reaches 660. Indexed GOT loading
and dereference at 174/176 lead to the two observed virtual getters. All six
original roles and full template are proved before a copied section-header
view exposes only the four calls to the existing Thumb-call validator. The
original ELF and bytes remain unchanged.

Original object SHA-256:
`a2ff5f51de2b7ea90f6b7479dca7d9182b713da060c5a841ac80a68809dc0309`.
Unresolved symbol SHA-256:
`e18f5956934a37006a113709505896a79c1f6325e2f8093075ad8abd35841438`.
Source Git-blob SHA-256:
`17ef1c8ebb633ba050d5760d57a3aaa2f20980d19c4a6641bd4fddcdbfbbeea6`.

## Closed Player and complete context proof

Mode `miami_driving_hud_show_v1` accepts only this caller, its four exact
helpers and `_ZN6Player8s_playerE`. It preserves the earlier four profiles.
The Player object is a unique GLOBAL OBJECT/default definition in both
symbol tables, address `0xaa6490`, size 4, inside the original NOBITS BSS.
Its descriptor proves section identity, offset `0x425440`, absence of
aliases/overlapping objects and effective touching relocations. A separate
Player-only PT_LOAD proof establishes the fixed writable zero-fill segment
and its header hash. No stored bytes or runtime pointer value are invented;
the old gApplication descriptor and default behavior remain unchanged.

Final GOT origin is `0x673b88`; Player's slot is `0x6763cc`, offset `0x2844`,
with the original anonymous RELATIVE role and raw address `0xaa6490`.
Normal GNU linking verifies the complete 14,000-byte GOT, 3,656-byte PLT,
3,497 relocation roles, 310 named imports and 3,194 named global joins.
All seven ordered NDK DSOs and all generated source hashes are pinned.

The canonical manifest is `config/android-arm-driving-hud-show-context.json`,
whole-file SHA-256
`3fe890be018bdb4cf47a308ed9ea613a810f404142edaa61a3a1140e155796b9`.
Its eight-field semantic digest is
`1c994ee73eb4376e0cbad89aef4e620f925a9db28a03a081c156b49d6ec4d37a`.
Object, retail, DSO and source-artifact identities are checked separately;
they are not falsely described as covered by that semantic digest.

The normal link proves one canonical full-size map contribution from
`driving-hud-show.o(.text._ZN11CDrivingHud4showEv)` at `0x2b4f34`.
Complete allocated-section identities and byte hashes cover all ten output
sections. Original seed objects have 3,195 and 303 fully pinned relocation
roles. The uncredited 38,080-byte seed section includes 303 normal 12-byte
ARM linker stubs and a 1,212-byte zero tail, independently inventoried in
the map and symbol table. These are external harness context, not selected
game-code reconstruction.

Before/after snapshots bind source, original object, retail parsed/disk
bytes, DSOs, generated sources/objects, manifest, script, map and output.
Parsed final bytes must equal the immutable disk snapshot. Fresh retail-free
regeneration and normal linking produce the identical whole ELF SHA-256:
`aa039f25f83d89047a71c155261086a798c6ea5e3e3969925ee8ca4defc83e39`.

Objdiff 3.8.1 rejects raw relocation 25 and the original context ELF's
absolute symbols. The established byte-preserving linked-symbol view gives
100% against the independent retail reference; it normalizes symbol
and section metadata and removes unrelated context; selected bytes remain
unchanged. Complete original object/context/link proof precedes this
diagnostic view, and no raw object equality or score is claimed.

Local evidence is retained under `build/driving-hud-show`: immutable three
candidate objects, `context-candidate-1`, `production-candidate-1` live and
retail-free outputs, complete allocation/stub inventories, original maps,
input provenance, objdiff reports and final source/module pins. Peer review
revalidated both retained outputs, maps, seeds and provenance and found no
actionable issues. New negative fixtures cover original roles, typed Player
storage, context allocation/seed identity, strict map ownership, mode and
record boundaries, including unknown selected-object fields.


Coordinator gates: full retail record and rebuild pass at 143/8,045 game
functions, 8,364/918,742 code bytes and zero game-data bytes. All 329 tests
pass with required ARM comparison fixtures. Independent integration review
confirms all 81 earlier unit settings/evidence, 148 earlier database rows and
four context files are preserved. Clean-clone and CI publication gates are
reported separately when completed. Confirmed facts were appended through
live Ghidra MCP and read back.
