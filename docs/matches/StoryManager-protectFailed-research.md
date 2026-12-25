# StoryManager::protectFailed (0x2cde08, 224 B): research record

Update 2026-12-25: matched in `src/game/missions/StoryManager.cpp` (round 29, 2 attempts, 8 in total).

The matching form is form 6 with the vehicle part of the condition in an inline helper, `isWrecked(object, vehicle)`. That settles
both open points:
- In the helper the test of `vehicle` leads to the helper's own joined value on both sides, so it gets 50 percent. Written in the
  condition itself, its false side starts with the call of `isBoat` and the call heuristic makes it 71 percent. The block of the 292 test
  falls from 3269 to 2302, below the two uses of 0x2000 (2 x 1337), so 0x2000 gets r7.
- The first loop test has its operands in retail's order, because the copied load of `finish` gets another released SSA name.

The proposal below was compiled first and is wrong: a helper for the whole condition is too large for the early inliner. Its exits are
estimated at 4.5 percent and the failure block moves to the end. The flag helper with two returns is folded before the estimates and keeps
28 percent.

# Earlier notes (the source files and patches they name were removed)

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

## Diagnosis, round 21 (2026-12-24, r21-d16)

Only the saved form was compiled, unchanged: 224 of 224 bytes, same two differences. Both causes are known now, but no
complete form was derived with enough confidence for a proposal.

**First loop test.** When GCC copies the loop header, the copied load of `finish` gets the SSA name that was released
last. Here that is the temporary of the `||` chain (`retval.2_3`), which the first value range pass has just removed.
Variables that need a PHI in the function itself get the lowest versions, so the copy is older than `entry_5` and stands
first in the compare. Retail therefore has no such temporary in the function itself. An inline helper for the whole test
fits: its names are made when it is inlined and are higher. `begin()` as an accessor would make it worse, because
it gives `entry` a high version.

**Constant registers.** The allocator gives the low register r7 to the costliest constant. 0x2000 has two uses in the
block after the 0x4000 test, 292 has one in the vehicle block. The costs in the dump are 1064 and 1304, so 292 wins. Retail
needs the opposite: the block of the 0x2000 test must be more than half as frequent as the one of the 292 test. Now the
0x4000 test is predicted at 28% (compare with a constant). At 50% the numbers would be 1900 against 1304, and
980 before 372 (sl, r9) stays. A flag helper written `if ((stateFlags & mask) == mask) return true; return false;` should
give 50%: its result is still a separate variable when GCC estimates the probabilities. That is a deduction; the effect on
the block order was not derived.

Next form to try with a new allowance: both changes together, a file-local inline predicate that takes the object and
returns true for a lost target, and the flag helper above.
