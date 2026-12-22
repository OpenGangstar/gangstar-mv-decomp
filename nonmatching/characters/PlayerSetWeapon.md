# Player::setWeapon(int) (0x32851c, 100 B) + _ZThn4_ thunk (0x328508) - nonmatching

miami_got_generic_v1 candidate. Globals: WeaponManager::s_weaponManager, CHudManager::s_hudManager.
Calls: WeaponManager::swapWeapon, Character::isCurrentPlayer, CHudManager::setHUDWeapon,
Character::changeWeapon.
The thunk matches (non_reloc_diff 0). The body is 104 vs 100 B. Retail spills the loaded
s_weaponManager across the getWeaponInfos (vt+144) call to a stack slot (`sub sp,#12`,
`str r3,[sp,#4]`). Ours keeps it in r8, which adds the push/pop of r8.
Attempts (3, identical bytes): direct expression, a `manager` local, a `Character&` local.
