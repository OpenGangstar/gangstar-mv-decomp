# WeaponManager inventory helpers (nonmatching)

Two near matches. `addWeapon` and `unlockWeapon`, which used to be here, match and are in
src/game/combat/WeaponManager.cpp, unit `tu-weapon-manager`. Each needs only externals: the
Weapon predicates, WeaponManager::isWeaponUsable and LevelObject::GetMetatype. Flags are the
standard Thumb set.

## isWeaponUsableFromVehicle, 0x2c7b78, 112 bytes, 3 attempts
The instructions are identical to retail, but GCC lays out the blocks
differently:
- Retail places the `weapon->GetMetatype() == 117` block (vehicle metatype 62)
  directly after the `return false` epilogue, and the isTwoHanded/isDouble/
  isProjectile chain last.
- The compiled version places the chain first and the 117 block last.

Attempts: separate early returns; an `&&` chain; `!isGun() || ...` with
`return !isProjectile()`. All three gave identical output.

## nextWeapon, 0x2c7c0c, 94 bytes (compiled 94), 5 attempts
Same calls and tests; the loop layout differs, 68 bytes outside relocations:
- Retail enters with `b` to the step and tests `i == current` with `beq exit`
  directly before the step.
- The compiled version falls into the step and tests with `bne` back to it.

Attempts: for(;;) with breaks; do/while with separate wrap ifs; inverted
found-test with continue; in `tu-weapon-manager`, `while (true)` with
`else if (i <= 0)` for the second wrap and a break at the end; the same with a
`done` flag as the loop condition. The last two give identical bytes, and all
five have the layout above. No explanation for the retail layout is known.
