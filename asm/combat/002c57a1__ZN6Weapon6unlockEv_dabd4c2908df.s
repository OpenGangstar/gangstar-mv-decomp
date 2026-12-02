/* _ZN6Weapon6unlockEv
 * Weapon::unlock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58209
 * Address: 0x002c57a1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58209
 * Status: analysis listing
 */

002c57a0 <_ZN6Weapon6unlockEv>:
  2c57a0:	b570      	push	{r4, r5, r6, lr}
  2c57a2:	4b08      	ldr	r3, [pc, #32]	(2c57c4 <_ZN6Weapon6unlockEv+0x24>)
  2c57a4:	4a08      	ldr	r2, [pc, #32]	(2c57c8 <_ZN6Weapon6unlockEv+0x28>)
  2c57a6:	1c04      	adds	r4, r0, #0
  2c57a8:	447b      	add	r3, pc
  2c57aa:	589b      	ldr	r3, [r3, r2]
  2c57ac:	681d      	ldr	r5, [r3, #0]
  2c57ae:	f7ff feb9 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c57b2:	2200      	movs	r2, #0
  2c57b4:	1c01      	adds	r1, r0, #0
  2c57b6:	1c28      	adds	r0, r5, #0
  2c57b8:	f007 fdb6 	bl	2cd328 <_ZN18AchievementManager12recordWeaponEib>
  2c57bc:	2200      	movs	r2, #0
  2c57be:	23a1      	movs	r3, #161
  2c57c0:	54e2      	strb	r2, [r4, r3]
  2c57c2:	bd70      	pop	{r4, r5, r6, pc}
  2c57c4:	003ae3dc 	.word	0x003ae3dc
  2c57c8:	00000950 	.word	0x00000950
