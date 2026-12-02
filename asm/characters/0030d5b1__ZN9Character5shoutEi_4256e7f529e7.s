/* _ZN9Character5shoutEi
 * Character::shout(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57707
 * Address: 0x0030d5b1  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57707
 * Status: analysis listing
 */

0030d5b0 <_ZN9Character5shoutEi>:
  30d5b0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  30d5b2:	1c04      	adds	r4, r0, #0
  30d5b4:	1c0f      	adds	r7, r1, #0
  30d5b6:	f774 ff27 	bl	282408 <_ZN11Application11GetInstanceEv>
  30d5ba:	4b0b      	ldr	r3, [pc, #44]	(30d5e8 <_ZN9Character5shoutEi+0x38>)
  30d5bc:	4d0b      	ldr	r5, [pc, #44]	(30d5ec <_ZN9Character5shoutEi+0x3c>)
  30d5be:	58c3      	ldr	r3, [r0, r3]
  30d5c0:	6a18      	ldr	r0, [r3, #32]
  30d5c2:	6803      	ldr	r3, [r0, #0]
  30d5c4:	691b      	ldr	r3, [r3, #16]
  30d5c6:	4798      	blx	r3
  30d5c8:	5963      	ldr	r3, [r4, r5]
  30d5ca:	22fa      	movs	r2, #250
  30d5cc:	00d2      	lsls	r2, r2, #3
  30d5ce:	1c06      	adds	r6, r0, #0
  30d5d0:	189b      	adds	r3, r3, r2
  30d5d2:	2000      	movs	r0, #0
  30d5d4:	429e      	cmp	r6, r3
  30d5d6:	d306      	bcc.n	30d5e6 <_ZN9Character5shoutEi+0x36>
  30d5d8:	6822      	ldr	r2, [r4, #0]
  30d5da:	23cc      	movs	r3, #204
  30d5dc:	1c20      	adds	r0, r4, #0
  30d5de:	58d3      	ldr	r3, [r2, r3]
  30d5e0:	1c39      	adds	r1, r7, #0
  30d5e2:	4798      	blx	r3
  30d5e4:	5166      	str	r6, [r4, r5]
  30d5e6:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  30d5e8:	000179bc 	.word	0x000179bc
  30d5ec:	0000069c 	.word	0x0000069c
