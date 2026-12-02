/* _ZN13WeaponManager10nextWeaponER9CharacterR11WeaponInfosi
 * WeaponManager::nextWeapon(Character&, WeaponInfos&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54145
 * Address: 0x002c7c0d  Size: 0x5e
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54145
 * Status: analysis listing
 */

002c7c0c <_ZN13WeaponManager10nextWeaponER9CharacterR11WeaponInfosi>:
  2c7c0c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c7c0e:	4657      	mov	r7, sl
  2c7c10:	4646      	mov	r6, r8
  2c7c12:	b4c0      	push	{r6, r7}
  2c7c14:	4680      	mov	r8, r0
  2c7c16:	468a      	mov	sl, r1
  2c7c18:	1c15      	adds	r5, r2, #0
  2c7c1a:	1c1f      	adds	r7, r3, #0
  2c7c1c:	6ed4      	ldr	r4, [r2, #108]
  2c7c1e:	e009      	b.n	2c7c34 <_ZN13WeaponManager10nextWeaponER9CharacterR11WeaponInfosi+0x28>
  2c7c20:	2401      	movs	r4, #1
  2c7c22:	00a6      	lsls	r6, r4, #2
  2c7c24:	59a8      	ldr	r0, [r5, r6]
  2c7c26:	f7fd fc95 	bl	2c5554 <_ZNK6Weapon8isLockedEv>
  2c7c2a:	2800      	cmp	r0, #0
  2c7c2c:	d00e      	beq.n	2c7c4c <_ZN13WeaponManager10nextWeaponER9CharacterR11WeaponInfosi+0x40>
  2c7c2e:	6eeb      	ldr	r3, [r5, #108]
  2c7c30:	429c      	cmp	r4, r3
  2c7c32:	d013      	beq.n	2c7c5c <_ZN13WeaponManager10nextWeaponER9CharacterR11WeaponInfosi+0x50>
  2c7c34:	19e4      	adds	r4, r4, r7
  2c7c36:	2c0f      	cmp	r4, #15
  2c7c38:	dcf2      	bgt.n	2c7c20 <_ZN13WeaponManager10nextWeaponER9CharacterR11WeaponInfosi+0x14>
  2c7c3a:	2c00      	cmp	r4, #0
  2c7c3c:	dcf1      	bgt.n	2c7c22 <_ZN13WeaponManager10nextWeaponER9CharacterR11WeaponInfosi+0x16>
  2c7c3e:	240f      	movs	r4, #15
  2c7c40:	00a6      	lsls	r6, r4, #2
  2c7c42:	59a8      	ldr	r0, [r5, r6]
  2c7c44:	f7fd fc86 	bl	2c5554 <_ZNK6Weapon8isLockedEv>
  2c7c48:	2800      	cmp	r0, #0
  2c7c4a:	d1f0      	bne.n	2c7c2e <_ZN13WeaponManager10nextWeaponER9CharacterR11WeaponInfosi+0x22>
  2c7c4c:	59aa      	ldr	r2, [r5, r6]
  2c7c4e:	4640      	mov	r0, r8
  2c7c50:	4651      	mov	r1, sl
  2c7c52:	f7ff ffc9 	bl	2c7be8 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  2c7c56:	2800      	cmp	r0, #0
  2c7c58:	d0e9      	beq.n	2c7c2e <_ZN13WeaponManager10nextWeaponER9CharacterR11WeaponInfosi+0x22>
  2c7c5a:	66ec      	str	r4, [r5, #108]
  2c7c5c:	59a8      	ldr	r0, [r5, r6]
  2c7c5e:	f7fd fc61 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c7c62:	bc0c      	pop	{r2, r3}
  2c7c64:	4690      	mov	r8, r2
  2c7c66:	469a      	mov	sl, r3
  2c7c68:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
