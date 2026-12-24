# SideMissionManager::draw() (0x2e4324, 240 B) - nonmatching (block layout)

miami_got_generic_v1 candidate, with `-fstack-protector`. The size matches (240 B), and every
instruction matches apart from block placement.

In retail, the `isInSideMission()` true path, the `getTimer()` call and the `s_isInMenu` test are
all fall-through. Only the timer-text block (sprintf plus setText) sits out of line after the
epilogue, and it still uses r8, r9 and sl.

GCC 4.4 predicts the `isInSideMission()` branch as not taken. So it moves the whole
getTimer/timer path out of line: 55 non-relocation bytes differ.

Six forms were tried:
1. Plain `&&` chain with early returns.
2. `__builtin_expect(isInSideMission(), 1)`: everything inline.
3. Form 2 plus `__builtin_expect(s_isInMenu, 1)`: the layout matches, but the cold block spills
   to the stack instead of using r8, r9 and sl, so the function is 224 B.
4. The inverted condition: same bytes as form 1.
5. `__builtin_expect` on the combined first two tests: same as form 1.
6. Nested if/else with no early returns: same as form 1.

## Diagnosis, round 19 (no new attempt)

The block orders below come from a simulation of GCC 4.4's block reordering on the CFG in the `-fdump-rtl-bbro`
dump of the saved form, recompiled unchanged. The simulation gives the real order of the saved form. The proposed
form itself has not been compiled.

Recompiled unchanged with `-fstack-protector`. The simulation gives retail's order when `isInSideMission()` has 50%
and `timer >= 0` has 80% or more, with the menu test at 50% or less. The saved form has 29% and 73%.

Separate `else` branches that each clear the text would do this: a call in both arms cancels the call predictor
(50%), and the call in the `else` of the timer test raises that test to about 87%. GCC merges the equal copies later.
West Coast Hustle's Apple branch has separate copies for the first two tests.

```cpp
void SideMissionManager::draw()
{
    if (!s_currentMission)
        return;
    if (StoryManager::getInstance()->mission->getState() == 4)
        return;
    if (isInSideMission()) {
        const int timer = s_currentMission->getTimer();
        if (timer >= 0) {
            if (!ScriptManager::s_isInMenu) {
                char text[12];
                sprintf(text, "%02d:%02d.%02d", timer / 60000, (timer / 1000) % 60, (timer % 1000) / 10);
                MenuManager::getInstance()->setText(MenuManager::MissionTimerText, text, 0);
            } else if (MenuManager::getInstance()->getText(MenuManager::MissionTimerText)) {
                MenuManager::getInstance()->setText(MenuManager::MissionTimerText, 0, 0);
            }
        } else if (MenuManager::getInstance()->getText(MenuManager::MissionTimerText)) {
            MenuManager::getInstance()->setText(MenuManager::MissionTimerText, 0, 0);
        }
    } else if (MenuManager::getInstance()->getText(MenuManager::MissionTimerText)) {
        MenuManager::getInstance()->setText(MenuManager::MissionTimerText, 0, 0);
    }
}
```

Prediction: covers the block order if the three copies are merged completely and before block reordering, which was
not tested. Confidence: about 35%.

## Round 21, second pass (r21-d21): proposal replaced

The saved form with `-fstack-protector` has 240 of 240 bytes, and only the block placement differs. All 13 selected
functions of the exact unit also stay EXACT with that flag. A form with a separate `else if (getText(...)) setText(..., 0)`
in each of the three tests and two early returns gives retail's order in the simulator when the menu test is between 29% and
50%. An `&&` wrapper at 39% or more does not. Full text: round 21 proposal for 0x2e4324, confidence medium to high. No new form was compiled in this round; the attempt count is unchanged.

## Round 22 (r22-x4): object match, blocked by the string pool order

The user allowed one further compile, of the text in rollout/r21/ask-2/0x2e4324.md. The form is saved as
`SideMissionManagerDraw-attempt7.patch` (against src/game/missions/SideMissionManager.cpp; the unit also needs `-fstack-protector`).
Compiled in `tu-side-mission-manager`, `draw` has 240 of 240 bytes and no difference outside the relocation fields. The other 12
functions keep their object bytes; the static initializer is only checked by the linked verification, which was not reached.

The unit does not verify, so `draw` is not selected: `.rodata.str1.4` differs in string order. Retail has "%02d:%02d.%02d" at
0x5bba6c and the file path of `init` at 0x5bba7c. Ours has the file path first. The approved text allows moving the definition of
`draw` for this. Moving it to the end of the file was compiled and does not change the order: GCC expands `init` first.
`draw` calls `isInSideMission`, and GCC places the callers of a function together with it when it orders the functions for
expansion. So the position of `draw` does not matter while `init` is defined after `isInSideMission`.

Next step (needs a new permission, not compiled): leave `draw` as it is and define `init` before `isInSideMission`. By the same
ordering, `init` is then expanded after `draw`, and the format string comes first.

Attempts so far: 7 (the moved definition is part of the approved text).
