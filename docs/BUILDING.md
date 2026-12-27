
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
manifest candidate retain the retail source candidate. Data belongs to the
retail file that owns it ([DATA.md](DATA.md)). Fragments in different areas remain separate even when
their retail source filenames agree. Unknown or conflicting ownership
appears as `<unresolved-source>` within the relevant area. Pending groups
do not receive an invented repository source path.
An adjustment thunk without its own source marker uses the emitted source
of its exact mangled target method when that source is unique. Other methods
of the same class do not establish ownership. Ambiguous targets and thunks
with an existing source marker retain their original grouping.
If a pending retail group and a reconstructed file share a viewer name,
they form one unit. Its percentage is the matched share of the retail file:
the functions and data that do not match yet count toward its totals at 0%.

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
A unit is complete ("linked") when every function of its retail file is
matched and every data row of the file is linked. Regenerate evidence with `python -m tools record` when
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
object-style section metadata. objcopy copies the selected sections at their
linked addresses; `zero_section_addresses` then sets those sections' `sh_addr`
to 0, makes their symbols section-relative and drops the program header table.
objcopy itself cannot move a section that shares the first PT_LOAD with the
file headers ("Not enough room for program headers"). Every unit's view goes
through this step, including the context-mode units (`miami_got_v1` and the other
closed profiles) and data units, not only generic GOT units. It edits only the ELF
header, section headers and symbol values of the diagnostic copy. All
instruction/literal bytes are unchanged and checked against the original. This view never supplies verification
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

## Generic GOT verification (`miami_got_generic_v1`)

New GOT-using functions should use this config-only profile
(`tools/got_generic.py`) instead of a dedicated verification module. The
unchanged compiler object is linked by GNU ld 2.19 into the same complete
pinned context as `miami_got_v1` (base record
`config/android-arm-got-context.json`, real Android-8 DSOs, ordinary seed
harnesses, zero-allocation absolute declarations of every other retail
global, `-shared -Bsymbolic`). The selected definitions are removed from the
declarations; everything else is the retail symbol order. No relocation is
patched, masked or rewritten.

The linker script places each unit input section through the pattern
`[s]elected.o(...)`, never the plain name `selected.o`. GNU ld loads a file
named plainly in a SECTIONS statement while it reads the `-T` script, before
every command-line input. That puts the unit's symbols into the linker hash
table ahead of the metadata and seed objects. ld assigns GOT slots by walking
that table, and bfd rehashes it as it grows, so two GOT symbols in one hash
chain can swap slots (`_ZTV7Molotov`/`_ZTV10HitWarning` at 0x675e1c, and
`s_animationSet`/`_ZTVN7gameswf16as_netconnectionE` at 0x676bc8). The pattern
leaves the object at its command-line position, after the seeds. After the
link, each `.selN`/`.lroN`/`.extN` output section must exist exactly once at
its declared address, with its input section's size.

Acceptance requires, in this order:

1. Object shape: the object defines exactly the selected global functions
   plus any declared `extra_definitions`, each in its own section; allocated
   payload is limited to those sections and the declared `local_rodata`
   sections. Only REL
   `R_ARM_THM_CALL` (to `external_functions`, an extra definition or another
   selected function),
   `R_ARM_BASE_PREL` (`_GLOBAL_OFFSET_TABLE_`), `R_ARM_GOT_BREL` (to
   `external_globals`, zero addend) and `R_ARM_GOTOFF32` (to a declared
   `local_rodata` section) are accepted. Every declared entry must be used.
2. Live retail (when available): the complete GOT/PLT/import inventory equals
   the pinned base record, the complete declaration order equals retail,
   every external function's bytes/PLT identity is pinned, each declared GOT
   slot's retail `.rel.dyn` identity matches the symbol (an `R_ARM_GLOB_DAT`
   naming it, or an anonymous `R_ARM_RELATIVE` whose retail slot value is the
   symbol's unique `st_value`; almost every Miami global slot is RELATIVE), and
   each `local_rodata` span is relocation-free read-only `.rodata` with the
   pinned hash whose only named symbols are its declared `local_objects`.
3. Linked context: the complete 14,000-byte GOT, 3,656-byte PLT, all 3,497 GOT
   relocations, all 310 imports and all 3,194 named global slots equal retail;
   no other dynamic relocation exists.
4. Per relocation: each BL/BLX decodes to the declared Thumb function or PLT
   entry (whose linked JUMP_SLOT names the import), each GOT literal equals
   the declared slot offset, each GOTPC/GOTOFF literal equals the value GNU ld
   must produce for the retail GOT origin and declared rodata address, and the
   linked rodata bytes equal retail.
5. `build.verify` compares every selected function at its original address
   with the recorded retail bytes, reporting the first differing byte.

Recipe for a new function:

```text
# 1. add the unit with only source/flags/symbols and the generic mode
"my-unit": {"source": "src/game/<area>/<File>.cpp", "verification_mode": "miami_got_generic_v1",
            "flags": [...usual Thumb flags incl. -fPIC...],
            "symbols": {"<mangled>": {"kind": "code", "address": "0x<thumb address>"}}}
# 2. compile only (no credit) and derive the context entries from retail
python <pool>/tools/tryunit.py <worktree> my-unit --measure
python -m tools.got_generic suggest my-unit build/tryunit/my-unit/my-unit.o <retail .so>
# 3. paste the printed external_functions / external_globals / local_rodata
#    into the unit, add the objdiff.json entry, then verify
python <pool>/tools/tryunit.py <worktree> my-unit
```

`suggest` reads retail literal/branch targets and fails if a retail GOT slot
names a different symbol than the object references; review its output
rather than editing it to fit. `external_globals` entries are
`{"got_slot": "0x..."}`; `local_rodata` entries are
`{"address", "size", "sha256"}` (plus optional `local_objects`) for a whole
compiled input section (for example `.rodata.str1.4`).

Unit hygiene: flags are allowlisted (`-O*`, `-m*`, `-f*` except `-fplugin*`,
`-W*` except `-Wa`/`-Wl`/`-Wp`, `-DNAME[=value]`, `-Isrc/...`); `-x`, `-B`,
`-specs`, `-include` and anything else are rejected, as is a `-D` that names
`asm`, `__asm` or `__asm__`. The unit source and the quoted includes it
reaches under `src/` must not contain those keywords, except in the asm label
form described below. Before linking,
`build_context` also runs the unit's own `gcc <flags> -E -P` and rejects the
keywords (other than asm labels) anywhere in the preprocessed output outside
string and character literals (this catches macro and token-pasting forms), and runs
`gcc <flags> -M` to require every input to be under `src/` or the toolchain
prefix (this catches `<...>` includes, includes outside `src/` and computed
`#include`). Evidence records must have exactly the four retail evidence keys
plus the generic record fields.

Extra definitions (`"extra_definitions": [sorted mangled names]`): when the
translation unit must also define globals that are not selected, such as the
D1/D2 destructors a deleting destructor (D0) calls, or a vtable emitted
because the class's key function is in this file, list them. Each must be a
defined retail global of the same type, binding and size, in its own
allocated section. The linker places each at its retail address as an
uncredited output section. Acceptance additionally requires that extra,
selected, rodata, GOT, PLT and `.dynamic` spans never overlap; each extra
links exactly once at its retail `st_value`; a BL/BLX from selected code to an
extra decodes to the retail address; GOT-referenced extras (e.g. a vtable)
equal retail through the complete GOT/global-binding proof; and dynamic
relocations outside `.got` occur only inside extra spans. Extras are never
compared and never credited (`provenance.json` lists them as
`uncredited_extra_definitions`). Miami has no RTTI: use `-fno-rtti` or the
object emits `_ZTI`/`_ZTS`, which are not retail globals and are rejected.
Prefer declaring a different override first in the class (making it the key
function) when the vtable is not needed. A selected function section may
end in less than one word of alignment padding (an 18-byte Thumb function
padded with one `nop`); the padding stays inside the selected span and is
not credited.

Switch lookup tables (`CSWTCH.N`): GCC turns some switches into byte tables
that are file-local `STT_OBJECT` symbols in `.rodata`. Declare the compiled
section as `local_rodata` with `"local_objects": [[offset, size], ...]`
(sorted, disjoint, inside the span; `suggest` fills it). Retail must show only
`STB_LOCAL STT_OBJECT` symbols matching `CSWTCH.N` lying wholly inside the span
whose (offset, size) pairs equal the list one to one; the compiled section must
hold exactly those local objects and no global or function symbol. Other
file-scope named statics in the section (for example
`static const char text[] = "...";`) are matched by (offset, size) only, through
the span size and hash, never by name. The list is
part of the evidence record, so the compiled side is re-checked by replay. When
GCC emits each table in its own section, declare one entry per section.
Function-local constants GCC names `_ZZ<function>E<name>.<n>` follow the same
rule. Their rows are `[offset, size, "_ZZ<function>E<name>"]`: they match by
(offset, size) and by that deterministic prefix, never by the numeric suffix.
A suffix-less `_ZZ<function>E<name>` (a static of a file-local function, such as
PVRT `GetModulationValue`'s `RepVals0`/`RepVals1`; got-tools-v3.3) has the row
`[offset, size, "<whole name>", "exact"]`. It matches by its whole name, never
pairs with a suffixed object, and must be `STB_LOCAL STT_OBJECT` on both sides.

Local writable data (`"local_data"`): GOTOFF references into writable storage
local to the translation unit, typically a function-local static and its guard
in the unit's `.bss` block (use `-fno-data-sections`, since GCC addresses the
block through a section anchor). Entries are
`{"<section>": {"address", "size", "kind": "bss"|"data", "objects": [[offset, size, name], ...]}}`,
plus `sha256` for `data`. `suggest` fills them in. The compiled section must be
NOBITS for `bss` and PROGBITS for `data`, writable, of the declared size, and the
retail address must meet its alignment. It may hold only local objects, it may
not be the target of any relocation, and for `data` its bytes must equal the hash.
The retail span must lie in writable `.bss` (NOBITS) or `.data` (PROGBITS), carry
no dynamic relocation, and contain only local objects lying wholly inside. Retail
and compiled objects match one to one by (offset, size), and also by name for
`_ZZ`/`_ZGVZ` symbols; a global, a function or any other named symbol in the
span is rejected. Each span links as its own `.lda<i>` output section, which
check_spans and the linked-section check cover. GOTOFF literals are checked as
for `local_rodata`, and `data` bytes are compared after the link. Local data is
never credited (`provenance.json`: `uncredited_local_data`) and is recorded in
the evidence record.

