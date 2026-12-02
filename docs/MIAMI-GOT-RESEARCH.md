# Miami GOT context: measured layout and first experiment

This research uses the supported retail image, SHA-256
`ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`.
The initial read-only findings and proposal are retained below. The final
sections record the subsequent authorized compiler/linker experiments,
including the failed sparse-origin proposal and remaining limitations.
The subsequent [hash-growth and real-dependency experiment](MIAMI-GOT-HASH-DIAGNOSIS.md)
resolves the fourteen-word difference and reproduces the complete GOT/PLT.
The failed phases below remain historical evidence. Production integration
and negative fixtures are still required; no constructor or context credit
is granted by these experiments.
The subsequent [selected-constructor production proof](matches/AnimObject-constructors.md)
adds independently verified game bodies through the reviewed verifier; its
credit is separate from these historical context experiments.

## Measured raw ELF layout

`.got` occupies `0x673b88..0x677238`, size `0x36b0` (14,000 bytes).
Its complete SHA-256 is
`b68aebebfe3e5dc915cc6a914273606dddb9e6632b8cd465e59077dff27fc44a`.
The `_GLOBAL_OFFSET_TABLE_` symbol is local hidden absolute `0x673b88`.

| Region | Offset | Address | Words | Evidence |
| --- | --- | --- | ---: | --- |
| Reserved header | 0 | `0x673b88` | 3 | `.dynamic` address `0x673aa0`, zero, zero; no relocations |
| PLT slots | `0xc` | `0x673b94` | 303 | Contiguous REL R_ARM_JUMP_SLOT22 through `0x67404c`; each initial word `0x27e3c8`, the PLT resolver |
| Global GOT | `0x4c8` | `0x674050` | 3,194 | 3,187 RELATIVE23 and seven GLOB_DAT21 relocations |

Thus `(3+303)*4 = 0x4c8` is the global-region boundary. There is no
additional local-only GOT prefix between PLT and global slots in this
image. Every global-region word has exactly one observed relocation and
either a unique defined global symbol value or a named undefined import.
The global region's raw SHA-256 is
`2fda369893673e67885deb2c9d9567488a4806d22da40887624b6118a433f753`.

Applying WCH's monotonic global-symbol traversal reconstruction, starting
at this measured boundary, succeeds for all 3,194 slots with zero ambiguous
candidate choices. First is `_ZN3glf13sDefaultColorE` at slot `0x674050`,
value `0x67f924`, filtered-global symbol index19. Last is
`_ZTVN7gameswf14player_contextE` at slot `0x677234`, value `0x651f98`,
filtered-global index26613. These are indexes in the filtered list of
`.symtab` symbols with binding greater than zero, not raw ELF indexes.
The local capture `build/got-research/global-references.json` records every
slot/value/name/index; `aliases.json` records the empty ambiguity set.
This validates a retail ordering observation, not that GCC4.4/ld2.19 will
recreate it from a new harness.

## Actual constructor and vtable context

Fresh live Ghidra MCP requests retrieved both constructors' metadata,
decompilation, disassembly, full 44-byte memory extents, callers/callees,
and references for each instruction. Reset, Update, the vtable, selected
GOT slots, and reserved header were retrieved separately. The capture is
`build/got-research/mcp.json` in the worker worktree. No Ghidra writes were
performed. Ghidra's constructor instruction body is34 bytes; its omitted
NOP and literal words belong to the authoritative44-byte ELF extent.

| Retail symbol | Thumb value | Size | Raw SHA-256 |
| --- | --- | ---: | --- |
| `_ZN10AnimObjectC1Ev` | `0x363041` | 44 | `5116d88311100b0d94c488b058c605939f46cfc7922f0e0791066fbe21e726fb` |
| `_ZN10AnimObjectC2Ev` | `0x36306d` | 44 | `61b5cbdc53eb98fc62f4ee6dc84c50cf32184c8fab14407e18e08e8555b752cb` |

Each constructor initializes sprite at object offset40, stores the vtable
address point at offset0, calls Reset at Thumb `0x363021` (32 bytes), then
sets frameStep at36 to0.5f. Reset is independently verified, with SHA-256
`8a372c52f073733715ab6b9e3afea421bdbcb9d75cdd1b5b2def5b199d4f574c`.
The C1/C2 bodies are distinct extents, unlike the aliases in WCH's inspected
existing compiler object. Their source declarations remain to be tested.

