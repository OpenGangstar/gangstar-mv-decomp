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
