# Weapon::reload (0x2c5a88, 180 bytes)

Status: nonmatching, one instruction off. Source is in WeaponReload.cpp.

The size is right and every relocation matches. The only difference is at
offset +0x84:

- retail: `adds r2, r2, r3` (clip = clip + count)
- ours:   `adds r2, r3, r2`

Three materially different forms all gave the same bytes:

- `count = min(ammo, needed)` with an if, then `clip += count`
- `clip = count + clip`
- a ternary min with `clip` cached in a local

GCC 4.4 canonicalises the commutative add, so the source operand order has
no effect. The retail operand order probably comes from a different
expression shape, such as an inlined helper or an explicit clamp.

## 2026-12-23: Weapon.cpp TU merge (misc-2)

Tried in the merged `src/game/combat/Weapon.cpp` view. The early `!infos`
return with a combined `(ammo > 0 || unlimited) && clip == 0` test and the
non-projectile path in its own `else { if (unlimited) ... else ... }` block
fixes the block layout and the r6/r7 allocation. Only `adds r2, r3, r2`
(retail `adds r2, r2, r3`) remains, a 2-line diff. Six forms gave that same
result: `clip += count`, `clip = count + clip`, `clip` cached in a const local,
the `count > missing` clamp, and a ternary min. Stopped by the six-attempt
rule. Best form:

    if (static_cast<unsigned int>(weaponType - 11) <= 2u) {
        if ((ammo > 0 || manager->areAmmoUnlimited(*infos)) && clip == 0) {
            clip = 1;
            ammo--;
        }
    } else {
        if (manager->areAmmoUnlimited(*infos)) {
            clip = clipSize;
        } else {
            int count = clipSize - clip;
            if (ammo <= count)
                count = ammo;
            clip += count;
            ammo -= count;
        }
    }

## Diagnosis, round 20 (2026-12-24, r20-regs2): cause found, nothing compiled

The attempt count is unchanged (used up). Correction to the first section: the operand order does not
follow the source order, but it does follow the SSA versions, so the way the minimum is written matters.

**Difference.** `adds r2, r2, r3` in retail against `adds r2, r3, r2`.

**Cause.** GCC puts the operand with the lower SSA version first. In all saved forms the minimum comes
from an `if` or a ternary on a user variable: phiopt replaces the PHI with
`count_91 = MIN_EXPR <ammo_9, count_25>` and the final tree is `count_91 + clip_24`. When the minimum
comes from an inline helper that takes and returns `const T&` (as the `min_` helper in Character.cpp,
Boat.cpp, Car.cpp and DebugCamera.cpp), the tree has the loaded field first.

**Evidence.** A snippet with unrelated types and MAX. The `if` form ends in `v + D.1761` and
`adds r2, r3, r2`. The two forms with the reference helper end in `D.1778 + v` and `adds r2, r2, r3`.
All other instructions of the three functions are the same.

**Proposed form (not compiled), in `src/game/combat/Weapon.cpp`:** the best form above, with

    template <class T> inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }

    } else {
        const int count = min_(ammo, clipSize - clip);
        clip += count;
        ammo -= count;
    }

**Prediction.** Equal at 180 bytes; the one difference is covered. Confidence about 85%. The risk is that
`ammo`, whose address is now taken before inlining, changes the rest of the allocation.
