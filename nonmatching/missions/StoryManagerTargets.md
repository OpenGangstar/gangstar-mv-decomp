# StoryManager::updateHitList (0x2ce338, 208 B) and addHitTarget (0x2ce5b0, 98 B) - nonmatching

Source: `StoryManagerTargets.cpp` (reconstructed from Miami retail assembly; no WCH counterpart).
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

## addHitTarget (6 attempts)
STLport push_back with inlined _M_insert_overflow. With `length = 1; if (oldSize) length = oldSize;
length += oldSize;` and a cached `position = finish`, only differences are: growth temp lives in r7
(retail r2), and the `if (bytes) memmove` copy is placed out of line (retail inline, +2 bytes).
Tried: ternary (folds to size*2), max(old,1), max(1,old), explicit if, copy as ternary/if.
Next: the real STLport __copy_trivial / _M_insert_overflow structure with __true_type dispatch.
