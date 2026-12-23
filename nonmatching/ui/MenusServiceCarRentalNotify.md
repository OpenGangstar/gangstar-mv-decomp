# Menus::ServiceCarRental::Notify (nonmatching, block order of the widget lookups)

- Symbol: `_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti`, retail 0x359e74, 528 bytes.
- Source: [MenusServiceCarRentalNotify.cpp](MenusServiceCarRentalNotify.cpp), a fragment for `src/game/ui/MenuState.cpp`.
- Attempts: 6 of 6 (three by legacy-b, two by r5-menu, one by r11-state). At the limit.
- Best: 528 of 528 bytes, 63 differ outside relocation fields, first at 0x54, all between 0x54 and 0xde.
  The rest of the function agrees.

Declarations the fragment needs: `CarRentalOffer` starts with `const char* frame; int textId;`, `Player` has an `int
contextWord` at +0x754, and `Widgets::Shop` has `GetSelectedItem`, `Reset` and `SetItem(int, int, int, const char*, int)`.
The strings are "_sel" at 0x5c3944, "%s%s" at 0x5c34b8 (merged into another file) and "" at 0x5fb19c (a tail).

## What the sixth form settled

With more than 18 widgets, retail skips the test for widget 3, reloads the widget table and tests the count against 16
again. Earlier forms also skipped the test against 16. An inline cast helper that returns null for a null widget
(`widgetCast`, on the arrows and the shop) gives retail's tests and loads: its null test hides the bounds from the
first VRP pass, phiopt then removes it, and only the second VRP pass, after PRE, threads the test for widget 3.

## What still differs

Only the order of the blocks. Retail continues with "at most 18 widgets" and places the lookup of widget 18 further down
(`bgt`); ours continues with the lookup (`ble`). The two instructions that clear the arrows and shop registers are
swapped too. The profile dump gives `getWidgetByIndex` 61% for the "widget exists" edge (early return heuristic, from
`widget = 0; if (index < widgetCount) ...`), and retail must have had less than 50%.

Next idea, not compiled because the limit is reached: the same helper together with a lookup whose "missing" edge is
predicted, for example the conditional expression `index < widgetCount ? widgets[index] : 0`, used for this function only
or for the whole file if every selection stays exact.

`ServiceWeaponShop::Notify` (0x35a084) and `ServiceCorruption::Notify` (0x359dac) show the same symptom, so the helper is a
concrete idea for them as well. It was not compiled for either.

Tried before: the lookup with a conditional expression, the lookup with a local that starts at 0, and the widget table as
a `gameswf::array` (the last two give the same code), all with a plain `static_cast`.