Per-string placement of merged strings is not supported. When GCC's string
order differs from retail, write separate named arrays, one section and one
`local_rodata` entry each.

Discarded definitions (`"discarded_definitions": [sorted mangled names]`):
when retail has a WEAK D1/C1 but no D2/C2 (GCC aliases them, the toolchain
here emits both), list the D2/C2. Each must end in `D2Ev` or contain `C2E`,
have its D1/C1 sibling selected or an extra, be absent from retail `.symtab`
and `.dynsym` (local and global) and from the declaration rows, and not be
selected, an extra or an external. Its section must hold only that function
plus local mapping symbols, its section symbol and local aliases, and must not
share a section group with a kept section. No relocation in a kept section may
target a symbol in a discarded section; the discarded body's undefined targets
must already be kept bindings, and they never count toward the "every declared
entry is used" check. The script removes the section with
`/DISCARD/ : { [s]elected.o(<section>) }`, an anonymous version script makes
the name local, and the linked image must contain no output section from it,
no symbol of that name in `.symtab`/`.dynsym` and no dynamic relocation naming
it. The complete GOT/PLT/import equality still applies, and the linked
defined `.dynsym` names must equal the retail declaration set (plus the two seed
symbols); no `.gnu.version*` section may be created. **A discarded
body is unverified source**: it is never linked, compared or credited, and
`provenance.json` lists it under `uncredited_discarded`.

Asm labels: the only accepted asm form is a label on an extern function
declaration without a body at namespace or `extern "C"` scope,
`void f(int) __asm__("_Z1fi.clone.3");`, used to call a GCC IPA clone. The
name must match `_Z\w+\.clone\.\d+` (or be a retail symbol name) and be
bound in `external_functions`. When the bound function is local in retail (a
GCC IPA clone has no `.dynsym` entry and no context row), the live check requires
an `STB_LOCAL` retail function at that address, and the link adds a small
assembled object that defines the name as a hidden absolute `STT_FUNC` at its
retail address (`.thumb_set` for Thumb). The BL then resolves directly, with no
PLT or JUMP_SLOT import. The name must appear in an asm label of the preprocessed
unit; after the link it must be a local `.symtab` function at its retail address
and absent from `.dynsym`. `provenance.json` lists these names as `local_bindings`. Any `STB_LOCAL`
retail function reached through an asm label is bound this way, not only
`.clone.N`. A local binding must not carry `plt_got`; `validate_spec` rejects it. Asm statements, labels on definitions, on
variables, on members, on function pointers, or combined with `static`,
`inline`, `typedef` or attributes remain rejected, in the source, its includes
and the preprocessed output.

Static initializer (got-tools-v3.2): a unit may declare
`static_initializer: {address, size, sha256, init_array}` for the translation unit's GCC
initializer `_GLOBAL__I_<input path>` (needed when header statics with dynamic
initialisation lead the anchored `.bss` block). The object must contain exactly
one such LOCAL FUNC, alone with its mapping symbols in a section named
`.text.<symbol>` of the declared size and mode, in no section group, and exactly
one init-like section: a 4-byte `.init_array` holding addend 0 with one
`R_ARM_TARGET1` or `R_ARM_ABS32` relocation to that function. No other relocation
may refer to the function. Its relocations go through the selected-code
allowlist (GOTPC; GOTOFF only into declared `local_rodata`/`local_data`;
GOT_BREL only to `external_globals`; THM_CALL only to declared
`external_functions` or, from v3.7.11, a selected function of its own unit; no
REL32) and count toward the "all declared externals are used" checks. The live check requires, by address, an `STB_LOCAL` `.symtab` FUNC
in retail `.text` of that size and SHA-256 that is not exported, named exactly
once by the retail `.init_array` (whose entries are all `R_ARM_RELATIVE` words),
with no other entry pointing into it. The link places it in its own output
section `.sinit` (part of the span checks), sends `.init_array` to `/DISCARD/` by
exact name, compares the placed bytes with the declared SHA-256 with no
relocation masking, and requires that the image has no init/fini array section
and that `.dynamic` has the pinned tag sequence and unit-independent values (no
`DT_INIT_ARRAY`/`DT_INIT_ARRAYSZ`), with DT_NEEDED in the pinned DSO order and its
address entries naming the linked dynamic sections. The GCC name never enters
`extra_definitions` or `discarded_definitions`; relocation proofs refer to it as
`<static_initializer>`. The declaration alone grants no credit, and
`provenance.json` lists it as `static_initializer`; a `miami_tu_v1` unit may
also select it (got-tools v3.7.11, below). The `.dynamic` check applies to every
generic link.

The unit's own `.init_array` word (got-tools-v3.8.0): the optional `init_array`
is the address of the retail `.init_array` word that names the initializer. The
link then places the object's `.init_array` there, in an output section named
`.sia` so that `.dynamic` stays pinned, instead of discarding it. The live check
requires the declared address to be the one retail word that names the function.
The linked word must hold the initializer's address with its Thumb bit and have
exactly one `R_ARM_RELATIVE` relocation. The word is data: `config/data.tsv`
counts it ([DATA.md](DATA.md)).

Local selections (got-tools-v3.3): a `symbols` entry may carry
`"binding": "local"` to select a retail `STB_LOCAL` function (a file-static
helper such as `_ZL11message_logPKc`, or a GCC `__tcf_N` atexit cleanup). It is
credited by address like any selected function. The name must not be a retail
global's name. In the object it must be a LOCAL FUNC in its own `.text.<name>`
section; it follows every selected-code rule. The live check requires, by
address, exactly one `.symtab` FUNC there, `STB_LOCAL`, in `.text`, with exactly
the configured name, and no `.dynsym` symbol at that address (retail has six
`__tcf_0`; the address picks one). The linked symbol is LOCAL at its retail
address and absent from `.dynsym`. Compiler-generated identifiers (`__tcf_N`,
`_GLOBAL__*`, `CSWTCH*`, `.clone.N`) must not be spelled in the source, its
includes or the preprocessed unit (strings and comments are ignored), so a
selected `__tcf_N` is always GCC's own; one other section of the same object
must both reference it and call `__aeabi_atexit` or `__cxa_atexit`. Local
selections named `_GLOBAL__*` or `CSWTCH.N` are rejected. A `.clone.N` local
selection must be `_Z<mangled>.clone.<N>`, which GCC alone can emit (the scan
forbids spelling it, and an asm label renames only an extern declaration); a
THM_CALL from another selected function's section of the same object must call
it. Retail spans selected by two units are rejected by `check_repository`, which
keys them by address and kind, not by name.

Jump tables (got-tools-v3.3): GCC places a `switch` table in `.rodata.<fn>`,
reached by one GOTOFF32 literal of `<fn>`, each word an `R_ARM_REL32` against the
section symbol of `.text.<fn>`. Declare it as
`"jump_tables": {".rodata.<fn>": {"address", "size", "sha256"}}` (suggest
proposes any relocated read-only GOTOFF section here, and analyze proves the
shape). `<fn>` must be a selected function. The section is read-only PROGBITS
of exactly the declared size and holds only `$d`, `.L` labels and its section
symbol. Every word carries exactly one REL `R_ARM_REL32` against a LOCAL symbol
or the section symbol of `.text.<fn>`, never ABS32, global or undefined. Each
case target (symbol + implicit addend - 4i) must be a halfword inside `<fn>`'s
own extent. The only references to the table are GOTOFF32 literals inside `<fn>`
to `.L` labels, and the table start must be one of them. A section group holding
the table may hold only `.text.<fn>`, the table and their REL sections. A
section name may appear in only one of `local_rodata`, `local_data` and
`jump_tables`. The live check requires the retail span inside a non-writable,
non-executable PROGBITS section, with the declared bytes, no dynamic
relocations, only `$d` symbols, and no overlap with `<fn>`. The table is
linked at its retail address (output section `.jt<i>`), so the GOTOFF literal
resolves through the placed-span path, and the linked bytes must equal
retail. Jump tables are uncredited data.

Span objects (got-tools-v3.4). Objects inside a placed span are never
credited. Each one is proven by retail address, size, binding, name and bytes
(the span hash, or zeros for NOBITS), and none of them may hide credited bytes or
relocations. `provenance.json` lists them under `uncredited_objects`.
`local_rodata` `local_objects` rows may be:
- `[offset, size]`: `CSWTCH.N`.
- `[offset, size, "_ZZ<f>E<name>"]`: `_ZZ<f>E<name>.<n>`.
- `[offset, size, "<name>", "exact"]`: a suffix-less `_ZZ` name that retail
  names too. When the span has no `local_objects` (retail names nothing in
  it), suffix-less `_ZZ` objects stay unkeyed, as in v3.2: the span hash
  proves their bytes (got-tools-v3.5).
