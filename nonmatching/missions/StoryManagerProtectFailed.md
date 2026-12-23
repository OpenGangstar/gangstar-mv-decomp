# StoryManager::protectFailed (0x2cde08, 224 bytes) - nonmatching

Source: `StoryManagerProtectFailed.patch`, applies to `src/game/missions/StoryManager.cpp`
(`git apply`), unit `tu-story-manager`. Object level: 224 of 224 bytes, 95 bytes differ.
Attempts: 6 of 6.

| Form | Result |
| --- | --- |
| 1. Flat tests of the state flags with literal masks | 220, GCC folds them into one mask test |
| 2. Nested ifs with literal masks | bit tests with `tst` |
| 3. Inline `hasStateFlags(mask)` accessor, three separate failure blocks | 224, 109 bytes differ; `this` in r8, the vehicle flag spilled |
| 4. Form 3 with a cached `character` flag | same bytes as form 3 |
| 5. One condition for all three cases and real virtual classes, but offsets wrong by three bytes | 220; `this` in fp and no spill |
| 6. Form 5 with the right offsets, `finish` read through an inline `end()` (saved) | 224, 95 bytes differ |

With form 6 the frame, the spill of `this`, the block order and the vehicle flag in fp agree with
retail. Two differences are left:

- The registers of the hoisted constants. Retail has 372 in r9, 292 in r8 and 0x2000 in r7; ours
  has 292 in r7, 372 in r9 and 0x2000 in r8.
- The first loop test, `cmp r6, r3` in retail and `cmp r3, r6` in ours. The accessor corrects
  the operand order of the test at the end of the loop only.

Untried: `begin()` as an accessor too, or the STLport iterator comparison, which changes the SSA
names of the first loop test.
