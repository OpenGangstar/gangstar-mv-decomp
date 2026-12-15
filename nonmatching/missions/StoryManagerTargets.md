# StoryManager::updateHitList (0x2ce338, 208 B) and addHitTarget (0x2ce5b0, 98 B) - nonmatching

Source: `StoryManagerTargets.cpp` (reconstructed from Miami retail assembly; no WCH counterpart).
Flags: usual Thumb set (-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale
-fno-strict-aliasing). Externals: CustomAlloc/CustomFree, memmove PLT (0x27e538, got 0x673c08),
LevelObject::isEnabled/showHighlight, GameObjectManager::isVehicle/isCharacter/isBoat,
Character::isKnockedOut, CHudManager::displayOnMinimap.

## updateHitList (3 attempts)
Control flow, constants and calls match. Remaining: the erase tail. Retail keeps `finish` in r3
and places the memmove call inline (`cmp next,finish; beq L; n=finish-next; cmp n,0; beq L;
memmove; reload finish; L: finish-=4`). Ours (same erase as the matched remove*Target functions)
keeps the new finish in r1 (`mov r1,r3`) and places memmove out of line (+2 bytes branch).
Varied: erase return value used/unused, loop comparison operand order - no change.
Next: an erase whose copy returns a pointer that is ignored, or erase(first,last) form.

## addHitTarget (6 attempts)
STLport push_back with inlined _M_insert_overflow. With `length = 1; if (oldSize) length = oldSize;
length += oldSize;` and a cached `position = finish`, only differences are: growth temp lives in r7
(retail r2), and the `if (bytes) memmove` copy is placed out of line (retail inline, +2 bytes).
Tried: ternary (folds to size*2), max(old,1), max(1,old), explicit if, copy as ternary/if.
Next: the real STLport __copy_trivial / _M_insert_overflow structure with __true_type dispatch.
