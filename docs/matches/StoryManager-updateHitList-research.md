# StoryManager::updateHitList (0x2ce338, 208 B)

## Update 2026-12-25 (r30-w8): matched

`src/game/missions/StoryManager.cpp`, unit `tu-story-manager`, 2 more forms (12 in total).

- Form 11: `bool remove = false;` and `remove = true;` in the arms, where form 8 assigned the whole condition. Same 208 bytes,
  still the two swapped compares. The two `||` temporaries now take low SSA versions, and `pre` reuses one of them for the
  finish of the loop header (3, against 1 for the position).
- Form 12: the same text at the function's address order in the file (after `setup`). The declaration numbers move, so
  the header PHIs are numbered in another order: the position gets 3 and the renamed finish gets 1. Exact.

The match therefore depends on the declaration numbers before this function. After adding or removing declarations above it in
StoryManager.cpp, check the whole unit again.

The history below is from before the match; the patch it names was removed (see Git history).

addHitTarget (0x2ce5b0) matched on 2026-12-25: see docs/matches/StoryManager-addHitTarget-research.md.

Source: `StoryManagerUpdateHitList.patch`, for today's `src/game/missions/StoryManager.cpp` (no WCH counterpart).
Flags: usual Thumb set (-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale
-fno-strict-aliasing). Externals: CustomAlloc/CustomFree, memmove PLT (0x27e538, got 0x673c08),
LevelObject::isEnabled/showHighlight, GameObjectManager::isVehicle/isCharacter/isBoat,
Character::isKnockedOut, CHudManager::displayOnMinimap.

## updateHitList (7 attempts: the limit of 6 and the user's one extra of 2026-12-24)
`StoryManagerUpdateHitList.patch` applies to `src/game/missions/StoryManager.cpp` (`git apply`),
unit `tu-story-manager`. Object level: 208 of 208 bytes, 2 bytes differ, the other functions of the
unit keep their bytes. Retail compares `cmp r3, r5` (finish, position) at the loop test and after
the erase; ours has the operands the other way round.

Attempts 1 to 3 kept the memmove call out of line; the return value of erase and the order of the
operands in the source made no difference. 4: `__builtin_expect(bytes != 0, 1)` puts the call in
line and fixes the registers, but the other lists need the plain test, so the loop has its own
erase. 5 (saved): that erase takes the position by reference. The comparison then has retail's
order until the tree pass `pre` gives finish a new name, and `copyprop4` swaps the operands.
6: a local that holds finish in the loop: 212 bytes, 160 differ, the loop is rotated.

7 (extra attempt, not kept): form 5 with the loop test in an inline `hasMore(position)` and with
`position + 1` and finish read again for every use in eraseAt. 208 bytes, but worse: the two
compares keep the wrong order and finish moves from r3 to r2 in the whole loop.

What the dumps show: the compare follows the SSA versions. The renamed finish of the loop header
takes a recycled name. In form 5 it is 71 against 8 for the position; in form 7 it is 68 against 66,
because the name comes from a virtual operand that `mergephi2` freed and not from the reads that
`copyprop2` removes. A form that matches needs a position name above all names of the alias pass,
or a finish that is not renamed.

## Diagnosis, round 21 (2026-12-24, r21-d8): updateHitList (0x2ce338)

The two bytes are the operand order of one compare, which follows the SSA versions of the two names. An untested idea, low confidence: build the function on the vector
view with STLport's `erase(iterator)`, which returns the position, so that the position gets a version above the renamed `finish`.

Free recheck 2026-12-25 (not counted): `nonmatching/missions/StoryManagerUpdateHitList.patch` (updateHitList) in today's `tu-story-manager`: 208/208, 2 differing bytes.

## Round 29 (2026-12-25, r29-w4): 3 more forms, 10 in total, parked

The unit now has the vector and `__copy_trivial` that made addHitTarget exact. The hint and the separate `eraseAt` are no
longer needed: the plain loop has retail's block layout and registers.

| Form | Result |
|---|---|
| 8 (saved). `it = begin(); while (it != end())`, one `erase` for all lists that returns the position | 208/208, 2 bytes differ, the same two compares |
| 9. form 8, return value of `erase` ignored | same bytes as form 8 |
| 10. form 8 with the whole test as one `?:`/`or` condition, no `remove` variable | 212 bytes, memmove out of line |

Cause, from the `ssa`, `pre` and `copyprop4` dumps: the loop's PHI for `it` gets version 3 when SSA form is built. `pre` gives the
finish of the loop header a recycled name (41 in form 8, 38 in form 9). When `copyprop4` folds the compare, it puts the
lower version first. Retail needs either a position whose name is made later than SSA construction (an address-taken iterator, renamed by
`addressables1`), or a finish that receives one of the names 1 and 2.
Next visit: form 8 with `erase` or the loop test taking the iterator by const reference, in this base. In form 5 (other helpers)
the renamed position received the recycled name 8, so the result depends on the names freed in `forwprop1`.
