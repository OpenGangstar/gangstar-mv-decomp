# Race reset: harder Player GOT caller research

Status: first ordinary-source object probe completed; all224 non-relocation bytes and the276-byte extent match. One complete ordinary normal-link experiment now matches all276 bytes and full context; production remains unaccepted, zero credit. Existing Driving HUD acceptance remains closed to its original caller; it does not authorize Race.

The exclusive selected symbol is `_ZN4Race5resetEv`, Thumb `0x2e715d`, 276 bytes, SHA-256 `0c44b3897db25303f3ab59fa2429dd18ff04c083b348fce3a97e4cb448bdb3c9`. The current catalogue independently classifies it as pending game/meta. Fresh own MCP in `build/race-reset/mcp.json` reads the complete original extent and119 instructions with every instruction's outgoing references. All15 call sites are captured,11 direct and4 computed. Full selected memory equals the pinned ELF; no Ghidra flow repair or write is performed. The two actual direct callers, RaceStart::revert14 and RaceWaitEnded::update164, were captured in full.

The pinned WCH same-mangled function at `0x3386c9` is matched120-byte game code. `Race.cpp:60-78` supplies an algorithm lead, not an equivalent body. Miami replaces WCH's race-owned path/current-waypoint state and vehicle opponents with Player/Character reset state, three Character opponent slots, two markers and two menu-text calls. Complete WCH Race.cpp/.h, per-unit `config/matches/race.json`, Character.h and MenuManager.h were verified against commit `69988911f45f44aa0abe5305ed57be7161e1d984` and hashed before source. The MIT notice is retained in `src/game/meta/WCH-LICENSE.txt`.

## Independently established behavior and ABI

Both40-byte Race constructors store the vptr at0, clear marker slots4/8, count12, rank16, state20 and exactly three opponent pointer slots24/28/32. The160-byte addOpponent takes Character*, increments the count without a bounds check and stores the pointer at24+index*4. Three cleared slots support the source's observed array prefix; no runtime count guard, complete class size or safe range beyond the original unchecked contract is invented.

Reset clears state20, calls `Character::clearFollowPath` on the global Player pointer adjusted by4, then clears whole-Player word0x5a0 and sets word0x5a4 to−1. Fresh892-byte Player constructor independently calls the actual Character C2 constructor with this+4 after storing its primary interface. A fresh1456-byte Character constructor and192-byte Race::setPlayerPath provide related context. The source's `characterContext()` expresses the observed offset only; no complete Player inheritance/allocation declaration is supplied. Character words0x59c and0x5a0 consequently map to those whole-Player words. Their original semantic field names/types remain unproved and are represented as unknown words.

Rank16 becomes zero. Each existing Character opponent supplies an optional vehicle through virtual primary slot0x10c. If non-null, reset hides that returned object's minimap marker and calls showHighlight(−1). It clears the opponent's follow path and unknown words, disables reckless driving, invokes virtual **Stop at0xa4**, then clears the array pointer. The initial handoff's provisional “disable” interpretation for this opponent call was corrected by fresh actual vtable proof before source: Character slot164 is Stop,168 is enable,172 is disable. The count is then zeroed.

Each non-null marker, first8 then4, is hidden on the minimap and dispatched through virtual disable at0xac. The actual Checkpoint table resolves this to LevelObject::disable. These pointer fields are typed as the observed LevelObject dispatch prefix without importing a complete Checkpoint object. Finally, MenuManager::getInstance is called separately before setText for numeric enum slots19 and13, each textId−1 and null argument pointer. Those enum members' original meanings are unknown; the actual nested `MenuManager::eText` type is preserved in the direct-call mangling.

Full Character436, Checkpoint224, Player612 and Race16-byte tables were freshly captured along with original raw values/relocations. Actual named virtual prefixes through the consumed slots are declared; no fabricated padding methods or manual vtable arrays are used. The unused return types remain provisional. Character::getVehicle8, Character::Stop196 and LevelObject::disable188 bodies were freshly captured. The complete virtual tables, marker dispatch and returned pointer ABI remain separate from direct helper bindings; no runtime opponent subtype is asserted.

The six complete actual direct dependencies are clearFollowPath14, CHudManager::displayOnMinimap84, LevelObject::showHighlight292, setDriveRecklessly96, MenuManager::getInstance84 and its enum/int setText overload96. There are two clear-path sites, three minimap sites, one highlight, one reckless-driving call and two each of the menu methods, totalling11. All hashes and actual Thumb addresses are pinned in `retail-proof.json` and the inactive proposal. Entire helper bodies and instruction references were retrieved before source. Their code, globals and runtime implementation receive no credit.

