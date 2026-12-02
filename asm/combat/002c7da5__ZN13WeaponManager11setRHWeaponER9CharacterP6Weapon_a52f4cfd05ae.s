/* _ZN13WeaponManager11setRHWeaponER9CharacterP6Weapon
 * WeaponManager::setRHWeapon(Character&, Weapon*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49792
 * Address: 0x002c7da5  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49792
 * Status: analysis listing
 */

002c7da4 <_ZN13WeaponManager11setRHWeaponER9CharacterP6Weapon>:
  2c7da4:	b510      	push	{r4, lr}
  2c7da6:	2300      	movs	r3, #0
  2c7da8:	1c04      	adds	r4, r0, #0
  2c7daa:	f7ff ffa9 	bl	2c7d00 <_ZN13WeaponManager9setWeaponER9CharacterP6Weaponb>
  2c7dae:	6020      	str	r0, [r4, #0]
  2c7db0:	bd10      	pop	{r4, pc}
