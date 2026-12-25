# Menus::Map::Notify

## Update 2026-12-25: matched

`Menus::Map::Notify` (0x35a2cc, 216 bytes) is in `tu-menu-state`, and the unit is EXACT. The form: the saved body with
`break` in all four cases and one `return true` after the switch. Two attempts in this visit, 13 in total.

Which two of the equal `push` tails GCC merges depends on the order of the predecessor edges of the return block, and that
order depends on which cases `break` and which return themselves:

1. A shared `return true` after the switch is an empty forwarder. When it is removed, its edges go to the end of the
   list; each removal moves the last edge into the hole (`VEC_unordered_remove`).
2. Out-of-SSA groups edges with equal pending copies (`make_forwarder_block`) and appends the other edges again.
3. When the RTL leaves cfglayout mode, every block that needs a jump has its edge removed and appended once more.
4. Crossjumping takes the first pair in the list whose first block has the lower index.

Following these steps by hand gives the known results of the two older forms (cases 1 and 2 merge) and of attempt 12
(`return true` in every case: 0 and 1 merge), and it predicted 0 and 2 for the matched form.

The rest of this file is the earlier research.

## Menus::Map::Notify research

Inactive source for `_ZN5Menus3Map6NotifyEPK10MenuWidgeti` (0x35a2cd, 216 bytes). No credit.

No WCH counterpart: this is reconstructed from the Miami assembly.

## Build and layout

- Generic GOT mode (`miami_got_generic_v1`).
- Strings at their retail addresses:
  - "Confirm" at 0x5b8f44
  - "OptionVolumes" at 0x5b76b8
  - "InfoAchievements" at 0x5c3980
  - "ServiceMissions" at 0x5c3934
- The function forwards to InGameMenu::Notify, then handles manager widget 1 (the IGMenu) with action 2:
  - Button 0 pushes ServiceMissions and returns false.
  - Button 1 pushes OptionVolumes and returns true.
  - Button 2 pushes InfoAchievements and returns false.
  - Button 3 sets this+112, sets the Confirm dialog message to `state != 4 ? 0x1024 : 0x1025` (state of StoryManager+4 mission), pushes Confirm and returns true.

## Attempts (6)

The message selection matches once written as `!= 4 ? 0x1024 : 0x1025`.

Ours stays 4 bytes larger (220 vs 216). Ours keeps the return value in r3 (`movs r3, #1` early, then `adds r0, r3, #0`) and loads the PIC register after the InGameMenu::Notify call. Retail sets r0 directly in each return block and loads the GOT before the call.

| # | Variant | Result |
|---|---|---|
| 1 | Direct body | 220 bytes, as above |
| 2 | Explicit returns in the switch, flipped ternary | message matches; return-value difference remains |
| 3 | Shared `return true` | no change |
| 4 | Named `handled` | no change |
| 5 | int return | no change |
| 6 | Nested body (kept source) | no change |

## Round 21 diagnosis (r21-d9)

The description of the return values above is wrong. Buttons 0 and 2 and an unknown button return true: their branches go to
0x35a2e4 (`movs r0, #1`). Only the two guards return false. This is why all six forms keep the result in r3. The exact `Options::Notify` and
`Infos::Notify` in `tu-menu-state` have the same shape and set r0 in each return block. A corrected text for that unit is in
rollout/r21/proposals/0x35a2cc.md of the worker pool. Open: why retail merges only the pushes of the buttons 0 and 2. Not compiled; attempts: 6.

## Correction: snippets counted as attempts (r21-d9)

The test snippets `ret.cpp`, `ret2.cpp` and `ret3.cpp` repeat the statement sequence of this function with other names and fewer fields. That is not allowed,
so they are not unrelated snippets, and each compiled file counts as an attempt: 3. Attempts so far: 9 (before round 21: 6).
Each file held several variants. The snippets were compiled on their own, not against retail, and the text for the function itself was not compiled.

## Approved extra compile, round 21: miss

Attempts so far: 10 (6 above, 3 snippets in round 21, and this form, the one extra compile that the user approved). No
attempt is left.

[MapNotify.patch](MapNotify.patch) is the compiled form, inside `src/game/ui/MenuState.cpp` with the flags of unit
`tu-menu-state`. It replaces `MapNotify.cpp` as the best source. That file and the behaviour listed above are wrong in
one point: buttons 0 and 2 and an unknown button return true in retail, not false.

Result: 216/216 bytes, 29 bytes outside relocations differ, the first at +0x54. Everything up to +0x9a and the whole
block of button 3 are equal; the return value and the GOT load now match. The only difference is which two pushes GCC
merges:

| | Shared push | Own push with its own `return true` |
| --- | --- | --- |
| Retail | buttons 0 and 2 (+0xac) | button 1 (+0x9a) |
| This form | buttons 1 and 2 (+0x9c) | button 0 (+0xae) |

The source already has `break` for buttons 0 and 2 and `return true` for button 1, so that distinction alone does not
decide the merge.

## Diagnosis, round 24 (r24-d4, no new attempt; attempts so far: 10)

The saved patch was rebuilt unchanged: 216 bytes, 29 differ, the first at +0x54.

Cause: GCC merges the ends of two of the three equal `push` blocks (`187r.csa`). It takes the first match in the predecessor list of the
return block, which is in descending block order: the two highest blocks. The third is then one common instruction short of the limit and
stays alone. Block numbers follow the source order of the cases. Retail merges 0 and 2, so `case 1` stands before both in the source.

Proposal: round 21 folder, `proposals-4/0x35a2cc.md`, confidence high. Not compiled.

## Round 25 (r25-x2, 2026-12-24): `case 1` first in the switch misses; attempts so far: 11

The user approved one compile of the text in `rollout/r21/ask-4/0x35a2cc.md`: the saved patch with the `case 1` block in front of `case 0`.
It was compiled once in `src/game/ui/MenuState.cpp` with the flags of `tu-menu-state` and is saved as `MapNotify-attempt11.patch`.

- 216 of 216 bytes, 29 differ outside relocation fields, first at +0x54: the same count and first offset as the saved form.
  tryunit: `linked bytes differ from retail at +0x54: expected 0x30, got 0x2a`.
- GCC still merges the pushes for buttons 1 and 2 and leaves button 0 alone at the end with its own `movs r0, #1; b`. Retail merges 0 and 2
  and leaves button 1 alone at +0x9a. So the source order of the cases did not have the predicted effect. No dump was made, and the reason is open.
- The 241 other selected functions that the object comparison covers keep their bytes. The static initializer was not compared.
- The source and the unit configuration were restored.

Free recheck 2026-12-25 (not counted): `nonmatching/ui/MapNotify-attempt11.patch` in today's `tu-menu-state`: 216/216, 29 differing bytes.
