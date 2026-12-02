/* _ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos
 * WeaponManager::unlockAllWeapons(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61743
 * Address: 0x002c7f09  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61743
 * Status: analysis listing
 */

002c7f08 <_ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos>:
  2c7f08:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c7f0a:	4647      	mov	r7, r8
  2c7f0c:	b480      	push	{r7}
  2c7f0e:	1c0d      	adds	r5, r1, #0
  2c7f10:	2301      	movs	r3, #1
  2c7f12:	1c0e      	adds	r6, r1, #0
  2c7f14:	1c0c      	adds	r4, r1, #0
  2c7f16:	353c      	adds	r5, #60
  2c7f18:	2770      	movs	r7, #112
  2c7f1a:	4698      	mov	r8, r3
  2c7f1c:	6860      	ldr	r0, [r4, #4]
  2c7f1e:	f7fd fb01 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c7f22:	2804      	cmp	r0, #4
  2c7f24:	d009      	beq.n	2c7f3a <_ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos+0x32>
  2c7f26:	6860      	ldr	r0, [r4, #4]
  2c7f28:	f7fd fb14 	bl	2c5554 <_ZNK6Weapon8isLockedEv>
  2c7f2c:	2800      	cmp	r0, #0
  2c7f2e:	d004      	beq.n	2c7f3a <_ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos+0x32>
  2c7f30:	6860      	ldr	r0, [r4, #4]
  2c7f32:	f7fd fc35 	bl	2c57a0 <_ZN6Weapon6unlockEv>
  2c7f36:	4643      	mov	r3, r8
  2c7f38:	55f3      	strb	r3, [r6, r7]
  2c7f3a:	3404      	adds	r4, #4
  2c7f3c:	42ac      	cmp	r4, r5
  2c7f3e:	d1ed      	bne.n	2c7f1c <_ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos+0x14>
  2c7f40:	bc04      	pop	{r2}
  2c7f42:	4690      	mov	r8, r2
  2c7f44:	bdf0      	pop	{r4, r5, r6, r7, pc}