The GOT vtable slot is `0x676e68`, offset `0x32e0`, raw value `0x651198`.
Its only relocation is `.rel.dyn` RELATIVE23 with symbol index0. The raw
slot SHA-256 is
`615aa1712dfacff4beef6759a00d6128474ce7d2fc2c92ae458a37ccfa97a64f`.
The complete `_ZTV10AnimObject` object at `0x651198` is12 bytes:
`00000000 00000000 00363329` as three numeric32-bit words. Its hash is
`b7b581c2f6d63007df0cb0b87891bd14bbf2f06faa8e29b19cef0bda2b6b25d2`.
Only its last word, `0x6511a0`, has a RELATIVE23 relocation, index0.
That word points to Thumb `_ZN10AnimObject6UpdateEi` at `0x363329`,
20 bytes, hash
`a06a3398c62a13447c0b67c1d324fb5d1cd937d1f469fdeb25bf8f33e7c52047`.
Constructors add8 to the vtable base before storing the address point.
There is no observed virtual-destructor slot; virtual Update plus a
nonvirtual destructor is the bounded source-layout hypothesis.

The constructor literal at +36 is `0x310b3c` for C1 and `0x310b10` for
C2. Adding the instruction's PC anchor at constructor start+12 gives
`0x673b88` in both cases. The literal at +40 is `0x32e0`, the vtable GOT
offset. A compiler object with these locations would conventionally use
R_ARM_BASE_PREL/GOTPC25 addend24 and R_ARM_GOT_BREL/GOT3226 addend0;
actual generated relocation records must establish this before acceptance.

## WCH plumbing and its limit

WCH `tools/retail_got.py` reverses the recovered global reference sequence
in an ordinary `-O0 -fpic` C++ harness, linked before the selected game
object. References are genuine compiler-generated symbol uses; the asm
labels name symbols without injecting instructions. Existing definitions
are protected from replacement. `tools/build.py` inserts this harness
first, and `config/linker/AnimObjectSdkStartup.ld` supplies absolute retail
bindings plus `.got` placement.

The WCH linker script explicitly uses `. = 0x360` between `.got.plt` and
`.got`. This is reserved padding, not natural regeneration of its prefix;
it must not be copied as `. = 0x4c8` for this experiment. The inspected WCH
constructor object has ordinary REL10 Reset, REL25 GOTPC, and REL26 vtable
relocations. Its GOTPC implicit addend is20 because its literal is at+32;
that addend must not be copied into Miami's different layout.

## First bounded implementation experiment

Use the constructor as a genuine no-stackguard target. After actual source
and compiler-object review, retain its ordinary constructor, virtual-table
generation, and Reset call. Permit only separately validated Thumb calls,
GOTPC context, and a GOT reference to the exact pinned vtable object.

Compile an ordinary reference harness using the measured reversed global
sequence, retain it as uncredited verification infrastructure, and link it
first. Place linker-generated global GOT data at the measured `0x674050`,
with separately pinned `_GLOBAL_OFFSET_TABLE_` origin `0x673b88`. This
describes existing retail layout; it does not reconstruct or award credit
for its reserved/PLT prefix. Use no guessed prefix bytes, `. =` reservation,
fill, dummy slot objects, compiler-output rewriting, or copied GOT payload.

Whether GNU ld's special GOT origin and GOT_BREL calculations support this
separate placement is unproved. Require a bounded fixture to inspect the
actual GOT origin, slot order/values, relocation resolutions, and exact
constructor bytes before adopting it. If the experiment fails, preserve
the failure; a true dynamic-link reconstruction of303PLT slots is a
separate larger capability, not a reason to manufacture a prefix.

Record exact data name/type/address/size/hash and normalized relocation
identities. Require no extra overlapping relocations on either vtable or
slot, and preserve the Thumb bit of Update. Reject conflicting candidate
definitions, wrong GOT base, order, offset, value, type, hash, addend or
pointer target. Compare final selected code at the original address with
full size/ISA/hash, retain raw-object distinction, and clear stale reports.
Generated harness bytes, vtable context and GOT slots receive zero credit.
Only independently verified selected compiler-produced game bytes count.

## Stack guard is a separate runtime-import problem

