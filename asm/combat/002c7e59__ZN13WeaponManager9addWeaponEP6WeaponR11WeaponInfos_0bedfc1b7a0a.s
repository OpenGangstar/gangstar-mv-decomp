/* _ZN13WeaponManager9addWeaponEP6WeaponR11WeaponInfos
 * WeaponManager::addWeapon(Weapon*, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61603
 * Address: 0x002c7e59  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61603
 * Status: analysis listing
 */

002c7e58 <_ZN13WeaponManager9addWeaponEP6WeaponR11WeaponInfos>:
  2c7e58:	b570      	push	{r4, r5, r6, lr}
  2c7e5a:	1c08      	adds	r0, r1, #0
  2c7e5c:	1c15      	adds	r5, r2, #0
  2c7e5e:	1c0c      	adds	r4, r1, #0
  2c7e60:	f7fd fb60 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c7e64:	0080      	lsls	r0, r0, #2
  2c7e66:	5943      	ldr	r3, [r0, r5]
  2c7e68:	2b00      	cmp	r3, #0
  2c7e6a:	d010      	beq.n	2c7e8e <_ZN13WeaponManager9addWeaponEP6WeaponR11WeaponInfos+0x36>
  2c7e6c:	1c20      	adds	r0, r4, #0
  2c7e6e:	f7fd fb59 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c7e72:	0080      	lsls	r0, r0, #2
  2c7e74:	5945      	ldr	r5, [r0, r5]
  2c7e76:	1c28      	adds	r0, r5, #0
  2c7e78:	f7fd fb58 	bl	2c552c <_ZNK6Weapon11getClipSizeEv>
  2c7e7c:	1c06      	adds	r6, r0, #0
  2c7e7e:	1c20      	adds	r0, r4, #0
  2c7e80:	f7fd fb54 	bl	2c552c <_ZNK6Weapon11getClipSizeEv>
  2c7e84:	1981      	adds	r1, r0, r6
  2c7e86:	1c28      	adds	r0, r5, #0
  2c7e88:	f7fd fb68 	bl	2c555c <_ZN6Weapon11setClipSizeEi>
  2c7e8c:	bd70      	pop	{r4, r5, r6, pc}
  2c7e8e:	1c20      	adds	r0, r4, #0
  2c7e90:	f7fd fb48 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c7e94:	0080      	lsls	r0, r0, #2
  2c7e96:	5144      	str	r4, [r0, r5]
  2c7e98:	e7f8      	b.n	2c7e8c <_ZN13WeaponManager9addWeaponEP6WeaponR11WeaponInfos+0x34>
