/* _ZN17TouchScreenIPhone10touchEndedEffdiffl
 * TouchScreenIPhone::touchEnded(float, float, double, int, float, float, long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50526
 * Address: 0x0036809d  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenIPhone
 * Source file candidate: TouchScreenIPhone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50526
 * Status: analysis listing
 */

0036809c <_ZN17TouchScreenIPhone10touchEndedEffdiffl>:
  36809c:	b5f0      	push	{r4, r5, r6, r7, lr}
  36809e:	4657      	mov	r7, sl
  3680a0:	4646      	mov	r6, r8
  3680a2:	b4c0      	push	{r6, r7}
  3680a4:	b083      	sub	sp, #12
  3680a6:	1c0f      	adds	r7, r1, #0
  3680a8:	990f      	ldr	r1, [sp, #60]
  3680aa:	4690      	mov	r8, r2
  3680ac:	1c06      	adds	r6, r0, #0
  3680ae:	f7ff fbcb 	bl	367848 <_ZN15TouchScreenBase5getIDEl>
  3680b2:	4d0e      	ldr	r5, [pc, #56]	(3680ec <_ZN17TouchScreenIPhone10touchEndedEffdiffl+0x50>)
  3680b4:	4b0e      	ldr	r3, [pc, #56]	(3680f0 <_ZN17TouchScreenIPhone10touchEndedEffdiffl+0x54>)
  3680b6:	4682      	mov	sl, r0
  3680b8:	447d      	add	r5, pc
  3680ba:	58eb      	ldr	r3, [r5, r3]
  3680bc:	1c38      	adds	r0, r7, #0
  3680be:	466c      	mov	r4, sp
  3680c0:	3308      	adds	r3, #8
  3680c2:	9300      	str	r3, [sp, #0]
  3680c4:	f716 ec66 	blx	27e994 <_stack+0x1fe994>
  3680c8:	80a0      	strh	r0, [r4, #4]
  3680ca:	4640      	mov	r0, r8
  3680cc:	f716 ec62 	blx	27e994 <_stack+0x1fe994>
  3680d0:	80e0      	strh	r0, [r4, #6]
  3680d2:	4668      	mov	r0, sp
  3680d4:	f7ff fcd0 	bl	367a78 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE>
  3680d8:	1c30      	adds	r0, r6, #0
  3680da:	4669      	mov	r1, sp
  3680dc:	4652      	mov	r2, sl
  3680de:	f7ff f9a9 	bl	367434 <_ZN15TouchScreenBase10touchEndedERK7Point2DIsEl>
  3680e2:	b003      	add	sp, #12
  3680e4:	bc0c      	pop	{r2, r3}
  3680e6:	4690      	mov	r8, r2
  3680e8:	469a      	mov	sl, r3
  3680ea:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3680ec:	0030bacc 	.word	0x0030bacc
  3680f0:	00001940 	.word	0x00001940