The seven GLOB_DAT21 names/slots are `_toupper_tab_` at `0x6740e4`,
`__dso_handle` at `0x674da8`, `__sF` at `0x674e64`, `_ctype_` at
`0x675134`, `_tolower_tab_` at `0x67635c`, `__stack_chk_guard` at
`0x676a50`, and `_ZSt7nothrow` at `0x676e8c`. All initial raw words are
zero and their `.dynsym` identities are undefined global objects.
The guard's GOT offset is `0x2ec8`; its raw relocation info is `0x568a15`,
meaning `.dynsym[22154]`, type21. Raw zero is loader input, not an
implementation or a usable runtime guard address.

WCH's absolute-zero import shortcut cannot prove loader identity. A larger
Shop function using the guard needs a separately specified GLOB_DAT path:
exact import name/type/undefined-global status, GOT slot and overlapping
relocation identity, plus independently verified stack-check failure PLT
context. A dynamic-link fixture must preserve import semantics; an absolute
zero binding does not establish runtime correctness. Seed references alone
must not silently enable guard accesses in selected code.

MCP memory illustrates this distinction: it shows the vtable's function
pointer rebased by `0x10000`, its GOT slot rebased similarly, and the guard
slot resolved to a synthetic external address. Hash raw retail ELF data,
not Ghidra's relocated memory, when pinning evidence. No runtime-execution
or whole-library reconstruction claim follows from this research.

## Subsequent bounded compiler/linker experiments

The coordinator's synthetic sparse-origin probe disproved the initial
separate-placement proposal. It compiled a PIC `read_observed()` and
assigned `_GLOBAL_OFFSET_TABLE_=0x6000` while placing generated `.got` at
`0x64c8`. Although the ELF special symbol retained6000, the actual GOTPC
literal was `0x34c0` and instruction PC anchor3008, resolving to64c8.
GOT32 index was0. GNU ld used the generated output section base, not the
symbol assignment. Main's `build/got_origin_probe.py` and
`build/got-origin-probe.log` preserve this counterexample.

Three infrastructure candidates then used genuine compiler-generated
references rather than prefix reservation. The local reproduction script
is `build/got-research/probe.py`. Each candidate has a fresh output folder
with its sources, unmodified objects, linker script/map/image and JSON
comparison. Full executable paths and argument arrays are printed in the
logs. Reproduction from the worker worktree is:

```text
python build/got-research/probe.py candidate-1-abs
python build/got-research/probe.py candidate-2-abs-symbolic
python build/got-research/probe.py candidate-3-metadata-symbolic
```

The script compiles an ordinary C++ harness referencing all3,194 global
names in reverse recovered order, followed by an ordinary C++ harness
calling the303 actual undefined PLT function imports. The harness flags
are `-O0 -fpic -fno-rtti -fno-exceptions -fno-unwind-tables
-fno-asynchronous-unwind-tables -mthumb -march=armv5te`. No import is bound
to an absolute zero. Imports remain undefined loader symbols.

An ordinary AnimObject constructor is compiled with `-O2` in place of
`-O0`, plus `-mtune=xscale -ffunction-sections -fdata-sections`. Its source
has virtual Update(int), partial known fields, sprite initialization,
Reset(), and frameStep=0.5f. GCC4.4 emits distinct C1/C2 sections, each44
bytes. Each has REL10 Reset at+20 with canonical-4 addend, REL25 GOTPC
at+36 with addend24, and REL26 vtable GOT reference at+40 with addend0.
The vtable remains an undefined external object because virtual Update's
definition is outside this unit; no vtable body or dummy data is emitted.

All links place `.plt` at27e3c8, the constructors at363040/36306c,
`.dynamic` at673aa0, and `.got` at673b88 with the normal input collection
`*(.got.plt) *(.got)`. No `. =` reservation, filler, copied prefix/GOT
payload, synthetic slot objects, or compiler-output patches are used.
Harness text and unrelated dynamic metadata occupy separate uncredited
verification addresses. All generated artifacts are local.

| Candidate | Link/context choice | Observed result |
| --- | --- | --- |
| 1 | `ld -shared`, absolute retail script bindings | Extra preemptible Reset PLT entry:304 slots, GOT14,004 bytes; all3,194 global slots become GLOB_DAT. Both constructors fail. |
| 2 | Add `-Bsymbolic` | Natural303 slots, GOT14,000 bytes;3,187 RELATIVE +303 JUMP_SLOT +7 GLOB_DAT. Names of all loader-slot imports match. Fourteen raw GOT words differ. Each constructor differs only at byte23, Reset BLX versus required Thumb BL. |
| 3 | Same shared/symbolic link, typed absolute metadata for existing retail definitions | Zero allocated metadata bytes; Reset carries Thumb function metadata. Both44-byte constructors exactly match. Fourteen GOT words still differ; undefined data import types still need explicit preservation. |

