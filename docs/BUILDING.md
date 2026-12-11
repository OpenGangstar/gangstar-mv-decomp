
# Build and verification

For read-only comparisons between retail ARM libraries, see
[cross-game binary comparison](CROSS-GAME-ANALYSIS.md).

## Toolchain

The checked probe uses NDK r4b GNU GCC 4.4.0 and GNU binutils 2.19. It
matches with ARMv5TE Thumb flags on the ARMv7-A retail target. This proves
the selected compiler and flags for that probe. Other units need their
own verification, especially ARM-mode or VFP code.

On Linux x86-64, use the checksum-pinned installer in
`config/toolchain/setup-linux.sh`. It installs the ARM toolchain under
the directory you supply and prints its bin directory. The host must
support 32-bit Linux programs.
The installer also extracts the API 8 ARM shared libraries used by the
explicit GOT-context profile; their individual hashes are checked at build.

For Windows, extract [Google's NDK r4b Windows archive](https://dl.google.com/android/ndk/android-ndk-r4b-windows.zip)
(SHA-256 `b6b859e18efa560fa7c6c84e9f9b7c21de360dadb365be8f100d810147728ed4`).
Put `build/prebuilt/windows/arm-eabi-4.4.0/bin` on `PATH` along with
32-bit Cygwin's `cygwin1.dll`, `cygz.dll` and `cyggcc_s-1.dll`.
See the [reference project's runtime setup](https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/docs/COMPILER-NOTES.md)
for archived runtime links. The 32-bit Cygwin driver can print transient
fork errors on modern Windows. Linux is the CI build environment.

Commands default to the `arm-eabi-` prefix for `gcc`, `as`, `ld`,
`objcopy` and `objdump`. Set `ARM_PREFIX` to a different executable
prefix or absolute prefix path if needed.

## Symbols, sections, and assembly

```sh
python -m tools configure
python -m tools disasm png_access_version_number
python -m tools fallback png_access_version_number
```

Generate the complete per-function annotated listing set with:

```sh
python -m tools disasm-all
python -m tools disasm-all --asm-root build/disasm-preview --limit 10
```

The default output is the committed `asm/<area>/` directory, with a
`functions.tsv` index under `asm/`. Library components are placed under
`asm/libraries/<component>/`; unresolved functions use `asm/unassigned/`. Listings include original and
demangled names, symbol values and sizes, instruction modes, source-marker
evidence and objdump instruction lines. Bounded, address-qualified filenames
handle duplicate symbols and long C++ names on Windows. The symbol table
sets each function's instruction range, including aliases. Output selects
game code by default. Add --include-vendored for library and unresolved
analysis listings. Gameplay-area labels and their evidence are
described in [Attribution](ATTRIBUTION.md). Generation requires `objdump` and `c++filt` from the
configured ARM toolchain. Rerunning updates generated files and the index,
and migrates unchanged, previously indexed `unassigned/` copies to their
assigned directories. Edited copies are preserved and counted in the output. Keep custom output paths
under ignored directories when generating optional library analysis.

Use `--address 0x...` after the name when it is ambiguous. This takes
the ELF symbol value, including bit 0 for Thumb. Configuration writes
`files.tsv`, `symbols.tsv`, `functions.tsv` and `inventory.json` under
`build/android-arm/catalogue`. The files table is the ELF's `STT_FILE`
inventory. Local symbol rows record the preceding file marker where
available. That marker is evidence to cross-check before assigning
ownership. Global, weak and folded symbols need independent attribution.
The functions table groups symbols with the same start, size, instruction
mode and section index. Join its comma-separated `symbol_indices` to
`symbols.tsv` to see every name and binding for an extent. The
`local_file_markers` column lists the distinct file-marker indices
supplied by local members of that group. A single marker gives a lead
for reviewing its global aliases. An empty list gives no file evidence,
and multiple markers require resolving conflicting evidence. The table
does not assign ownership. Unsized entries remain visible in the symbol
table.

The retail `relocations.tsv` lists relocation virtual addresses, numeric
ARM types and referenced symbol-table indices. Its addend column holds
explicit RELA addends and is empty for REL entries, whose addends are
encoded in the relocated bytes. A rejected comparison names the first
overlapping relocation for inspection.

Overlap checks use a conservative word for ordinary ARM relocations.
Dynamic TLS descriptors cover two words, and copy relocations use the
size from their linked symbol-table entry. The verifier still rejects
overlap rather than applying the relocation.

`sections/` holds file-backed allocatable sections. `.bss` is recorded by
address and size in the inventory. The fallback command reassembles a
symbol's retail bytes with their ARM mapping symbols and links the
result at its original virtual address. Treat it as an address-pinned
fallback. PC-relative dependencies still refer to the original layout.
Generated binary slices, assembly and objects stay in the ignored build
directory.

The default verifier checks file-backed symbols in individual sections with
deterministic placement, and rejects relocations touching those symbols.
It does not verify relocated pointers or imports, whole-library linking,
or `.bss` placement yet. objdiff 3.8.1 supports the ARMv5TE probe objects
and rejects objects tagged ARMv7. The exact-byte verifier provides the
match decision.

If object or linked bytes differ, a local retail build reports the first
differing symbol-relative byte and both sizes. A common prefix with a
length difference reports both sizes. CI uses recorded evidence and
reports expected and actual sizes and SHA-256 hashes when bytes differ.

### External Thumb calls

A code unit can opt into linked-code verification by declaring a nonempty
`external_functions` mapping. Each dependency name requires its original
Thumb symbol `address`, complete function `size` and pinned retail `sha256`.
The record command independently checks those values against the supported
retail image. CI requires identical configuration and recorded dependency
evidence. Dependencies are external context and receive zero extra credit.

For external dependencies, this mode accepts only ordinary REL `R_ARM_THM_CALL` relocations to undefined
global dependencies. Calls must have the canonical -4 implicit addend and
target the declared function entry. Compiled definitions cannot be replaced
by bindings. GNU as emits typed absolute Thumb declarations containing no
allocated bytes; GNU ld resolves the real compiler object while retaining
selected function sections and discarding unused sections. No dependency
instructions, output patches or no-op stubs are supplied.

The verifier checks object size, instruction mode and relocations, then
compares the complete linked function bytes at the original retail address.
Trailing compiler section padding is outside that symbol's credit. Other
sized definitions sharing its section and relocations outside its extent
are rejected; the linker still checks section placement overlaps.

The default linked-code path also validates canonical self-call relocations
to the same selected global Thumb definition. The caller is never listed as
an external binding. Unique symbol-table identity, entry and call-site Thumb
mapping, original metadata and normal linked BL destinations are checked
before full retail-byte comparison. The linked image may contain no
relocation tables, extra allocated sections or same-section veneers.
Registered GOT profiles retain their existing rules; a self-call combined
with a defined-ARM dependency requires separate verification and is rejected.
Self-only units without external bindings are not enabled by this path.
See [the complete boundary and proof](SELF-RECURSIVE-THUMB-CALLS.md).
The unresolved object call encoding is not claimed as retail-byte matched.
For objdiff, these units use their linked `.elf` as `base_path` against the
retail reference slice. Data, direct GOT references and other
relocations remain unsupported. Full-unit completion
and imported dependency bytes receive no credit.

An ARM PLT import uses the same dependency mapping with an additional
`plt_got` address. Its entry address must be even and four-byte aligned,
and its pinned size is12. The retail recorder verifies the standard
20-byte resolver plus12-byte entry framing, entry hash and ARM instruction
pattern. It decodes both rotated ADD immediates and the final LDR offset
to derive the actual GOT slot. That slot must have exactly one overlapping
REL R_ARM_JUMP_SLOT naming the matching undefined global function import
in .dynsym. Relocations overlapping the PLT instructions or additional
relocations overlapping the GOT slot are rejected, including wider TLS/copy
extents. The recorded context and configuration must agree in CI.

The generated absolute symbol carries ARM function metadata, allowing GNU
ld to emit the required BLX interworking instruction from the ordinary
compiler call. This binds existing retail PLT context without reconstructing
the PLT, imported implementation or runtime GOT. Such context receives zero
game credit. A synthetic C caller independently checks BLX destination and
rejects a wrong Thumb target mode; real selected functions must still match
every linked retail byte.

## Progress and ByteMatch

ByteMatch places verified game extents in their configured reconstruction
source files. Each such unit links to the actual repository source path,
so functions with common names such as `Read` resolve to the correct file.
Remaining member functions use the unique matching game C++ filename in
the retail manifest, following West Coast Hustle's class-based placement.
This applies to ordinary members, thunks and compiler clones, including
members emitted in another object's translation unit. File-scope helpers,
enclosing-function local names and members without a unique matching
manifest candidate retain the retail source candidate. Data retains its
original source grouping. Fragments in different areas remain separate even when
their retail source filenames agree. Unknown or conflicting ownership
appears as `<unresolved-source>` within the relevant area. Pending groups
do not receive an invented repository source path.
An adjustment thunk without its own source marker uses the emitted source
of its exact mangled target method when that source is unique. Other methods
of the same class do not establish ownership. Ambiguous targets and thunks
with an existing source marker retain their original grouping.
If a pending retail group and a reconstructed file share a viewer name,
the pending group receives a ` (retail)` suffix. They remain separate so
pending functions are not linked to a reconstruction that omits them.

Retail source candidates remain recorded unchanged in the inventory and
assembly listings as compiler-emission provenance. Viewer class placement
is inferred organization, not a claim about original compilation units.
They can differ from the reconstructed source layout: a weak reader emitted
in the original `GameObjectManager.cpp` can be reconstructed in its own
`StructsSVector3.cpp`. Viewer placement does not change that retail evidence
or establish original compilation-unit boundaries.

The retail evidence records each group's code, data and function totals
and the spans needed to assign configured verification results. CI uses
that evidence to publish every group, including groups with zero matches.
Each unit lists its full classified function inventory, following West
Coast Hustle's report structure, with mangled identity, demangled display
name and retail address. CI uses the toolchain's `c++filt`; exports without
an installed demangler retain the original name. Unmatched functions have zero match
percentage; only verified functions receive 100 percent. Exact aliases
share one entry, with the configured symbol preferred for verified matches.
Per-unit totals must sum to game coverage before a report is written.
All units retain incomplete status pending full code, data and linking
verification. Regenerate evidence with `python -m tools record` when
attribution or the verification configuration changes.

## Constructor GOT verification

The `animobject-constructors` unit opts into `verification_mode=miami_got_v1`.
The default relocation-free and external Thumb/PLT verification paths remain
unchanged. This initial mode supports only the researched C1/C2 object shape
and canonical REL10/25/26 roles. It does not generally accept GOT relocations.

The SHA-256-pinned `config/android-arm-got-context.json` contains ordered
symbol metadata and fingerprints derived from the original ELF. It contains
no retail binary or dependency payload. Live retail builds derive the context
again; CI regenerates identical C++/metadata sources from the versioned record.
The normally compiled seed functions and zero-allocation metadata declarations
reproduce the complete GOT/PLT using real, individually pinned NDK DSOs.
Only selected game function bodies earn credit.

The DSOs are found under the installed NDK's
`build/platforms/android-8/arch-arm/usr/lib`. Set `MIAMI_GOT_DSO_DIR` to
another directory containing those exact seven files when needed; the
override never bypasses hashes or order checks. Metadata assembly explicitly
uses `-meabi=5`. Per-build `*.context/provenance.json` records commands,
tool versions and immutable input hashes.

Objdiff 3.8.1 cannot parse the raw GOTPC object or complete linked context.
After original-image verification succeeds, a separate `*.objdiff.elf`
diagnostic retains only selected symbols/sections and uses zero-based
object-style section metadata. All instruction/literal bytes are unchanged
and checked against the original. This view never supplies verification
evidence or progress credit. See the
[constructor proof](matches/AnimObject-constructors.md) for limitations.

Code and function coverage count classified game functions. Byte ranges
are merged and exact aliases counted once. Engine, framework, runtime,
third-party and unresolved entries are excluded from game progress.
The catalogues retain the complete analysis inventory.

Data coverage counts classified file-backed game objects in the selected
data sections, merging overlapping ranges. Unnamed and unresolved data
remain outside this provisional denominator. The progress file exposes
data_scope and unattributed_stored_data_bytes for visibility.

The progress scope is gameloft_game_only. The libpng probes still build
and verify, but contribute zero bytes and functions to game progress.
Their successful verification count is reported separately. Failed builds
remove stale reports. Complete fields remain zero until original units
are fully verified.

CI rebuilds against recorded retail hashes and uploads the game report as
android-arm_report. The disasm-all command also selects game code by
default. Use --include-vendored for the complete analysis listing set.

Game-only listings and asm/functions.tsv are committed together. The
repository check rejects excluded components, unexpected assembly paths,
and index entries without a corresponding tracked listing.

## Catalogue and progress workflow

Run python -m tools catalogue against the pinned retail image to publish
config/files.tsv, config/symbols.tsv and config/functions.tsv.
After verified evidence changes, run python -m tools progress to refresh
function statuses and the marked README table. The --check option detects
stale output without writing files. CI checks symbol references, alias
coverage, source-marker references and game-only code totals.

See LAYOUT.md for schemas, DATA.md for data-accounting limits, and
../DECOMPILATION-AGENT.md for the selected-function procedure.

See [Stream/DataStream ABI research](STREAM-DATASTREAM-ABI.md) before adding
stream units or consolidating their partial class declarations. In particular,
base tail padding is reused by BufferStream and must not become explicit
padding merely to stabilize the current selected-function views.

## Compiler-owned local-string GOT verification

The separate `miami_local_string_v1` mode currently registers only
Structs::SpawnPoint::Read. It requires config/android-arm-local-string-context.json,
its configured SHA-256, the closed `miami-local-string-v1` metadata/source pins,
exact dependency pins and zero external named globals. Ordinary units and the
constructor mode retain their existing verification rules.

The original compiler object owns the complete 76-byte filename section.
Strict object/consumer checks precede a normal full-context link; linked
validation checks complete selected bytes, full GOT/PLT/import/global identity,
readonly pool/section ownership, exact linker-map input contributions and
immutable provenance. The compiler-local label may be discarded normally.
No select(kind="data") or symbol-boundary relaxation is needed for this
anonymous literal. Filename/context receive zero data or unit credit.

Live record/build reread the pinned image; CI replays the reviewed metadata
and source/DSO/object pins without retail. Only the 108-byte selected game
function earns credit after all checks. A separate diagnostic objdiff view
is generated after proof and never supplies progress evidence. See
[SpawnPoint evidence](matches/Structs-SpawnPoint-local-string.md) for the
consumer arithmetic, provenance, limitations and reproduction commands.

## Vehicle local-string profile

The separate `miami_vehicle_local_string_v1` mode registers only
Structs::Vehicle::Read. It requires the independently pinned
config/android-arm-vehicle-local-string-context.json and closed
`miami-vehicle-local-string-v1` context/object/helper/source records.
Its complete compiler and output pool is 68 bytes: a 66-byte NUL-terminated
filename plus two exact zero padding bytes. String and padding are checked
independently as well as through the full-pool hash; neither receives data credit.

The fixed normal link/map recipe uses `structs-vehicle-read.o`, complete
464-byte code at 0x29df78 and the owned pool at 0x5b9218. All existing
full-context, dependency, section/consumer, snapshot and original linked-byte
checks apply. Constructor and Spawn defaults remain unchanged. See
[Vehicle evidence](matches/Structs-Vehicle-local-string.md) for actual
relocation roles, PC anchors, replay pins and incomplete-ABI limits.


## NOBITS singleton context

The registered `miami_application_instance_v1` verification mode covers only
`Application::GetInstance()` at Thumb 0x282409. It validates the original
20-byte object and its two GOT relocations before normal fixed-context
linking. Its sole external global, `gApplication`, uses a closed typed
`elf_nobits` descriptor instead of a file-backed payload hash. Exact symbol
and section identities, extent, alignment and lack of overlapping relocations
are independently verified against retail. No synthetic zero-byte payload,
allocated substitute storage or runtime pointer contents are accepted.

The canonical context is `config/android-arm-application-instance-context.json`.
It separately pins metadata semantics, four generated source recipes, seven
DSOs, exact selected object and complete GOT/PLT/import/global identity.
Recorded-evidence CI replays those reviewed inputs without retail. Normal
linker map ownership and immutable inputs/outputs are mandatory. Existing
constructor, Spawn and Vehicle modes retain their original schemas and pins.
The singleton mode accepts no function dependencies or local-string override.

The full original linked code determines the 20-byte game match. Objdiff's
byte-preserving `.objdiff.elf` view follows original-image proof and earns no
separate credit; objdiff cannot parse the original GOTPC relocation or dense
full-context absolute metadata. The global descriptor and generated context
earn zero data/code/unit credit. See [complete evidence](matches/Application-singleton.md)
and [NOBITS design review](NOBITS-GOT-CONTEXT-REVIEW.md). Other globals and
larger functions require independent closed registrations.


## Defined ARM callees from Thumb callers

Default isolated caller units can explicitly declare the registered
`arm_code: aeabi_f2uiz_v1` dependency for the real Miami
`__aeabi_f2uiz`/`__fixunssfsi` ARM aliases at 0x376e2c. This is distinct from
an ARM PLT binding. The exact 84-byte function, aliases, mode, mapping,
metadata and lack of touching relocations are independently verified.
Arbitrary ARM addresses or implementations are not accepted.

Original caller relocations must remain canonical REL10 Thumb BL calls with
-4 addends to unique declared imports. Zero-allocation absolute EABI5 binding
metadata lets normal GNU ld perform interworking. Before any selected-byte
success, a mandatory post-link hook checks direct BLX state, architectural
Align(call+4,4), exact word-aligned target, immutable bytes and absence of
helper storage/preemption/veneers. Full linked retail-byte comparison remains
mandatory. Existing Thumb and ARM PLT entry schemas retain their behavior.

The required ARM compiler CI fixture covers both call-site alignments and
the actual production declaration/link path. Only observed linked EABI5
entry-presence variants are accepted; retail-helper pins remain exact.
Existing GOT caller profiles do not authorize defined-ARM dependencies and
need separate reviewed registrations. No fixture, runtime helper or pending
GOT context earns game credit. See [full proof and limitations](DEFINED-ARM-CALL-VERIFICATION.md).


## Driving HUD and Player NOBITS context

The separate `miami_driving_hud_show_v1` mode registers only
`CDrivingHud::show()` at Thumb `0x2b4f35`, with four exact defined-Thumb
dependencies and the original `Player::s_player` storage identity. Its
canonical record is `config/android-arm-driving-hud-show-context.json`.
Earlier constructor, Spawn, Vehicle and Application singleton profiles keep
their original schemas and pins. Defined-ARM caller overrides and local
strings are not admitted by this new caller registration.

Original-object verification proves all four canonical call relocations and
two precise GOT roles before normal GNU linking. The Player-only descriptor
adds a fixed PT_LOAD zero-fill/header proof without changing gApplication's
existing descriptor. No BSS payload or runtime pointer value is synthesized.
The complete selected body, full GOT/PLT/import/global context, ten allocated
output sections, original seed objects and strict canonical map contribution
are verified with immutable parsed/disk input and output joins. Recorded
evidence rebuilds the same normal context without retail.

Only the selected 664 game-code bytes earn credit. Synthetic seed code,
normal linker stubs, zero tail, imported helpers and NOBITS storage earn
none. The byte-preserving objdiff view is generated only after original
linked proof; raw GOT relocations and full-context absolute symbols are
unsupported by objdiff. See [complete proof and limitations](matches/CDrivingHud-show.md).

## Race reset and the shared Player storage identity

The separate `miami_race_reset_v1` mode registers only `Race::reset()` at
Thumb `0x2e715d`. It reuses the exact Player NOBITS storage descriptor while
keeping the earlier five caller modes and their context files unchanged.
Its canonical metadata record is `config/android-arm-race-reset-context.json`.
The unit records all eleven compiler flags explicitly; there is no inherited
`cflags` shorthand. Six defined Thumb helpers are independently checked
against retail, with an exact-six result guard before context generation.

The original object must contain the complete 276-byte template and exactly
thirteen relocation roles: eleven canonical calls plus GOTPC25 and GOT26.
All roles are proved before a read-only copied view exposes just the calls
to the shared validator. Literal LDR consumers align the PC; ADD-PC uses the
actual halfword-aligned PC at function+22. Normal linking must reproduce all
276 retail bytes, the Player GOT slot and typed absolute storage identity,
full GOT/PLT/import/global joins, ten measured allocated sections, complete
seed objects and one canonical selected map contribution. Generated inputs
are snapshotted before validation and tied to linker inputs afterward.

Recorded-context replay repeats the same ordinary link without retail input.
Only the selected 276 game-code bytes receive credit. Player storage, helper
functions, seed code, linker stubs and every other context section receive
zero code/data/unit credit. Raw GOT relocations and whole-context absolute
symbols are unsupported by objdiff; its separate metadata view preserves
selected bytes and runs only after the original full linked proof. See the
[research and production evidence](matches/Race-reset-research.md) and
[closed-profile design](MIAMI-RACE-PLAYER-CALLER-DESIGN.md).


## FollowCamera update and Camera storage identity

The separate `miami_follow_camera_update_v1` mode registers only
`FollowCamera::update(float)` at Thumb `0x352c79`. Its canonical record is
`config/android-arm-follow-camera-update-context.json`. All eleven compiler
flags, the source hash, the selected symbol and the eleven external helper
identities are fixed for this caller. The earlier six caller registrations
and their metadata records remain unchanged.

The original 756-byte object must satisfy all 41 relocation roles: 39 direct
calls, GOTPC25 at offset 716 with addend 692, and GOT26 at offset 720 for
`Camera::s_physicAttr`. Literal LDR consumers use aligned PC values; ADD at
offset 20 uses actual PC 24. The Camera-only NOBITS descriptor independently
checks writable loader-tail storage at `0xaa7e98`, its exact load header,
symbol identity, absence of aliases and absence of effective storage relocations.
It supplies no runtime pointer payload.

The ordinary production link verifies all selected retail bytes, complete
GOT/PLT/import/global context, ten allocated sections, complete seed objects
and sole selected map contribution. Parsed source and context records are
joined to immutable input snapshots before execution; generated objects,
resolved tool identities, command arguments, map and output are checked again.
Recorded replay performs the same link without a retail input. Only the 756
selected game-code bytes receive credit; storage, helpers, metadata and other
context sections receive zero code/data/unit credit. Objdiff uses a separate
byte-preserving diagnostic view only after the original normal image passes.
See [research and production evidence](matches/FollowCamera-update-research.md)
and [closed-profile design](FOLLOW-CAMERA-UPDATE-VERIFICATION-DESIGN.md).


## Camera initialization and qualified pure-virtual bodies

The separate `miami_camera_init_v1` mode registers only the 96-byte
`Camera::init(LevelObject*, int)` body at Thumb `0x350075`. Its canonical record
is `config/android-arm-camera-init-context.json`. This legal qualified-call
body does not replace the pure-virtual slot in the original Camera table.
The earlier seven caller registrations and context records remain unchanged.

All five original roles are mandatory: three canonical Thumb calls at offsets
28, 46 and 74, GOTPC25 at 84 with addend 72, and GOT26 at 88 with addend zero.
ADD at offset 8 uses architectural PC 12. The existing Camera storage identity
at `0xaa7e98` is reused without admitting this caller through FollowCamera's
validator. Normal linking and recorded replay verify the complete selected
body, full GOT/PLT/context, ten allocated sections, complete seed objects,
zero-allocation metadata and sole canonical map ownership. Parsed source and
record bytes, tools, commands, generated objects and output are tied to
immutable snapshots. Only the selected 96 game-code bytes receive credit.

`fps-camera-init` separately verifies its 236-byte body through the existing
native-call path. Its dependency on native Camera::init receives no extra
credit; the Camera body earns credit only through its own verified unit.
The GOT diagnostic uses a byte-preserving view after original-image proof,
while the ordinary FPS unit compares its linked ELF directly. See the
[Camera proof](matches/Camera-init.md), [closed-profile design](CAMERA-INIT-VERIFICATION-DESIGN.md)
and [FPSCamera proof](matches/FPSCamera-init-research.md).

## Character spawn and initialized mutable storage

The separate `miami_character_onspawn_v1` mode selects only the 152-byte
`Character::OnSpawn()` function at Thumb `0x31067d`. Its canonical context
is `config/android-arm-character-onspawn-context.json`. Source bytes, all
eleven compiler flags, the selected symbol, one native base helper and the
context record are fixed for this caller. Earlier caller registrations keep
their existing metadata and source pins.

The external `LevelObject::s_nodePoolID` array uses its own closed
`character_onspawn_initialized_mutable_v1` storage descriptor. It proves the
original writable, allocated PROGBITS section, exact 256-byte object identity,
initial file hash and complete stored PT_LOAD coverage, including raw header
and file-offset congruence. Initial file bytes do not assert runtime values:
native setup and loading code modify this array. The caller source declares
the external array without defining a second payload. Normal context metadata
binds a typed ABS OBJECT at the original address and allocates no table bytes.

Original-object validation accounts for all three relocation roles before
checking the direct call through a read-only copied view. GOTPC at offset 144
has implicit addend 132; GOT_BREL at 148 references the array with addend zero.
ADD-PC at offset 8 uses architectural PC 12. The resulting GOT offset `0x1e74`
must select the real slot at `0x6759fc`, containing the original array address
`0x6773f8`. Ordinary full-context linking checks all selected bytes, complete
GOT/PLT/import/global identity, ten measured allocated sections, both seed
objects, typed metadata and canonical sole-input linker-map ownership.

Live recording independently reopens the pinned retail image. Recorded replay
uses the fixed reviewed metadata and reproduces the same sources without a
retail input. Source, parsed records, compiler tools, command recipe, generated
objects, map and normal output are joined to immutable snapshots. Only the
selected function may earn game-code credit after the complete proof;
dependencies, linker functions, metadata and the array binding earn none.
The standalone array initializer remains a separate data verification unit.
Objdiff uses a byte-preserving diagnostic view after original-image proof.
See the [normal experiment](matches/Character-OnSpawn-normal.md),
[original object](matches/Character-OnSpawn-object.md) and
[closed storage design](CHARACTER-ONSPAWN-CONTEXT-DESIGN.md) for evidence and
the remaining partial-layout, return-type and callback qualifications.

## Callback and cleanup profiles

The `car-sounds-unregister`, `character-free-blood-objects` and
`side-mission-next-timer` units use their own closed original-address
profiles. Each admits exactly one registered game symbol, source, flags
and context. The callback methods share a declaration; the existing
assignment remains its own verification unit.

These profiles reuse the pinned GOT anchor, metadata and seed generation,
DSO checks and ordinary GNU linking. They validate the original compiler
object, helper and storage identities, complete GOT and PLT, dynamic
tables, exact program headers, every byte of each file-backed LOAD and
sole map contribution. The three new functions contribute 172 game-code
bytes. Mutable storage and synthetic context receive zero extra credit.
Live record/build and recorded retail-free replay use the same sources
and checks. See the [checkpoint](MATCHES.md#callback-and-cleanup-production-checkpoint).

## Stream copy and metatype factory profiles

The `stream-write-stream` and `game-object-manager-create-from-metatype`
units isolate two 160-byte game functions. Their dedicated profiles bind
the exact source, flags, complete original object and original-address
normal image. Both reuse the pinned GOT context, seven API 8 DSOs,
metadata declarations and synthetic seed generation. The loader checks
cover all GOT and PLT bytes, runtime relocations, imports, program headers,
complete file-backed LOAD contents and sole original-object map ownership.
The stack guard remains an undefined runtime import. The factory's Stream
vtable remains an absolute binding outside the isolated image's allocation.

The same closed checks apply to live retail verification and recorded
retail-free rebuilds. In-function literal words belong to their selected
function spans. External helper bodies, vtable bytes, loader context,
scratch seeds and partial class declarations earn no additional credit.
Raw Objdiff rejects the factory's relocation 26 and the copy loop's
relocation 25; actual linked diagnostics cover both complete functions.
See the [factory evidence](matches/GameObjectManager-create-from-metatype.md)
and [Stream evidence](matches/Stream-write-stream.md) for the source
provenance and remaining ABI uncertainties.

## World reuse verification profiles

`item-grab-scene-node` uses the existing mixed Thumb-call and ARM PLT
verifier. The other three units have closed original-address GOT profiles.
Each profile pins its source, compiler flags, original relocation roles,
complete normal image, and sole selected linker-map contribution. The GOT
profiles also verify the complete GOT and PLT, loader records, and
file-backed LOAD contents.

- `miami_load_metatypes_v1` verifies the 316-byte loader and its two local
  GOT-relative references to the original 88-byte read-only string pool.
  The compiler's pool and its dedicated read-only LOAD are checked in full.
  The pool earns zero stored-data credit.
- `miami_spawn_npc_position_v1` verifies the 140-byte positional overload.
  It preserves the by-value Glitch vector ABI and the measured virtual
  calls. The separate initialized mutable storage descriptor verifies the
  256-byte signed-byte `LevelObject::s_type` table and binds it at its
  original address. The descriptor carries no storage credit and makes no
  assertion about values after native initialization or mutation.
- `miami_scene_node_pool_name_v1` verifies the 196-byte string overload.
  It retains the measured weak string-constructor and reference-counted
  drop bindings, the string lifetime calls and the stack-check imports.

The four selected functions account for 892 game-code bytes in the retail
record. The helper bodies, GOT and PLT, synthetic seeds, and external
storage receive zero additional credit. The selected Objdiff views
preserve the original function bytes and mapping symbols and supplement
the original-address link proof. See the [world reuse checkpoint](MATCHES.md#world-reuse-production-checkpoint).