- `[offset, size, "_ZZ<f>E", "C.N"]`: a GCC compound literal
  `_ZZ<f>E<len>C.<n>`, parsed with `_ZZ(.+E)(\d+)C\.([1-9]\d*|0)\Z` and only
  when `<len>` equals 2 plus the digits of `<n>` (otherwise the `.N` rule
  applies). Retail `E6C.2098` and our `E3C.3` then match.
- `[offset, size, "<name>", "named"]`: a file-scope static with a source name,
  such as `_ZN7WidgetsL13s_languageIdsE`. It must be STB_LOCAL STT_OBJECT with
  exactly that name, offset and size on both sides, absent from `.dynsym`. The
  name must not be generated (`CSWTCH`, `_ZZ`, `_ZGVZ`, `__tcf_N`, `_GLOBAL__`,
  `.clone.N`) or a retail global's name. suggest proposes it when retail names
  the same object.
- `[offset, size, "<retail name>", "foreign"]`: another owner's object inside
  the anchored block. The unit reserves it with a placeholder (also usable in
  `local_data` rows as a fourth element `"foreign"`): a LOCAL OBJECT of exactly
  that offset and size, never FUNC. The placeholder name is neither generated nor
  a retail name (write it `static ... __attribute__((used))`). Its identifier
  appears exactly once in the preprocessed unit (comments and literals
  blanked): its own definition (got-tools-v3.5). This scan sees names only:
  it cannot see indirect reach through a neighbour or a section anchor (such as
  `(&neighbour)[1]`). Such code is not caught here, but the placeholder's bytes
  stay pinned to retail by the span hash, and the relocation rule below still
  applies. No relocation may
  patch it, and no relocation whose symbol lies in the span section (section
  symbols and anchors included) may have S + A inside it. Retail must hold the
  named LOCAL OBJECT there, and every named retail symbol in the span must be a
  row.

In `local_data`, function-local static names compare with generated suffixes
normalised the same way (C.N, `.N`).

Relro local data (got-tools-v3.4): `"kind": "relro"` declares a
`.data.rel.ro.local[.<name>]` section of constant LOCAL objects holding
pointers, such as `_ZZN7Vehicle13grabSceneNodeEiPPPvE3C.5`. It carries
`sha256` (retail bytes) and `relocations` (sorted word offsets).
- In the object, each listed word has exactly one REL `R_ARM_ABS32` to a
  defined LOCAL symbol (or section symbol) of a section the link places (unit
  spans, selected code). No other word is relocated, and foreign rows are not
  allowed.
- In retail, the span lies in `.data.rel.ro`, and its dynamic relocations are
  exactly one `R_ARM_RELATIVE` (symbol 0) per listed word.
- When linked, the bytes equal retail. Inside the span, the dynamic relocations
  are exactly the declared `R_ARM_RELATIVE` sites. `.rel.dyn` holds its RELATIVE
  entries first, `DT_RELCOUNT` counts them and `DT_RELSZ` covers every entry.
  The grown `.rel.dyn` and `.rel.plt` stay above `.hash` and overlap no other
  section. Its entry count equals the context's `.rel.dyn` rows plus the
  extras' sites plus the declared relro words (got-tools-v3.5). Relro
  `objects` rows compare by name (suffixes normalised). No proof indexes `.rel.dyn` by position: GOT relocations are matched
  by slot.

suggest finds read-only sections reached only through relro words (string
tables) from the retail words. Symbolic relocations in relro (GLOB_DAT, ABS32
against a preemptible symbol) are not supported yet.

Data section names (got-tools-v3.4): a section attribute is allowed on data
only. Executable sections must be GCC's `.text.<function defined in it>`. A
placed data section must not start with `.text`, `.init_array`, `.fini_array`,
`.preinit_array`, `.ctors`, `.dtors`, `.tdata`, `.tbss`, `.data.rel.ro` (except a
relro row's own name), `.got`, `.dynamic`, `.note`, `.ARM.` or `.gnu`. It must not
be `.rodata.<selected function>` unless it is that function's jump table, and no
section may belong to two rows. Flags must match the kind (read-only PROGBITS,
writable PROGBITS, NOBITS, writable PROGBITS for relro). Names that GCC would not
choose by default are listed in `custom_data_sections`.

C2-only units (got-tools-v3.4): `discarded_definitions` may hold a C1 or D1
whose C2 or D2 is selected, when retail has no symbol of that name (in either
table, so no alias either). The two sections must be identical: same size and
bytes, and the same relocations by (offset, type, target), where the target is
the symbol name, or the section name plus value and implicit addend for section
symbols. The twin replaces only the constructor or destructor marker after the
length-prefixed names (`_ZN3C1EC1Ev` becomes `_ZN3C1EC2Ev`). D0 is out of scope. A WEAK inline constructor written out of line
needs `__attribute__((weak))` on its definition.

Extra-only bindings (got-tools-v3.5): `external_functions` and
`external_globals` may list a binding used only by an extra or discarded
definition. It has the same live retail proof as any binding, adds no GOT or PLT
entry (the context pins both), never counts as selected coverage and is
listed in `extra_only_bindings`. A declaration nothing uses is still rejected.
suggest finds these imports by name: the PLT import, else the unique retail
function; GOT globals by their unique retail slot.

Oversize extras (got-tools-v3.5): an extra larger than its retail symbol is
accepted only as the uncredited target of a selected ARM thunk, such as
`_ZThn8_N12SlideControl19processTouchReleaseEv` (0x2be184) before its body
(retail 148 bytes, ours 156).
- The body is a Thumb function at offset 0 of its own `.text.<name>`. Only
  mapping symbols, the section symbol and local aliases of its start
  (`.LTHUNKn`) sit beside it. It ends the section (padding under 4 bytes).
- A relocation in a selected `_ZThn`/`_ZTv` thunk section targets the body or
  an alias. The linked thunk's literal is checked against the body's retail
  address, so the gap between thunk and body equals retail.
- The whole compiled section is a fixed span, so it overlaps nothing the unit
  places. It stays inside retail `.text` and its overrun reaches at most the
  next retail function start, never a second. The bound is recorded in the unit
  as `oversize_bounds: {"<body>": {"next_start", "limit"}}` (`limit` is the
  second retail function start after the body, or the end of retail `.text`).
  suggest emits it, the live check compares it with retail, and CI replay
  re-checks the linked section against it (got-tools-v3.5.1).
- Every body relocation passes the selected-code rules (declared callee,
  declared GOT global, GOT base, placed GOTOFF span, placed local code) and is
  listed uncredited in `oversize_relocations`.
- `.dynsym`: each extra's entry equals the retail row (value, binding, type,
  visibility, one defined entry). Only `st_size` follows the compiled
  function, and it may exceed retail only for an oversize extra.
- `provenance.json` `oversize_extra` lists name, retail and compiled sizes,
  both sha256s and the overrun range.
- If a combined whole-image link is ever added, this exception must be
  revisited.

Local extras (got-tools-v3.5): `local_extras` maps a compiled global that
retail has as a LOCAL function to `{"retail_name", "address", "size"}`, such as
an inline base destructor that retail keeps as
`_ZN6glitch5scene19CBillboardSceneNodeD2Ev.clone.4` (0x2de749, 144 bytes). The
live check requires exactly one LOCAL FUNC of that name at that address, with
that size, in retail `.symtab`, and no `.dynsym` entry of the name. The name
alone may repeat (such as `__tcf_0`, got-tools-v3.5.1). The compiled body is code no larger than retail, alone at offset 0
of `.text.<name>`, linked at the retail address and made local by the version
script, so it never reaches `.dynsym`. A selected call to it is checked
against the retail address. It is uncredited. Where GCC emits the real
`.clone.N`, select it under the v3.3 clone rule instead.

GOTOFF to static code (got-tools-v3.6): GCC takes a file-local function's
address in PIC code as a GOTOFF literal (`RenderFX::Initialize` registers four
static callbacks this way; a static initializer registers `__tcf_N`).
- The target is a named FUNC, or a LOCAL alias with the same value, in a
  selected or local-extra section. The implicit addend must be 0. A section
  symbol plus an addend, discarded, static-initializer, global-extra, data and
  undefined targets are rejected.
- The linked word is `((S | T) - GOT_ORIGIN)`, with T from the target symbol. It
  is recorded in the relocation evidence (`gotoff_code`, target, retail name,
  retail address), so replay re-checks it.
- Live, the retail word must resolve to a FUNC with the target's retail name and
  retail binding (LOCAL for a local extra or a local selection).
- It has no coverage, GOT or PLT effect. A `__tcf_N` local selection may be
  registered through it.

Local extras may be compiled LOCAL functions (got-tools-v3.6): a file-local
static is listed in `local_extras` under its own name. It must be the only
function of that name in the object and in its own section, and never also a
selection. It needs no version script, but the link must keep it out of
`.dynsym` and LOCAL in `.symtab`. Trailing section padding under 4 bytes past
the retail size is allowed when retail holds the same bytes there and no retail
function starts inside it. The padding is recorded in the unit as
`"padding": "<hex>"` (suggest fills it in), so replay re-checks it
(got-tools-v3.6.1). A local extra's bytes are never compared with retail:
provenance lists every one in `uncredited_local_extras` with `stand_in: true`. suggest places read-only spans a local extra (or an
extra) reaches where the retail literal word points; the linked span is still
compared with the retail sha256.