Candidate3 declares original global/weak binding, function/object type,
visibility, size and ARM/Thumb address metadata for existing external
definitions. These are declarations, not dependency implementations. The
metadata object contains26,319 defined symbols and zero allocated bytes.
Its vtable declaration is STT_OBJECT, SHN_ABS, address651198, size12.
Its first assembly attempt exposed GNU as2.19's rejection of quoted names
in these directives. The corrected serialization verifies every name
against the identifier grammar and emits unquoted names. Failed output
is retained; the same compiler objects were reused unchanged.

Final candidate3 observations:

```text
_ZN10AnimObjectC1Ev 0x363041 44 bytes exact
SHA256 5116d88311100b0d94c488b058c605939f46cfc7922f0e0791066fbe21e726fb
_ZN10AnimObjectC2Ev 0x36306d 44 bytes exact
SHA256 61b5cbdc53eb98fc62f4ee6dc84c50cf32184c8fab14407e18e08e8555b752cb
```

Neither constructor span has a dynamic relocation. The whole generated
PLT is3,656 bytes and exactly equals retail, hash
`ca5d74670217f37bc5cd76485fd6da2d380b3eaeca64ffeb2b98f80798b34604`.
The entire naturally generated GOT prefix of0x4c8 bytes also exactly
equals retail, hash
`4a05558d6ae7aba2d563b517296661ac18bd6754fa3b863466746553bc8f5f4c`.
The vtable slot676e68 and guard slot676a50 have correct values and
RELATIVE/GLOB_DAT roles; guard remains undefined global, not absolute zero.

This is not a complete GOT match. Generated GOT SHA-256 is
`dfe2e58019a1e9c488f707d1a7c3f72a09ad8e78cc32daf713c77d5ec8bdc63c`.
Seven adjacent value pairs are swapped relative to retail, at offsets
`0xc20/0xc24`, `0xd60/0xd64`, `0xea4/0xea8`, `0x1454/0x1458`,
`0x2890/0x2894`, `0x339c/0x33a0`, and `0x3660/0x3664`. Each pair mixes
a retail weak and strong definition. Preserving final definition metadata
did not repair their ordering. Diagnose original reference binding and
linker hash insertion behavior; do not manually swap slots or references
to force these observed byte values.

Full import metadata parity is also unproved: the compiler's array-address
references leave the seven undefined data imports STT_NOTYPE, whereas
retail `.dynsym` imports are STT_OBJECT. The guard illustrates this:
generated info10 versus retail11, although name, undefined/global status,
zero initial value, correct GOT location and GLOB_DAT relocation remain.
An explicit type-only undefined object declaration is the next justified
fixture; it must not assign an address/value. A separate evidence-driven
reference-binding experiment may investigate the weak/strong swaps.

The bounded experiment stops here. No function or data credit is granted,
and no shared verifier/configuration is changed. A future production path
must distinguish selected code/slot proof from complete-GOT reconstruction,
pin each selected data span and loader identity independently, preserve
every mismatch, and retain existing exact checks. The generated PLT,
GOT, context metadata and harnesses remain uncredited infrastructure.

## Fresh two-experiment phase: import types and reference binding

The coordinator authorized a fresh bounded phase based on the newly
observed import-type mismatch and weak/strong pairing. The two commands,
using the same ordinary sources and no hand-selected slot exceptions, are:

```text
python build/got-research/probe.py candidate-4-metadata-symbolic-objectimports
python build/got-research/probe.py candidate-5-metadata-symbolic-objectimports-weakrefs
```

Candidate4 adds type-only undefined `.global` and `.type name,%object`
declarations for the seven actual GLOB_DAT imports. These have no `.set`,
address, implementation or initial value. This fixes all seven data-import
types without changing GOT bytes. Extending the comparison to every loader
import exposed the same NOTYPE-versus-FUNC problem for the303 PLT imports.
The same import-metadata candidate therefore also declares their actual
undefined function types, again without addresses or values. The initial
object-only log is retained; the complete type-preserving result is in
`candidate-4-metadata-symbolic-allimporttypes.log`.

