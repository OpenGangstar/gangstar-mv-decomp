/* _ZN11LevelObject15setFrameActionsEi
 * LevelObject::setFrameActions(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71243
 * Address: 0x0029f59d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71243
 * Status: analysis listing
 */

0029f59c <_ZN11LevelObject15setFrameActionsEi>:
  29f59c:	8d02      	ldrh	r2, [r0, #40]
  29f59e:	4b08      	ldr	r3, [pc, #32]	(29f5c0 <_ZN11LevelObject15setFrameActionsEi+0x24>)
  29f5a0:	4013      	ands	r3, r2
  29f5a2:	8503      	strh	r3, [r0, #40]
  29f5a4:	2903      	cmp	r1, #3
  29f5a6:	d006      	beq.n	29f5b6 <_ZN11LevelObject15setFrameActionsEi+0x1a>
  29f5a8:	2900      	cmp	r1, #0
  29f5aa:	db04      	blt.n	29f5b6 <_ZN11LevelObject15setFrameActionsEi+0x1a>
  29f5ac:	2203      	movs	r2, #3
  29f5ae:	4011      	ands	r1, r2
  29f5b0:	430b      	orrs	r3, r1
  29f5b2:	8503      	strh	r3, [r0, #40]
  29f5b4:	4770      	bx	lr
  29f5b6:	2103      	movs	r1, #3
  29f5b8:	430b      	orrs	r3, r1
  29f5ba:	8503      	strh	r3, [r0, #40]
  29f5bc:	e7fa      	b.n	29f5b4 <_ZN11LevelObject15setFrameActionsEi+0x18>
  29f5be:	46c0      	nop			(mov r8, r8)
  29f5c0:	0000fffc 	.word	0x0000fffc
