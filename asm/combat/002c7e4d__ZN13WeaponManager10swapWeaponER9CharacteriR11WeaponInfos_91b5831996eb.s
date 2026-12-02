/* _ZN13WeaponManager10swapWeaponER9CharacteriR11WeaponInfos
 * WeaponManager::swapWeapon(Character&, int, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59956
 * Address: 0x002c7e4d  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59956
 * Status: analysis listing
 */

002c7e4c <_ZN13WeaponManager10swapWeaponER9CharacteriR11WeaponInfos>:
  2c7e4c:	b510      	push	{r4, lr}
  2c7e4e:	66da      	str	r2, [r3, #108]
  2c7e50:	1c1a      	adds	r2, r3, #0
  2c7e52:	f7ff ffaf 	bl	2c7db4 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos>
  2c7e56:	bd10      	pop	{r4, pc}
