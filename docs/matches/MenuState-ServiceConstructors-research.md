# Menus::ServiceCarRental and Menus::ServiceWeaponShop constructors

## Update 2026-12-25: matched

All four constructors (0x35da24, 0x35da74, 0x35db7c, 0x35dbd4; 336 bytes) are in `tu-menu-state`, and the
unit is EXACT. Their bodies are the saved ones. The open question was why retail has two anchor blocks in one
`.rodata` section. No section attribute is needed:

- GCC 4.4 finds the object block of a section in a hash table. For the unnamed read-only section the hash is
  the section's flag word, and `switch_to_section` sets `SECTION_DECLARED` in it the first time the section is
  written. Constants whose symbol is first used after that go into a second block.
- The only thing that writes `.rodata` during compilation is a jump table, here that of `Infos::Notify`. The
  static initializer uses the transition tables before it (block 1). `s_helpCategories` and the two id arrays
  are first used after it (block 2). So retail compiled `InfoHelp::Notify` after `Infos::Notify`.
- When the hash table grows, all blocks are hashed again with the current flags and the two blocks collide. It
  grows at the 24th block and at the 46th. Every named string section is a block, so the unit had too many.

Changes in `src/game/ui/MenuState.cpp`: `s_helpCategories` has no section attribute; the four `Notify`
functions of the Infos family stand in reverse retail order, because GCC emits them backwards; five named
strings are plain literals again. For the literals the pool needs "Show Tutorials" and "Orientation", so the
unit now defines `OptionGameSettings::s_gameSettings` (0x6782c4, writable `.data`, uncredited).

If a later change adds a named section to this file, check that the two blocks are still in this order.

Forms compiled in this visit (same constructor bodies each time):
1. plain `s_helpCategories`: two blocks, but the id arrays were in block 1 (hash table growth in between).
2. the four `Notify` functions moved: code exact, block order in the section reversed.
3. two literals and `s_gameSettings`: the same.
4. three more literals: exact.

The rest of this file is the earlier research.

## MenuState.cpp: functions left out of tu-menu-state (history)

No credit. `MenuStateOpen.cpp` includes the verified `src/game/ui/MenuState.cpp` and adds the
functions that unit cannot hold. Flags: those of `tu-menu-state`. The results below are
object-only diffs with relocation fields ignored.

| Function | Address | Size | Result |
|---|---|---|---|
| `Menus::ServiceCarRental` C1/C2 | 0x35da24, 0x35da74 | 80 each | no difference; `.rodata` block order |
| `Menus::ServiceWeaponShop` C1/C2 | 0x35db7c, 0x35dbd4 | 88 each | no difference; `.rodata` block order |

The Service functions come from worker ui-1 (see `MenuStateInfoHelp.md`). SetAchievement (0x35a3a4)
is in the unit since got-tools v3.7.13. `InfoHelp::GotFocus`, `InfoHelp` C1/C2 and the 68-byte static
initializer are in it since v3.7.15, and `MenuStateOpen.cpp` no longer holds them. It was not compiled
again after that cut.

### The Service constructors

They copy their id arrays (`C.2098` at 0x5c38dc, `C.2061` at 0x5c38ec) through the section anchor of
`s_helpCategories` (0x5c387c), at +96 and +112. Retail therefore has the three objects in one anchor
block and the AI transition tables (0x5c378c, 240 bytes) in an earlier one. The tools now accept named
and `C.N` parts in the shared `.rodata`, so the block order is the only obstacle:

- All tables plain: one block, so the anchor and the offsets differ (diff 32).
- The transition tables in `section(".rodata")`: two blocks, but GCC emits them after the plain one.
- `s_helpCategories` in its own default-named section, as in the unit now: the id arrays stay in the
  block of the transition tables.
- The transition tables in `.rodata.ai_transitions`: exact code, but that name is a stand-in and the
  section cannot share one address range with the rest of `.rodata`.

The old unit `menu-state-info-help` (got-tools v3.4) was exact only through the last form: its transition
tables were in `section(".rodata.ai_transitions")`, a stand-in name that `miami_tu_v1` refuses.

Retail's order in the file's `.rodata` is: jump table of `Infos::Notify` (0x5c3778, 20 bytes),
`civ_vehicle_trans`, `cop_vehicle_trans`, `scripted_vehicle_trans` (0x5c378c, 240), `s_helpCategories`
(0x5c387c, 96), `C.2098` (16), `C.2061` (20). No definition order can give the code: GCC keeps one
anchor block per section and puts anchors at multiples of 128 bytes from its start. An anchor at
`s_helpCategories`, 240 bytes after the tables, needs a second block, so a second section. The order of
the definitions only moves objects inside one block, and an extra definition does not add a block either.

A precompiled header was checked as the origin of the second block (2026-12-24), with an unrelated
snippet: one constant table in a header, one in the source, with and without an initializer in the
header. GCC 4.4.0 wrote one block with and without the `.gch`. The tools refuse `.gch` inputs anyway.

The constructors have used up their attempts. A new idea has to give two anchor blocks in retail's
order without a section attribute.

### MenuState::~MenuState

Matched in `tu-menu-state` since round 16 (D0, D1 and D2), so `MenuStateOpen.cpp` no longer holds it. The cause of the
last difference is described at `extern template class array<int>;` in `src/game/ui/MenuState.cpp`. `MenuStateOpen.cpp` was not compiled again after that cut.

Free recheck 2026-12-25 (not counted): `nonmatching/ui/MenuStateOpen.cpp` (ServiceCarRental C1 and C2 each) in today's `tu-menu-state`: 80/80, 1 differing bytes.

Free recheck 2026-12-25 (not counted): `nonmatching/ui/MenuStateOpen.cpp` (ServiceWeaponShop C1 and C2 each) in today's `tu-menu-state`: 88/88, 0 differing bytes. The verifier refuses the unit: `MISMATCH (ValueError): generic GOT: .rodata: retail jump table span holds named symbols`. The adapted source is in `MenuStateServiceWeaponShop.patch`.
