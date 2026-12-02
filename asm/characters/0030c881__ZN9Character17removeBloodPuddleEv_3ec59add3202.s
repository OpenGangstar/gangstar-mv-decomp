/* _ZN9Character17removeBloodPuddleEv
 * Character::removeBloodPuddle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58509
 * Address: 0x0030c881  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58509
 * Status: analysis listing
 */

0030c880 <_ZN9Character17removeBloodPuddleEv>:
  30c880:	b570      	push	{r4, r5, r6, lr}
  30c882:	4b0e      	ldr	r3, [pc, #56]	(30c8bc <_ZN9Character17removeBloodPuddleEv+0x3c>)
  30c884:	4a0e      	ldr	r2, [pc, #56]	(30c8c0 <_ZN9Character17removeBloodPuddleEv+0x40>)
  30c886:	1c04      	adds	r4, r0, #0
  30c888:	447b      	add	r3, pc
  30c88a:	589b      	ldr	r3, [r3, r2]
  30c88c:	781b      	ldrb	r3, [r3, #0]
  30c88e:	2b00      	cmp	r3, #0
  30c890:	d013      	beq.n	30c8ba <_ZN9Character17removeBloodPuddleEv+0x3a>
  30c892:	25cd      	movs	r5, #205
  30c894:	00ed      	lsls	r5, r5, #3
  30c896:	5940      	ldr	r0, [r0, r5]
  30c898:	2800      	cmp	r0, #0
  30c89a:	d00e      	beq.n	30c8ba <_ZN9Character17removeBloodPuddleEv+0x3a>
  30c89c:	6803      	ldr	r3, [r0, #0]
  30c89e:	2100      	movs	r1, #0
  30c8a0:	6c9b      	ldr	r3, [r3, #72]
  30c8a2:	4798      	blx	r3
  30c8a4:	6920      	ldr	r0, [r4, #16]
  30c8a6:	2800      	cmp	r0, #0
  30c8a8:	d003      	beq.n	30c8b2 <_ZN9Character17removeBloodPuddleEv+0x32>
  30c8aa:	6803      	ldr	r3, [r0, #0]
  30c8ac:	5961      	ldr	r1, [r4, r5]
  30c8ae:	6e1b      	ldr	r3, [r3, #96]
  30c8b0:	4798      	blx	r3
  30c8b2:	23cd      	movs	r3, #205
  30c8b4:	00db      	lsls	r3, r3, #3
  30c8b6:	2200      	movs	r2, #0
  30c8b8:	50e2      	str	r2, [r4, r3]
  30c8ba:	bd70      	pop	{r4, r5, r6, pc}
  30c8bc:	003672fc 	.word	0x003672fc
  30c8c0:	000022a8 	.word	0x000022a8
