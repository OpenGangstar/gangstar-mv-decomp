# AnimObject constructors with complete GOT context

The C1 and C2 constructors are separate 44-byte Thumb functions in Miami:

| Symbol | Thumb value | Complete linked SHA-256 |
| --- | --- | --- |
| `_ZN10AnimObjectC1Ev` | `0x363041` | `5116d88311100b0d94c488b058c605939f46cfc7922f0e0791066fbe21e726fb` |
| `_ZN10AnimObjectC2Ev` | `0x36306d` | `61b5cbdc53eb98fc62f4ee6dc84c50cf32184c8fab14407e18e08e8555b752cb` |

The selected compiler-produced code totals 88 bytes. Generated reference
harnesses, absolute metadata declarations, GOT, PLT, vtable context and
dependency libraries earn zero game or data matching credit.

## Analysis and source

Actual Ghidra MCP supplied each complete function's metadata, decompilation,
disassembly, callers/callees, incoming references and per-instruction outgoing
references before reconstruction. Related Reset, Update, the complete vtable
and GOT slots were inspected. The coordinator refreshed both full contexts
and read all 44 bytes before production integration, captured locally in
`build/animobject-constructor-production-mcp.json`. Ghidra uses an image base
`0x10000` above retail. Its 34-byte instruction body omits the trailing NOP
and two literal words; the pinned ELF's complete 44-byte extent is authoritative.

The constructor clears sprite at this+40, writes the primary vtable address
point at this+0, calls Reset, then stores positive float 0.5 at this+36. The
vtable address point is the externally pinned table base plus eight. The
returned register contains this, consistent with the observed constructor
ABI. No bounds checks, extra initialization or assembly substitutions are
introduced.

`src/game/characters/AnimObjectConstructors.cpp` adapts the constructor and
partial declarations from WCH commit
`69988911f45f44aa0abe5305ed57be7161e1d984`,
`src/game/characters/AnimObject.cpp` and `AnimObject.h`. The existing MIT
notice remains in `src/game/rendering/WCH-LICENSE.txt`. WCH's constructor
aliases are a source lead; Miami's two distinct extents are checked separately.
The observed Update virtual slot is declared as the key function, leaving
the vtable undefined in this isolated compiler object. The full original
class and inheritance remain provisional. Other independently verified
AnimObject views require reconciliation before a combined C++ library.

The selected per-unit GCC 4.4.0 flags are:

```text
-O2 -fpic -fno-rtti -fno-exceptions -fno-unwind-tables
-fno-asynchronous-unwind-tables -mthumb -march=armv5te -mtune=xscale
-ffunction-sections -fdata-sections
```

## Pinned dependencies

Reset is the existing verified Thumb function at `0x363021`, 32 bytes,
SHA-256 `8a372c52f073733715ab6b9e3afea421bdbcb9d75cdd1b5b2def5b199d4f574c`.
It remains an external call in this object.

`_ZTV10AnimObject` is a 12-byte object at `0x651198`, SHA-256
`b7b581c2f6d63007df0cb0b87891bd14bbf2f06faa8e29b19cef0bda2b6b25d2`.
Its word at offset eight has one REL R_ARM_RELATIVE relocation and contains
the Thumb pointer to the separately verified Update function. Both raw data
and normalized relocation identity are pinned. The table is external context,
not a reconstructed data definition. Its GOT slot is `0x676e68`, offset
`0x32e0` from GOT origin `0x673b88`.

## Object and linked proof

The explicit `miami_got_v1` mode leaves ordinary relocation-free verification
and external Thumb/PLT call validation unchanged. Its initial object profile
accepts only the two researched constructors. Each must have exactly the
observed complete code/data mapping and three canonical REL records:

| Offset | Role | Target | Implicit addend |
| --- | --- | --- | ---: |
| 20 | R_ARM_THM_CALL 10 | Reset | -4 |
| 36 | R_ARM_GOTPC 25 | `_GLOBAL_OFFSET_TABLE_` | 24 |
| 40 | R_ARM_GOT32 26 | `_ZTV10AnimObject` | 0 |

The instruction template and literal consumers are validated, including the
ADD-PC architectural anchor at function+12. The existing canonical Thumb-call
validator is reused over a read-only projection only after every original
relocation has been accounted for. Input object bytes remain unchanged.
Unknown forms, extra allocated payload, alternate mappings, wrong metadata,
overlapping sites and noncanonical addends are rejected.

The fixed shared symbolic-link recipe uses normally compiled C++ references,
zero-allocation typed metadata, and seven SHA-256-pinned real NDK API 8 DSOs
in retail dependency order. Metadata assembly explicitly requests `-meabi=5`.
Earlier EABI4 experiments remain historical research and are not accepted by
the production validator. The API 8 files establish a reproducible context,
not the game's original NDK release.

The complete 14,000-byte GOT and 3,656-byte PLT must match their original
addresses and hashes. All 3,497 GOT relocations, all 310 import identities
and all 3,194 named global bindings must match, including metadata and
multiplicity. Both constructors must have their exact original extents,
hashes and EABI5 flags, with no touching dynamic relocation. No selected-slot
shortcut, copied GOT payload, filler, manual pair ordering or binary patch is
used. The complete ELF and other dynamic payloads are not claimed to match.

`config/android-arm-got-context.json` records symbol metadata, dependency
and source fingerprints, normalized relocations and explicit zero credit.
CI regenerates the same sources from this versioned record without the
retail binary. Local retail builds independently derive and compare the
record again. Compiler-object hashes and every input are checked before and
after linking; per-build provenance records exact commands and tool hashes.

Reproduce with the documented matching toolchain and pinned retail input:

```sh
python -m tools record
python -m tools catalogue
python -m tools progress
python -m tools build
python -m tools ci
```

Changing this closed profile requires new evidence and reviewed fixtures.
The result proves two isolated linked function bodies and their verification
context; it does not establish a runnable replacement or complete class.

## Objdiff compatibility and diagnostics

Objdiff 3.8.1 rejects the raw compiler object with
`Unsupported ARM implicit relocation 25` and the complete context ELF with
`Symbol address out of section bounds`. Its split-text loader also rejects
nonzero section addresses. These parser limits are separate from the exact
original-object role checks and original linked-image comparisons above.

After all original-image checks pass, `tools/objdiff_view.py` uses GNU objcopy
to create a separate selected-symbol diagnostic view. It removes unrelated
sections/symbols and gives each selected section its object-style name and
zero-based address. It never relocates or rewrites instructions or literal
bytes. Every complete function's bytes, size, mode and ABI header are compared
with the original; selected sections must contain exactly those bytes.
The original image hash is checked before and after, all output/sidecar/input
paths must be distinct, and provenance marks the view as diagnostic only.
Game evidence and progress never use this view as their verification input.

The verified 88 linked bytes compare at 100 percent for each function in
`build/got-production-objdiff.json` through that diagnostic view. This is
not a claim of raw relocatable-object equality. Raw GOTPC/GOT32 literals
still require normal linking at the original addresses.

Confirmed field, dependency and extent observations were synchronized as
Ghidra entry comments through MCP and read back successfully. Existing
comments were preserved; no speculative full class was installed.
