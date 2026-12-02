/* _ZN16PhysicAttributes10CleanWorldEv
 * PhysicAttributes::CleanWorld()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56016
 * Address: 0x002a5675  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56016
 * Status: analysis listing
 */

002a5674 <_ZN16PhysicAttributes10CleanWorldEv>:
  2a5674:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2a5676:	4c2d      	ldr	r4, [pc, #180]	(2a572c <_ZN16PhysicAttributes10CleanWorldEv+0xb8>)
  2a5678:	4d2d      	ldr	r5, [pc, #180]	(2a5730 <_ZN16PhysicAttributes10CleanWorldEv+0xbc>)
  2a567a:	447c      	add	r4, pc
  2a567c:	5963      	ldr	r3, [r4, r5]
  2a567e:	6818      	ldr	r0, [r3, #0]
  2a5680:	2800      	cmp	r0, #0
  2a5682:	d002      	beq.n	2a568a <_ZN16PhysicAttributes10CleanWorldEv+0x16>
  2a5684:	6803      	ldr	r3, [r0, #0]
  2a5686:	685b      	ldr	r3, [r3, #4]
  2a5688:	4798      	blx	r3
  2a568a:	5963      	ldr	r3, [r4, r5]
  2a568c:	4d29      	ldr	r5, [pc, #164]	(2a5734 <_ZN16PhysicAttributes10CleanWorldEv+0xc0>)
  2a568e:	2200      	movs	r2, #0
  2a5690:	601a      	str	r2, [r3, #0]
  2a5692:	5963      	ldr	r3, [r4, r5]
  2a5694:	6818      	ldr	r0, [r3, #0]
  2a5696:	2800      	cmp	r0, #0
  2a5698:	d002      	beq.n	2a56a0 <_ZN16PhysicAttributes10CleanWorldEv+0x2c>
  2a569a:	6803      	ldr	r3, [r0, #0]
  2a569c:	685b      	ldr	r3, [r3, #4]
  2a569e:	4798      	blx	r3
  2a56a0:	5963      	ldr	r3, [r4, r5]
  2a56a2:	4d25      	ldr	r5, [pc, #148]	(2a5738 <_ZN16PhysicAttributes10CleanWorldEv+0xc4>)
  2a56a4:	2200      	movs	r2, #0
  2a56a6:	601a      	str	r2, [r3, #0]
  2a56a8:	5963      	ldr	r3, [r4, r5]
  2a56aa:	6818      	ldr	r0, [r3, #0]
  2a56ac:	2800      	cmp	r0, #0
  2a56ae:	d002      	beq.n	2a56b6 <_ZN16PhysicAttributes10CleanWorldEv+0x42>
  2a56b0:	6803      	ldr	r3, [r0, #0]
  2a56b2:	685b      	ldr	r3, [r3, #4]
  2a56b4:	4798      	blx	r3
  2a56b6:	5963      	ldr	r3, [r4, r5]
  2a56b8:	2700      	movs	r7, #0
  2a56ba:	601f      	str	r7, [r3, #0]
  2a56bc:	4b1f      	ldr	r3, [pc, #124]	(2a573c <_ZN16PhysicAttributes10CleanWorldEv+0xc8>)
  2a56be:	58e6      	ldr	r6, [r4, r3]
  2a56c0:	6835      	ldr	r5, [r6, #0]
  2a56c2:	2d00      	cmp	r5, #0
  2a56c4:	d006      	beq.n	2a56d4 <_ZN16PhysicAttributes10CleanWorldEv+0x60>
  2a56c6:	1c28      	adds	r0, r5, #0
  2a56c8:	f2c7 fad6 	bl	56cc78 <_ZN7b2WorldD1Ev>
  2a56cc:	1c28      	adds	r0, r5, #0
  2a56ce:	f7db fea9 	bl	281424 <_ZdlPv>
  2a56d2:	6037      	str	r7, [r6, #0]
  2a56d4:	4b1a      	ldr	r3, [pc, #104]	(2a5740 <_ZN16PhysicAttributes10CleanWorldEv+0xcc>)
  2a56d6:	2200      	movs	r2, #0
  2a56d8:	58e1      	ldr	r1, [r4, r3]
  2a56da:	1c0b      	adds	r3, r1, #0
  2a56dc:	c304      	stmia	r3!, {r2}
  2a56de:	3304      	adds	r3, #4
  2a56e0:	c304      	stmia	r3!, {r2}
  2a56e2:	c304      	stmia	r3!, {r2}
  2a56e4:	c304      	stmia	r3!, {r2}
  2a56e6:	c304      	stmia	r3!, {r2}
  2a56e8:	c304      	stmia	r3!, {r2}
  2a56ea:	c304      	stmia	r3!, {r2}
  2a56ec:	c304      	stmia	r3!, {r2}
  2a56ee:	c304      	stmia	r3!, {r2}
  2a56f0:	c304      	stmia	r3!, {r2}
  2a56f2:	c304      	stmia	r3!, {r2}
  2a56f4:	801a      	strh	r2, [r3, #0]
  2a56f6:	4b13      	ldr	r3, [pc, #76]	(2a5744 <_ZN16PhysicAttributes10CleanWorldEv+0xd0>)
  2a56f8:	604a      	str	r2, [r1, #4]
  2a56fa:	58e4      	ldr	r4, [r4, r3]
  2a56fc:	1c20      	adds	r0, r4, #0
  2a56fe:	f7fd ff41 	bl	2a3584 <_ZN16DestructibleInfo6DeinitEv>
  2a5702:	2399      	movs	r3, #153
  2a5704:	011b      	lsls	r3, r3, #4
  2a5706:	18e0      	adds	r0, r4, r3
  2a5708:	f7fd ff3c 	bl	2a3584 <_ZN16DestructibleInfo6DeinitEv>
  2a570c:	2399      	movs	r3, #153
  2a570e:	015b      	lsls	r3, r3, #5
  2a5710:	18e0      	adds	r0, r4, r3
  2a5712:	f7fd ff37 	bl	2a3584 <_ZN16DestructibleInfo6DeinitEv>
  2a5716:	4b0c      	ldr	r3, [pc, #48]	(2a5748 <_ZN16PhysicAttributes10CleanWorldEv+0xd4>)
  2a5718:	18e0      	adds	r0, r4, r3
  2a571a:	f7fd ff33 	bl	2a3584 <_ZN16DestructibleInfo6DeinitEv>
  2a571e:	2399      	movs	r3, #153
  2a5720:	019b      	lsls	r3, r3, #6
  2a5722:	18e0      	adds	r0, r4, r3
  2a5724:	f7fd ff2e 	bl	2a3584 <_ZN16DestructibleInfo6DeinitEv>
  2a5728:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2a572a:	46c0      	nop			(mov r8, r8)
  2a572c:	003ce50a 	.word	0x003ce50a
  2a5730:	000005e0 	.word	0x000005e0
  2a5734:	0000346c 	.word	0x0000346c
  2a5738:	00001110 	.word	0x00001110
  2a573c:	000012ac 	.word	0x000012ac
  2a5740:	00002d00 	.word	0x00002d00
  2a5744:	00000800 	.word	0x00000800
  2a5748:	00001cb0 	.word	0x00001cb0