Section companions (got-tools-v3.6): `section_companions` lists retail global
functions placed, uncredited, inside a selected section, such as the WEAK inline
body that shares its COMDAT section with a selected `_ZThn` thunk
(ui-1's `HudElement::processTouch`).
- Each companion is an unselected retail global FUNC. It is not an extra,
  discarded entry, local extra or binding, and its address, size, binding, type
  and Thumb bit are pinned.
- Companions tile the section with the selections from offset 0, in retail
  order, at their retail delta and size. Padding between symbols and at the end
  is compared with retail. The section needs at least one selection, and its
  COMDAT group may hold only it and its REL section.
- Relocations are attributed by symbol extent. A selection's count toward
  coverage; a companion's are extra-only. Relocations in padding are rejected.
- The linked `.dynsym` entry equals the retail row, st_size included, and the
  context row is removed as for extras. Every linked defined `.dynsym` name
  except the two seed symbols must carry its retail row's value
  (got-tools-v3.6.1). This catches ld-provided exports such as `_end` or
  `__bss_start` taking link-time values. Linked companion bytes must equal
  retail. They are listed in `uncredited_companions`.
- The objdiff view keeps companion bytes in the section but strips their
  symbols.

Unit globals (got-tools-v3.6): a bss `local_data` row
`[offset, size, name, "global"]` declares a retail global OBJECT that the unit
defines inside its anchored block.
- The compiled symbol is GLOBAL (or WEAK when retail is WEAK) with default
  visibility, alone at exactly that offset and size in the NOBITS span. Global
  rows are never foreign, never relro and never in data spans.
- Retail must hold the global OBJECT in `.dynsym` and `.symtab` at exactly the
  row's address and size. The pinned retail declaration rows record binding,
  size and address, so replay re-checks them.
- The linked `.dynsym` entry equals the retail row, and the context row is
  replaced through the extras path. No dynamic relocation may fall in the span
  outside the GOT.
- A GOT_BREL reference must go through a declared `external_globals` slot whose
  context relocation it must equal. `.rel.dyn` keeps the baseline count.
- It is uncredited, with `uncredited_objects` kind `"global"`.

Extra section names (got-tools-v3.5): an extra's section is
`.text.<name>` for code. For data it is GCC's default `<kind prefix>.<name>`, or
a custom name under the data section-name rules (listed in
`custom_data_sections`).

NOBITS extras (got-tools-v3.3): an `extra_definitions` OBJECT (a WEAK
function-local static of an inline function, or its `_ZGVZ` guard) may live in a
NOBITS section. It must be alone at offset 0 of its own writable NOBITS section
whose size equals the symbol size and the retail size, aligned at its retail
address, with the retail binding and type, and in no section group other than
one holding only that section. Code extras stay PROGBITS. The live check
requires the retail span inside NOBITS `.bss`, free of dynamic relocations and
of any other named symbol. The linked output section must be NOBITS (or
all-zero PROGBITS) at the address with exactly that size, and no dynamic
relocation may fall inside it. Its span takes part in the overlap checks, so it
cannot overlap `local_data`. NOBITS extras are uncredited data.

Merged string literals (got-tools-v3.5.1). The retail linker merges identical
literals across TUs and folds a literal into the tail of a longer one. ld places
whole input sections only, so a unit's literal pool (`.rodata.str1.N`) cannot
follow its strings to separate retail addresses, and the tool never splits an
object. suggest reports a pool whose literals the retail code reaches at
addresses that do not keep their compiled distances, with each string's retail
address read from the retail literal word. The fix is a named array per string
(below). Each one is then its own `local_rodata` row, proven by retail address,
size and sha256 and never credited (SoundManager::init is EXACT this way). A
`local_rodata` retail address must be a multiple of the compiled section's
alignment, as for `local_data`. A string folded into the tail of another (such as
NPCDebugs' "Animation" inside "debugNPCAnimation") cannot be a nested span: GNU
ld 2.19 warns that a NOLOAD section placed inside another "overlaps previous
sections". In `miami_tu_v1` the tail of another TU's string is a `merged_foreign`
`suffix` row, and a tail inside the unit's own pool is a `tail_merged` pool
(got-tools v3.7.13); see "Per-translation-unit units".

Several non-adjacent strings: write them as file-scope named arrays
(`static const char widgetArrowsText[] = "widgetArrows.text";`) instead of
literals. With `-fdata-sections` each becomes its own
`.rodata.<mangled>` section that `suggest` places at its own retail address.
Literals that GCC merges into one `.rodata.str1.4` must be contiguous and in
retail order, because ld cannot split one input section.

Thunks and COMDAT sections: GCC emits an ARM non-virtual thunk
(`_ZThn<N>_...`, 20 bytes) together with the function definition. Its
literal is an `R_ARM_REL32` to the local Thumb alias `.LTHUNKn`, and it is
accepted only when the alias lies in a selected or extra function. The linked
word must equal the AAELF value `((S + A) | T) - P` at the retail addresses.
Select both the thunk and its target. When the target is an inline virtual,
the original was WEAK and GCC puts the thunk and the body in one COMDAT
section (`.text.<body>`). Several selected symbols may share one section if
they tile it from offset 0 in retail order and agree on one retail section
address. Thumb virtual thunks (`_ZTv0_n<N>_...`) call the destructor through
a local alias; a `R_ARM_THM_CALL` to a local function in a selected or extra
section is proved by decoding the BL/BLX to its retail address.

A GOT-referenced global that the object also defines (e.g. a weak
`_ZTV11b2CircleDef` emitted for an inline virtual destructor) is listed in
both `external_globals` and `extra_definitions`; `suggest` produces both.
Box2D-style enums in Miami are word-sized: use `-fno-short-enums` when a
retail store is `str` where the object has `strb`.

Unsupported today: defined ARM callees (`arm_code`), writable local data
(`.data`/`.bss`), TLS and ABS32 relocations or REL32 relocations other than
thunk literals in selected code.
Context, seeds, GOT, PLT, rodata and extras earn zero credit; only selected
function bytes count. Repeat runs reuse seed and metadata objects from
`base/.got-generic-cache`, keyed by content, arguments and toolchain
identity (`gcc -dumpversion`, first `as --version` line) and written with an
atomic replace; cached objects are revalidated against the same pins.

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

## Per-translation-unit units (got-tools-v3.7, `miami_tu_v1`)

A `miami_tu_v1` unit reconstructs one retail translation unit (TU). It has one source file named after the TU, and that file holds only the TU's matched functions. The verifier is the generic GOT verifier (`miami_got_generic_v1`). Each `.text.<symbol>` section is placed at its retail address, and credit stays per selected symbol.

```json
"tu-scene-camera": {
  "source": "src/game/core/SceneCamera.cpp",
  "tu": {"name": "SceneCamera.cpp", "file_symbol_index": 14671},
  "verification_mode": "miami_tu_v1",
  "flags": ["-O2", "-march=armv5te", "-mthumb", "-fPIC", "..."],
  "symbols": {"_ZN11SceneCamera6updateEf": {"kind": "code", "address": "0x353a55"}}
}
```

**Where the TU comes from.** `config/tu.tsv` gives the retail TU of every game function, and `config/tu-data.tsv` gives the data anchor runs (see `docs/ATTRIBUTION.md`). A TU is keyed by `(name, file_symbol_index)`, never by the basename alone. `python -m tools record` checks both tables against retail (`tu-layout --check`) and pins their SHA-256 values in `config/android-arm-evidence.json` under `tu_layout`. `build` and `check_repository` compare those values without the retail binary. `check_repository` also requires the `tu.tsv` address set to equal the game rows of `config/functions.tsv`.

**Coordinator-recorded files.** Only the coordinator changes `config/tu.tsv`, `config/tu-data.tsv` and `tu_layout` in `config/android-arm-evidence.json`, and only by running `tu-layout` and `record` against the retail binary. CI has no retail binary, so it cannot detect a pull request that changes a table and its digest together. `check_repository` therefore prints a notice that lists these files whenever they differ from `TU_BASE_REF`, so that reviewers see the change. The notice does not fail the check.

**Repository rules** (`tools/tu_rules.py`, run by `check_repository`):

- Every selected address has a resolved `tu.tsv` row of the unit's TU. This includes COMDAT and clone conflict rows, whose TU is the anchor TU.
- At most one unit exists per TU, and the source basename equals the TU name.
- A unit without `"tu"` must be listed in `config/tu-legacy-units.txt`. No legacy unit may select an address in a TU that already has a TU unit. The exception is a unit listed in `config/tu-profile-units.txt` (got-tools v3.7.6).
- `config/tu-profile-units.txt` lists legacy units that may coexist with the TU unit of their TU, one `unit<TAB>kind<TAB>reason` line each:
  - kind `profile`, reason `profile`: a closed, bespoke verification profile, such as `menu-focus-family` or `warmup-family`. The unit must keep its bespoke mode (not default, `miami_got_generic_v1` or `miami_tu_v1`).
  - kind `residual`, with a written reason: a default- or `miami_got_generic_v1`-mode unit that cannot join its TU unit, for example because it needs flags the TU unit cannot take (seed: `setup-render-layer`, `file-manager-names`, `hud-wanted-meter-draw2d-thunk`). The reason is reviewed once, through the seed; it is not machine-checked.
  - Every listed unit must exist, stay a legacy unit, and have none of its symbols or addresses selected by a TU unit.

  Guarded bespoke profiles retire into a `miami_tu_v1` unit (v3.7.7): every build.py guard yields to TU mode when the TU unit selects the whole guarded family; the duplicate-selection check and the coexist rules refuse the TU unit while the profile unit exists, so the profile unit, its legacy and coexist lines go in the same change. A TU unit taking only part of a guarded family is refused. The file may only shrink against `TU_BASE_REF` (except residual growth, below). While the base lacks it, it may hold only the exact seed lines (`PROFILE_SEED` in `tools/tu_rules.py`: 45 profiles and the residuals from the coordinator's `rollout/residuals.tsv`); a changed reason counts as a new line. Remove a unit from it when its profile is retired into its TU unit.
- Uncredited TU entries (got-tools v3.7.6, `miami_tu_v1` only). None of these counts as credit for any TU, and none may use `config/tu-extra-exceptions.txt`:
  - `local_rodata` entry with `"merged_foreign": true`: a named `.rodata.<name>` string (no `local_objects`, never `.rodata.str*`/`.cst*`) that the retail linker pooled into another TU's `.rodata`, or into `.rodata` that `tu-data.tsv` attributes to no TU. The span holds one whole NUL-terminated string. Its size is the string and its NUL exactly, or that plus NUL padding up to the next 4-byte boundary (fewer than 4 bytes, no retail symbol but `$d` in it, no relocation); `""` works as 1 byte. It starts on a retail string boundary (the byte before it is NUL, or, from v3.7.7.1, it is the first byte after a sized retail `.symtab` data object in `.rodata`), lies in retail `.rodata`, never touches the unit's own TU `.rodata` runs, and the own runs hold no boundary-aligned copy of a non-empty string. Retail and linked bytes equal `sha256`; the existing span-symbol checks apply. With `"suffix": true` the span may start mid-string: the compiled string (NUL included) is the tail of a longer retail string and ends at that string's NUL (the same padding rule applies). The whole containing retail string must lie outside the own TU runs, and the own runs may hold no copy of the string anywhere, suffix positions included. From v3.7.7.1 the containing string is found by walking back to the previous NUL or the end of a sized retail data object, and it must be one text string: printable ASCII, tab, CR, LF or valid UTF-8, no retail symbol after its first byte, no relocation. Bytes that are not text, such as a jump table before the string, are refused.
  - `"foreign_comdats": {name: {"sha256", "relocations_sha256"}}`: a retail-WEAK `extra_definitions` entry whose retail copy lies in another TU (code: another TU's resolved `tu.tsv` row, or no game row at all, a library copy; data: outside the own TU runs). From v3.7.15 a library copy whose start carries local symbols of the unit's own object alone is refused: the unit's object supplied it, so it belongs in `library_comdats`. The foreign COMDAT is compiled WEAK in a section group, its compiled size equals the retail size, and a selected function references it, directly or through a declared COMDAT referrer or other accepted foreign COMDATs. A foreign COMDAT data object (a WEAK vtable whose only reference GCC optimised away) may be unreferenced; it then seeds reachability for the functions it points at. From v3.7.18 the vtable also counts as unreferenced when only its own class's D0/D1/D2 refer to it and all of them are declared `foreign_comdats` (an inline virtual destructor stores its own vtable pointer). A reference from any other function or object of the unit ends this exception, and the usual reachability rule applies. The destructors must have sections of their own, without thunks. Linked bytes and canonical dynamic relocations equal retail word for word (live) or the recorded digests (replay); padding follows the COMDAT referrer rules.
  - `comdat_referrers` under `-fno-data-sections`: a referrer may sit in plain `.data.rel.ro` or `.data.rel.ro.local`. Its own range `[st_value, st_value+st_size)` and the relocations inside it are compared with retail; the padding and retail-gap rules apply. Any extra in plain `.data.rel.ro`/`.data.rel.ro.local` under `-fno-data-sections`, including a non-COMDAT key-function vtable, must be declared in `comdat_referrers` for that comparison.
  - A `local_extras` entry whose `retail_name` is a LOCAL FUNC `.clone.N` that `tu.tsv` does not list is accepted when the clone is in the unit TU's `.symtab` file group (`preceding_local_file` in `symbols.tsv`) and the nearest `tu.tsv` rows below and above it both belong to the unit TU. The existing local-extra byte, padding and GOTOFF checks apply.
  - Shared plain relro (got-tools v3.7.7, C2): under `-fno-data-sections` several declared `comdat_referrers` objects may share one plain `.data.rel.ro`/`.data.rel.ro.local`. They must tile the section from offset 0 in retail order at one retail base, each compiled size equal to its retail size, with gaps of under 8 zero bytes (no relocation, no symbol) and no other symbol in the section. The section is placed once at that base; each member's range and relocations are compared with retail.
  - Section attributes in `miami_tu_v1` (v3.7.7) may only name GCC's default per-object section (`.rodata.<symbol>` and the like), and such a section holds that one object.
  - `local_extras` entry `"verified": {"sha256", "relocations_sha256"}` (v3.7.7, `miami_tu_v1`): a real clone body. Its compiled size equals the retail clone's and its linked bytes and relocations equal the retail clone's. From v3.7.7.1 it may also declare `padding`: the digests cover the body (the retail clone's size) and the padding is checked against retail separately, as for any local extra. Bindings only it calls are allowed in `miami_tu_v1`. A local extra without `verified` is a stand-in: only its size, padding and GOTOFF use are checked, never its bytes.
  - A discarded D2/C2 whose D1/C1 sibling is selected (kept_weak included) and which retail lacks is accepted in `miami_tu_v1` (v3.7.7).
  - got-tools v3.7.8 additions (all uncredited beyond the selections; every rule has live retail comparison):
    - Split-TU structor families: a foreign COMDAT that is a constructor/destructor variant (C1/C2, D0/D1/D2) of a structor the unit selects counts as reachable without a reference (an inline virtual destructor emits D0/D1/D2 together; CGameFactory.cpp's D0 beside Application.cpp's WEAK D1, either direction). Its bytes and relocations are still compared with retail. A discarded D2 is accepted when its D1 is such a foreign COMDAT and the unit selects the D0.
    - Foreign COMDAT and referrer padding in code may be Thumb nop fill (`0x46c0`), as gas pads a 2-byte body; the retail gap after it must be the same fill (it is compared).
    - A `.clone.N` local-extra `retail_name` that repeats in `.symtab` is resolved by its address (Thumb bit cleared on both sides).
    - Shared code sections: an executable section holding several plain extra functions (a virtual destructor and its virtual thunks in one COMDAT section) is placed once. The members must tile the section from offset 0 at one retail base with only alignment padding (zero or Thumb nop, no relocation, no symbol), each with its retail size, binding and mode; nothing else may be defined there.
      From v3.7.10 the members may instead all be declared `foreign_comdats` (an engine destructor and its thunk that retail kept from another TU). Every tiling rule above still applies, every member passes all the foreign COMDAT rules on its own (WEAK in a group, retail size, reached from the unit, bytes, padding and relocations equal to retail), and all members have the same retail owner: one other TU, or no game row at all. A group mixing foreign and plain members is refused, because the linker keeps or drops an input section whole.
      Thunk aliases (v3.7.16). For each ARM non-virtual thunk, GCC 4.4 emits `.thumb_set .LTHUNKn,<function>` and the literal `.word .LTHUNKn-(.LTHUNKPCm+7)`. The assembler keeps `.LTHUNKn` in `.symtab` because that word has a relocation. "No other symbol" allows it when it is only a second name of one member:
      - It is a LOCAL function of the form `.LTHUNK<digits>`, the only symbol of that name in the object. Its value (Thumb bit included), size and visibility are those of one declared Thumb member of the section.
      - Exactly one relocation uses it: the `R_ARM_REL32` in the last word of the ARM member `_ZThn<k>_<f>` of the same section, where the aliased member is `_Z<f>`, with the addend of GCC's expression. A call, another word, another section or another function's thunk is refused.
      - The unit declares the name nowhere: not as a selection, an extra, a COMDAT entry, a local extra or a binding. So it is never placed or credited.

      The alias has no bytes of its own. The declared members alone still tile the section, and every check on them is unchanged. Any other undeclared symbol is refused as before.
    - Shared plain `.rodata` jump tables (`-fno-data-sections`): `"jump_tables": {".rodata": {"address", "size", "sha256", "parts": [{"offset", "size", "function"} | {"offset", "size", "object": "CSWTCH.N"}]}}`. Each jump-table part is proven like a per-function table (one REL32 per word into its selected owner, cases inside the owner) and addressed only by its owner's GOTOFF literal; each CSWTCH part is a compiled LOCAL object at its offset (retail: a LOCAL object of the same size and stem) addressed by a selected function; gaps are zero and carry no relocation. The linked section equals the retail sha256.
      - Named constants in the same section (v3.7.15): a part may also be `{"offset", "size", "object": <symbol>, "kind": "named"}` for a file-scope constant, or `{"offset", "size", "object": "_ZZ<f>E", "kind": "C.N"}` for GCC's compound constant of function `<f>`. The compiled section and the retail `.symtab` must each hold exactly the declared objects, with the same offsets, sizes and names. In retail they are LOCAL and lie in the file group of the unit's TU, so the symbol table proves the extent of every one. A name that retail gives a global is refused. GCC addresses such objects from shared section anchors, so a GOTOFF literal of a selected function may point anywhere inside one, and an object without a literal of its own is allowed. The static initializer may point only into these parts, never into a jump table, a CSWTCH part or a gap. Provenance lists every object part as uncredited.
      - Exported constants in the same section (v3.7.19): `{"offset", "size", "object": <symbol>, "kind": "global"}` is a file-scope constant with external linkage. The compiled object must be GLOBAL with default visibility, and retail must hold exactly that name at that address and size as a GLOBAL object, once in `.symtab` and once in `.dynsym`. WEAK and hidden symbols are refused. A GLOBAL symbol has no `.symtab` file group, so its place proves its owner: a jump table, a named or a C.N part of the unit must lie on each side (a CSWTCH part does not count), and the section must start at a `$d` of the unit's TU. No relocation may lie in the part and no GOTOFF literal may address it. A selected function or the static initializer may use it through the GOT, which needs an `external_globals` entry with the retail slot as usual. The name follows the `unit_global` rules (the pinned retail row, the linked `.dynsym` entry) and may not be listed in `extra_definitions`. It earns no credit. `tu-menu-manager` uses this for the three constants between `setText`'s jump table and the vehicle tables.
    - `merged_foreign` may start right after a retail jump table whose extent is proven: the table starts at the nearest `$d`, every word is a case inside one retail function, that function holds a GOTOFF literal of the table start, and the word at the span start is not another case (the table ends there).
    - Verified local extras count only call sites below the retail clone size toward the binding exemption.
  - `"kept_weak": [names]`: a retail-WEAK selection (anything else is refused) with no matched caller yet. It is still compiled WEAK in a section group and byte-compared like every selection. Its `tu.tsv` row must name this TU with an `anchor:start@<address>` mapping symbol at the function's own start. If a selected section or referrer already references it, the entry is refused as unneeded.
    - Virtual thunks without their own anchor (v3.7.10): the assembler puts a mapping symbol at the first instruction of a code input section. The pinned library agrees with that but does not prove it: of its 24,987 function symbols with a size, only 66 lack a mapping symbol at their start, and all 66 are `_ZTv0_n*` virtual thunks right after their own function. Such a thunk therefore continues the input section of the function before it. A `_ZTv0_n<k>_<f>` selection whose `tu.tsv` row says `anchor:below-<distance>@<address>` is accepted in `kept_weak` when all of this holds:
      - `_Z<f>` is a retail-WEAK selection of the same unit whose own row is `anchor:start` in this TU, and `<address>` is its address. That function still needs its own caller, referrer or `kept_weak` entry.
      - Retail places the thunk directly after it, with under 4 bytes of padding and no other `tu.tsv` function between them.
      - The compiled object holds both, WEAK, in the COMDAT section `.text._Z<f>`, the function at offset 0 and the thunk at the retail distance, with their retail sizes.
      - The compiled body is GCC's 16-byte Thumb thunk for the offset `k` in the name, and its `bl`, without a relocation, reaches `_Z<f>`. The rule refuses 20-byte thunks (0x48bb4c, 0x48bb9c) and thunks of local classes (0x48e7f8, 0x491110); none of them has a `tu.tsv` row.
- Tail-merged strings (v3.7.13, `miami_tu_v1` only, uncredited). GCC `-O2` puts string literals in `.rodata.str1.4`, each at a 4-byte boundary. GNU ld 2.19 (`bfd/merge.c`, `strrevcmp_align` and `merge_strings`) sorts all of them by their length modulo 4, then by their bytes read backwards, unsigned, a shorter string first. It merges a string into the next surviving string if that one ends with it, NUL included, at a multiple of 4. So one address is possible, not any address where the text happens to occur. On the pinned library this order gives the address the code uses for all 14 nonempty tails checked when the rule was written. The model covers only merge groups in which every string starts 4-aligned: with an unaligned string in the group, ld leaves out the length step.
  - The choice check (live). Of all retail `.rodata` strings that hold the text at a 4-aligned tail, the one at the declared address must come first in ld's order. Equal strings, a 4-aligned occurrence in a string that does not itself start 4-aligned, and the empty string are refused. So is a containing string that a named retail symbol starts or a sized one covers, because ld never merges into a named object.
    - Occurrences inside another TU's data table do not count (v3.7.15). The table is a sized, named LOCAL retail object in `.rodata` whose `.symtab` file group is not the unit's TU, and it has a NUL between two nonzero bytes. FreeType's `ft_standard_glyph_names` is one: its "colon" ends in "on". GCC puts a variable into a mergeable string section only if it is one string without an inner NUL, so ld never merges such a table, and no literal can lie in it. The whole text and its NUL must lie inside the table. Global objects have no file group, so they still count, and a declared address inside a table is still refused.
  - `"suffix_alignment": 4` on a `merged_foreign` `suffix` row (another TU's string). The address is a multiple of 4, the compiled section has 4-byte alignment, and the choice check holds. Only then may the unit's own TU `.rodata` contain the text inside a longer own string: StringManager's "es" is in Application.cpp's "perfFarHighRes", and its own "tunes" ends in "es" off the alignment. The longer own string must begin inside the own run and be one text string. A whole own copy, also one right after a sized object, is still refused, and so is a containing string in the own TU. One limit: if the text follows an unterminated text array that has no sized retail symbol, the two look like one longer string, and the whole own copy is not recognised. The code bytes and the span are still compared with retail. Without the key the older rule applies unchanged.
  - `"tail_merged": [[offset, container], ...]` on the unit's own `.rodata.str1.4`, in compiled offsets (Script.cpp: "Vehicle" in "FollowTargetVehicle"). The real linker does the merge, so `address`, `size` and `sha256` describe the merged pool, not the compiled section. No other key may be combined with it. All of this holds:
    - The object: the section is mergeable (`SHF_MERGE`, `SHF_STRINGS`, entry size 1, alignment 4). The merges computed from its bytes are exactly the declared rows, and the computed pool has the declared size and digest. A pool with an empty or repeated string, nonzero padding, or a string with more than one possible container is refused.
    - The references: every GOTOFF literal in a selected function or the static initializer that points into the pool addresses the start of a string, and a selected function addresses every merged string, so a compared retail literal proves its address. An extra definition may not address the pool. Pointer words in `.data.rel.ro` data are not checked here; the linked words are compared with retail after the link.
    - The link: ld's output section has the merged size, its bytes have the digest, and every such GOTOFF literal resolves to the computed address.
    - Retail (live): the pool lies inside one of the unit's own TU `.rodata` runs and starts on a string boundary. It holds only text strings and zero padding, with no relocation and no symbol but `$d`, never inside a string. The choice check gives each merged string its declared container.
  - `suggest` proposes `tail_merged` when the retail literals show exactly the computed layout. It never proposes `merged_foreign`, `suffix` or `suffix_alignment`.
- Library functions kept from this TU (v3.7.14, `miami_tu_v1` only, uncredited): `"library_comdats": {name: {"sha256", "relocations_sha256"}}`. The retail linker sometimes kept the WEAK copy of an engine inline from a game TU's object. Example: `glitch::core::fast_atof_move` (0x2843c4) comes from Application.cpp's object. GCC then emits it in front of the game functions, and it fixes the order of the unit's `.rodata`. Such a function has no `tu.tsv` row, so it can be neither a selection nor a plain extra. All of this holds:
  - The entry: a retail-WEAK Thumb function in `extra_definitions`, not in `foreign_comdats`. It cannot also be a selection, so it never earns credit. The exception list never waives it.
  - The owner (`tu_rules.library_location_error`, on the committed tables). A live build first requires that the `.text` local symbols of `config/symbols.tsv` equal the retail image's own (v3.7.15). Replay relies on `config/functions.tsv` and `config/symbols.tsv`, whose hashes are not pinned:
    - `tu.tsv` has no row at its address, and `functions.tsv` has exactly one there, of its size, in area `libraries`, for one symbol.
    - A `$t` mapping symbol marks its first instruction, and every local symbol at that address is in the unit TU's `.symtab` file group. The linker places input sections whole, so this names the object that supplied the copy. It is the same evidence as `anchor:start` in `tu.tsv`.
    - The nearest addresses with local symbols before and after the function belong to the unit TU alone, and so does every local symbol inside it. A function at the edge of the TU's range, or with two possible owners, is refused, except the object's first function (v3.7.16, below).
  - The object: WEAK in a section group, alone in `.text.<name>`, with the retail size. Its padding follows the COMDAT referrer rules. No reference is required, because the retail caller may still be unmatched; a source may use `__attribute__((used))` and should say why.
  - Its relocations are checked like a selection's. Every callee, GOT global and data span must be declared, and after the link every site must resolve to the declared retail target. A relocation in the padding, an unsupported type or a reference to a `tail_merged` pool is refused.
  - The link: address, size, binding and `.dynsym` entry equal retail's. The bytes and dynamic relocations of the whole section, padding included, equal retail (live) or the recorded digests (replay).
  - A binding that only library COMDATs use is allowed, and is listed in `extra_only_bindings`. A binding used only by any other extra is refused, unless a declared open extra (v3.7.17, below) or a foreign COMDAT function (v3.7.18, below) uses it.
  - A library COMDAT justifies no COMDAT selection and makes no foreign COMDAT reachable. Provenance lists it under `library_comdats` with `"credit": 0`.
  - Several in one section (v3.7.16). GCC puts a virtual destructor and its thunks into one COMDAT section, so the linker keeps or drops them together. Each member's entry then has `"shared": "<first function of the section>"`, the first function's own entry included. Example: CustomSkyBoxSceneNode.cpp kept `IBillboardSceneNode` D1 (0x2dd0d0) with its ARM thunk (0x2dd0bc) and two virtual thunks. All of this holds:
    - The object: the functions with the same `shared` value are exactly the functions of one compiled section, and the named one is at offset 0. The rules for shared code sections apply to them (one retail base, retail sizes and modes, only alignment padding, `.LTHUNKn` the only other symbol). A section that mixes them with a plain extra, a foreign COMDAT or a library COMDAT without the key is refused. So is the key on a function that is alone in its section.
    - The owner is proven once, for the whole section. The mapping symbol at its start is `$t` or, when the first function is ARM code, `$a`. The conditions on local symbols above apply to the range from the first function's start to the last one's end. A member need not have a mapping symbol of its own (`_ZTv0_n24_` of `CBillboardSceneNode` D0, 0x2ddafc, has none): the assembler marks the first instruction of every code section, so unmarked code continues the section before it.
    - Every member is one library function on its own, with no `tu.tsv` row, and the members lie one after another in retail with under 4 bytes between them.
    - An ARM member must be named `_ZThn<k>_<f>`, with `_Z<f>` in the same section. An ARM function that is alone in its section is still refused.
    - Each member has its own digests. Its bytes, padding and relocations are compared one by one, as for a single library COMDAT.
  - The first function of the object (v3.7.16). The code before it belongs to another object, so the rule on the nearest local symbols cannot hold below it. Retail's symbol table proves the owner in another way. The linker takes objects in link order for `.symtab` and for `.text`: in the pinned library the 746 file groups with code follow each other in `.text` in `.symtab` order, without overlap. A function or section at the start of the TU's range (`IBillboard` D1, 0x2dced0) is accepted when all other conditions hold and:
    - the nearest address with local symbols before it belongs to one other object, whose `STT_FILE` symbol comes earlier;
    - no local symbol of the TU's group lies before it;
    - after it, the group holds the TU's own `_GLOBAL__I_` function, which GCC names after the source file. An object without an `STT_FILE` symbol would add its symbols and its code after the TU's own, so everything up to that function is the TU's.

    The end of the range has no such evidence. A function there is still refused.
- WEAK statics that no local symbol owns (v3.7.16, `miami_tu_v1` only, uncredited): `"weak_statics": [names]`. A static of an inline function is a WEAK `.bss` object in a COMDAT section of its own, without a local symbol. `tu-data.tsv` gives every byte to the object of the last local symbol before it, so such a static falls into the run of an earlier object. Example: the one-byte flag of `operator new(unsigned, void*, unsigned)` (0xae0185) comes from thread.cpp, but the run belongs to MemoryProfiler.cpp, whose last local object ends at 0xae0184. An entry is accepted when all of this holds:
  - The entry: a retail-WEAK object in `extra_definitions` and in neither `foreign_comdats` nor `comdat_referrers`, named `_ZZ<f>E<length><identifier>`. `_Z<f>` is a retail-WEAK selection of the unit. Guards (`_ZGVZ`) and names with a discriminator are refused. The exception list never waives an entry.
  - The function: a mapping symbol of the unit's TU marks its own start (`anchor:start` in `tu.tsv`). The object that supplied the function references its static, so it emitted the static too. The linker keeps the first copy, so the kept one is this object's or an earlier object's.
  - The place (`tu_rules.weak_static_error`, on the committed tables): the static lies in one `.bss` run with another run after it. The run's owner is linked before the unit's TU and the next owner after it, by their `STT_FILE` symbols. (In the pinned library the 480 file groups with `.bss` symbols follow each other in link order.) No local symbol of any object lies in the run from the static on, or covers it. If the run is the unit's own, the entry is refused as unneeded.
  - The object: the static is WEAK in a section group and passes the rules for NOBITS extras. Selected code uses it only in `_Z<f>` and only through its declared GOT slot.
  - Retail (live): the `.bss` local symbols of `config/symbols.tsv` equal the image's. Every 4-aligned word in executable sections that holds the GOT slot's offset lies in `_Z<f>`, no such word holds the static's own offset, and no dynamic relocation but the slot's refers to it. So no kept code of an earlier object uses the static, and nothing shows that an earlier object emitted it. One limit: an earlier object could have emitted it for an inline function whose copy the linker discarded, if the kept copy of that function was compiled differently. The static would then have the wrong owner, but it is one zero-initialised object at its retail address, and it is never credited.

  Provenance lists each entry under `weak_statics` with its function and `"credit": 0`. Replay relies on the committed tables: the comparison of the `.bss` local symbols with the retail image and the scan for other uses of the GOT slot run only live. No unit uses the rule at present.
- Large units (v3.7.12): GNU ld assigns GOT slots by walking its symbol hash table, which is rehashed as it grows. A retail global that the unit defines therefore keeps its place in the early context object as an undefined reference, in a non-allocated `.unit_names` section that the context script discards. Without it, a unit with over two thousand definitions moves a rehash and swaps other files' GOT slots. Names with a GOT slot are left out, because the seed object references them. The complete `.got` must still equal retail.
- The committed list is checked by these rules, not compared with `PROFILE_SEED` (v3.7.7.1, `tu_rules.profile_list_errors`): seed lines may be removed, and a line outside the seed must be a residual line accepted by the growth rule against `TU_BASE_REF`.
- Residual growth (v3.7.7): a `residual` line may be added to `config/tu-profile-units.txt` only in the change that adds the TU unit of its TU, for a unit that exists on `TU_BASE_REF` as a legacy unit with exactly the same selections, is not on the base list in any form, and whose selections all lie in that one TU (tu.tsv). No other line can be added after the seed.
- Both lists may only shrink against the lists at `TU_BASE_REF` (default `origin/main`):
  - A `TU_BASE_REF` that does not resolve to a commit is an error.
  - A base that resolves but lacks a list is an error.
  - The one exception is `TU_BOOTSTRAP=1`, which is accepted only while the base has none of the lists, that is, for the commit that first creates them. Once a list exists on the base, `TU_BOOTSTRAP=1` is refused.
  - CI checks out the full history (`fetch-depth: 0`). `TU_BASE_REF` is the pull request's base commit, or on a push the previous main commit (`github.event.before`). For `workflow_dispatch` it is `git merge-base origin/main HEAD`.

**Bootstrap procedure.** `ci.yml` normally sets no `TU_BOOTSTRAP`.

1. The coordinator's bootstrap pull request, the one that first adds `config/tu-legacy-units.txt` and `config/tu-extra-exceptions.txt`, adds a literal `TU_BOOTSTRAP: "1"` line to the check step's `env` in `ci.yml`.
2. A reviewer confirms two things before it merges:
   - the seeded legacy list equals the set of units without `"tu"` in `config/android-arm.json`;
   - the exception list is empty.
3. The next pull request removes the `TU_BOOTSTRAP` line. With the lists on the base, `TU_BOOTSTRAP=1` is refused, so the line cannot be left in place unnoticed.
- Every placed definition that is not a selection must be in the unit's TU:
  - code and data `extra_definitions`;
  - `local_extras`;
  - the selected twin of each `discarded_definitions` entry;
  - the `local_rodata`, `local_data` and `jump_tables` spans.

  SHF_MERGE sections, named exactly `.rodata.str<N>.<M>` or `.rodata.cst<N>` (for example `.rodata.str1.4` and `.rodata.cst8`), are exempt; a name such as `.rodata.str2table` is not. ld keeps one copy of a merged string or constant, often from another TU's object, so these spans are never TU-owned. They stay byte- and SHA-verified. A merged string that a unit writes as a named array, the v3.5.1 workaround, compiles to `.rodata.<name>`. That section is not exempt, so a cross-TU copy of it needs a reviewed exception entry.

  Exceptions are listed in `config/tu-extra-exceptions.txt` as `unit<TAB>name`, and that list may only shrink.
- `section_companions`, `oversize_bounds` and extra-only bindings are allowed only on legacy units. `got_generic` refuses them in `miami_tu_v1`, except a binding used by a verified local extra (v3.7.7), a library COMDAT (v3.7.14), a declared open extra (v3.7.17) or a foreign COMDAT function (v3.7.18).
- Bindings of foreign COMDAT functions (v3.7.18, `miami_tu_v1` only): a binding may be used only by calls and GOT literals inside the body of a declared `foreign_comdats` function. The function must pass the `foreign_comdats` rules above, and its linked bytes equal retail's. A call counts only for a declared external function and a GOT literal only for a declared external global. Each such site is also compared, after the link, with the address or slot that the unit declares, in replay as well (`foreign_comdat_relocations` in the provenance). The binding is listed in `extra_only_bindings`. Other relocation types and foreign data objects do not count, and relocations in the padding are refused. The function stays uncredited.
- Open extras (v3.7.17, `miami_tu_v1` only, uncredited): `"open_extras": {function: [names]}`. An unmatched function of the unit's TU often has to be compiled in its place, because it fixes the order of `.bss` or the inlining of a matched neighbour. It may then be the only code that uses some binding or data section. Example: `MenuManager::update` (0x355724) differs from retail in 16 bytes, but without it the statics that `MenuManager::setup` reaches are at other offsets. The unit declares such a function in `extra_definitions` and in `open_extras`, with the names that nothing proven uses:

  ```json
  "open_extras": {"_Z15buildCollisions...": ["_Z18isCollisionSegment...", "_ZN11SSegmentExt7RestoreEv"]}
  ```

  All of this holds:
  - The function: a code entry of `extra_definitions`, not in `foreign_comdats` or `library_comdats`. `tu.tsv` gives its address to the unit's own TU, with the same symbol and size. No unit selects its name or its address. The exception list never waives this (`tu_rules.open_extra_error`).
  - The object: it is alone in its code section and its compiled size equals its retail size. An `oversize_bounds` entry cannot help, because TU units may not have one.
  - The names: exactly the bindings and the placed sections (`local_rodata`, `local_data`) that it uses and that no proven code uses. Proven code is a selection, the static initializer, a verified local extra or a library COMDAT. A placed section counts as used by proven code when any section other than a plain extra function or an unverified local extra refers to it. A missing name, a name that is not needed and an entry without any needed name are refused. Two open extras that share a binding both list it.
  - An undeclared extra may not be the only user of a binding or a data section. It may use a binding that a declared open extra lists, because that binding is proven there; the undeclared extra itself earns nothing. The refusal now also covers a binding that the unit does not declare. Before v3.7.17 a plain extra function could import a name that was in no list: the context link resolved it, and no rule saw it. Such an import is an error in every `miami_tu_v1` unit.
  - Its uses: a binding only by `R_ARM_THM_CALL`, a global only by an unbiased `R_ARM_GOT_BREL`, and a placed section only by an aligned `R_ARM_GOTOFF32` (or the GOT slot of a global that the unit defines in a section that proven code also uses). Any other use of a listed name is refused. References to functions and data that the unit itself defines are not resolved again and do not appear in the provenance, and neither does a relocation past the function's end that refers to them.
  - Declared targets, live and replay: every listed name is an ordinary declaration, so all its own rules apply. After the link each call and literal of the function that refers to a declared name from outside the unit is resolved again and must reach the declared address, PLT entry, GOT slot or section offset.
  - Declared targets, live only: the retail symbol, size and bytes of each binding, the relocation of each GOT slot and the bytes of each section are compared with the retail image as for any other declaration. Retail's own function must also refer to every listed name (`check_open_extras_retail`): a `BL`/`BLX` to the binding's address in its Thumb code, or a literal-pool word equal to the slot's or the section literal's GOT offset. Its mapping symbols separate code from literals. Replay has no retail image, so CI relies on the recorded declarations here. Run `tools.tryunit` with the retail image before you commit an open extra.
  - Provenance: `open_extras` gives each function's address, size, listed names (`only_open_uses`) and linked digest with `"bytes_compared": false` and `"credit": 0`. `open_extra_relocations` lists the resolved uses.

  What is not proven: that the function's code equals retail's. It is known to differ or not to have been compared. The retail check shows that both functions refer to the same names, not that they do so at the same place, in the same order or with the same arguments, and it does not look for names that only retail's function uses.

  Why a selection cannot gain from this: credit comes only from `symbols`. For each selection the linked bytes at its retail address are compared with retail in full, and each of its relocations must resolve to the declared retail target. Those checks do not read the open extra. A selection may call it, and that call must reach the extra's retail address, where retail has the same function by symbol and size. What the open extra changes is only the layout or the inlining that GCC chooses, and a wrong choice shows as a byte difference in the selection.

  An unverified `local_extras` stand-in is a clone without a `tu.tsv` row, so it cannot be an open extra. A binding that only it uses is refused when the unit declares the binding, but the undeclared-import rule does not cover it. Data extras, such as vtables, are not covered either: they can import names that the unit does not declare. Neither earns credit.
- Static initializer selection (got-tools v3.7.11, `miami_tu_v1` only). A unit may credit its TU's `_GLOBAL__I_<input path>` function by adding a `symbols` entry under the retail name beside the `static_initializer` declaration:

  ```json
  "static_initializer": {"address": "0x2b450d", "size": 28, "sha256": "<64 hex>"},
  "symbols": {"_GLOBAL__I_.._sources_Game_World_World.cpp": {"kind": "code", "address": "0x2b450d", "binding": "local"}}
  ```

  The compiler names this function after its input path, so our object cannot carry the retail name. Everything else is proven as for any selection:
  - Declaration: exactly one such entry, at the address of the declared `static_initializer`. Every `static_initializer` rule above applies: one GCC-emitted LOCAL function, registered by the object's only `.init_array` word, every relocation classified, linked at its retail address and compared in full with no masking. The relocations must resolve to the declared retail targets. From v3.7.11 the initializer may also call a selected function of its own unit (`T* T::instance = setup();`), proven like any call between selections. From v3.7.15 it may also call a `verified` local extra, such as the 2-byte STLport clone that only Behavior.cpp's initializer calls. That clone's bytes are compared with the retail clone, the call must reach its retail address, and it earns no credit. A plain local extra, whose bytes nobody compares, is still refused there.
  - Name: the compiled and linked images each hold exactly one `_GLOBAL__I_` symbol, and it ends in the unit's `source` path or, where the host's path uses slashes, is exactly the source's file name (GCC drops everything up to the last `/`). The retail name ends in the TU's file name. Nothing but the input path may differ. The source still cannot spell `_GLOBAL__`.
  - TU: the `tu.tsv` row at the address carries exactly the configured retail symbol, belongs to the unit's TU, is anchored by that TU's own source-file marker, and is the TU's only `_GLOBAL__I_` row. With the retail image, the function must also be the unexported local at that address, inside the `.symtab` file group of the TU's `file_symbol_index`, and named exactly once by the retail `.init_array`.
  - Credit: `build` compares the size and the linked bytes with the retail record, like every other selection. Only the function body is credited. The storage it initialises (`local_data`) and the discarded `.init_array` word are not.
  - A unit may select nothing but its initializer (v3.7.15): Float.cpp and 14 other files have no other matched function. Every rule of this section still applies, so the unit needs the entry, the declaration and all their proofs. Any other unit with empty `symbols` is refused, also one that declares `static_initializer` without selecting it.
  - The context proof treats the credited initializer as selected code (v3.7.15), alone or not. The linked image must define it once, LOCAL, with the retail address, size and digest, and no dynamic relocation or other selected function may overlap it.

  The objdiff view shows the function under its retail name; `provenance.json` records it as `credited_static_initializer`.
- A TU source must never spell a GCC clone name (`.clone.N`, `.constprop.N`, `.isra.N`, `.part.N`). The check matches anywhere in the text, so it also rejects a clone name in a string literal (an asm label included) or in a comment. A clone can be selected only under the name GCC itself generates.

**COMDAT selections.** Some selections are WEAK in retail: a COMDAT copy that the linker kept from this TU. Each one must be compiler-emitted:

- its section is in a section group;
- a relocation in another section that the unit itself emits references it. That section is either another selected section, or (got-tools v3.7.4) the section of a declared COMDAT referrer: a data `extra_definitions` entry listed in `comdat_referrers`, such as the vtable that holds a retail-WEAK inline virtual or event destructor.

A COMDAT referrer justifies a selection only if all of these hold:

- (a) its compiled `st_size` equals the retail size. The section may add under 8 bytes of alignment padding (got-tools v3.7.5). The compiled padding must be all zero, carry no relocation, and no symbol of any binding (LOCAL included) may start in it. The retail bytes after the object up to the section size must be zero too, with no dynamic relocation and no retail symbol other than `$d` starting there. A justifying slot must lie inside the retail size.
- (b) its linked bytes equal retail. Words without a dynamic relocation are byte-equal. Relocated words resolve to the same address as the retail `R_ARM_RELATIVE` or `R_ARM_ABS32` word, with the same relocation type and symbol. Every slot that references the selection resolves to the selection's retail address. The linked bytes and the canonical relocation list (`[offset, type, symbol]`) are pinned as `sha256` and `relocations_sha256` in `comdat_referrers`. Record fields copy them into evidence. A live build checks them against retail. A replay build (CI) checks the linked section against the recorded digests.
- (c) it uses GCC's default section name: `.data.rel.ro.<name>`, `.rodata.<name>` or `.data.<name>`.
- (d) its retail span lies in the unit's TU per `config/tu-data.tsv`. `config/tu-extra-exceptions.txt` never waives this.

A declared referrer that fails a condition is an error. These never count as a reference:

- any other extra: undeclared data, an executable stand-in such as a key-function stub, or a local extra;
- an external object;
- the selection's own section.

A GCC clone name is never accepted as a COMDAT selection. A hand-written duplicate is rejected, whether it is a plain definition or `__attribute__((weak))`. Provenance records the referencing sections (`comdat_callers`) and the referrer digests (`comdat_referrers`).

```json
"comdat_referrers": {"_ZTV7Vehicle": {"sha256": "<64 hex>", "relocations_sha256": "<64 hex>"}}
```

A live build that fails (b) prints the differing words and the actual digests. The bytes of an extra, a referrer included, are never credited. Selected destructors (for example `D0`/`D1`) stay selections, and only their vtable is an extra.

**WarmUp family.** The closed `miami_warmup_family_v1` profile accepts only the pinned variants in `tools/warmup_family.py` (`VARIANTS`). Each variant pins its members, canonical source SHA-256 and context SHA-256. The Item+NPC variant lets `Vehicle::WarmUp` leave the family. A `miami_tu_v1` unit may then select it as an ordinary function. Item and NPC WarmUp may only be selected by the family profile.

**Records.** The credit record and `provenance.json` carry `"tu": {"name", "file_symbol_index"}`. Provenance also records `verification_mode`.

**Merging fragments.** To merge a TU's fragment units, write one class view that every merged function compiles with. Use one flag set, including `-fno-rtti`, because retail has no game typeinfo. Defining a class's key function emits its vtable in the TU; `suggest` lists the vtable as an uncredited `extra_definitions` entry, which the same-TU rule checks against `tu-data.tsv`. Then remove the fragment units from the legacy list.
