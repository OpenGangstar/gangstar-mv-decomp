/* _ZN20FlyingControlHandler15handleStickMoveEPK11EvStickMove
 * FlyingControlHandler::handleStickMove(EvStickMove const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72294
 * Address: 0x002c27e9  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72294
 * Status: analysis listing
 */

002c27e8 <_ZN20FlyingControlHandler15handleStickMoveEPK11EvStickMove>:
  2c27e8:	b570      	push	{r4, r5, r6, lr}
  2c27ea:	4c0b      	ldr	r4, [pc, #44]	(2c2818 <_ZN20FlyingControlHandler15handleStickMoveEPK11EvStickMove+0x30>)
  2c27ec:	4b0b      	ldr	r3, [pc, #44]	(2c281c <_ZN20FlyingControlHandler15handleStickMoveEPK11EvStickMove+0x34>)
  2c27ee:	1c0d      	adds	r5, r1, #0
  2c27f0:	447c      	add	r4, pc
  2c27f2:	58e3      	ldr	r3, [r4, r3]
  2c27f4:	6818      	ldr	r0, [r3, #0]
  2c27f6:	6803      	ldr	r3, [r0, #0]
  2c27f8:	6c5b      	ldr	r3, [r3, #68]
  2c27fa:	4798      	blx	r3
  2c27fc:	4b08      	ldr	r3, [pc, #32]	(2c2820 <_ZN20FlyingControlHandler15handleStickMoveEPK11EvStickMove+0x38>)
  2c27fe:	58e2      	ldr	r2, [r4, r3]
  2c2800:	2324      	movs	r3, #36
  2c2802:	5cc3      	ldrb	r3, [r0, r3]
  2c2804:	56d3      	ldrsb	r3, [r2, r3]
  2c2806:	2b06      	cmp	r3, #6
  2c2808:	d000      	beq.n	2c280c <_ZN20FlyingControlHandler15handleStickMoveEPK11EvStickMove+0x24>
  2c280a:	bd70      	pop	{r4, r5, r6, pc}
  2c280c:	68a9      	ldr	r1, [r5, #8]
  2c280e:	68ea      	ldr	r2, [r5, #12]
  2c2810:	f07b fc0e 	bl	33e030 <_ZN10Helicopter14tipRotorBladesEff>
  2c2814:	e7f9      	b.n	2c280a <_ZN20FlyingControlHandler15handleStickMoveEPK11EvStickMove+0x22>
  2c2816:	46c0      	nop			(mov r8, r8)
  2c2818:	003b1394 	.word	0x003b1394
  2c281c:	00002844 	.word	0x00002844
  2c2820:	000005a4 	.word	0x000005a4
