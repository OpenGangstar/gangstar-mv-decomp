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
