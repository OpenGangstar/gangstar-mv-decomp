# Strict local-string GOT verification: SpawnPoint

This records the closed design now implemented for
`_ZN7Structs10SpawnPoint4ReadER10DataStream`. The registered production path
independently proves the original object, compiler-owned filename, full
GOT/PLT context and complete linked body. Only the selected 108 code bytes
receive credit. [Production evidence](matches/Structs-SpawnPoint-local-string.md)
records the current implementation and reproduction commands.

The original proposal below motivated two preserved research links. The
output-label retention assumption was corrected from actual GNU ld behavior:
input `.LC0` ownership is mandatory, while linked proof uses the surviving
section symbol, exact map contribution and complete bytes. A retained `.LC0`
is checked, but normal removal is accepted.

## Evidence and precise missing capability

The selected retail function is weak Thumb `0x29dd95`, 108 bytes, hash
`9231923def4ad4e00ffa58f5d82a1d8b5cb244b8e9a94e5f2aaddac88f9fd711`.
The supported image SHA-256 remains
`ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`.
The existing single object probe emitted a weak 108-byte function, with
exactly seven REL10 calls and one each REL25/REL24. Its source is retained
under `nonmatching/core/StructsSpawnPoint.cpp`. Raw object and source hashes,
all relocation records and disassembly are in
`build/struct-readers/spawn-object-diagnostic/`.

The compiler emitted one allocated data section, `.rodata.str1.4`, containing
the complete 76-byte original allocation filename. Its SHA-256 equals the
independently read retail span at `0x5b91cc`:
`c8b53f739d89228141b9959554b31443e9b516f2437b609df48c0fd9af06fa48`.
That sequence occurs once in the pinned image, terminates after 75 non-NUL
bytes, and has no overlapping effective dynamic relocation. This is an
anonymous literal span, not an invented original named data object.

Ordinary Thumb-call verification correctly rejects REL25/REL24.
The original production GOT profile authorizes only the two AnimObject constructors.
It deliberately rejects extra allocated data, so the existing
profile must remain unchanged. A successful object diagnostic is not a
substitute for the missing linked proof.

## Object-side registered profile

The explicit object profile `spawnpoint_read_local_string_v1` validates local
literal extents and consumers. The registered first profile freezes the
measured target, role map and metadata:

* ARM ET_REL, flags `0x05000000`; one default-visibility weak Thumb function
  starting at offset zero, exact size/section size 108, section flags6,
  PROGBITS, alignment4. No additional sized definition shares its section.
* Thumb/data mapping symbols are exactly `$t` at0 and `$d` at100. The full
  observed unresolved object template, including canonical call/addend
  encodings and alignment NOP, is checked without changing any bytes.
* Three ordinary undefined-global NOTYPE/default function imports, with
  value/size zero: Basic::Read, ReadInt, CustomAlloc. Their full retail
  address/mode/size/hash pins are independently validated, as for existing
  external Thumb calls. No compiled definition may replace a dependency.
* One undefined-global NOTYPE/default `_GLOBAL_OFFSET_TABLE_`, value/size
  zero. It must not be defined by the candidate or supplied by a fake origin
  assignment.
* The sole data section is `.rodata.str1.4`, PROGBITS, flags `0x32`
  (allocated/mergeable strings, neither writable nor executable), VMA0,
  size76, alignment4, entry size1. Its complete bytes equal the pinned
  filename. No extra strings, bytes, BSS or executable/data payloads occur.
* The REL24 target is the actual local NOTYPE/default symbol at offset0 in
  that exact section, with size0. `.LC0` is the observed compiler label;
  general helpers should identify its section/offset and unique definition,
  rather than trusting the label's spelling. A suffix/interior pointer,
  section-symbol alias or global/weak/absolute substitution is rejected by
  this first profile.

There must be exactly these nine complete, nonoverlapping four-byte REL
records in the selected function's own relocation table:

| Offset | Type | Identity / implicit addend |
| ---: | --- | --- |
| 6 | R_ARM_THM_CALL10 | Basic::Read, -4 |
| 12,20,64,82,90 | R_ARM_THM_CALL10 | ReadInt, -4 |
| 42 | R_ARM_THM_CALL10 | CustomAlloc, -4 |
| 100 | R_ARM_GOTPC25 | `_GLOBAL_OFFSET_TABLE_`, 66 |
| 104 | R_ARM_GOTOFF32/24 | local filename start, 0 |

