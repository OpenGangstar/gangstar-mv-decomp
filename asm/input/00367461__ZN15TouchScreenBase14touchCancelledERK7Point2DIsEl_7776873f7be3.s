/* _ZN15TouchScreenBase14touchCancelledERK7Point2DIsEl
 * TouchScreenBase::touchCancelled(Point2D<short> const&, long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50093
 * Address: 0x00367461  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50093
 * Status: analysis listing
 */

00367460 <_ZN15TouchScreenBase14touchCancelledERK7Point2DIsEl>:
  367460:	b570      	push	{r4, r5, r6, lr}
  367462:	4b0f      	ldr	r3, [pc, #60]	(3674a0 <_ZN15TouchScreenBase14touchCancelledERK7Point2DIsEl+0x40>)
  367464:	490f      	ldr	r1, [pc, #60]	(3674a4 <_ZN15TouchScreenBase14touchCancelledERK7Point2DIsEl+0x44>)
  367466:	1c15      	adds	r5, r2, #0
  367468:	447b      	add	r3, pc
  36746a:	1859      	adds	r1, r3, r1
  36746c:	1c04      	adds	r4, r0, #0
  36746e:	f7ff fe6b 	bl	367148 <_ZNK15TouchScreenBase6_traceEPKc>
  367472:	00eb      	lsls	r3, r5, #3
  367474:	1b5b      	subs	r3, r3, r5
  367476:	00db      	lsls	r3, r3, #3
  367478:	18e3      	adds	r3, r4, r3
  36747a:	3330      	adds	r3, #48
  36747c:	2200      	movs	r2, #0
  36747e:	711a      	strb	r2, [r3, #4]
  367480:	1c6b      	adds	r3, r5, #1
  367482:	00da      	lsls	r2, r3, #3
  367484:	1ad3      	subs	r3, r2, r3
  367486:	00da      	lsls	r2, r3, #3
  367488:	2301      	movs	r3, #1
  36748a:	425b      	negs	r3, r3
  36748c:	5113      	str	r3, [r2, r4]
  36748e:	23ea      	movs	r3, #234
  367490:	005b      	lsls	r3, r3, #1
  367492:	58e2      	ldr	r2, [r4, r3]
  367494:	3a01      	subs	r2, #1
  367496:	42aa      	cmp	r2, r5
  367498:	d100      	bne.n	36749c <_ZN15TouchScreenBase14touchCancelledERK7Point2DIsEl+0x3c>
  36749a:	50e2      	str	r2, [r4, r3]
  36749c:	bd70      	pop	{r4, r5, r6, pc}
  36749e:	46c0      	nop			(mov r8, r8)
  3674a0:	0030c71c 	.word	0x0030c71c
  3674a4:	fff51398 	.word	0xfff51398
