# MenuState.cpp: InfoHelp and Service ctors (byte-identical, once blocked by tools)

Since got-tools v3.7.15 `InfoHelp::GotFocus`, `InfoHelp` C1/C2 and the static initializer are matched in
`tu-menu-state`. So are the four Service constructors since 2026-12-25 (`docs/matches/MenuState-ServiceConstructors-research.md`). The rest of
this note describes the earlier state.

Inactive source. No credit. Mode `miami_got_generic_v1` (got-tools-v3.2).
Flags: base set plus `-fno-data-sections`.

| Symbol | Address | Size | `--measure` |
|---|---|---|---|
| `_ZN5Menus8InfoHelp8GotFocusEv` | 0x35a929 | 112 | non_reloc_diff 0 |
| `_ZN5Menus8InfoHelpC1Ev` | 0x35d345 | 116 | non_reloc_diff 0 |
| `_ZN5Menus8InfoHelpC2Ev` | 0x35d3b9 | 116 | non_reloc_diff 0 |
| `_ZN5Menus16ServiceCarRentalC1EPKc` | 0x35da25 | 80 | non_reloc_diff 0 |
| `_ZN5Menus16ServiceCarRentalC2EPKc` | 0x35da75 | 80 | non_reloc_diff 0 |
| `_ZN5Menus17ServiceWeaponShopC1EPKc` | 0x35db7d | 88 | non_reloc_diff 0 |
| `_ZN5Menus17ServiceWeaponShopC2EPKc` | 0x35dbd5 | 88 | non_reloc_diff 0 |

`suggest` also matches the retail static initializer
`_GLOBAL__I_.._sources_Game_Menus_MenuState.cpp` (0x358b59, 68 B), and the
`.bss` block at 0xaa8a0c (40 B: vHalf, civ/cop/scripted_vehicle,
s_helpPageCount). The full tryunit run then stops with:

    MISMATCH (ValueError): generic GOT: .rodata: retail span overlaps a named symbol

## Tool limitations (got-tools-v3.2, reported, not patched)

1. A `local_rodata` span may contain only `CSWTCH.N` / `_ZZ...E<name>.<n>`
   objects. Retail `.rodata` here holds named local objects:
   `_ZN5MenusL16s_helpCategoriesE` (0x5c387c, 96 B) and the three
   `_ZN8gameloft2aiL*_transE` tables (0x5c378c, 240 B). `local_data` accepts
   named local objects; `local_rodata` does not.
2. `LOCAL_CONSTANT` keeps the source-name length digit in the prefix.
   Retail `_ZZN5Menus16ServiceCarRentalC1EPKcE6C.2098` gives prefix `...E6C`,
   but our `C.3` gives `...E3C`. The two never compare equal unless the C.N
   counters have the same number of digits.

## Layout notes

- Retail `.rodata` uses two anchor blocks. Block A (0x5c378c) holds the AI
  tables; the static initializer addresses scripted_vehicle_trans as
  anchor+128 then +40. Block B (0x5c387c) holds s_helpCategories, then
  C.2098 (+96), then C.2061 (+112). The same split appears after the AI
  tables in almost every Miami translation unit: following data uses a
  direct GOTOFF to the table end. One `-fno-data-sections` `.rodata` gives a
  single block (categories at +240, anchor +128 +112: diff 32).
  `__attribute__((section(".rodata.ai_transitions")))` on the tables is a
  **stand-in** that reproduces the two blocks. The real mechanism is not
  known.
- The C.N order needs the weapon ctor defined before the car ctor, and both
  before the InfoHelp ctor (GCC expands the last definition first).
- InfoHelp::GotFocus needs `__builtin_expect(index < widgetCount, 1)` in
  `MenuManager::getWidgetByIndex`. Without it, the Arrows load is moved out
  of line (size 116 vs 112).

## Attempts

InfoHelp ctor: 3 (single `.rodata` block, diff 32; `-fdata-sections`,
diff 42; separate section for the tables, diff 0). InfoHelp::GotFocus: 3
(ternary, diff 72; `void*` helper, identical; `__builtin_expect`, diff 0).
Service ctors: 5 (4 in round 8, plus this unit, diff 0).

## In the tu-menu-state unit

r5-menu added all seven functions to `tu-menu-state` (constructors before
`InGameWeaponShop`, `InGameCarRental` and `InfoAchievements`; the header tables
after `glitch::ps::vHalf`). Every function is byte-identical there at object
level, `InfoHelp::GotFocus` with the plain `getWidgetByIndex` and without
`__builtin_expect`. `suggest` finds the 68-byte static initializer and the
40-byte `.bss` block. The link is refused because of `.rodata`:

- Retail has one 392-byte `.rodata` for this file at 0x5c3778: the jump table
  of `Infos::Notify` (20), the three transition tables (240),
  `s_helpCategories` (96), `ServiceCarRental` `C.2098` (16) and
  `ServiceWeaponShop` `C.2061` (20).
- In `miami_tu_v1` with `-fno-data-sections` such a shared section is a
  `jump_tables` entry whose `parts` may only be jump tables and `CSWTCH.N`
  (`shared_rodata_parts`).
- A section attribute must use the default name of its object. The transition
  tables then get one section each, so the initializer cannot reach them from
  one anchor.

v3.7.15 added the missing rule: `parts` also accept named and `C.N` objects. It released 412 bytes. The
Service constructors (336 bytes) need more than that rule, because of the anchor blocks.
