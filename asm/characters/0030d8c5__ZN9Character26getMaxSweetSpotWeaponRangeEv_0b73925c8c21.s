/* _ZN9Character26getMaxSweetSpotWeaponRangeEv
 * Character::getMaxSweetSpotWeaponRange()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69808
 * Address: 0x0030d8c5  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69808
 * Status: analysis listing
 */

0030d8c4 <_ZN9Character26getMaxSweetSpotWeaponRangeEv>:
  30d8c4:	b570      	push	{r4, r5, r6, lr}
  30d8c6:	6803      	ldr	r3, [r0, #0]
  30d8c8:	259e      	movs	r5, #158
  30d8ca:	006d      	lsls	r5, r5, #1
  30d8cc:	595b      	ldr	r3, [r3, r5]
  30d8ce:	1c04      	adds	r4, r0, #0
  30d8d0:	4798      	blx	r3
  30d8d2:	2800      	cmp	r0, #0
  30d8d4:	d00c      	beq.n	30d8f0 <_ZN9Character26getMaxSweetSpotWeaponRangeEv+0x2c>
  30d8d6:	6823      	ldr	r3, [r4, #0]
  30d8d8:	1c20      	adds	r0, r4, #0
  30d8da:	595b      	ldr	r3, [r3, r5]
  30d8dc:	4798      	blx	r3
  30d8de:	f7b7 fe2b 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  30d8e2:	f771 ea56 	blx	27ed90 <_stack+0x1fed90>
  30d8e6:	4b03      	ldr	r3, [pc, #12]	(30d8f4 <_ZN9Character26getMaxSweetSpotWeaponRangeEv+0x30>)
  30d8e8:	58e1      	ldr	r1, [r4, r3]
  30d8ea:	f771 ec50 	blx	27f18c <_stack+0x1ff18c>
  30d8ee:	bd70      	pop	{r4, r5, r6, pc}
  30d8f0:	2000      	movs	r0, #0
  30d8f2:	e7fc      	b.n	30d8ee <_ZN9Character26getMaxSweetSpotWeaponRangeEv+0x2a>
  30d8f4:	000006d4 	.word	0x000006d4
