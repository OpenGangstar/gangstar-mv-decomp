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
