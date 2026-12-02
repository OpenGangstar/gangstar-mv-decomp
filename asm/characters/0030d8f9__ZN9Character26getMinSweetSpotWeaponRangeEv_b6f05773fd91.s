/* _ZN9Character26getMinSweetSpotWeaponRangeEv
 * Character::getMinSweetSpotWeaponRange()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50048
 * Address: 0x0030d8f9  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50048
 * Status: analysis listing
 */

0030d8f8 <_ZN9Character26getMinSweetSpotWeaponRangeEv>:
  30d8f8:	b570      	push	{r4, r5, r6, lr}
  30d8fa:	6803      	ldr	r3, [r0, #0]
  30d8fc:	259e      	movs	r5, #158
  30d8fe:	006d      	lsls	r5, r5, #1
  30d900:	595b      	ldr	r3, [r3, r5]
  30d902:	1c04      	adds	r4, r0, #0
  30d904:	4798      	blx	r3
  30d906:	2800      	cmp	r0, #0
  30d908:	d00d      	beq.n	30d926 <_ZN9Character26getMinSweetSpotWeaponRangeEv+0x2e>
  30d90a:	6823      	ldr	r3, [r4, #0]
  30d90c:	1c20      	adds	r0, r4, #0
  30d90e:	595b      	ldr	r3, [r3, r5]
  30d910:	4798      	blx	r3
  30d912:	f7b7 fe11 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  30d916:	f771 ea3c 	blx	27ed90 <_stack+0x1fed90>
  30d91a:	23da      	movs	r3, #218
  30d91c:	00db      	lsls	r3, r3, #3
  30d91e:	58e1      	ldr	r1, [r4, r3]
  30d920:	f771 ec34 	blx	27f18c <_stack+0x1ff18c>
  30d924:	bd70      	pop	{r4, r5, r6, pc}
  30d926:	2000      	movs	r0, #0
  30d928:	e7fc      	b.n	30d924 <_ZN9Character26getMinSweetSpotWeaponRangeEv+0x2c>
