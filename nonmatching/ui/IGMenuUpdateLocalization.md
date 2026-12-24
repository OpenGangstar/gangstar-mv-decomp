# Widgets::IGMenu::UpdateLocalization research

Inactive source for `_ZN7Widgets6IGMenu18UpdateLocalizationEv` (0x35f3a5, 260 bytes). No credit.

Build: generic GOT mode (`miami_got_generic_v1`), with `-fstack-protector` and `-fno-rtti`.

Strings are separate arrays, at these retail addresses:

| String | Address |
|---|---|
| title | 0x5c357c |
| button format | 0x5c3fa0 |
| back | 0x5c3fcc |
| empty `""` | 0x5fb19c |

Miami fields:
- buttons at +20, stride 8
- titleTextId at +60
- backButtonTextId at +64

## Attempts (6)

All but one leave ours at 256 bytes (retail 260). The control flow and calls match. Only the loop's register assignment differs:
- Retail keeps `this` in r9, the GOT in r8 and manager in r6 across the loop. After the loop it swaps the GOT back through r2, which is one extra move and 4 bytes.
- Ours keeps the GOT in r9 and `this` in r8.

| # | Variant | Result |
|---|---|---|
| 1 | WCH body with Miami offsets (kept source) | as above |
| 2 | `name` scoped inside the loop | no change |
| 3 | local `textId` | worse |
| 4 | `strings` declared before `manager` | different register assignment, still 256 bytes |
| 5 | button pointer induction | 272 bytes |
| 6 | `name` declared first | same as attempt 1 |

## Reading (r21-d10, 2026-12-24); no new attempt, no proposal

The saved form was recompiled unchanged. The exchange affects only `this` and the GOT base, which are both only carried
through the loop. No source reason for the other order was found.

Free recheck 2026-12-25 (not counted): IGMenuUpdateLocalization.cpp in today's tu-menu-widget: 256/260, 108 differing bytes.
