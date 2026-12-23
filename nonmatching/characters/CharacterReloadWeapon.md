# Character::reloadWeapon (0x316b30, 576 B): nonmatching

Source: `CharacterReloadWeapon.cpp` (unit `character-reload-weapon`, removed from config).
The best build is 572 B and has the same semantics and calls.

Differences:

- Register choice: retail keeps the animator (this+44) in r6 and the
  getWeapon vtable offset (316) in r5. GCC swaps the two.
- Cold-block order: retail places the blocks as vehicle-reload, exitSniping,
  reloadGrenade, cover checks, then sub-animation check. GCC places them as
  exitSniping, vehicle, cover, sub-animation, then reloadGrenade. Retail's
  `bne; b far` pairs come from range relaxation, which accounts for the
  4-byte size difference.

Tried:
- flat early returns vs nested `if (isInCover() || isSubAnimationEnded()) {...}` (identical);
- swapping the `type == 12` grenade/molotov branches (identical);
- making vt+372 return a pointer (worse).

Notes: the cover test is
`(getWeaponType() != 14 || getWeaponType() != 15)` with two calls, as in
retail. getAnimation receives the animator at +44, so CharacterAnimator
is (or begins with) a Data::AnimationSet. Character vtable: +272 isInCover,
+316 getWeapon, +320 getWeaponInfos, +372 sniping check, +392 playAnimation.
Fields: +0x3d5 reloading, +0x684 throw reload time, +0x6ad cover shot pending.
Application+0x179e4 is CControlManager*.

## Block-frequency analysis (r19-less, saved form recompiled unchanged)

Four forms are used; two remain. No new form was compiled, because the cause
below is only partly explained.

In the saved form `&&` conditions containing calls are evaluated through a
temporary, so jump threading leaves stale frequencies. Working back through
the bb-reorder thresholds (rounds at 5000, 2000, 500 and 0), retail's order
of cold blocks requires all of the following:

- the vehicle block (0x316cae) has a frequency of at least 500, so the
  isInAVehicle test runs at 1727 to 2077. The saved form gives 1452;
- the vehicle test is a nested `if (isInAVehicle()) { if (getWeapon()) ... }`,
  with no temporary (about 83% of the frequency continues, against 61%);
- the grenade test keeps the temporary (`getWeapon() && getWeapon()->isGrenade()`),
  because its body must run at 500 to 693;
- the final test is `if (!isInCover()) { if (!isSubAnimationEnded()) return; }`
  or an equivalent without a temporary, so that isSniping runs above 500.

With those values the computed order is vehicle, exitSniping, reloadGrenade,
cover, sub-animation, as in retail. What raises the isInAVehicle test above
1727 is unexplained: neither the visibility test nor the
isCurrentMainAnimation test gives it in the forms considered. The r5/r6 swap
is expected to depend on the same frequencies, but that is not shown.
