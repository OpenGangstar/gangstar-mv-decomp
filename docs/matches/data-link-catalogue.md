# Data catalogue and fully linked reporting

This change ports West Coast Hustle's data accounting to Miami. It
reconstructs no new game data. It measures what the matched code already
defines, and it lets the reports say which files are fully linked.
[data-linking.md](data-linking.md) records the later state, with all data linked.

## What changed

- `config/data.tsv` lists every data object of the retail library: 12,362 rows
  over `.rodata`, `.init_array`, `.data.rel.ro`, `.data` and `.bss`, without
  gaps. `config/data-units.tsv` pins what each verification unit placed.
- The verifier (got-tools-v3.8.0) places each unit's own `.init_array` word at
  its retail address instead of discarding it. All 222 units were compiled,
  linked and compared again with it. All are exact.
- `complete_code`, `complete_data` and `complete_units` follow the rules in
  [DATA.md](../DATA.md). They were fixed at zero before.
- CI derives every `matched` and `linked` row again from the units it builds.

## Result

| Measure | Bytes |
| --- | ---: |
| Stored game data | 142,180 |
| Matched | 102,164 (71.86%) |
| Linked | 101,908 (71.68%) |
| `.bss`, by placement only | 4,361,871 of 4,374,690 (99.71%) |
| Code of files whose functions are all matched | 915,850 of 915,850 |

147 of 314 report units are fully linked.

The stored total replaces the earlier provisional 67,204 bytes. That figure
counted only named objects whose symbols classified as game code, so it left
out unnamed strings and constants, initializer entries and the vtables that
game files emit.

One row is matched but not linked: `LevelObject::s_nodePoolID` is defined in
`LevelObjectNodePoolIDs.cpp`, while `LevelObject.cpp` still uses the retail
copy.

## Exclusions

Rows with another origin than `game`, and padding, are excluded. They stay in
the table with their origin. A file that compiled any game function is a game
file. A named object in such a file is excluded only when its own scope belongs
to a library, such as the vtable of a `glitch::` class.

## Still open

761 stored rows (40,016 bytes) and 152 `.bss` rows (12,819 bytes) are not
reconstructed. Most of the stored bytes are the sound tables of
`SoundManager.cpp` and the animation names of `CharacterAnimator.cpp`.
