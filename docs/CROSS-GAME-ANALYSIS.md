# Cross-game ARM binary comparison

Compare two local ELF32 little-endian ARM shared libraries with their static
symbol tables intact. Each input is checked against a caller-supplied SHA-256.
The scan reports symbol and byte evidence. Source compilation, target
verification, and code, data and linking progress remain separate.

From the Miami Vindication repository root, with GNU `c++filt` on PATH:

```sh
python -m tools.compare_elf ../gangstar-wch/baselib/libsanangeles.so baselib/libGangster2.so \
  --source-sha256 b322b642d365a34c48e140234b7ef4efd965d1e81acd2b95d9034e2f4386ea8a \
  --target-sha256 ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21 \
  --namespace-alias irr=glitch --output build/cross-game/wch-to-mv.json
```

Substitute the path to your Miami retail library. Swap the paths and hashes
and choose a fresh output filename to reverse the scan. Use
`--demangler /path/to/c++filt` to select a specific tool. Neither game needs
the other's compiler or source tree to build.

The default inventory uses `.symtab`. Use `--source-symbol-table .dynsym`
or `--target-symbol-table .dynsym` to explicitly compare sized exports from
a stripped build. Report metadata identifies the selected table on each
side. Export-only results omit hidden and local functions. Analysis that
depends on ARM mapping symbols still requires those symbols to be present.

## Reading the report

The scanner groups aliases by section, ELF symbol value and size. Each span
has an ISA, SHA-256 and original mangled names. The `names` map holds
`[demangled, normalized]` pairs. Namespace aliases apply only to qualified
names in the comparison key, including parameter types. They do not establish
layout, ABI or semantic equivalence.

Each comparison indexes one entry in `target_functions` and zero or more
entries in `source_functions`. These are zero-based array indices. To join
Miami's catalogue, clear the low Thumb bit from the report's `address`
and use the resulting address, section index, size and ISA together.

| Label | Evidence |
| --- | --- |
| `exact` | One same-mode, same-size candidate with an identical byte hash. Symbol agreement, where available, resolves repeated byte hashes. |
| `branch_normalized` | With `--normalize-branches`, one candidate with the same fingerprint after replacing supported branch displacements with named targets. |
| `shape` | With `--instruction-shape`, a unique symbol candidate with identical instruction shape. |
| `similar` | With `--instruction-shape`, a unique symbol candidate at or above the similarity threshold. |
| `symbol` | One normalized-name candidate with no byte or branch fingerprint candidate. |
| `ambiguous` | Multiple eligible spans, or byte and symbol evidence point to different spans. |
| `unique` | Neither of the implemented comparisons found a candidate. |

The evidence field distinguishes byte-only hits from byte and symbol
agreement. Short functions can have identical bytes by coincidence, and
identical branch or load encodings can resolve to different destinations.
Rows are evaluated independently, so a candidate can occur in multiple rows.
Function-span hashes include any inline literals and padding.

