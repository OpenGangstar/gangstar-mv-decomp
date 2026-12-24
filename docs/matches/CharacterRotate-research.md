# Character::rotate(float, float) (0x3139d4, 204 B) - matched

## Update 2026-12-25: matched

`Character::rotate` is in `src/game/characters/Character.cpp` (`tu-character`), attempts used: 9 (two in round 29).
The unit is EXACT with 268 selections.

- Stack slots of equal size are handed out by ascending declaration id, and two locals that share a slot count with the
  higher id. Retail has the first Z rotation, `rotation`, the second Z rotation, then the two products. That order needs
  two `rotation` locals in separate blocks (they share a slot), and products that are created by the inliner, so an
  inline `quaternion::operator*=` as in Irrlicht (`return *this = other * *this;`).
- The remaining swap (`mov r1, r9` before `adds r0, r3`) came from the stand-in for the clone of `quaternion::set(0, 0, z)`.
  `set` returns a reference. A call that returns a value sets r0 itself, which takes one dependent from the copy into
  r0, so the scheduler puts the copy into r1 first. The old stand-in returned a structure, that is, nothing in r0.
- With the reference return the stand-in (`setAroundZ`) can call `set(0, 0, z)` and is now byte-equal to the retail clone
  (0x313268, 200 B). It is a verified, uncredited local extra.

## Earlier notes (nonmatching)

Non-GOT unit. The .clone callees are bound with asm labels: CMatrix4 copy .clone.2 (0x3139c1) and
quaternion::set .clone.1 (0x313269). Other externals: quaternion::operator=(const CMatrix4&),
quaternion::operator*, __aeabi_fmul.
Same size and the same instruction sequence. Only stack-slot assignment differs. Retail places the
first zRotation temporary at sp+136 and `rotation` at sp+120; ours swaps them. The member-wise
quaternion operator= was required (without it GCC emits ldmia/stmia copies).
Attempts (4): base form (block copies); member-wise operator= (closest, current); `rotation`
declared after the matrix (same bytes); named block-scoped `turn` temporaries (larger).
