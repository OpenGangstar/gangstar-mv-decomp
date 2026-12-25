# Menus::ServiceWeaponShop::Refresh

Update 2026-12-25 (round 29, r29-w8): matched. `Menus::ServiceWeaponShop::Refresh` (0x359234, 536 bytes) is in
`src/game/ui/MenuState.cpp`, unit `tu-menu-state`, which is exact with 250 functions. Five attempts in this visit; the work list
counts six earlier ones, for which no note was found.

The body follows West Coast Hustle's older `ServiceWeaponShop::Refresh` without the weapon limits, with the string and flag
handling of the matched `ServiceCarRental::Notify`.

What decided the bytes:

1. The item table is `const`. Retail computes `!restricted` as a value (`eors` with 1, `lsls #24`, `cmp #0`) although it only tests it.
   The first forward propagation pass normally turns `D = !x; if (D != 0)` into `if (x == 0)`. It does not when `D` has the type
   `const bool`, which is what a read through a `const` object gives. The matched `Gauge::draw2d` has the same pattern for the same
   reason: its member is read in a `const` method.
2. The condition stays in the `if`. A local `const bool available = inGame || !restricted` moves the whole flag block out of line.
3. The widgets come from `getWidget<Widget>()`. With `getWidgetByIndex()` and a cast, partial redundancy elimination makes a new variable
   for the casted pointer, and the two zero stores of the path without widgets change places.
4. `flags` is set by `if` and `else` with 7 first. With `? 7 : 6` the block for 6 comes before the block for 7 when
   reload runs, and reload hands out its scratch registers in that order (r2 and r3 swapped).

Forms compiled in this visit:

| Form | Size | Result |
|---|---|---|
| `const bool available`, `? 7 : 6`, table not `const` | 540 | flag blocks out of line |
| condition in the `if` | 532 | layout right, no `eors` |
| the same, table `const` | 536 | r2/r3 in three places, order of two stores |
| the same, `getWidget<>()` | 536 | r2/r3 in three places |
| the same, `if`/`else` for 7 and 6 | 536 | exact |
