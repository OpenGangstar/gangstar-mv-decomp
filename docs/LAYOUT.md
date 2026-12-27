# Miami Vindication repository layout

The top-level organization follows gangstar-wch-decomp, adapted to the
current pinned-image tooling.

| Path | Purpose |
| --- | --- |
| asm/functions.tsv | Committed game-only listing index; keeps the rows of matched functions |
| asm/<area>/*.s | Retail listings of indexed functions without a match; deleted when the function matches |
| config/functions.tsv | All sized function extents, aliases, origin and status |
| config/data.tsv | Every data object, its owner, origin, match and link status ([DATA.md](DATA.md)) |
| config/data-units.tsv | Digest of the data that each verification unit placed |
| config/files.tsv | Retail STT_FILE marker inventory |
| config/symbols.tsv | Section-backed defined symbol map with attribution evidence |
| config/android-arm.json | Fingerprint, source units, flags and addresses |
| config/android-arm-evidence.json | Recorded hashes and inventory totals; fields shared by a whole unit are stored once under `unit_fields` (read it with `tools/evidence.py`) |
| config/android-arm-*-context.json | Independently pinned closed GOT-context replay records |
| config/areas.json | Explicit component and subsystem rules |
| config/toolchain/ | Checksum-pinned toolchain installer |
| src/game/ | Individually selected C/C++ reconstructions |
| nonmatching/ | Preserved candidates and experiment notes |
| docs/ | Analysis, build procedure, ownership limits and matching evidence |
| tools/ | Python analysis, verification, catalogue and progress commands |
| tests/ | Tooling regression tests and separate calibration probes |
| baselib/ | Ignored, user-supplied retail library |
| build/ | Ignored objects, section slices, linked images and reports |

Run python -m tools catalogue with the pinned retail library to regenerate
the three config tables. The full function table preserves dependency
entries. origin=game selects the game-only queue, while library origin keys
and unassigned entries have excluded status. source_path identifies a
verified configured source when a game extent is matched.

The function table groups exact aliases by address, size, mode and section.
Its symbol_indices and local_file_markers join to symbols.tsv and files.tsv.
Source-file candidates remain evidence-based inferences. Details are in
ATTRIBUTION.md.

Linker scripts are generated under build/android-arm/base/ from the
addresses in each verification unit. West Coast Hustle's linker addresses
and GCC 4.2.1 settings do not apply to this image.
