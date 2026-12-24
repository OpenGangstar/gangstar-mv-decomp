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

## addHitTarget: diagnosis, round 20 (2026-12-24, r20-regs2), nothing compiled

The attempt count is unchanged (6, used up). Both differences have a cause.

1. **Growth value in r7 instead of r2.** Same as in `Player::addPhotoTarget`: the full
   `_M_insert_overflow` of `src/game/world/Metro.cpp`, defined outside the class, gives r2.
2. **memmove out of line instead of in line.** The copy helper has two predictions. In its own body
   the early return and the call heuristics combine to 39% for the call. When GCC inlines the helper
   *early*, only the call heuristic applies and the call gets 29%. Block reordering keeps the call in
   line from one third upwards. GCC inlines the helper early only while the growth of all its callers
   stays small.

**Evidence.** A snippet with unrelated classes and one copy helper on `void*`, compiled with
`-finline-limit=72`. With two or four uses of the helper the call is out of line (29%). With eight uses it
is in line (39%), and the code is retail's: `cmp; beq; adds r2; blx memmove; adds r0,r0,rN; adds rN,r0,#0;
stmia`. With the default limit the call stays out of line even with sixteen uses. The unit has the uses:
two element types, two copies in each growth function, and the erase calls. The retail clone of the growth
function also needs `-finline-limit=72` (see StoryManagerAddTargets.md).

**Proposed form (not compiled):** `tu-story-manager` with `-finline-limit=72`; the vector of Metro.cpp for
all three lists, with one shared helper used by both growth functions and by `erase`:

    inline void* __copy_trivial(const void* first, const void* last, void* result)
    {
        const size_t count = (const char*)last - (const char*)first;
        return count ? (void*)((char*)memmove(result, first, count) + count) : result;
    }

and `hitTargets.push_back(object);` as the body.

**Prediction.** 98 bytes, both differences covered, and the growth clone at 0x2ce408 gets its block layout
without `__builtin_expect`. Confidence about 60%: the number of uses at which GCC changes its mind lies
between five and eight, and the exact remove functions have the call out of line, so they may change.
The same mechanism may replace the hint in `updateHitList`.

## addHitTarget: extra attempt (allowed by the project owner on 2026-12-24), not integrated

The proposed form was compiled once with `-finline-limit=72`. It is saved as `StoryManagerAddHitTarget.patch`, for
`src/game/missions/StoryManager.cpp`. In the object, `addHitTarget` has retail's 98 bytes apart from the unlinked
call targets, and `removeHitTarget` and `removeEscapeTarget` stay the same. `addEscapeTarget` and `addProtectTarget`, which match
today, change: Metro's `push_back` stores with `*finish = value`, and these two need `new (finish) T(value)`.
The attempt was allowed on the condition that no matched function changes, so the file was restored and nothing is
counted.

Next step, not compiled: keep the current `new (finish) T(value)` push_back for `TargetEntry` and use Metro's for the
pointer list. The growth clone at 0x2ce408 comes out as `_M_insert_overflow...clone.1` with 102 bytes, against 94 in retail.

## addHitTarget: second extra attempt (allowed by the project owner on 2026-12-24), not kept

`StoryManagerAddHitTarget-2.patch` gives only the hit list the new vector and leaves the `TargetEntry` lists as they
are. Compiled once with `-finline-limit=72`: 100 bytes against 98. All other functions of the file keep their size.
The registers are right, but the memmove call is out of line again.

This agrees with the diagnosis. The shared `__copy_trivial` must have enough uses for GCC to keep the call in line.
The first extra form used it for both element types and got it in line; this form uses it only for the hit list.
So the `TargetEntry` lists also have to use the shared helper, in their growth and erase functions.

Next step, not compiled: the first extra form (`StoryManagerAddHitTarget.patch`) with one change, `new (finish) T(value)`
instead of `*finish = value` in `push_back` for `TargetEntry`. The growth clone it calls is 102 bytes against 94 in
retail, so the unit has to declare it as an uncounted stand-in, as it does now for the empty one.

## addHitTarget: third extra attempt (allowed by the project owner on 2026-12-24), object match, not integrated

`StoryManagerAddHitTarget-3.patch` is the first extra form with in-place construction for `TargetEntry` in
`push_back`. Compiled once with `-finline-limit=72`. In the object, `addHitTarget` (98 bytes) and the five other
functions that use the lists have retail's instructions, apart from unlinked call targets. It was not linked or
verified.

It cannot be selected yet. `addEscapeTarget` and `addProtectTarget` now call the real growth clone, which is 102 bytes
against 94 at 0x2ce408, and the verifier accepts a local extra only when it is no larger than its retail function. The
old empty stand-in does not help: without the clone the shared `__copy_trivial` loses two uses, and `addHitTarget` depends on them.
So `addHitTarget` now waits only for a growth clone of at most 94 bytes. The clone differs in one respect: ours keeps the
byte count in sl and saves two high registers (see StoryManagerAddTargets.md for its earlier forms).

## Diagnosis, round 21 (2026-12-24, r21-d8): updateHitList (0x2ce338)

The two bytes are the operand order of one compare, which follows the SSA versions of the two names. An untested idea, low confidence: build the function on the vector
view with STLport's `erase(iterator)`, which returns the position, so that the position gets a version above the renamed `finish`.

Free recheck 2026-12-25 (not counted): `nonmatching/missions/StoryManagerUpdateHitList.patch` (updateHitList) in today's `tu-story-manager`: 208/208, 2 differing bytes.
