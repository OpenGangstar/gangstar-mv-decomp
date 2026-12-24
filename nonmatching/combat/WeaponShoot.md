# Weapon::shoot(Character*, bool) (0x2c707c, 752 B) - nonmatching (basic-block placement)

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
