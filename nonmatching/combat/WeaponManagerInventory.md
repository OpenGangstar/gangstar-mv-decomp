# WeaponManager inventory helpers (nonmatching)

The source holds four functions. `addWeapon` matches EXACT and is built from
src/game/combat/WeaponManagerInventory.cpp, unit `weapon-manager-inventory`.
The other three below are near matches. Each needs only externals: the Weapon
predicates/getters, WeaponManager getAmmo/setAmmo/getWeaponInList/isWeaponUsable,
and LevelObject::GetMetatype. Flags are the standard Thumb set.

## isWeaponUsableFromVehicle, 0x2c7b78, 112 bytes, 3 attempts
The instructions are identical to retail, but GCC lays out the blocks
differently:
- Retail places the `weapon->GetMetatype() == 117` block (vehicle metatype 62)
  directly after the `return false` epilogue, and the isTwoHanded/isDouble/
  isProjectile chain last.
- The compiled version places the chain first and the 117 block last.

Attempts: separate early returns; an `&&` chain; `!isGun() || ...` with
`return !isProjectile()`. All three gave identical output.

## nextWeapon, 0x2c7c0c, 94 bytes (compiled 94 plus padding), 3 attempts
Same instructions; the loop layout differs:
- Retail enters with `b header` and tests `i == current` as `beq exit` placed
  directly before the header.
- The compiled version puts the header first and tests with `bne header`.

Attempts: for(;;) with breaks; do/while with separate wrap ifs; inverted
found-test with continue.

## unlockWeapon, 0x2c7f48, 228 bytes vs 220 compiled, 3 attempts
Register allocation differs:
- Retail: weapon r4, extra r5, infos r6, this r7, index/ammo r8, giveAmmo r9,
  type sl.
- Retail also tail-duplicates the giveAmmo test after
  `type = extra->getWeaponType()`, which accounts for the 8 missing bytes.

Attempts: if/else-if; switch on index; declaring `extra` first.
