/* _ZN11Persistence9SeekBlockEi
 * Persistence::SeekBlock(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47714
 * Address: 0x002ca7a1  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47714
 * Status: analysis listing
 */

002ca7a0 <_ZN11Persistence9SeekBlockEi>:
  2ca7a0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ca7a2:	4647      	mov	r7, r8
  2ca7a4:	b480      	push	{r7}
  2ca7a6:	4b16      	ldr	r3, [pc, #88]	(2ca800 <_ZN11Persistence9SeekBlockEi+0x60>)
  2ca7a8:	6842      	ldr	r2, [r0, #4]
  2ca7aa:	b084      	sub	sp, #16
  2ca7ac:	447b      	add	r3, pc
  2ca7ae:	1c06      	adds	r6, r0, #0
  2ca7b0:	4688      	mov	r8, r1
  2ca7b2:	2a00      	cmp	r2, #0
  2ca7b4:	d01d      	beq.n	2ca7f2 <_ZN11Persistence9SeekBlockEi+0x52>
  2ca7b6:	7912      	ldrb	r2, [r2, #4]
  2ca7b8:	2a00      	cmp	r2, #0
  2ca7ba:	d01a      	beq.n	2ca7f2 <_ZN11Persistence9SeekBlockEi+0x52>
  2ca7bc:	4a11      	ldr	r2, [pc, #68]	(2ca804 <_ZN11Persistence9SeekBlockEi+0x64>)
  2ca7be:	ac01      	add	r4, sp, #4
  2ca7c0:	589a      	ldr	r2, [r3, r2]
  2ca7c2:	3208      	adds	r2, #8
  2ca7c4:	9201      	str	r2, [sp, #4]
  2ca7c6:	e00d      	b.n	2ca7e4 <_ZN11Persistence9SeekBlockEi+0x44>
  2ca7c8:	6863      	ldr	r3, [r4, #4]
  2ca7ca:	4543      	cmp	r3, r8
  2ca7cc:	d016      	beq.n	2ca7fc <_ZN11Persistence9SeekBlockEi+0x5c>
  2ca7ce:	6875      	ldr	r5, [r6, #4]
  2ca7d0:	1c20      	adds	r0, r4, #0
  2ca7d2:	682b      	ldr	r3, [r5, #0]
  2ca7d4:	695f      	ldr	r7, [r3, #20]
  2ca7d6:	f7ff ff43 	bl	2ca660 <_ZNK11Persistence5Block4SizeEv>
  2ca7da:	68a3      	ldr	r3, [r4, #8]
  2ca7dc:	2201      	movs	r2, #1
  2ca7de:	18c1      	adds	r1, r0, r3
  2ca7e0:	1c28      	adds	r0, r5, #0
  2ca7e2:	47b8      	blx	r7
  2ca7e4:	1c30      	adds	r0, r6, #0
  2ca7e6:	1c21      	adds	r1, r4, #0
  2ca7e8:	f7ff ff90 	bl	2ca70c <_ZN11Persistence9PeekBlockERNS_5BlockE>
  2ca7ec:	2800      	cmp	r0, #0
  2ca7ee:	d1eb      	bne.n	2ca7c8 <_ZN11Persistence9SeekBlockEi+0x28>
  2ca7f0:	e000      	b.n	2ca7f4 <_ZN11Persistence9SeekBlockEi+0x54>
  2ca7f2:	2000      	movs	r0, #0
  2ca7f4:	b004      	add	sp, #16
  2ca7f6:	bc04      	pop	{r2}
  2ca7f8:	4690      	mov	r8, r2
  2ca7fa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ca7fc:	2001      	movs	r0, #1
  2ca7fe:	e7f9      	b.n	2ca7f4 <_ZN11Persistence9SeekBlockEi+0x54>
  2ca800:	003a93d8 	.word	0x003a93d8
  2ca804:	00002d38 	.word	0x00002d38
