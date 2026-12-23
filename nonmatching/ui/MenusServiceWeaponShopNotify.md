# Menus::ServiceWeaponShop::Notify (nonmatching)

Source: [MenusServiceWeaponShopNotify.cpp](MenusServiceWeaponShopNotify.cpp).

| Symbol | Address | Size | Best result |
| --- | --- | --- | --- |
| `_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti` | 0x35a084 | 204 | 204 B; first difference at +0x34 |

Flags: the usual Thumb set, no `-fstack-protector`.

Unit context:
- Externals:
  - `Services::Notify`
  - `MenuManager::getInstance`, `getState` and `push`
  - `Widgets::Shop::GetSelectedItem`
  - `Widgets::Arrows::GetCurrentPage`
  - `Dialog::SetMessage`
  - `ServiceWeaponShop::Refresh`
- Global: `_ZN11MenuManager13s_swipeActionE`, GOT slot 0x675c28.
- Literal "Confirm" in `.rodata.str1.4` at 0x5b8f44, 8 B.

Miami adds `if (MenuManager::s_swipeAction) return false;` before buying. The text id is 0x1028,
and selectedWeapon is at +120.

How the bytes differ:
- When widgetCount > 18, retail loads widget 18 and then jumps into the block shared with the
  `count > 3` path, which loads widget 3. It re-reads the widget buffer through r8, and keeps
  separate zero registers for the two missing-widget cases.
- Retail compares `widget == shop` before `event == 1`.
- Ours loads the buffer once in the count > 18 path and tests `event == 1` first.

Four forms give the same bytes:
1. `widget == shop && event == 1 && !s_swipeAction`
2. The swipe test nested inside
3. `event == 1 && widget == shop`
4. The shop fetch written as an explicit `if` instead of the inline accessor

Next hypothesis: the shop is fetched first, or the fetches are separated by a
function call in the original.

Later finding (r11-state, not compiled here): in `ServiceCarRental::Notify` an inline cast helper that returns null for a
null widget reproduces the same kind of second table load. See `MenusServiceCarRentalNotify.md`. This function stays
stopped at 4 attempts with identical bytes until the user decides.