Full normalized metadata now agrees for all310 imports: exact name,
value0, size0, binding, function/object type, visibility and undefined
status. GOT relocation kind, address, REL form and named import identity
also agree throughout. This is stronger than the earlier role/name check.
There is no absolute-zero import substitution.

Candidate5 independently tests binding-aware compiler references. The
harness adds `__attribute__((weak))` only when the pinned retail symbol
has STB_WEAK binding. Inspecting its actual compiler object confirms977
weak undefined and2,217 strong undefined references, exactly matching
the3,194 intended reference bindings. Defined absolute context metadata
still preserves original binding/type/ISA and allocates zero bytes.

The hypothesis fails to fix ordering: both candidates retain the same
14 differing words at the seven previously listed adjacent pairs, and
the same generated GOT hash `dfe2e580...`. No pair was manually reordered.
The exact14-row diagnosis, including full names, values, original binding
and type, and actual compiler-reference binding, is saved locally as
`build/got-research/pair-diagnosis.json`. For example, at offsetsd60/d64,
generated weak `_ZTV15EvStickReleased` precedes strong `bdf_cmap_class`,
while retail has the reverse. The other six pairs similarly mix one
weak and one strong definition; this correlation does not establish the
linker mechanism. Both final definition metadata and initial reference
binding were tested and did not resolve it.

Final independent inspection of candidate5 confirms:

* Entire3,656-byte PLT and1,224-byte GOT prefix exactly match retail.
* All310 loader-import identities and full normalized symbol metadata
  match, with zero mismatches.
* All 3,497 GOT relocations have the expected slot roles: 3,187 RELATIVE,
  303 JUMP_SLOT, and7 GLOB_DAT. No imported name is substituted.
* Both44-byte constructor bodies retain their exact retail hashes and
  have no dynamic relocations touching their extents.
* The complete14,000-byte GOT still fails raw comparison at14 words;
  no complete-GOT/data/game credit is granted.

`build/got-research/final-checks.json` records these checks. Fresh candidate
folders preserve all compiler/linker inputs and outputs; command arrays
and terminal exit0 results are in the corresponding logs. The compiler
gate was released after this bounded phase, with no further launches.

The next justified investigation is read-only linker hash traversal and
final symbol-table emission ordering for the identified pairs, using
actual input symbol order and bindings. No evidence currently supports
manual pair swaps, slot padding, weakened hash checks, or whole-GOT match
claims. A separately scoped selected-slot verifier would require its own
explicit proof boundary and independent review; this experiment does not
silently introduce one.

## Hash-table growth diagnostic

The coordinator compared the complete retail and generated global symbol
orders with the 32-bit BFD hash algorithm from GNU binutils 2.19
[`bfd/hash.c`](https://gnu.googlesource.com/binutils-gdb/+/refs/tags/binutils-2_19/bfd/hash.c).
Both symbol tables have zero descending bucket transitions with modulus
65,521. Modulus 32,749 and the 64-bit hash calculation do not explain their
orders. All seven swapped pairs collide modulo 65,521, while each strong
symbol has a lower bucket than its paired weak symbol modulo 32,749.

The source grows a table above three-quarter occupancy and prepends chains
while rehashing old buckets. That mechanism explains how a growth phase can
reverse these collisions. It does not establish the original insertion
sequence or prove why the original and reconstructed links differ.

One additional bounded linker experiment reused the four unchanged candidate-5
objects and linker script with `--hash-size=65521`. The installed linker
accepts this option, but binutils 2.19's `bfd_hash_set_default_size` clamps
the initial size to its largest listed prime, 32,749. The entire generated
GOT therefore retained hash
`dfe2e58019a1e9c488f707d1a7c3f72a09ad8e78cc32daf713c77d5ec8bdc63c`
and all fourteen word mismatches. Both constructors and the full PLT still
match. No objects, slot order or bytes were patched.

Reproduction, with `previous` naming the retained candidate-5 directory:

```sh
arm-eabi-ld -shared -Bsymbolic --hash-size=65521 \
  -T "$previous/probe.ld" -Map build/got-hash-size-proof/probe.map \
  -o build/got-hash-size-proof/probe.elf \
  "$previous/global-seed.o" "$previous/import-seed.o" \
  "$previous/constructor.o" "$previous/context.o"
```

The observed collision pattern supports investigating symbol insertion and
table growth further. It does not justify per-pair ordering exceptions or
promoting the constructors into the active verifier. WCH's actual harness
flags also include `-mthumb`, ruling out an ARM-versus-Thumb harness difference.