Reject RELA, NONE extras, unknown types, wrong symbol tables/indices, partial
or duplicate records, relocation-table ambiguity and any data relocation.
The existing Thumb validator can still check the seven calls through a
read-only validated section-header view, after exhaustive validation of all
nine original records. Such a view must never mutate object bytes or become
an independent byte-match claim.

## Both literal consumers must be proved

The two LDR-literal instructions are at function offsets24/26, targeting
pool offsets100/104. Their aligned LDR-PC bases are both28. The ADD r4,pc is
at offset30 and uses the observed PC offset34, not a word-aligned32. That
distinction is visible in the actual retail values and MCP disassembly.
The constructor's existing aligned-PC calculation must not be copied here.

With function instruction address `F=0x29dd94`, real GOT origin `G=0x673b88`,
and filename address `S=0x5b91cc`, GNU ld must naturally produce:

```text
GOTPC:  G + 66 - (F + 100) = 0x003d5dd2
GOTOFF: S + 0 - G          = 0xfff45644 (modulo 2^32)
consumer: (F + 34) + GOTPC = G; G + GOTOFF = S
```

Official binutils2.19 `bfd/elf32-arm.c`, lines6730/6754, explicitly uses the
real `.got` output-section VMA for GOTOFF32/GOTPC. A special-symbol assignment
alone cannot establish that origin; the earlier sparse-origin probe already
disproved that workaround. The official source copy/hash is recorded in the
existing GOT hash-diagnosis inputs.

## Normal link construction

Reuse the proven real-DSO global-reference/import-call harnesses and generic
early/non-GOT versus late/GOT metadata partition. All metadata remains
zero-allocation, assembled with `-march=armv5te -meabi=5`. Keep the exact seven
API8 DSO identities/hashes and their ordered real inputs. This does not
identify the original game's NDK release.

The linker script places the unmodified selected input sections:

```text
.spawn_read     0x29dd94 : { selected-object(.text.<selected-mangled-name>) }
.spawn_filename 0x5b91cc : { selected-object(.rodata.str1.4) }
```

Here `selected-object` represents an exact fixed object selector, not an
unrestricted wildcard. These are ordinary VMA assignments, not dot-counter
padding, copied pool payloads, renamed assembler directives or patched data.
The input data section already contains exactly the correct76 bytes, and
all other linked inputs must be prevented from contributing to that output
section. No external filename declaration replaces the compiler's literal.

The rest of the script retains the measured whole `.plt`, `.dynamic` and
`.got` placements and ordinary seed text locations. GNU ld `-shared
-Bsymbolic` alone resolves calls and both pool words. Hash all original
objects, generated sources, metadata objects, scripts, tool binaries and
DSOs before/after linking. A failure leaves stale reports removed and no
match credit; no byte normalization or opcode/addend repair is allowed.

## Linked/context and CI proof

Require ARM ET_DYN flags exactly `0x05000002`, the complete14,000-byte GOT
and3,656-byte PLT hashes, all3,497 normalized GOT relocation identities, and
all310 imported symbol identities. Preserve full global-symbol/slot identity
checks and every existing overlap/extent rejection; a selected-slot check
would weaken the established proof and is not proposed.

Additionally require the filename's exact VMA, complete76-byte file-backed
read-only/non-executable span, hash, local-symbol identity and section
membership. No other allocated section may overlap it; no effective dynamic
relocation of any width may touch it. The output must retain one canonical local STT_SECTION at the exact pool
VMA and section index. The linker map must show the sole compiler object
contributing the complete text and pool extents. A retained `.LC0` must be
a real local definition in that section; its normal removal is accepted.
Its mergeable input flags need not be invented as original retail object
metadata, but the resulting output's complete bytes and safe section extent
must be checked explicitly. No relocation may remain on selected code.

Finally compare all108 selected bytes, size, Thumb value, weak binding and
visibility against the independent retail evidence. Require direct callee
destinations to match their pinned entries; veneers, shifted pools or an
incorrect PC alignment fail that full comparison. Raw object bytes still
contain unresolved calls/pools and must not be described as retail-exact.

The constructor manifest/digest/source pins are specific to its selected
definitions. Register a separate reviewed context profile and pins for
SpawnPoint; do not remove those checks or accept arbitrary self-declared
role maps, addresses or flags. Record the literal's independent target
span/hash, source ownership, compiler section/offset, role consumers and
zero-credit status. Retail-free CI replays reviewed metadata, checks actual
selected-object and DSO hashes, regenerates the same sources, then performs
the same object, context and linked checks. Live record/build independently
reread the SHA-pinned retail. No guessed context is inferred from differences
between candidate and target bytes.