## GOT and verification prerequisite

The final16 original bytes at `0x2e7260` are words0x38ca16,0x2844,0x5a4,0x59c. Actual Thumb ADD-PC uses architectural PC`0x2e7172`, which is halfword aligned rather than word aligned. Adding the first word produces the original GOT origin`0x673b88`. The second word selects Player GOT slot`0x6763cc`, with unique anonymous R_ARM_RELATIVE and raw original word`0xaa6490`, identifying `_ZN6Player8s_playerE`. The global is a4-byte GLOBAL OBJECT/default NOBITS definition. The existing independently pinned Player section/symbol/loader descriptor is reusable storage evidence, not authorization for another caller.

MCP loader-adjusted pointer values and BSS memory observations are retained separately in `tables-mcp.json`. No BSS payload or runtime Player value is invented. The shared Player descriptor's original writable zero-fill header remains independently verified. Normal context generation would need a distinct registered Race caller profile after an actual original-object template/role inventory and full normal-link proof. The completed original object independently establishes R25 at260 with implicit addend238 and R26 at264 with implicit addend0. The R25 addend is literal offset260 minus architectural ADD-PC anchor22, exactly238. The LDR literal address uses its separate aligned-PC rule; applying that alignment rule to ADD-PC would be incorrect. No production tool, existing profile, configuration or credit was widened.

## Prepared source experiment

Own `src/game/meta/RaceReset.cpp` is ordinary C++, with the source's current SHA in `proposed-unit.json`. It retains actual virtual method names, the constructor-supported Race prefix and opaque Character interval before two observed words. No classes are instantiated, class metadata is defined, or complete hierarchy/sizeof/ODR compatibility claimed. The real undefined virtual destructors/key methods keep any class metadata outside this isolated unit, but actual allocation output must still be inspected. No RTTI-suppression flag, volatile, instruction forcing, absolute helper address or compiler-output rewriting is proposed.

Initial flags are the established GCC4.4 O2/ARMv5TE/Thumb/PIC/xscale baseline plus the per-unit WCH-supported `-fno-strict-aliasing`. The pinned WCH GCC4.2 config contains other flags; they are not adopted automatically or described as original Miami compiler provenance.

The prepared `probe_object.py` pins the source and uses a fresh output directory, records exact compiler stdout/stderr/status and inventories every original symbol, nonempty allocated section, relocation and the complete selected unresolved template. It does not link, register a mode or grant credit. The first authorized object-only probe completed successfully; further compiler/linker launches require a fresh serialized coordinator gate. The existing exact Driving HUD, prior matches and shared tooling remain unchanged.

## Completed object-only evidence

Candidate1 preserves pinned source SHA61340d8613ae70eac0f6e4899e15f951744309c9a5f13a74ee8732c5460963e6. Original object SHA is c49dfa114f0bc84a9794577cf5df3046c4c6591793079516f12052fdf5dd97f9; unresolved selected-template SHA is748f8528c15d5c9e74e0afb24a5b67b4b3932de6a171ea2cced1a05f7f24953d. The sole nonempty allocated section contains exactly276 bytes, one GLOBAL function and no emitted class metadata, helper bodies or additional data. All224 bytes outside thirteen four-byte relocation sites equal retail. Eleven sites are canonical R_ARM_THM_CALL BL-minus4 to the six pinned helpers; the final two are the measured GOT roles. This comparison cannot establish resolved call/literal bytes or grant a match.

`build/race-reset/candidate-1/` retains command, source, stdout/stderr, terminal status, entire original ELF inventory, non-relocation diagnostic and frozen private object proof. Compiler exit was0; stderr retains one internal Cygwin fork warning. No linker ran.

## Successful unaccepted normal experiment

`build/race-reset/context-candidate-1/` retains exactly five successful GCC/as/ld command ledgers, complete sources/replay, original object and original normal ELF/map. The driver returned0 without an external retry. The first GCC command internally printed a Cygwin heap/fork warning but returned0 and produced a seed whose complete original text and all3195 named roles passed; that stderr is preserved. Other four commands returned0. Gate was released immediately after the terminal result.

Original normal ELF SHA is `0d3af0014f7cf8de9af1ebf5ccc30a01a7988800fd914165f143bb555b56695a`. All276 selected bytes match the pinned retail hash, including every call and GOT literal. Full GOT14000/PLT3656 hashes,3497 GOT relocation identities,310 undefined import metadata identities and3194 named global joins passed. Selected map ownership and all ten nonempty allocated sections were checked and recorded. Actual metadata objects have zero allocated payload; original global/import seeds pass complete fixed text and3195/303-role proofs. All immutable original inputs, parsed buffers, copies, map and output hashes remain tied. No helper/global/context/padding credit is claimed.

