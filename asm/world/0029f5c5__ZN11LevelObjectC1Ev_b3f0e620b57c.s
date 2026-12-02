/* _ZN11LevelObjectC1Ev
 * LevelObject::LevelObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71882
 * Address: 0x0029f5c5  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71882
 * Status: analysis listing
 */

0029f5c4 <_ZN11LevelObjectC1Ev>:
  29f5c4:	b570      	push	{r4, r5, r6, lr}
  29f5c6:	4b11      	ldr	r3, [pc, #68]	(29f60c <_ZN11LevelObjectC1Ev+0x48>)
  29f5c8:	4a11      	ldr	r2, [pc, #68]	(29f610 <_ZN11LevelObjectC1Ev+0x4c>)
  29f5ca:	2501      	movs	r5, #1
  29f5cc:	447b      	add	r3, pc
  29f5ce:	589a      	ldr	r2, [r3, r2]
  29f5d0:	426d      	negs	r5, r5
  29f5d2:	2300      	movs	r3, #0
  29f5d4:	3208      	adds	r2, #8
  29f5d6:	6002      	str	r2, [r0, #0]
  29f5d8:	2224      	movs	r2, #36
  29f5da:	5485      	strb	r5, [r0, r2]
  29f5dc:	2225      	movs	r2, #37
  29f5de:	5485      	strb	r5, [r0, r2]
  29f5e0:	2226      	movs	r2, #38
  29f5e2:	5485      	strb	r5, [r0, r2]
  29f5e4:	1c04      	adds	r4, r0, #0
  29f5e6:	8083      	strh	r3, [r0, #4]
  29f5e8:	6083      	str	r3, [r0, #8]
  29f5ea:	60c3      	str	r3, [r0, #12]
  29f5ec:	6103      	str	r3, [r0, #16]
  29f5ee:	6143      	str	r3, [r0, #20]
  29f5f0:	6183      	str	r3, [r0, #24]
  29f5f2:	61c3      	str	r3, [r0, #28]
  29f5f4:	6203      	str	r3, [r0, #32]
  29f5f6:	8503      	strh	r3, [r0, #40]
  29f5f8:	1c29      	adds	r1, r5, #0
  29f5fa:	f7ff ffa3 	bl	29f544 <_ZN11LevelObject10setMapIconEi>
  29f5fe:	1c20      	adds	r0, r4, #0
  29f600:	1c29      	adds	r1, r5, #0
  29f602:	f7ff ffcb 	bl	29f59c <_ZN11LevelObject15setFrameActionsEi>
  29f606:	1c20      	adds	r0, r4, #0
  29f608:	bd70      	pop	{r4, r5, r6, pc}
  29f60a:	46c0      	nop			(mov r8, r8)
  29f60c:	003d45b8 	.word	0x003d45b8
  29f610:	000034e0 	.word	0x000034e0
