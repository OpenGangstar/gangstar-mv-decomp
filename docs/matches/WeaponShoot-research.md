# Weapon::shoot(Character*, bool) (0x2c707c) research

## Update 2026-12-25: matched

Unit `tu-weapon`, 752 bytes, exact (round 32, r32-w2, attempt 16, 1 attempt in this visit).

The saved form had 4 different bytes, one pair of registers. Its notes gave the condition: the block of the player's shot of types 12 and 13 needs a frequency of at least 50 and had 43
(210 x 29% x 71%). They tried to raise the first estimate. The matching form raises the second one: `const int currentPlayer = shooter->isCurrentPlayer(); if (currentPlayer > 0)`.
GCC's estimate for `> 0` on an `int` (73%) combines with the call estimate (71%) to 86.9%, as the profile dump shows, so the block gets about 53. The value comes from a `bool`, so the
compiled test is still a comparison with zero. The form with `> 0` is inferred; the code itself does not show it.

The patch `WeaponShoot.patch` that the notes below mention has been removed; it is in the Git history before this commit.

## Earlier notes

## Update 2026-12-25 (r31-w6, attempts 13 to 15)

The best form is still the saved patch (752 bytes, 4 different). Total attempts: 15, 3 on this visit. The other three were not used: no form is justified.

- Attempt 13: the whole branch for types 12 and 13 in an inline member, unit with `-finline-limit=72` (the 57 selected functions stay the same with that flag). 468
  bytes: the member stays a call, because GCC 4.4 does not inline a large COMDAT function even with a single caller.
- Attempt 14: the same helper as a `static` function, normal flags. 752 bytes, 15 different. It is inlined before the profile, so the delay test keeps 29%, and
  its temporaries come after those of the default branch in the frame.
- Attempt 15: the whole type chain in a `static bool fire(...)`, the plain code around it (no `dry` flag, one shared test of `dryShotPending`). 756 bytes, 543 different.
  This helper is inlined after the profile. The delay test gets 39% and the shot block 55, as wanted. But the entry gets 39%, so the edge to the type 8 test has 2623 and
  the type 8 block moves. All temporaries are in the opposite order in the frame.

What this shows:

- Retail's temporaries are in source order. A helper that is inlined late reverses them, so the shots themselves stand in `shoot`. Only a helper without
  temporaries in memory can be inlined late.
- The remaining candidates are shot block frequencies from a delay test of 61% (call and direct return on the failing side). That needs the dry sound in a helper that is
  still a call when the profile is made. The early inliner takes a helper of n statements with k callers when k * (n - 14) <= n (14 = 12 for the call plus 2
  arguments). The dry sound has n = 17, so it would need 6 callers, or 29 statements with two callers. Retail has no other caller in this unit.
- The order of the two allocnos follows the order of the two subtractions, so the tie cannot be broken by numbering. The conflict counts (14 and 13) come from the
  values that are live across the calls and agree with retail's code.

## Update 2026-12-25 (r30-w2, attempt 12)

The best form is still the saved patch (752 bytes, 4 different). Total attempts: 12, 1 on this visit.

- Attempt 12: an inline member `playDryShot(shooter)` holding the test of `dryShotPending` and the sound. The delay branch calls it and returns false; the flag
  `dry` stays for the empty clip only. 764 bytes, 354 different. The early inliner takes the helper, so the delay test keeps its 29% and the two copies of the
  tail do not merge.

Checked with the block order simulator on the dumps of the saved form (`build` files, not kept). Retail's order of all 28 blocks holds, and the shot block gets a
frequency that puts Y after Z, for each of these pairs (delay passed / `isCurrentPlayer`): 39/71, 39/79, 61/71, 71/71, 50/50 and 29/88 percent. These do not work:

- 50/71 (frequency 74) and 29/79 (48): the two priorities tie again.
- A higher estimate for the test of types 12 and 13 (20%, 27% or 29%): that block then moves in front of type 15.
- A lower estimate for the empty clip (20%): the type 8 block moves.

The 61% case needs a call on the failing side of the delay test and a direct return there, with a helper that is still a call when the profile is made. A helper that is
not inlined early would leave a symbol of its own, and retail has none. The next form has to change the delay test or the `isCurrentPlayer` test, not the chain.

## Update 2026-12-25 (r29-w5, attempts 7 to 11)

Best form: [WeaponShoot.patch](WeaponShoot.patch), against `src/game/combat/Weapon.cpp`. It gives 752 bytes with 4 different (0x1d4, 0x1e0, 0x1ea, 0x1ec). It replaces the
earlier `WeaponShoot.cpp`; the sections below describe that file. Attempts: 11 in total, 5 on this visit.

- Attempt 7: `goto done` with a user label in front of the last `return false`. 471 bytes, as before; the label block holds no statement and is removed before the
  profile is made.
- Attempt 8: a result variable and a `dry` flag, tested once at the end. The entry probability becomes 29%, but the result lives in r3 and not in r0. 748 bytes.
- Attempt 9: the `dry` flag only, with `return true` in each branch and `return false` at the end. Retail's block order, all 28 blocks. 40 bytes.
- Attempt 10: `CameraManager::getInstance()->camera` (field at +0). Retail loads this field; the old class returned the camera itself. 6 bytes.
- Attempt 11: the same function in the real unit, with that file's classes. 4 bytes.

