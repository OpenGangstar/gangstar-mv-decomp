# Player::addPhotoTarget (0x32b654, 128 B): research record

Update 2026-12-25: matched in `src/game/characters/Player.cpp` (round 29, 3 attempts, 10 in total).

What was missing:
- `-finline-limit=72` for the unit. The other 133 functions of `tu-player` are exact with and without it, and 26 other units of this
  library need the same value. At the default limit the growth function is expanded by the early inliner, before the branch estimates;
  the growth path then gets 21.6 % (pointer comparison and early return) instead of the lower value with a call in it, and the block
  order pass puts the block of `max` at the end of the function. With the limit it is expanded later and the block stays in place.
- `GameAllocator() {}` written out, as in `StoryManager::addHitTarget`: the new finish pointer is advanced before `CustomFree`.
- The vector is STLport's, with `_M_insert_overflow(finish, value, __true_type(), 1, true)` as in `attempt-7.patch`.

# Earlier notes (the source files and patches they name were removed)

The checkpoint source is `PlayerAddPhotoTarget.cpp` in this directory. It is an inline
push_back on a vector that grows through CustomAlloc/CustomFree and relocates its
contents with memmove.

Flags: the standard `-O2 -mthumb -fPIC` set.

Externals:
- `_Z11CustomAllocj` and `_Z10CustomFreePvi`, from symhash.
- `memmove`, a PLT import at 0x27e538. Its sha256 is `cb438910d9ce0805c8719499f1f5a5d9ace1e4017c021410627d2e1d8d91e4eb`
  and its plt_got is `0x673c08`. Both values were computed from the retail stub, and the
  same method reproduces the existing lrand48 entry.

Result: the size matches (128 = 128 bytes). One difference remains: retail holds the
growth value (`max(size, 1)`) in r2, but GCC 4.4 allocates it to r7. Block layout and
every other instruction otherwise agree.

Attempts (6 used):

1. `size ? size : 1`. GCC folds this to a shift and a different layout.
2. STLport-style `max(oldSize, 1)` returning `const&`. Only the r7/r2 difference remains.
3. `max(1, oldSize)`. This folds again.
4. An explicit `if (oldSize) growth = oldSize`. Same as attempt 2.
5. Attempt 4 plus `__builtin_expect`. Same as attempt 2.
6. STLport-style `fillLength` parameter. Same as attempt 2.

## Diagnosis, round 20 (2026-12-24, r20-regs2): cause found, nothing compiled

This directory comes from the legacy-b worker. The attempt count stays at 6 (used up).

**Difference.** The growth value is in r7; retail has it in r2.

**Cause.** The saved helper has the one-element store and the size type folded in by hand. The exact
`MetroManager::init` (0x325008) inlines the same STLport function for a vector of pointers, and its
retail code has the sequence of this function: `movs r2,#1; cmp r3,#0; beq; adds r2,r3,#0; adds r3,r2,r3;
lsls r3,r3,#2; adds r0,r3,#0`, the memmove call out of line, `stmia` for the element. Its source is the
full `_M_insert_overflow` defined outside the class, with the fill loop and `if (!atEnd)`.

**Evidence.** A snippet with an unrelated class and that function body has the growth value in r2, the
byte count in r8 and the memmove call out of line, with the usual flags and with `-finline-limit=72`.

**Proposed form (not compiled), in `src/game/characters/Player.cpp`:** give the vector of `photoTargets`
the definitions of `std::vector`, `GameAllocator`, `max` and `__ucopy_trivial` in
`src/game/world/Metro.cpp` (`push_back` calling
`_M_insert_overflow(finish, value, __true_type(), 1, true)`), and add

    void Player::addPhotoTarget(LevelObject* target)
    {
        photoTargets.push_back(target);
    }

**Prediction.** Equal at 128 bytes, the one difference covered. Confidence about 88%.

## Extra attempt (allowed by the project owner on 2026-12-24)

The proposed form (the vector of `src/game/world/Metro.cpp` in `Player.cpp`) was compiled once and does not match.
It is saved as `attempt-7.patch`, for `src/game/characters/Player.cpp`. The size is right (128 bytes) and the registers
are now retail's. One block is in the wrong place: retail tests the old size with `beq` over `adds r2, r3, #0`, and
ours has `bne` to that instruction at the end of the function. This is the choice in `max(oldSize, 1)`.
The function has used all its attempts.
