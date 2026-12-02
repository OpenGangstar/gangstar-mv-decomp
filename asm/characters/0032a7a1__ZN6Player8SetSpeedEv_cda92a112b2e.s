/* _ZN6Player8SetSpeedEv
 * Player::SetSpeed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60068
 * Address: 0x0032a7a1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60068
 * Status: analysis listing
 */

0032a7a0 <_ZN6Player8SetSpeedEv>:
  32a7a0:	b570      	push	{r4, r5, r6, lr}
  32a7a2:	1c04      	adds	r4, r0, #0
  32a7a4:	6863      	ldr	r3, [r4, #4]
  32a7a6:	3004      	adds	r0, #4
  32a7a8:	6fdb      	ldr	r3, [r3, #124]
  32a7aa:	4798      	blx	r3
  32a7ac:	6c01      	ldr	r1, [r0, #64]
  32a7ae:	6c45      	ldr	r5, [r0, #68]
  32a7b0:	1c08      	adds	r0, r1, #0
  32a7b2:	f754 ecec 	blx	27f18c <_stack+0x1ff18c>
  32a7b6:	1c29      	adds	r1, r5, #0
  32a7b8:	1c06      	adds	r6, r0, #0
  32a7ba:	1c28      	adds	r0, r5, #0
  32a7bc:	f754 ece6 	blx	27f18c <_stack+0x1ff18c>
  32a7c0:	1c01      	adds	r1, r0, #0
  32a7c2:	1c30      	adds	r0, r6, #0
  32a7c4:	f754 ec0a 	blx	27efdc <_stack+0x1fefdc>
  32a7c8:	f753 ef76 	blx	27e6b8 <_stack+0x1fe6b8>
  32a7cc:	4b01      	ldr	r3, [pc, #4]	(32a7d4 <_ZN6Player8SetSpeedEv+0x34>)
  32a7ce:	50e0      	str	r0, [r4, r3]
  32a7d0:	bd70      	pop	{r4, r5, r6, pc}
  32a7d2:	46c0      	nop			(mov r8, r8)
  32a7d4:	00000744 	.word	0x00000744
