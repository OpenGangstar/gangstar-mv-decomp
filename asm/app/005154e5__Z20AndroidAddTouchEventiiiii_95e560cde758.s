/* _Z20AndroidAddTouchEventiiiii
 * AndroidAddTouchEvent(int, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58044
 * Address: 0x005154e5  Size: 0xa8
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidAddTouchEvent
 * Source file candidate: app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58044
 * Status: analysis listing
 */

005154e4 <_Z20AndroidAddTouchEventiiiii>:
  5154e4:	b5f0      	push	{r4, r5, r6, r7, lr}
  5154e6:	4647      	mov	r7, r8
  5154e8:	b480      	push	{r7}
  5154ea:	4c26      	ldr	r4, [pc, #152]	(515584 <_Z20AndroidAddTouchEventiiiii+0xa0>)
  5154ec:	b082      	sub	sp, #8
  5154ee:	1c0e      	adds	r6, r1, #0
  5154f0:	46a4      	mov	ip, r4
  5154f2:	44fc      	add	ip, pc
  5154f4:	1c15      	adds	r5, r2, #0
  5154f6:	1c1c      	adds	r4, r3, #0
  5154f8:	9f08      	ldr	r7, [sp, #32]
  5154fa:	2801      	cmp	r0, #1
  5154fc:	d02d      	beq.n	51555a <_Z20AndroidAddTouchEventiiiii+0x76>
  5154fe:	2802      	cmp	r0, #2
  515500:	d019      	beq.n	515536 <_Z20AndroidAddTouchEventiiiii+0x52>
  515502:	2800      	cmp	r0, #0
  515504:	d113      	bne.n	51552e <_Z20AndroidAddTouchEventiiiii+0x4a>
  515506:	4b20      	ldr	r3, [pc, #128]	(515588 <_Z20AndroidAddTouchEventiiiii+0xa4>)
  515508:	4463      	add	r3, ip
  51550a:	7058      	strb	r0, [r3, #1]
  51550c:	f7ff fd7c 	bl	515008 <_ZN3glf10GetGlobalsEv>
  515510:	4680      	mov	r8, r0
  515512:	1c30      	adds	r0, r6, #0
  515514:	f569 ec3c 	blx	27ed90 <_stack+0x1fed90>
  515518:	9000      	str	r0, [sp, #0]
  51551a:	1c28      	adds	r0, r5, #0
  51551c:	f569 ec38 	blx	27ed90 <_stack+0x1fed90>
  515520:	2103      	movs	r1, #3
  515522:	9001      	str	r0, [sp, #4]
  515524:	1c22      	adds	r2, r4, #0
  515526:	4640      	mov	r0, r8
  515528:	1c3b      	adds	r3, r7, #0
  51552a:	f7ff ff43 	bl	5153b4 <_ZN3glf15SpecificGlobals13AddTouchEventENS_8TouchPad3EvtEjiff>
  51552e:	b002      	add	sp, #8
  515530:	bc04      	pop	{r2}
  515532:	4690      	mov	r8, r2
  515534:	bdf0      	pop	{r4, r5, r6, r7, pc}
  515536:	f7ff fd67 	bl	515008 <_ZN3glf10GetGlobalsEv>
  51553a:	4680      	mov	r8, r0
  51553c:	1c30      	adds	r0, r6, #0
  51553e:	f569 ec28 	blx	27ed90 <_stack+0x1fed90>
  515542:	9000      	str	r0, [sp, #0]
  515544:	1c28      	adds	r0, r5, #0
  515546:	f569 ec24 	blx	27ed90 <_stack+0x1fed90>
  51554a:	2101      	movs	r1, #1
  51554c:	9001      	str	r0, [sp, #4]
  51554e:	1c22      	adds	r2, r4, #0
  515550:	4640      	mov	r0, r8
  515552:	1c3b      	adds	r3, r7, #0
  515554:	f7ff ff2e 	bl	5153b4 <_ZN3glf15SpecificGlobals13AddTouchEventENS_8TouchPad3EvtEjiff>
  515558:	e7e9      	b.n	51552e <_Z20AndroidAddTouchEventiiiii+0x4a>
  51555a:	4b0b      	ldr	r3, [pc, #44]	(515588 <_Z20AndroidAddTouchEventiiiii+0xa4>)
  51555c:	4463      	add	r3, ip
  51555e:	7058      	strb	r0, [r3, #1]
  515560:	f7ff fd52 	bl	515008 <_ZN3glf10GetGlobalsEv>
  515564:	4680      	mov	r8, r0
  515566:	1c30      	adds	r0, r6, #0
  515568:	f569 ec12 	blx	27ed90 <_stack+0x1fed90>
  51556c:	9000      	str	r0, [sp, #0]
  51556e:	1c28      	adds	r0, r5, #0
  515570:	f569 ec0e 	blx	27ed90 <_stack+0x1fed90>
  515574:	2100      	movs	r1, #0
  515576:	9001      	str	r0, [sp, #4]
  515578:	1c22      	adds	r2, r4, #0
  51557a:	4640      	mov	r0, r8
  51557c:	1c3b      	adds	r3, r7, #0
  51557e:	f7ff ff19 	bl	5153b4 <_ZN3glf15SpecificGlobals13AddTouchEventENS_8TouchPad3EvtEjiff>
  515582:	e7d4      	b.n	51552e <_Z20AndroidAddTouchEventiiiii+0x4a>
  515584:	0015e692 	.word	0x0015e692
  515588:	0046dc0c 	.word	0x0046dc0c
