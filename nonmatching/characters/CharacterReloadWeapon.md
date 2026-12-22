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
