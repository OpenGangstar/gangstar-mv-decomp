# Player::switchPlayer(Player*) (0x328c04, 584 B) - nonmatching (register allocation and spill)

miami_got_generic_v1 candidate. switchPlayer is a static member: r1 is never read. The size matches
(584 B). There are 17 non-relocation byte differences, and all come from one allocation decision.

In the deactivate path, `WeaponManager::s_weaponManager` is loaded before the
`getWeaponInfos()` virtual call:
- retail spills it to `[sp, #20]`, which makes the frame 44 bytes;
- we keep it in r9, which makes the frame 36 bytes.

So the frame size, the `add r3, sp, #28/#20` for the position temp, and three instructions around
the spill differ.

Everything else matches:
- the call order and virtual slots: Player primary +32/+68/+72/+96/+100/+144 and Character
  +92/+108/+176/+364/+392;
- the GOT-offset rematerialization in r8 and sl;
- the null-checked `GameObjectManager::Add(s_player, 0)`;
- the `character()` accessor, which avoids the Player-to-Character null checks.

Forms tried:
1. Plain `static_cast` to Character. This added null checks; fixed by the accessor.
2. The accessor. This form is kept here.
3. vector3df with user-written constructors.
4. A `weapons` local for the manager.

Forms 2 to 4 give identical bytes.
