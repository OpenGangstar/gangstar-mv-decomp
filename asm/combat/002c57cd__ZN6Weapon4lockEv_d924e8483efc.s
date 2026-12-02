/* _ZN6Weapon4lockEv
 * Weapon::lock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46687
 * Address: 0x002c57cd  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46687
 * Status: analysis listing
 */

002c57cc <_ZN6Weapon4lockEv>:
  2c57cc:	b570      	push	{r4, r5, r6, lr}
  2c57ce:	4b08      	ldr	r3, [pc, #32]	(2c57f0 <_ZN6Weapon4lockEv+0x24>)
  2c57d0:	4a08      	ldr	r2, [pc, #32]	(2c57f4 <_ZN6Weapon4lockEv+0x28>)
  2c57d2:	1c04      	adds	r4, r0, #0
  2c57d4:	447b      	add	r3, pc
  2c57d6:	589b      	ldr	r3, [r3, r2]
  2c57d8:	681d      	ldr	r5, [r3, #0]
  2c57da:	f7ff fea3 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c57de:	2201      	movs	r2, #1
  2c57e0:	1c01      	adds	r1, r0, #0
  2c57e2:	1c28      	adds	r0, r5, #0
  2c57e4:	f007 fda0 	bl	2cd328 <_ZN18AchievementManager12recordWeaponEib>
  2c57e8:	2201      	movs	r2, #1
  2c57ea:	23a1      	movs	r3, #161
  2c57ec:	54e2      	strb	r2, [r4, r3]
  2c57ee:	bd70      	pop	{r4, r5, r6, pc}
  2c57f0:	003ae3b0 	.word	0x003ae3b0
  2c57f4:	00000950 	.word	0x00000950
