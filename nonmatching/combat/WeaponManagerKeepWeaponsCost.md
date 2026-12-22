# WeaponManager::getKeepWeaponsWhenBustedCost (0x2c7a2c, 248 bytes)

Status: nonmatching (register allocation). Source is in
WeaponManagerKeepWeaponsCost.cpp.

Best result: right size, every relocation matches, 24 non-relocation bytes
different. All instructions and branches match except register and stack-slot
assignment:

- retail spills `infos` to `[sp,#4]`, keeps `Player::s_player` at `[sp]`, and
  keeps the 1408 field-offset constant in fp
- ours keeps `infos` in fp, `player` at `[sp,#4]`, and 1408 at `[sp]`

What was needed to get this close:

- the item count read once into a local
- the cost products as separate statements, so GCC does not fold
  `*10/20000` into `/2000`
- the 133 type test written before the index test (GCC swaps them)

These three gave identical bytes: declaration order of the locals, an if
chain for the count, and a ternary for the count.
