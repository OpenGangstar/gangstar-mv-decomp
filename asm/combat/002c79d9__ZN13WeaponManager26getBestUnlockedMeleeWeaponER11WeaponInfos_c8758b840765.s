/* _ZN13WeaponManager26getBestUnlockedMeleeWeaponER11WeaponInfos
 * WeaponManager::getBestUnlockedMeleeWeapon(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63380
 * Address: 0x002c79d9  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63380
 * Status: analysis listing
 */

002c79d8 <_ZN13WeaponManager26getBestUnlockedMeleeWeaponER11WeaponInfos>:
  2c79d8:	b510      	push	{r4, lr}
  2c79da:	6888      	ldr	r0, [r1, #8]
  2c79dc:	f7fd fdba 	bl	2c5554 <_ZNK6Weapon8isLockedEv>
  2c79e0:	1e43      	subs	r3, r0, #1
  2c79e2:	4198      	sbcs	r0, r3
  2c79e4:	3001      	adds	r0, #1
  2c79e6:	bd10      	pop	{r4, pc}