`postproof.json` independently rechecks original input snapshots, all command statuses, raw selected bytes, original seed proofs, full measured allocation inventory and map. Objdiff3.8.1 uses the existing separate byte-preserving selected-symbol view after the original full proof: both diagnostic symbol scores are100. The original normal ELF remains unmodified. No raw-object objdiff score is reported; R25 is unsupported by that diagnostic path. `race-reset.objdiff.json` records original/view hashes and exact selected bytes; the retail reference is explicitly a synthetic ELF container of unchanged pinned retail bytes. These diagnostic artifacts cannot authorize production credit.

Separate closed profile implementation, independent review, negative fixtures and coordinator retail/retail-free production gates remain required.

A production-adaptation audit identified a narrow research API-shape gap: the executed driver's added `retail_bindings(retail, calls.EXTERNAL_FUNCTIONS)` line supplied a raw binding mapping, whereas the API expects a unit spec containing `external_functions`; that line therefore checked zero helpers. The executed driver and its immutable snapshots remain unchanged. After detection, a separate correct full-spec call verified all six actual retail helper bodies, Thumb modes, sizes, hashes and relocation freedom, retained in `context-candidate-1/helper-retail-proof.json`; the existing full MCP/helper evidence also remains. The new production generator uses a complete spec and requires an exact six-entry return. Dedicated fixtures reject both a mock empty return and an actually altered helper body through the real canonical validator. This correction supplies the missing dependency check without changing any original compiler/linker output or granting credit.

The isolated production proposal comprises three new closed Race modules and additive changes to four current-root tool modules. Thirty focused pure tests pass;329 unchanged baseline tests pass with four toolchain-fixture skips, because no compiler was authorized for this phase. Existing module-level profile/constants were independently AST-compared unchanged. Pure live generation and recorded source replay agree, and the new validators independently accept the original retained normal ELF, allocation/seed/map proof. New profile/recipe still requires root production execution, required ARM fixture tests, independent review and full gates.


## Coordinator production execution

The coordinator's first production-path probe passed using the new closed
profile. Its original object and normal linked ELF exactly reproduce the
retained research hashes above. The root source hash, full eleven compiler
flags, original thirteen roles, six actual retail helper bindings, complete
context/seed/allocation checks, canonical map ownership and immutable
input/output provenance passed independent review. All five older context
files remain byte-identical. The inactive proposal's cflags shorthand was
corrected to the actual command's full flags list before this production
run; no compiler invocation used the invalid shorthand.

Local evidence is retained under build/race-reset-root-production/, with
terminal log build/race-root-production.log. This probe does not replace
the full-project retail record, required ARM tests, rebuild, clean-clone
and CI publication gates, whose results are recorded separately.


### Canonical Git metadata record

The committed context uses LF and SHA-256
`4ef488a7edb752972c96efc4b47ae20a865da3e55eade51f5d6cefa6b61c83fd`.
The historical private proposal's `cbf78faaf1a63194fd941812f8ae13d6a87a0ee195cf81151a1b93f5c884a260`
includes one final CR byte. Removing only that byte leaves the complete
parsed JSON, semantic digest `1c01310e95a72ac923e8da7c9ae6b9b897194c2502cbe479b9cc9783b25f6579`
and all four generated source artifacts unchanged. Original research files
and command/provenance snapshots were preserved. Fresh full retail metadata
was regenerated with an equality guard proving that only the Race context
file hash changed; all prior records and inventory remained identical.
The canonical-file production rerun and clean-clone gates are recorded
separately below when completed.


Coordinator validation: full retail record and rebuild pass at 153/8,045
functions and 10,716/918,742 code bytes. All 359 required ARM tests pass,
including thirty new Race negative/preflight tests. The complete report
contains all 8,045 actual function entries across 228 source units, with
zero game-data and complete-code credit. Canonical LF metadata normalization
changes no parsed data, generated source, original compiler object or normal
ELF; the canonical-file production rerun and all 359 tests passed again.
All 89 earlier unit definitions/evidence, 162 earlier database rows and
five earlier context files remain unchanged. Independent source, ABI,
original-object, linked/context, provenance and generated-evidence reviews
passed. Confirmed facts were appended through live MCP and read back.
Clean-clone and CI publication gates follow separately.
