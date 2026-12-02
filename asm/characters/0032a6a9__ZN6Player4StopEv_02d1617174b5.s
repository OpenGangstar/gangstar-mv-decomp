/* _ZN6Player4StopEv
 * Player::Stop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48152
 * Address: 0x0032a6a9  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48152
 * Status: analysis listing
 */

0032a6a8 <_ZN6Player4StopEv>:
  32a6a8:	b510      	push	{r4, lr}
  32a6aa:	4a14      	ldr	r2, [pc, #80]	(32a6fc <_ZN6Player4StopEv+0x54>)
  32a6ac:	2300      	movs	r3, #0
  32a6ae:	1c04      	adds	r4, r0, #0
  32a6b0:	5483      	strb	r3, [r0, r2]
  32a6b2:	4a13      	ldr	r2, [pc, #76]	(32a700 <_ZN6Player4StopEv+0x58>)
  32a6b4:	5483      	strb	r3, [r0, r2]
  32a6b6:	3201      	adds	r2, #1
  32a6b8:	5483      	strb	r3, [r0, r2]
  32a6ba:	3201      	adds	r2, #1
  32a6bc:	5483      	strb	r3, [r0, r2]
  32a6be:	3a03      	subs	r2, #3
  32a6c0:	5483      	strb	r3, [r0, r2]
  32a6c2:	3a01      	subs	r2, #1
  32a6c4:	5483      	strb	r3, [r0, r2]
  32a6c6:	6802      	ldr	r2, [r0, #0]
  32a6c8:	2388      	movs	r3, #136
  32a6ca:	58d3      	ldr	r3, [r2, r3]
  32a6cc:	4798      	blx	r3
  32a6ce:	2800      	cmp	r0, #0
  32a6d0:	d00f      	beq.n	32a6f2 <_ZN6Player4StopEv+0x4a>
  32a6d2:	4b0c      	ldr	r3, [pc, #48]	(32a704 <_ZN6Player4StopEv+0x5c>)
  32a6d4:	58e0      	ldr	r0, [r4, r3]
  32a6d6:	2800      	cmp	r0, #0
  32a6d8:	d003      	beq.n	32a6e2 <_ZN6Player4StopEv+0x3a>
  32a6da:	6802      	ldr	r2, [r0, #0]
  32a6dc:	23a4      	movs	r3, #164
  32a6de:	58d3      	ldr	r3, [r2, r3]
  32a6e0:	4798      	blx	r3
  32a6e2:	4a09      	ldr	r2, [pc, #36]	(32a708 <_ZN6Player4StopEv+0x60>)
  32a6e4:	2300      	movs	r3, #0
  32a6e6:	58a1      	ldr	r1, [r4, r2]
  32a6e8:	644b      	str	r3, [r1, #68]
  32a6ea:	640b      	str	r3, [r1, #64]
  32a6ec:	58a2      	ldr	r2, [r4, r2]
  32a6ee:	6493      	str	r3, [r2, #72]
  32a6f0:	bd10      	pop	{r4, pc}
  32a6f2:	1d20      	adds	r0, r4, #4
  32a6f4:	f7ef f90c 	bl	319910 <_ZN9Character4StopEv>
  32a6f8:	e7eb      	b.n	32a6d2 <_ZN6Player4StopEv+0x2a>
  32a6fa:	46c0      	nop			(mov r8, r8)
  32a6fc:	0000071c 	.word	0x0000071c
  32a700:	0000045b 	.word	0x0000045b
  32a704:	0000055c 	.word	0x0000055c
  32a708:	00000554 	.word	0x00000554
