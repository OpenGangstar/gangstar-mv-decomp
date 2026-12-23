# Menus::OptionGameSettings::Notify (0x359998, 724 bytes)

Status: nonmatching, 6 of 6 attempts. [MenusOptionGameSettingsNotify.cpp](MenusOptionGameSettingsNotify.cpp) is
form 6, a fragment for the `tu-menu-state` unit. All other functions of the unit stayed equal while it was measured.

| Form | Size | `non_reloc_diff` | Change |
| --- | --- | --- | --- |
| 1 | 736 | 368 | standalone file, `Arrows*` and `GameSetting*` |
| 2 | 748 | 493 | compare through an integer |
| 3 | 744 | 397 | in the unit, chains of `if` |
| 4 | 744 | 389 | `Arrows` declares `UpdateLocalization` |
| 5 | 724 | 304 | `switch` on the setting type and on `id` |
| 6 | 740 | 330 | `step = 0` default, save at the end, `setting` as `MenuWidget*` |

What is settled:

- `Widgets::Arrows` declares its own `UpdateLocalization` (it exists in retail). Without it, the call at the end of the
  arrows branch goes through `widget`. That keeps `widget` live, and CSE then uses it for `arrows` in the whole branch.
- `switch` with one case for `type` and `id` gives retail's order of the first branch.
- `Preferences` is 8 bytes. With that the frame is retail's 20 bytes.
- The default `step = 0`, the test `if (step != 0)` and the save at the end of the function give retail's test order
  (2, 3, 1) and keep `step = 1` after the test of `s_swipeAction`. With the save in the middle, if-conversion moves it up.

Open:

- Form 6 has the fault of forms 1 to 3 for the other widget: `setting` is a plain `MenuWidget*`, so the second branch
  uses `widget` (r5) for it and `step` gets another register. Retail keeps `setting` in r10 and `step` in r5.
- The registers r9 and r11 are swapped (address of `s_gameSettings` and its GOT offset).
- The two `SetValueId` calls with a condition load the constant in the opposite order from retail.

Next step (needs a higher attempt limit): form 6 with `setting` as `Widgets::GameSetting*`, as in form 5, and with
`UpdateLocalization` declared in `GameSetting` (it exists in retail at 0x35e390).

Facts: `s_gameSettings` entries are 20 bytes (id, type, titleId, title, count). `selections[]` starts at +112, and
`selections[1]` is the orientation: 0 left (0x1037), 1 right (0x1038), 2 automatic (0x1039).
