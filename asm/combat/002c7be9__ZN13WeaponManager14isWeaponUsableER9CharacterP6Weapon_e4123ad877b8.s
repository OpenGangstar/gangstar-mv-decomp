/* _ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon
 * WeaponManager::isWeaponUsable(Character&, Weapon*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59614
 * Address: 0x002c7be9  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59614
 * Status: analysis listing
 */

002c7be8 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>:
  2c7be8:	b570      	push	{r4, r5, r6, lr}
  2c7bea:	1c06      	adds	r6, r0, #0
  2c7bec:	1c08      	adds	r0, r1, #0
  2c7bee:	1c0c      	adds	r4, r1, #0
  2c7bf0:	1c15      	adds	r5, r2, #0
  2c7bf2:	f7c6 fdad 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2c7bf6:	1c03      	adds	r3, r0, #0
  2c7bf8:	2001      	movs	r0, #1
  2c7bfa:	2b00      	cmp	r3, #0
  2c7bfc:	d004      	beq.n	2c7c08 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon+0x20>
  2c7bfe:	1c30      	adds	r0, r6, #0
  2c7c00:	1c21      	adds	r1, r4, #0
  2c7c02:	1c2a      	adds	r2, r5, #0
  2c7c04:	f7ff ffb8 	bl	2c7b78 <_ZN13WeaponManager25isWeaponUsableFromVehicleER9CharacterP6Weapon>
  2c7c08:	bd70      	pop	{r4, r5, r6, pc}
