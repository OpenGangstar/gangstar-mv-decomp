/* _ZN13WeaponManager12isBareHandedEv
 * WeaponManager::isBareHanded()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47604
 * Address: 0x002c7991  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47604
 * Status: analysis listing
 */

002c7990 <_ZN13WeaponManager12isBareHandedEv>:
  2c7990:	b570      	push	{r4, r5, r6, lr}
  2c7992:	4b0f      	ldr	r3, [pc, #60]	(2c79d0 <_ZN13WeaponManager12isBareHandedEv+0x40>)
  2c7994:	4a0f      	ldr	r2, [pc, #60]	(2c79d4 <_ZN13WeaponManager12isBareHandedEv+0x44>)
  2c7996:	447b      	add	r3, pc
  2c7998:	589b      	ldr	r3, [r3, r2]
  2c799a:	6818      	ldr	r0, [r3, #0]
  2c799c:	2390      	movs	r3, #144
  2c799e:	6802      	ldr	r2, [r0, #0]
  2c79a0:	58d3      	ldr	r3, [r2, r3]
  2c79a2:	4798      	blx	r3
  2c79a4:	2800      	cmp	r0, #0
  2c79a6:	d010      	beq.n	2c79ca <_ZN13WeaponManager12isBareHandedEv+0x3a>
  2c79a8:	1c04      	adds	r4, r0, #0
  2c79aa:	2501      	movs	r5, #1
  2c79ac:	6860      	ldr	r0, [r4, #4]
  2c79ae:	f7fd fdb9 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c79b2:	2801      	cmp	r0, #1
  2c79b4:	d005      	beq.n	2c79c2 <_ZN13WeaponManager12isBareHandedEv+0x32>
  2c79b6:	6860      	ldr	r0, [r4, #4]
  2c79b8:	f7fd fdcc 	bl	2c5554 <_ZNK6Weapon8isLockedEv>
  2c79bc:	2800      	cmp	r0, #0
  2c79be:	d100      	bne.n	2c79c2 <_ZN13WeaponManager12isBareHandedEv+0x32>
  2c79c0:	bd70      	pop	{r4, r5, r6, pc}
  2c79c2:	3501      	adds	r5, #1
  2c79c4:	3404      	adds	r4, #4
  2c79c6:	2d10      	cmp	r5, #16
  2c79c8:	d1f0      	bne.n	2c79ac <_ZN13WeaponManager12isBareHandedEv+0x1c>
  2c79ca:	2001      	movs	r0, #1
  2c79cc:	e7f8      	b.n	2c79c0 <_ZN13WeaponManager12isBareHandedEv+0x30>
  2c79ce:	46c0      	nop			(mov r8, r8)
  2c79d0:	003ac1ee 	.word	0x003ac1ee
  2c79d4:	00002844 	.word	0x00002844