## Negative fixtures and bounded next experiment

Fixtures should reject wrong ADD-PC offset32; moved LDR consumer/pool;
GOTPC addends64/68; nonzero GOTOFF addend; filename+1/suffix alias; wrong
local binding/type/section; renamed or duplicated sections/symbols; missing
or interior NUL; trailing/leading or additional pool bytes; writable/BSS/
executable data; imported absolute string; any extra or overlapping data/
code relocation, including a wider TLS/copy crossing the span boundary;
missing/ambiguous/defined callees; wrong Thumb/ARM mode; changed filename,
callee, DSO or manifest hash; context preemption; output header downgrade;
wrong source/object bytes; generated GOT order/role/import mismatch;
unrecognized profile/options; and stale outputs after failure.

Acceptance requires an ordinary link of the unchanged 108-byte object, its
own 76-byte pool and independently derived complete context. Exact results
and passing negative fixtures establish only the separately registered
production profile. The implementation now satisfies that gate; only the
108 selected code bytes receive credit. Filename, GOT/PLT, DSOs, harnesses,
metadata, external helper bodies and complete units remain zero-credit.

## Reference-tool comparison

Local WCH `tools/retail_got.py` supplies the ordinary harness precedent.
Its linker `. = 0x360` reservation must not be carried over. WCH
`extract_retail_data.py` independently verifies named spans and pointers,
but emits borrowed raw payloads for baseline linking; that is not evidence
of reconstructed data and is unnecessary for this compiler-generated pool.
Its `read_label` also caps strings at64 bytes, so it is not a drop-in parser
for this76-byte filename.

No standalone OpenRAC checkout was found locally. The pinned references
already cited by WCH were inspected at commit
`84bd565ff5d079384f1b673ac8e39ea3e06c68b7`; local downloaded source hashes
and URLs are under `build/spawn-link-design/openrac/sources.json`.
[OpenRAC's fidelity rules](https://github.com/OpenRAC/rac1-decomp/blob/84bd565ff5d079384f1b673ac8e39ea3e06c68b7/docs/build/build-fidelity.md)
and its
[scalar-pool checks](https://github.com/OpenRAC/rac1-decomp/blob/84bd565ff5d079384f1b673ac8e39ea3e06c68b7/tools/fix_jump_tables.py)
provide the useful pattern of explicit owner/value/placement evidence plus
independent size/alignment/relocation checking. That MIPS implementation
changes section directives for configured scalar pools; it does not itself
solve ARM GOTPC/GOTOFF or arbitrary string placement. Its assembly transforms
and Python relocation application are not adopted here. Miami can retain
its emitted input sections unchanged and let GNU ld perform the real link.

## Production implementation and observed corrections

The implemented mode is `miami_local_string_v1`, with the separate registered
context `miami-local-string-v1`. Its pinned semantic digest includes the
owned-literal descriptor and equals
`572bf75b58297f056e56a731da6a3b252d6459dcc5c3734c3385c1868286ddd1`.
The canonical selected object is `structs-spawnpoint-read.o`. Constructor
context, defaults, source hashes and previous matches remain unchanged.

The first research link reproduced full GOT/PLT context but Windows path
selection orphaned the selected text and literal sections. The second used
an exact basename and CWD; it reproduced all selected bytes and context.
Its diagnostic retention assertion alone failed because GNU ld discarded
`.LC0`. The final proof binds original local-symbol/section metadata to the
surviving output STT_SECTION, exact map contributions, decoded consumers and
complete code/pool bytes. No retention option or byte transformation was used.

Production checks additionally bind parsed retail to its disk snapshot,
including extracted APK content, and recheck all inputs/map/output after
validation. Strict integer-zero context credit and PROGBITS pool ownership
reject metadata substitutions. Object, context, replay, map, orchestration
and mode-boundary fixtures exercise these invariants independently.

The complete pinned-retail record and strengthened rebuild verify Spawn's
108-byte body while preserving 105 earlier game matches. The filename,
GOT/PLT, harnesses, metadata, helpers, padding outside selected extents and
complete units receive zero credit. Vehicle remains a separate research
target with its own 66-byte filename and 68-byte compiler pool; no profile
or layout assumptions transfer automatically.
