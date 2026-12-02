/* _ZN4Data26ActorWaitCurrentAnimAndSet4readEP11IStreamBase
 * Data::ActorWaitCurrentAnimAndSet::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68222
 * Address: 0x00301471  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitCurrentAnimAndSet
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68222
 * Status: analysis listing
 */

00301470 <_ZN4Data26ActorWaitCurrentAnimAndSet4readEP11IStreamBase>:
  301470:	b5f0      	push	{r4, r5, r6, r7, lr}
  301472:	4647      	mov	r7, r8
  301474:	b480      	push	{r7}
  301476:	1d03      	adds	r3, r0, #4
  301478:	b082      	sub	sp, #8
  30147a:	1c04      	adds	r4, r0, #0
  30147c:	1c0d      	adds	r5, r1, #0
  30147e:	1c08      	adds	r0, r1, #0
  301480:	1c19      	adds	r1, r3, #0
  301482:	4698      	mov	r8, r3
  301484:	f7c7 fdec 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  301488:	2301      	movs	r3, #1
  30148a:	9301      	str	r3, [sp, #4]
  30148c:	af01      	add	r7, sp, #4
  30148e:	4e45      	ldr	r6, [pc, #276]	(3015a4 <_ZN4Data26ActorWaitCurrentAnimAndSet4readEP11IStreamBase+0x134>)
  301490:	783b      	ldrb	r3, [r7, #0]
  301492:	447e      	add	r6, pc
  301494:	2b00      	cmp	r3, #0
  301496:	d10f      	bne.n	3014b8 <_ZN4Data26ActorWaitCurrentAnimAndSet4readEP11IStreamBase+0x48>
  301498:	4643      	mov	r3, r8
  30149a:	1de2      	adds	r2, r4, #7
  30149c:	7810      	ldrb	r0, [r2, #0]
  30149e:	7819      	ldrb	r1, [r3, #0]
  3014a0:	4041      	eors	r1, r0
  3014a2:	7019      	strb	r1, [r3, #0]
  3014a4:	7810      	ldrb	r0, [r2, #0]
  3014a6:	4041      	eors	r1, r0
  3014a8:	7011      	strb	r1, [r2, #0]
  3014aa:	7818      	ldrb	r0, [r3, #0]
  3014ac:	3a01      	subs	r2, #1
  3014ae:	4041      	eors	r1, r0
  3014b0:	7019      	strb	r1, [r3, #0]
  3014b2:	3301      	adds	r3, #1
  3014b4:	4293      	cmp	r3, r2
  3014b6:	d3f1      	bcc.n	30149c <_ZN4Data26ActorWaitCurrentAnimAndSet4readEP11IStreamBase+0x2c>
  3014b8:	2308      	movs	r3, #8
  3014ba:	191b      	adds	r3, r3, r4
  3014bc:	1c19      	adds	r1, r3, #0
  3014be:	1c28      	adds	r0, r5, #0
  3014c0:	4698      	mov	r8, r3
  3014c2:	f7c7 fdcd 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3014c6:	2301      	movs	r3, #1
  3014c8:	9301      	str	r3, [sp, #4]
  3014ca:	783b      	ldrb	r3, [r7, #0]
  3014cc:	2b00      	cmp	r3, #0
  3014ce:	d110      	bne.n	3014f2 <_ZN4Data26ActorWaitCurrentAnimAndSet4readEP11IStreamBase+0x82>
  3014d0:	1c22      	adds	r2, r4, #0
  3014d2:	4643      	mov	r3, r8
  3014d4:	320b      	adds	r2, #11
  3014d6:	7810      	ldrb	r0, [r2, #0]
  3014d8:	7819      	ldrb	r1, [r3, #0]
  3014da:	4041      	eors	r1, r0
  3014dc:	7019      	strb	r1, [r3, #0]
  3014de:	7810      	ldrb	r0, [r2, #0]
  3014e0:	4041      	eors	r1, r0
  3014e2:	7011      	strb	r1, [r2, #0]
  3014e4:	7818      	ldrb	r0, [r3, #0]
  3014e6:	3a01      	subs	r2, #1
  3014e8:	4041      	eors	r1, r0
  3014ea:	7019      	strb	r1, [r3, #0]
  3014ec:	3301      	adds	r3, #1
  3014ee:	4293      	cmp	r3, r2
  3014f0:	d3f1      	bcc.n	3014d6 <_ZN4Data26ActorWaitCurrentAnimAndSet4readEP11IStreamBase+0x66>
  3014f2:	1c21      	adds	r1, r4, #0
  3014f4:	310c      	adds	r1, #12
  3014f6:	1c28      	adds	r0, r5, #0
  3014f8:	f7e9 fec2 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  3014fc:	2310      	movs	r3, #16
  3014fe:	191b      	adds	r3, r3, r4
  301500:	1c19      	adds	r1, r3, #0
  301502:	1c28      	adds	r0, r5, #0
  301504:	4698      	mov	r8, r3
  301506:	f7c7 fdb3 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30150a:	2301      	movs	r3, #1
  30150c:	9301      	str	r3, [sp, #4]
  30150e:	783b      	ldrb	r3, [r7, #0]
  301510:	2b00      	cmp	r3, #0
  301512:	d110      	bne.n	301536 <_ZN4Data26ActorWaitCurrentAnimAndSet4readEP11IStreamBase+0xc6>
  301514:	1c22      	adds	r2, r4, #0
  301516:	4643      	mov	r3, r8
  301518:	3213      	adds	r2, #19
  30151a:	7810      	ldrb	r0, [r2, #0]
  30151c:	7819      	ldrb	r1, [r3, #0]
  30151e:	4041      	eors	r1, r0
  301520:	7019      	strb	r1, [r3, #0]
  301522:	7810      	ldrb	r0, [r2, #0]
  301524:	4041      	eors	r1, r0
  301526:	7011      	strb	r1, [r2, #0]
  301528:	7818      	ldrb	r0, [r3, #0]
  30152a:	3a01      	subs	r2, #1
  30152c:	4041      	eors	r1, r0
  30152e:	7019      	strb	r1, [r3, #0]
  301530:	3301      	adds	r3, #1
  301532:	4293      	cmp	r3, r2
  301534:	d3f1      	bcc.n	30151a <_ZN4Data26ActorWaitCurrentAnimAndSet4readEP11IStreamBase+0xaa>
  301536:	6960      	ldr	r0, [r4, #20]
  301538:	2800      	cmp	r0, #0
  30153a:	d001      	beq.n	301540 <_ZN4Data26ActorWaitCurrentAnimAndSet4readEP11IStreamBase+0xd0>
  30153c:	f77f ff6c 	bl	281418 <_ZdaPv>
  301540:	6920      	ldr	r0, [r4, #16]
  301542:	4919      	ldr	r1, [pc, #100]	(3015a8 <_ZN4Data26ActorWaitCurrentAnimAndSet4readEP11IStreamBase+0x138>)
  301544:	22af      	movs	r2, #175
  301546:	00d2      	lsls	r2, r2, #3
  301548:	1871      	adds	r1, r6, r1
  30154a:	2302      	movs	r3, #2
  30154c:	3001      	adds	r0, #1
  30154e:	f77f ffe7 	bl	281520 <_Z11CustomAllocjPKcii>
  301552:	6922      	ldr	r2, [r4, #16]
  301554:	1c01      	adds	r1, r0, #0
  301556:	6160      	str	r0, [r4, #20]
  301558:	2300      	movs	r3, #0
  30155a:	1c28      	adds	r0, r5, #0
  30155c:	f780 f994 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  301560:	6923      	ldr	r3, [r4, #16]
  301562:	6962      	ldr	r2, [r4, #20]
  301564:	1c26      	adds	r6, r4, #0
  301566:	2100      	movs	r1, #0
  301568:	3618      	adds	r6, #24
  30156a:	54d1      	strb	r1, [r2, r3]
  30156c:	1c28      	adds	r0, r5, #0
  30156e:	1c31      	adds	r1, r6, #0
  301570:	f7c7 fd76 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  301574:	2301      	movs	r3, #1
  301576:	9301      	str	r3, [sp, #4]
  301578:	783b      	ldrb	r3, [r7, #0]
  30157a:	2b00      	cmp	r3, #0
  30157c:	d10e      	bne.n	30159c <_ZN4Data26ActorWaitCurrentAnimAndSet4readEP11IStreamBase+0x12c>
  30157e:	341b      	adds	r4, #27
  301580:	7822      	ldrb	r2, [r4, #0]
  301582:	7833      	ldrb	r3, [r6, #0]
  301584:	4053      	eors	r3, r2
  301586:	7033      	strb	r3, [r6, #0]
  301588:	7822      	ldrb	r2, [r4, #0]
  30158a:	4053      	eors	r3, r2
  30158c:	7023      	strb	r3, [r4, #0]
  30158e:	7832      	ldrb	r2, [r6, #0]
  301590:	3c01      	subs	r4, #1
  301592:	4053      	eors	r3, r2
  301594:	7033      	strb	r3, [r6, #0]
  301596:	3601      	adds	r6, #1
  301598:	42a6      	cmp	r6, r4
  30159a:	d3f1      	bcc.n	301580 <_ZN4Data26ActorWaitCurrentAnimAndSet4readEP11IStreamBase+0x110>
  30159c:	b002      	add	sp, #8
  30159e:	bc04      	pop	{r2}
  3015a0:	4690      	mov	r8, r2
  3015a2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3015a4:	003726f2 	.word	0x003726f2
  3015a8:	fff48c6c 	.word	0xfff48c6c
