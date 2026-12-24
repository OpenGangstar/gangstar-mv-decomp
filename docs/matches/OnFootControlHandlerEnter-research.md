# OnFootControlHandler::enter

## Update 2026-12-25: matched

`OnFootControlHandler::enter` (0x2c31a0, 120 bytes) is in `tu-on-foot-control-handler`, and the unit is EXACT. One attempt in
this visit.

The word at Character +16 is not a weapon state. It is the scene node, and bit 0 of its flags (+284) means visible, as in the
matched functions of `Character.cpp` and `NPC.cpp`. The test is the same inline helper as there:
`bool isVisible() const { return sceneNode && (sceneNode->flags & 1); }`. Its boolean result gives the last test
even odds instead of the 61 percent that the open condition gave to the reset block. The tail then stays in line.

The rest of this file is the earlier research.

## OnFootControlHandler::enter(float) (nonmatching)

- Symbol: `_ZN20OnFootControlHandler5enterEf`, 0x2c31a0, 120 B.
- Source: `OnFootControlHandlerEnter.cpp`, a copy of the input-onfoot-sniper-events source that keeps `enter`.

What the function does:
- If the control manager (Application+0x179e4) is sniping (+26), it calls
  `CameraManager::enterMode(0, player, duration, 0)`.
- Otherwise, when the character's weapon state (+16) is null or its flags (+284) lack bit 0, it calls
  `resetControls(0)` (Player primary slot 13) on the character's owning Player.
- In both cases it then calls `CHudManager::walking()`.

The result has the same size, registers and instructions as retail. Only the placement of the
`resetControls` block differs:
- Retail tests with `bpl` and keeps the `walking()` tail in line, with the reset block out of line.
- GCC tests with `bmi` and keeps the reset block in line.

Seven forms were tried with no change:
1. `!state || !(flags & 1)`
2. an empty if with the reset in the else
3. `== 0` comparisons
4. re-reading the member
5. a bool flag
6. inverting the sniping test
7. a goto onto the shared tail

## Round 21 diagnosis

The flag test gives the reset arm 61 percent, from the early return heuristic. The call heuristic does not apply,
because the reset block has two predecessors. Retail needs the `walking()` arm above about 55 percent. A helper that returns
false for a null state and otherwise `flags & 1` as one value would give the reset arm 39 percent and put the
tail inline. By calculation its frequency (2769) would then be below that of the sniping arm (2900), so the two
out-of-line blocks would come out in the wrong order. This is not a complete solution.

Free recheck 2026-12-25 (not counted): OnFootControlHandlerEnter.cpp in today's tu-on-foot-control-handler: 120/120, 50 differing bytes.
