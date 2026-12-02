/* _ZN13WeaponManager25isWeaponUsableFromVehicleER9CharacterP6Weapon
 * WeaponManager::isWeaponUsableFromVehicle(Character&, Weapon*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55632
 * Address: 0x002c7b79  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55632
 * Status: analysis listing
 */

002c7b78 <_ZN13WeaponManager25isWeaponUsableFromVehicleER9CharacterP6Weapon>:
  2c7b78:	b570      	push	{r4, r5, r6, lr}
  2c7b7a:	1c15      	adds	r5, r2, #0
  2c7b7c:	680a      	ldr	r2, [r1, #0]
  2c7b7e:	2386      	movs	r3, #134
  2c7b80:	005b      	lsls	r3, r3, #1
  2c7b82:	58d3      	ldr	r3, [r2, r3]
  2c7b84:	1c08      	adds	r0, r1, #0
  2c7b86:	1c0c      	adds	r4, r1, #0
  2c7b88:	4798      	blx	r3
  2c7b8a:	f7da f889 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  2c7b8e:	283e      	cmp	r0, #62
  2c7b90:	d010      	beq.n	2c7bb4 <_ZN13WeaponManager25isWeaponUsableFromVehicleER9CharacterP6Weapon+0x3c>
  2c7b92:	6822      	ldr	r2, [r4, #0]
  2c7b94:	2386      	movs	r3, #134
  2c7b96:	005b      	lsls	r3, r3, #1
  2c7b98:	58d3      	ldr	r3, [r2, r3]
  2c7b9a:	1c20      	adds	r0, r4, #0
  2c7b9c:	4798      	blx	r3
  2c7b9e:	f7da f87f 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  2c7ba2:	283e      	cmp	r0, #62
  2c7ba4:	d004      	beq.n	2c7bb0 <_ZN13WeaponManager25isWeaponUsableFromVehicleER9CharacterP6Weapon+0x38>
  2c7ba6:	1c28      	adds	r0, r5, #0
  2c7ba8:	f7fd fcf2 	bl	2c5590 <_ZNK6Weapon5isGunEv>
  2c7bac:	2800      	cmp	r0, #0
  2c7bae:	d109      	bne.n	2c7bc4 <_ZN13WeaponManager25isWeaponUsableFromVehicleER9CharacterP6Weapon+0x4c>
  2c7bb0:	2000      	movs	r0, #0
  2c7bb2:	bd70      	pop	{r4, r5, r6, pc}
  2c7bb4:	1c28      	adds	r0, r5, #0
  2c7bb6:	f7da f873 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  2c7bba:	1c03      	adds	r3, r0, #0
  2c7bbc:	2001      	movs	r0, #1
  2c7bbe:	2b75      	cmp	r3, #117
  2c7bc0:	d1e7      	bne.n	2c7b92 <_ZN13WeaponManager25isWeaponUsableFromVehicleER9CharacterP6Weapon+0x1a>
  2c7bc2:	e7f6      	b.n	2c7bb2 <_ZN13WeaponManager25isWeaponUsableFromVehicleER9CharacterP6Weapon+0x3a>
  2c7bc4:	1c28      	adds	r0, r5, #0
  2c7bc6:	f7fd fcdf 	bl	2c5588 <_ZNK6Weapon11isTwoHandedEv>
  2c7bca:	2800      	cmp	r0, #0
  2c7bcc:	d1f0      	bne.n	2c7bb0 <_ZN13WeaponManager25isWeaponUsableFromVehicleER9CharacterP6Weapon+0x38>
  2c7bce:	1c28      	adds	r0, r5, #0
  2c7bd0:	f7fd fcd6 	bl	2c5580 <_ZNK6Weapon8isDoubleEv>
  2c7bd4:	2800      	cmp	r0, #0
  2c7bd6:	d1eb      	bne.n	2c7bb0 <_ZN13WeaponManager25isWeaponUsableFromVehicleER9CharacterP6Weapon+0x38>
  2c7bd8:	1c28      	adds	r0, r5, #0
  2c7bda:	f7fd fd01 	bl	2c55e0 <_ZNK6Weapon12isProjectileEv>
  2c7bde:	2301      	movs	r3, #1
  2c7be0:	4058      	eors	r0, r3
  2c7be2:	0600      	lsls	r0, r0, #24
  2c7be4:	0e00      	lsrs	r0, r0, #24
  2c7be6:	e7e4      	b.n	2c7bb2 <_ZN13WeaponManager25isWeaponUsableFromVehicleER9CharacterP6Weapon+0x3a>
