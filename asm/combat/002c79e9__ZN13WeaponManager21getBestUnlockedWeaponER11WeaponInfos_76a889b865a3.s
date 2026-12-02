/* _ZN13WeaponManager21getBestUnlockedWeaponER11WeaponInfos
 * WeaponManager::getBestUnlockedWeapon(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59514
 * Address: 0x002c79e9  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59514
 * Status: analysis listing
 */

002c79e8 <_ZN13WeaponManager21getBestUnlockedWeaponER11WeaponInfos>:
  2c79e8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c79ea:	4647      	mov	r7, r8
  2c79ec:	b480      	push	{r7}
  2c79ee:	4680      	mov	r8, r0
  2c79f0:	1c0e      	adds	r6, r1, #0
  2c79f2:	240f      	movs	r4, #15
  2c79f4:	250e      	movs	r5, #14
  2c79f6:	2701      	movs	r7, #1
  2c79f8:	e001      	b.n	2c79fe <_ZN13WeaponManager21getBestUnlockedWeaponER11WeaponInfos+0x16>
  2c79fa:	3d01      	subs	r5, #1
  2c79fc:	3c01      	subs	r4, #1
  2c79fe:	00a3      	lsls	r3, r4, #2
  2c7a00:	58f0      	ldr	r0, [r6, r3]
  2c7a02:	f7fd fda7 	bl	2c5554 <_ZNK6Weapon8isLockedEv>
  2c7a06:	2800      	cmp	r0, #0
  2c7a08:	d109      	bne.n	2c7a1e <_ZN13WeaponManager21getBestUnlockedWeaponER11WeaponInfos+0x36>
  2c7a0a:	2c0f      	cmp	r4, #15
  2c7a0c:	d0f5      	beq.n	2c79fa <_ZN13WeaponManager21getBestUnlockedWeaponER11WeaponInfos+0x12>
  2c7a0e:	4640      	mov	r0, r8
  2c7a10:	1c21      	adds	r1, r4, #0
  2c7a12:	1c3a      	adds	r2, r7, #0
  2c7a14:	f7ff ffb0 	bl	2c7978 <_ZN13WeaponManager12isBetterThanEii>
  2c7a18:	2800      	cmp	r0, #0
  2c7a1a:	d000      	beq.n	2c7a1e <_ZN13WeaponManager21getBestUnlockedWeaponER11WeaponInfos+0x36>
  2c7a1c:	1c27      	adds	r7, r4, #0
  2c7a1e:	2d00      	cmp	r5, #0
  2c7a20:	dceb      	bgt.n	2c79fa <_ZN13WeaponManager21getBestUnlockedWeaponER11WeaponInfos+0x12>
  2c7a22:	1c38      	adds	r0, r7, #0
  2c7a24:	bc04      	pop	{r2}
  2c7a26:	4690      	mov	r8, r2
  2c7a28:	bdf0      	pop	{r4, r5, r6, r7, pc}