Confirmed: the exit after `isReady` does not count as an early return because it goes to the shared test `if (dry && dryPending)` and not to the return block.
Jump threading later sends it straight to `return false`. Only the call heuristic remains, 29%, which is the upper end of the range that the block-order simulator gave.

What is left: the differences in Y and Z of `ray.end - shooter->GetPosition()` are in r9 and fp here and in fp and r9 in retail. The allocator removes the pseudo with
the lowest priority first. The priority is the memory cost divided by 14 for Y and by 13 for Z. The cost here is 64 (block frequency 43 of 10000, rounded to 4), so both
are 4, and the tie goes the wrong way. With a rounded frequency of 5, 6, 9 or 10, Y is lower than Z and retail's registers follow. This is derived from the allocator dump
and has not been shown by a compile.

So this block, the player's shot of types 12 and 13, needs a frequency of at least 50. It is 210 x 29% (delay test) x 71% (`isCurrentPlayer`). With an early return
on the failing side of the delay test it would be 210 x 39% x 71% = 58. No natural form was found that has this and also keeps the 29% at the entry. Do not try other
operand orders for the subtraction.


## Earlier form

miami_got_generic_v1 candidate. The size matches (752 B). The remaining difference is the placement
of one block.

Retail emits the double-gun (`weaponType == 8`) block late, after the rocket/grenade path, so the
compare chain reaches it with `bne; b.n far`. We place it right after the empty-clip block, so the
chain uses `beq.n`. The 15 and 12/13 compares then become `bne; b.n` in place of
`beq`/`bls`. Every following offset shifts, which gives 471 bytes of non-relocation differences
(mostly displacements).

Things the form gets right:
- the compare chain: 5 && (flags & 2), 8, 11, 12..13, 15, then the default;
- every block's contents and its virtual slots: LevelObject GetPosition +92 and GetFront +104,
  and Character isInSnipingHUD +372;
- the shared dry-fire tail, reached from both the empty clip and the 12/13 cooldown;
- the screen-centre ray, `getRayFromScreenCoordinates` +20;
- the timer through `Application::device->timer`;
- the per-call stack temporaries.

Two fixes were needed along the way:
- The timer read must be written inline (a macro). As a static inline function it was emitted
  out of line.
- Character's placeholder virtuals must not reuse LevelObject's names, or they override the base
  slots and shift the indices.

Forms tried:
1. Plain if/else chain.
2. Timer read inlined.
3. Character virtual slots fixed. This is the best form, kept here.
4. An explicit `return true` in each branch.
5. `__builtin_expect(weaponType == 8, 0)`.
6. Type 8 moved into the else of `weaponType != 8`.

Forms 3 to 6 give the same layout.

## Round 20 diagnosis (r20-layout; the saved form was recompiled unchanged, no new form compiled)

The only difference is that the type-8 block (block 9 in `193r.bbro`) comes too early. Everything else follows from it.
The dump shows why. The second trace (round 2, minimum edge frequency 2000) is 3, 29, 8 and stops at the type-8 test, because
the edge to the next test has frequency 1753. Block 8 is then the end of a trace, and a block reached from a trace end gets priority, so block 9
(frequency 240) is placed before the blocks for type 15 (372) and types 12/13 (282). In retail block 9 has no priority: the order is
15, 12/13, 8, 11, which is exactly the order of the frequencies 372, 282, 240, 218.

So in retail the second trace stops one block earlier, at the type-5 test (block 29), and the chain 8, 11, 12/13, 15, default is one trace of
the third round. The edge from 29 to 8 is now 2623 and must be below 2000. The block-order simulator, which reproduces our real
order, gives retail's order for all 28 blocks when everything after the `isReady` test is scaled to an entry probability
between 22% and 29%, and not outside that range. The saved form has 39%: the call heuristic (29%) combined with the early-return heuristic (61%). The call heuristic alone
gives exactly 29%.

What is missing is a source shape in which the exit after `isReady` does not count as an early return. Snippets with other types
show that these shapes do not do it: `return false` as a guard, an `else { return false; }`, a result variable, a stored
call result, a second `return false`, `== false`, an `int` or a `void` function. In GCC 4.4 the heuristic only applies when the edge
goes straight to the block that holds the return, so the failure exit must share a block that still contains a statement
when the profile is made. That statement was not identified.

Do not try further orders of the if/else chain or other places for the type-8 test: they do not change this frequency.
Attempts: 6, unchanged.

## Round 21 (r21-d20)

Read only; nothing was compiled. An untested idea for the entry probability of 22% to 29%: a round 21 finding of another worker says that tests in an
inline bool function get a lower exit estimate than the same tests followed by `return`. The `isReady` test could stand in such a helper.
Confidence is low. Attempts: 6, unchanged.

Free recheck 2026-12-25 (not counted), `Weapon::shoot` (0x2c707c): `WeaponShoot.cpp` in today's `tu-weapon`: 752/752, 471 differing bytes.
