# Widgets::Objective::OnEvent (nonmatching, blocked by string merging)

Source: [WidgetsObjectiveOnEvent.cpp](WidgetsObjectiveOnEvent.cpp). It extends the EXACT
`src/game/ui/WidgetsObjectiveShow.cpp` (unit `widgets-objective-show`) with OnEvent.

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE` | 0x361e14 | 208 | 212 B with the pointer form |

Retail compares `event.characterName` with "btnObjective" at 0x5c4a8c. That address is the
linker-merged tail of "widgetObjective.btnObjective" (0x5c4a7c + 16). So in retail the strings
were merged `.rodata.str1.4` literals.

- Attempt 1: a separate named array `objectiveButtonLabel`, local_rodata at 0x5c4a8c/16.
  Rejected with "local_rodata spans overlap", because it falls inside the 32-byte
  objectiveButtonPath span.
- Attempt 2: `objectiveButtonPath + 16`. GCC CSEs the button path address into r8 across
  the calls (it adds a push of r8 and `adds r1, #16`), so the function is 4 bytes too long.

Other Miami facts:
- event type is at +8, characterName at +4 and consumed at +36.
- The sound is `SoundManager::fireAndForget(95, 0, false, 0)`.
- UpdateLocalization is vtable slot 6 (+24).
- `opened` is at +24.

Next step: a got_generic rule for a local_rodata object that is a merged tail of
another declared span. Alternatively, all literals in one merged section, if the tool learns
SHF_MERGE tail merging.
