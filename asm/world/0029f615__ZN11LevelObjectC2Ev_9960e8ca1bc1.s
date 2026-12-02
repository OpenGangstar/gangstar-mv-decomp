/* _ZN11LevelObjectC2Ev
 * LevelObject::LevelObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63937
 * Address: 0x0029f615  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63937
 * Status: analysis listing
 */

0029f614 <_ZN11LevelObjectC2Ev>:
  29f614:	b570      	push	{r4, r5, r6, lr}
  29f616:	4b11      	ldr	r3, [pc, #68]	(29f65c <_ZN11LevelObjectC2Ev+0x48>)
  29f618:	4a11      	ldr	r2, [pc, #68]	(29f660 <_ZN11LevelObjectC2Ev+0x4c>)
  29f61a:	2501      	movs	r5, #1
  29f61c:	447b      	add	r3, pc
  29f61e:	589a      	ldr	r2, [r3, r2]
  29f620:	426d      	negs	r5, r5
  29f622:	2300      	movs	r3, #0
  29f624:	3208      	adds	r2, #8
  29f626:	6002      	str	r2, [r0, #0]
  29f628:	2224      	movs	r2, #36
  29f62a:	5485      	strb	r5, [r0, r2]
  29f62c:	2225      	movs	r2, #37
  29f62e:	5485      	strb	r5, [r0, r2]
  29f630:	2226      	movs	r2, #38
  29f632:	5485      	strb	r5, [r0, r2]
  29f634:	1c04      	adds	r4, r0, #0
  29f636:	8083      	strh	r3, [r0, #4]
  29f638:	6083      	str	r3, [r0, #8]
  29f63a:	60c3      	str	r3, [r0, #12]
  29f63c:	6103      	str	r3, [r0, #16]
  29f63e:	6143      	str	r3, [r0, #20]
  29f640:	6183      	str	r3, [r0, #24]
  29f642:	61c3      	str	r3, [r0, #28]
  29f644:	6203      	str	r3, [r0, #32]
  29f646:	8503      	strh	r3, [r0, #40]
  29f648:	1c29      	adds	r1, r5, #0
  29f64a:	f7ff ff7b 	bl	29f544 <_ZN11LevelObject10setMapIconEi>
  29f64e:	1c20      	adds	r0, r4, #0
  29f650:	1c29      	adds	r1, r5, #0
  29f652:	f7ff ffa3 	bl	29f59c <_ZN11LevelObject15setFrameActionsEi>
  29f656:	1c20      	adds	r0, r4, #0
  29f658:	bd70      	pop	{r4, r5, r6, pc}
  29f65a:	46c0      	nop			(mov r8, r8)
  29f65c:	003d4568 	.word	0x003d4568
  29f660:	000034e0 	.word	0x000034e0
