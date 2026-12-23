# Menus::ServiceCarRental::Notify (nonmatching, one threaded branch)

- Symbol: `_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti`, retail 0x359e74, 528 bytes.
- Source: [MenusServiceCarRentalNotify.cpp](MenusServiceCarRentalNotify.cpp), a fragment for `src/game/ui/MenuState.cpp`.
- Attempts: 5 of 6 (three by legacy-b, whose source is not on this branch; two by r5-menu).
- Best: 532 bytes. Everything after the three widget lookups has the same instructions.

Declarations the fragment needs: `CarRentalOffer` starts with `const char* frame; int textId;`, `Player` has an `int
contextWord` at +0x754, and `Widgets::Shop` has `GetSelectedItem`, `Reset` and `SetItem(int, int, int, const char*, int)`.
The strings are "_sel" at 0x5c3944, "%s%s" at 0x5c34b8 (merged into another file) and "" at 0x5fb19c (a tail).

What differs: with more than 18 widgets, retail skips the test for widget 3, reloads the widget table and tests the count
against 16 again. Our build also skips the test against 16. The dumps show two steps: the first VRP pass removes the test
for widget 3, then PRE shares the table load, and the second VRP pass removes the test against 16. Retail still has the
second table load, so its first removal probably happened in the second VRP pass, after PRE. Something in the original
source kept the first VRP pass from doing it.

Tried: the lookup with a conditional expression, the lookup with a local that starts at 0, and the widget table as a
`gameswf::array` (the last two give the same code).