[OpenRAC's shared-code analysis](https://github.com/OpenRAC/OpenRAC/blob/develop/docs/engine/SHARED_CODE.md)
separates raw overlap, address-normalized fingerprints and instruction shape.
Neither pinned ELF has recorded relocations in executable sections. Use
`--normalize-branches` with a fresh output path to compare resolved direct
branches in the final linked code. The scan decodes A32 B/BL and Thumb BL
only within matching ARM ELF mapping intervals. It replaces the displacement
with the normalized symbol aliases at an unambiguous external function start,
retaining opcode and condition bits. Local branches, unsupported instruction
forms, inline data, literal loads, indirect calls and unresolved destinations
retain their original bytes.

The report lists the resolved edges used by each fingerprint. Each edge
includes the function-relative instruction offset, instruction width,
preserved opcode bits, destination virtual address and normalized aliases.
An exact-byte row can have `branch_destination_conflicts` when both images
resolve an instruction at the same offset to disjoint alias sets. This
adds context while preserving the byte-equality classification. An empty
or missing conflict field can also reflect unresolved destinations.

The resulting hash describes that specific normalization. It cannot prove
equivalence of the callees or other address-bearing instructions. Exact byte
evidence has precedence.

Add `--instruction-shape` with the optional
[Capstone 5 Python package](https://www.capstone-engine.org/lang_python.html)
installed to score remaining, same-mode unique symbol candidates. The tool
keeps mnemonics, registers, addressing forms and direct local edges. It
masks immediate values, skips explicit literal-data intervals and records
external edges without their destination identity. A decode that stops early,
an unmapped span, or an edge into data cannot earn a shape score. The minimum
is eight decoded instructions per function.

Identical token sequences earn `shape`. For other pairs the score is the mean
of the two directional sequence-alignment ratios. The default threshold is
0.85 and can be set with `--similarity-threshold`. Sequence comparisons that
would exceed one million cells or cannot meet the threshold from instruction
counts alone are skipped. The report stores the tool version, threshold,
instruction counts, token hashes and available scores. Shape scores describe
the decoded sequence. They omit callee identity, indirect edges and complete
control-flow graph analysis.

CI assembles and links two synthetic Thumb shared libraries and runs the
full comparison CLI with Capstone enabled. The fixture checks that a
changed branch displacement still resolves to the same named destination
and that a changed constant produces the same instruction shape. It
requires no retail input.

## Refresh catalogue status without rescanning a binary

```sh
python -m tools.compare_catalogues build/cross-game/wch-to-mv.json \
  --source-repo ../gangstar-wch --source-layout legacy \
  --target-repo . --target-layout span \
  --output build/cross-game/wch-to-mv-status.json
```

The overlay reads committed catalogues and retail hashes from each repository.
By default it reads each `HEAD`. Supply `--source-revision` and
`--target-revision` to pin or compare snapshots. Use the layout that belongs
to each input when reversing the direction. A binary pin mismatch fails the
join. Commit and file hashes identify the inputs, including the exact binary
comparison report. The overlay keeps the report's zero-based function indices
and records missing or conflicting catalogue evidence. The legacy layout
reports original source-file labels. The span layout reports reconstructed
source paths where recorded.

Reuse the comparison report with a fresh output path as catalogue commits
change. Status is taken from those catalogues. It remains distinct from
binary similarity and from running a target compiler or verifier.

## Retail scan results

West Coast Hustle's pinned `libsanangeles.so` uses GCC 4.2.1 and EABI4.
Miami Vindication's pinned `libGangster2.so` uses EABI5, and its game compiler
evidence points to GCC 4.4.0. Both contain Thumb and ARM functions. See
[Miami's binary audit](ANALYSIS.md) and
[West Coast Hustle's build notes](https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/docs/BUILDING.md)
for compiler and flag evidence. The exact original flags remain incomplete.

| Target scope | Spans | Thumb | ARM | Exact | Symbol | Ambiguous | Unique |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Miami, full ELF | 24,986 | 23,433 | 1,553 | 912 | 6,426 | 3,639 | 14,009 |
| West Coast Hustle, full ELF | 17,075 | 16,752 | 323 | 894 | 5,775 | 3,071 | 7,335 |
| Miami, game only | 8,045 | | | 268 | 1,955 | 1,562 | 4,260 |

The game-only row counts the scope at the time of this scan. The scope has
8,026 functions since engine code was relabelled on 2026-12-24.

GNU c++filt 2.43.1 produced the names. Normalized symbols also agree for
255 of the 268 Miami game spans with an exact candidate. Full ELF results
include engine, runtime and third-party functions. With branch normalization
enabled, 65 Miami spans (13 game) and 60 West Coast Hustle spans have a
branch-normalized candidate. All 65 forward candidates are Thumb and agree by
normalized symbol. Exact counts remain unchanged.

Capstone 5.0.7 independently decoded all 23,744 reported West Coast Hustle
branch destinations and all 55,185 Miami destinations to the same addresses.
Five forward exact-byte rows had resolved outgoing branches on both sides.
None of those rows reported a destination-name conflict.

With Capstone 5.0.7 and threshold 0.85, the forward scan reclassifies 55
symbol candidates as shape and 130 as similar, including 25 and 58,
respectively, in Miami game code. The reverse scan finds 48 shape and 76
similar. Each reciprocal pair with both scores reports the same score.

Catalogue status is distinct from the span counts. West Coast Hustle
`69988911` records 17,703 function entries, including aliases:
17,592 labelled matched and 111 pending. All 4,550 game entries are
labelled matched. Miami `2355ff6` records 2 verified game functions,
8,043 pending and 16,941 excluded spans. The scan earns zero matched bytes.

## Additional retail builds

The same scanner ran on an Android Rio `libgl2jni.so` using `.dynsym` and
an Android Vegas 1.0 `libGangstar4.so` using `.symtab`. The Rio image has no
static table or ARM mapping symbols. The Vegas image has ARM mapping
symbols and an all-ARM sized function inventory for this specific build.

| Comparison | Target spans | Exact | Symbol | Ambiguous | Unique |
| --- | ---: | ---: | ---: | ---: | ---: |
| Miami to Rio exports | 31,180 | 265 | 7,611 | 4,917 | 18,387 |
| Rio exports to Vegas | 58,153 | 2,994 | 10,078 | 7,343 | 37,738 |

Rio SHA-256: `7ae2565ba667d79c638559cea45b3017c296a4c4f0c40041bdc3c1ce73c6a048`.
Vegas SHA-256: `698ea27b4cdfab0672a4f8006d129b155b62d63778ee24b0a4d5f8bbe8b52285`.
These checks include engine and library spans and do not assign game
ownership or establish progress in Rio or Vegas.
