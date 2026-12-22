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
