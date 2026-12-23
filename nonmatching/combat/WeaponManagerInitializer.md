# WeaponManager.cpp static initializer (0x2c80ec, 88 bytes)

Unit `tu-weapon-manager`. Lead only, not selected.

The initializer sets `glitch::ps::vHalf` and the three `gameloft::ai` vehicle tables, then stores
`WeaponManager* WeaponManager::s_weaponManager = WeaponManager::setup();`. With those definitions
our object has the same calls and the same `.bss` layout, but the function is 84 bytes.

The difference comes from the order of `.rodata`. Retail has both switch tables (`isMeleeWeapon`,
2 bytes, and `createWeapon`, 60 bytes) before the vehicle tables, so its first table is at anchor
+64 and needs one more instruction. Our object places the 60-byte `createWeapon` table after them,
because GCC emits `createWeapon` after the initializer. The emission order should be tried again
when the open functions of the file are present.
