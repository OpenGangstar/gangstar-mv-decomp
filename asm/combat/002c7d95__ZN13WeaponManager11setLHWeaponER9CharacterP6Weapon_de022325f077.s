/* _ZN13WeaponManager11setLHWeaponER9CharacterP6Weapon
 * WeaponManager::setLHWeapon(Character&, Weapon*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52255
 * Address: 0x002c7d95  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52255
 * Status: analysis listing
 */

002c7d94 <_ZN13WeaponManager11setLHWeaponER9CharacterP6Weapon>:
  2c7d94:	b510      	push	{r4, lr}
  2c7d96:	2301      	movs	r3, #1
  2c7d98:	1c04      	adds	r4, r0, #0
  2c7d9a:	f7ff ffb1 	bl	2c7d00 <_ZN13WeaponManager9setWeaponER9CharacterP6Weaponb>
  2c7d9e:	6060      	str	r0, [r4, #4]
  2c7da0:	bd10      	pop	{r4, pc}
