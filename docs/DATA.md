# Data catalogue, matching and linking

[`config/data.tsv`](../config/data.tsv) does for data what
[`config/functions.tsv`](../config/functions.tsv) does for code: one row per
data object of the retail library, each with a verified match status and a
verified link status. The format and the rules follow West Coast Hustle's
`docs/DATA.md`. Every address, owner and status is Miami's own.

| File | Role |
| --- | --- |
| `tools/data_catalogue.py` | Writes both tables. Needs the retail library and freshly built units. |
| `tools/data_check.py` | Checks both tables without the retail library. Runs in CI. |
| `config/data.tsv` | One row per data object. Never edited by hand. |
| `config/data-units.tsv` | One row per verification unit: what it placed, as a digest. Never edited by hand. |

`python -m tools record` writes the tables after every unit passed
verification. `python -m tools build` fails when they are stale.

## What is catalogued

Rows come from the retail ELF only. They tile `.rodata`, `.init_array`,
`.data.rel.ro`, `.data` and `.bss` without gaps or overlaps.

- Named objects: every sized data symbol is a row. Symbols with the same range
  share a row and are listed in `aliases`; a symbol inside another object is
  recorded there as `name+offset`.
- Unnamed ranges between them are split where the owning object file changes,
  then into `string` rows (one per NUL-terminated literal), `literal` rows
  (other constants) and `padding`. A wide string is one
  row. The zero word that aligns the next named object to 8 bytes is padding,
  also in `.bss`.
- Each `.init_array` word is a row, named after its initializer function.

`source_file` is the retail translation unit that owns the row. It comes from
the same `.symtab` anchors that attribute functions (`config/tu-data.tsv`).
For a named class member the file named after the class wins, if there is one.
Merged string sections have no local symbols, so an unnamed `.rodata` row is
settled by the code and the pointer tables that reference it (a reference into
the middle of a row counts only when nothing refers to its start), and after
verification by the single file whose compiled object emitted it.

## What is excluded

- Rows whose `origin` is not `game`. A file that compiled any game function is
  a game file. A file whose functions are all library code belongs to that
  library, whatever its name (`ResumeManager.cpp` of `source/glitch/video` and
  `PDomain.cpp` of `source/particlesystem`). For a file without functions,
  `config/areas.json` decides. A named object in a game file is library data only
  when its own scope proves that, such as a `glitch::` class's vtable. The
  excluded rows stay in the table with their origin, so each exclusion can be
  reviewed.
- Library strings whose tail game code shares. The retail linker merged `"title"`
  of `MenuManager.cpp` into the `"sub_title"` of `cIGP.cpp`, for example. Such a
  string stays one library row, so its shared tail earns no credit either.
- `padding` rows: alignment, not data.
- Sections that no source file defines: `.got`, `.plt`, `.dynamic`, the dynamic
  symbol and relocation tables, and compiler unwind tables. Literal pools and
  jump tables inside `.text` are verified with their functions.

## Matched

A row is `matched` when every byte is covered by input sections that

1. came from a verification unit's own compiled object, not from the context
   objects;
2. were placed at their retail address by that unit's link, read from the
   linker map; and
3. passed the relocation-aware comparison. Every byte without a retail
   relocation is equal. Each retail relocation has a compiled absolute
   relocation at the same offset and the other way round, so an integer that
   equals an address is not a pointer. An `R_ARM_RELATIVE` word resolves to
   the retail value. An `R_ARM_ABS32` word names the same symbol with the same
   addend.

Up to 3 zero bytes between an object's end and the next word may stay
uncovered. `.bss` has no bytes to compare: its rows are matched by placement
and size, are reported separately and never enter `total_data`.

A mismatch in any placed section stops the generator.

## Linked

A matched row is `linked` when the owner's code uses the reconstructed
definition. It is `unlinked` when a unit of the owning source file still has
an undefined symbol that resolves into the row, because that unit then uses the
retail storage. References from other files are ordinary external references.
For vtables, typeinfo, VTTs and guards the units that emit the row decide,
because any file that uses such an object emits it.

## Verification without the retail library

`config/data-units.tsv` pins, for each unit, a digest of every placed data
section (address, size, linked bytes, compiled relocations) and of the data
symbols it imports. The digests are recorded only after the comparison with
retail. `python -m tools ci` compiles and links every unit again, compares the
digests, and derives each row's `status`, `link` and `evidence` from the
rebuilt sections.

## Reports

- `total_data` and `matched_data`: stored bytes of the counted rows, without
  `.bss`.
- `complete_code`: code of the retail files whose functions are all matched.
- `complete_data`: stored bytes of the retail files whose rows, `.bss`
  included, are all linked.
- A unit is `complete` when both hold for its file. A file that is reported in
  several areas is complete in all of them or in none, and its data is listed
  under the directory of its source.

## Reconstruction rules

- Write data as the C or C++ definition that the game had: typed tables,
  strings, classes with virtual functions. No byte arrays that stand in for a
  structure, and no inline assembly.
- Give each table to the file that owns it, and let the code use that
  definition.
