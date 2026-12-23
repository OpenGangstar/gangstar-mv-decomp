# Player::die(bool, bool) (0x32b5c0, 148 B) + _ZThn4_ thunk (0x32b5ac) - nonmatching

miami_got_generic_v1 candidate. Globals: WeaponManager::s_weaponManager, Player::s_player,
CHudManager::s_hudManager. Calls: WeaponManager::lockWeapon, Application::GetInstance,
CControlManager::exitSniping, Character::die, Character::isCurrentPlayer, CHudManager::hide.
The thunk matches. The body is 152 vs 148 B and has the same issue as Player::setWeapon (see
PlayerSetWeapon.md): retail spills the loaded s_weaponManager across the
`s_player->getWeaponInfos()` vt+144 call to `[sp,#4]`. Ours keeps it in r8 (an extra push/pop).
Attempts: 2 (direct form; the same body inside the `tu-player` unit, also 152 B, with the manager in
r6 and the second flag in r8). The three setWeapon variants already showed that local or
reference forms do not change this allocation.
