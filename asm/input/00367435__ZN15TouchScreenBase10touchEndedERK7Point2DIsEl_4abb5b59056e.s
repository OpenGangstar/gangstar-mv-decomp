/* _ZN15TouchScreenBase10touchEndedERK7Point2DIsEl
 * TouchScreenBase::touchEnded(Point2D<short> const&, long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47231
 * Address: 0x00367435  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47231
 * Status: analysis listing
 */

00367434 <_ZN15TouchScreenBase10touchEndedERK7Point2DIsEl>:
  367434:	b570      	push	{r4, r5, r6, lr}
  367436:	4b08      	ldr	r3, [pc, #32]	(367458 <_ZN15TouchScreenBase10touchEndedERK7Point2DIsEl+0x24>)
  367438:	1c0e      	adds	r6, r1, #0
  36743a:	4908      	ldr	r1, [pc, #32]	(36745c <_ZN15TouchScreenBase10touchEndedERK7Point2DIsEl+0x28>)
  36743c:	447b      	add	r3, pc
  36743e:	1c04      	adds	r4, r0, #0
  367440:	1859      	adds	r1, r3, r1
  367442:	1c15      	adds	r5, r2, #0
  367444:	f7ff fe80 	bl	367148 <_ZNK15TouchScreenBase6_traceEPKc>
  367448:	6823      	ldr	r3, [r4, #0]
  36744a:	1c31      	adds	r1, r6, #0
  36744c:	1c2a      	adds	r2, r5, #0
  36744e:	6b1b      	ldr	r3, [r3, #48]
  367450:	1c20      	adds	r0, r4, #0
  367452:	4798      	blx	r3
  367454:	bd70      	pop	{r4, r5, r6, pc}
  367456:	46c0      	nop			(mov r8, r8)
  367458:	0030c748 	.word	0x0030c748
  36745c:	fff51380 	.word	0xfff51380
