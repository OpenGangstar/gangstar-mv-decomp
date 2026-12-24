# Menus::OptionGameSettings::Notify (0x359998, 724 bytes)

Status: nonmatching, 7 attempts (6, plus one extra form that the user allowed).
[MenusOptionGameSettingsNotify.cpp](MenusOptionGameSettingsNotify.cpp) is form 7, a fragment for the `tu-menu-state`
unit. With form 7 one other function of the unit, `ServiceMissions::GotFocus`, differed by 2 bytes (see below).

| Form | Size | `non_reloc_diff` | Change |
| --- | --- | --- | --- |
| 1 | 736 | 368 | standalone file, `Arrows*` and `GameSetting*` |
| 2 | 748 | 493 | compare through an integer |
| 3 | 744 | 397 | in the unit, chains of `if` |
| 4 | 744 | 389 | `Arrows` declares `UpdateLocalization` |
| 5 | 724 | 304 | `switch` on the setting type and on `id` |
| 6 | 740 | 330 | `step = 0` default, save at the end, `setting` as `MenuWidget*` |
| 7 | 724 | 12 | `setting` as `GameSetting*`, `switch (event)` in the arrows branch, `goto save` for events that set no step |

What is settled:

- `Widgets::Arrows` declares its own `UpdateLocalization` (it exists in retail). Without it, the call at the end of the
  arrows branch goes through `widget`. That keeps `widget` live, and CSE then uses it for `arrows` in the whole branch.
- `switch` with one case for `type` and `id` gives retail's order of the first branch.
- `Preferences` is 8 bytes. With that the frame is retail's 20 bytes.
- The default `step = 0`, the test `if (step != 0)` and the save at the end of the function give retail's test order
  (2, 3, 1) and keep `step = 1` after the test of `s_swipeAction`. With the save in the middle, if-conversion moves it up.

- `setting` is a `Widgets::GameSetting*`, and `GameSetting` declares `UpdateLocalization` (it exists in retail at
  0x35e390). `setting` then stays in r10 and `step` in r5.
- The block frequencies probably decide the block order, the registers r9 and r11 and the order of the constant in the
  two `SetValueId` calls with a condition: all three became equal in form 7. Retail multiplies by 20 with `muls` at
  0x359c0a, which fits a cold block (frequency below 10 of 10000). The `switch (event)` with the cases 1 and 2 makes the
  arrows branch more frequent. The step branch becomes less frequent when the save is also reached without the test of
  `step`.

Open in form 7:

- +0x146: `movs r5, #1` stands before the test of `s_swipeAction`; retail has it after the test. Form 6 had retail's
  order there, with all events going through the test of `step`.
- +0x42: `mov r8, r1` and `mov sl, r1` are swapped. `ServiceMissions::GotFocus` has the same kind of swap at +0x60
  (`movs r4, #0` and `movs r6, #0`), although its source did not change, and form 6 had neither swap. The new
  declarations are the likely cause (not proven): they shift the numbering that GCC uses to order equal instructions.

Next step (not compiled; needs a higher attempt limit): keep form 7, but let `step = 1` stay behind its test, for
example with `if (MenuManager::s_swipeAction) goto save;` before `step = 1` and before `step = -1`. Then change the
number or the place of the declarations in `GameSetting` until both swaps are gone.

Facts: `s_gameSettings` entries are 20 bytes (id, type, titleId, title, count). `selections[]` starts at +112, and
`selections[1]` is the orientation: 0 left (0x1037), 1 right (0x1038), 2 automatic (0x1039).

## r21-d19: both differences explained, proposal written (no new form compiled)

This replaces the "Next step" above. Form 7 was recompiled unchanged: 12 bytes differ.

- `movs r5, #1`: `ce2` hoists the arm of `case 3` because the arm ends in a jump. An arm that falls into its successor is not tried. `case 3`
  must therefore be the last case of the switch. `if (s_swipeAction) goto save;` would not help.
- The swapped copies: constants for PHI nodes are copied in the reverse order of the nodes. PRE appends the node of `setting` because of the cast after
  the join. With the cast inside the inlined accessor the node exists earlier and the order becomes retail's (medium confidence).
- The swap in `ServiceMissions::GotFocus` depends on `DECL_UID` modulo 61 (the size of a hash table), so a different number of declarations usually
  removes it (seen in the dumps of two compiles). With the declarations of the proposal all other functions of the unit are unchanged.

Proposal of round 21: `0x359998.md`. Attempts stay at 7.
