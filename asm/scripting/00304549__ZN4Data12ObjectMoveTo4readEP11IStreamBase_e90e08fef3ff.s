/* _ZN4Data12ObjectMoveTo4readEP11IStreamBase
 * Data::ObjectMoveTo::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65753
 * Address: 0x00304549  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectMoveTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65753
 * Status: analysis listing
 */

00304548 <_ZN4Data12ObjectMoveTo4readEP11IStreamBase>:
  304548:	b5f0      	push	{r4, r5, r6, r7, lr}
  30454a:	4657      	mov	r7, sl
  30454c:	4646      	mov	r6, r8
  30454e:	b4c0      	push	{r6, r7}
  304550:	1d03      	adds	r3, r0, #4
  304552:	b083      	sub	sp, #12
  304554:	1c04      	adds	r4, r0, #0
  304556:	1c0d      	adds	r5, r1, #0
  304558:	1c08      	adds	r0, r1, #0
  30455a:	1c19      	adds	r1, r3, #0
  30455c:	4698      	mov	r8, r3
  30455e:	f7c4 fd7f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  304562:	2301      	movs	r3, #1
  304564:	9301      	str	r3, [sp, #4]
  304566:	af01      	add	r7, sp, #4
  304568:	4e42      	ldr	r6, [pc, #264]	(304674 <_ZN4Data12ObjectMoveTo4readEP11IStreamBase+0x12c>)
  30456a:	783b      	ldrb	r3, [r7, #0]
  30456c:	447e      	add	r6, pc
  30456e:	2b00      	cmp	r3, #0
  304570:	d10f      	bne.n	304592 <_ZN4Data12ObjectMoveTo4readEP11IStreamBase+0x4a>
  304572:	4643      	mov	r3, r8
  304574:	1de2      	adds	r2, r4, #7
  304576:	7810      	ldrb	r0, [r2, #0]
  304578:	7819      	ldrb	r1, [r3, #0]
  30457a:	4041      	eors	r1, r0
  30457c:	7019      	strb	r1, [r3, #0]
  30457e:	7810      	ldrb	r0, [r2, #0]
  304580:	4041      	eors	r1, r0
  304582:	7011      	strb	r1, [r2, #0]
  304584:	7818      	ldrb	r0, [r3, #0]
  304586:	3a01      	subs	r2, #1
  304588:	4041      	eors	r1, r0
  30458a:	7019      	strb	r1, [r3, #0]
  30458c:	3301      	adds	r3, #1
  30458e:	4293      	cmp	r3, r2
  304590:	d3f1      	bcc.n	304576 <_ZN4Data12ObjectMoveTo4readEP11IStreamBase+0x2e>
  304592:	2308      	movs	r3, #8
  304594:	191b      	adds	r3, r3, r4
  304596:	1c19      	adds	r1, r3, #0
  304598:	1c28      	adds	r0, r5, #0
  30459a:	4698      	mov	r8, r3
  30459c:	f7c4 fd68 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3045a0:	2301      	movs	r3, #1
  3045a2:	9301      	str	r3, [sp, #4]
  3045a4:	783b      	ldrb	r3, [r7, #0]
  3045a6:	2b00      	cmp	r3, #0
  3045a8:	d110      	bne.n	3045cc <_ZN4Data12ObjectMoveTo4readEP11IStreamBase+0x84>
  3045aa:	1c22      	adds	r2, r4, #0
  3045ac:	4643      	mov	r3, r8
  3045ae:	320b      	adds	r2, #11
  3045b0:	7810      	ldrb	r0, [r2, #0]
  3045b2:	7819      	ldrb	r1, [r3, #0]
  3045b4:	4041      	eors	r1, r0
  3045b6:	7019      	strb	r1, [r3, #0]
  3045b8:	7810      	ldrb	r0, [r2, #0]
  3045ba:	4041      	eors	r1, r0
  3045bc:	7011      	strb	r1, [r2, #0]
  3045be:	7818      	ldrb	r0, [r3, #0]
  3045c0:	3a01      	subs	r2, #1
  3045c2:	4041      	eors	r1, r0
  3045c4:	7019      	strb	r1, [r3, #0]
  3045c6:	3301      	adds	r3, #1
  3045c8:	4293      	cmp	r3, r2
  3045ca:	d3f1      	bcc.n	3045b0 <_ZN4Data12ObjectMoveTo4readEP11IStreamBase+0x68>
  3045cc:	68e0      	ldr	r0, [r4, #12]
  3045ce:	2800      	cmp	r0, #0
  3045d0:	d001      	beq.n	3045d6 <_ZN4Data12ObjectMoveTo4readEP11IStreamBase+0x8e>
  3045d2:	f77c ff21 	bl	281418 <_ZdaPv>
  3045d6:	4b28      	ldr	r3, [pc, #160]	(304678 <_ZN4Data12ObjectMoveTo4readEP11IStreamBase+0x130>)
  3045d8:	68a0      	ldr	r0, [r4, #8]
  3045da:	4a28      	ldr	r2, [pc, #160]	(30467c <_ZN4Data12ObjectMoveTo4readEP11IStreamBase+0x134>)
  3045dc:	18f1      	adds	r1, r6, r3
  3045de:	3001      	adds	r0, #1
  3045e0:	4698      	mov	r8, r3
  3045e2:	2302      	movs	r3, #2
  3045e4:	f77c ff9c 	bl	281520 <_Z11CustomAllocjPKcii>
  3045e8:	68a2      	ldr	r2, [r4, #8]
  3045ea:	1c01      	adds	r1, r0, #0
  3045ec:	60e0      	str	r0, [r4, #12]
  3045ee:	2300      	movs	r3, #0
  3045f0:	1c28      	adds	r0, r5, #0
  3045f2:	f77d f949 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3045f6:	68a3      	ldr	r3, [r4, #8]
  3045f8:	68e2      	ldr	r2, [r4, #12]
  3045fa:	2100      	movs	r1, #0
  3045fc:	1c28      	adds	r0, r5, #0
  3045fe:	54d1      	strb	r1, [r2, r3]
  304600:	2310      	movs	r3, #16
  304602:	191b      	adds	r3, r3, r4
  304604:	1c19      	adds	r1, r3, #0
  304606:	469a      	mov	sl, r3
  304608:	f7c4 fd32 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30460c:	2301      	movs	r3, #1
  30460e:	9301      	str	r3, [sp, #4]
  304610:	783b      	ldrb	r3, [r7, #0]
  304612:	2b00      	cmp	r3, #0
  304614:	d110      	bne.n	304638 <_ZN4Data12ObjectMoveTo4readEP11IStreamBase+0xf0>
  304616:	1c22      	adds	r2, r4, #0
  304618:	4653      	mov	r3, sl
  30461a:	3213      	adds	r2, #19
  30461c:	7810      	ldrb	r0, [r2, #0]
  30461e:	7819      	ldrb	r1, [r3, #0]
  304620:	4041      	eors	r1, r0
  304622:	7019      	strb	r1, [r3, #0]
  304624:	7810      	ldrb	r0, [r2, #0]
  304626:	4041      	eors	r1, r0
  304628:	7011      	strb	r1, [r2, #0]
  30462a:	7818      	ldrb	r0, [r3, #0]
  30462c:	3a01      	subs	r2, #1
  30462e:	4041      	eors	r1, r0
  304630:	7019      	strb	r1, [r3, #0]
  304632:	3301      	adds	r3, #1
  304634:	4293      	cmp	r3, r2
  304636:	d3f1      	bcc.n	30461c <_ZN4Data12ObjectMoveTo4readEP11IStreamBase+0xd4>
  304638:	6960      	ldr	r0, [r4, #20]
  30463a:	2800      	cmp	r0, #0
  30463c:	d001      	beq.n	304642 <_ZN4Data12ObjectMoveTo4readEP11IStreamBase+0xfa>
  30463e:	f77c feeb 	bl	281418 <_ZdaPv>
  304642:	6920      	ldr	r0, [r4, #16]
  304644:	4643      	mov	r3, r8
  304646:	18f1      	adds	r1, r6, r3
  304648:	4a0d      	ldr	r2, [pc, #52]	(304680 <_ZN4Data12ObjectMoveTo4readEP11IStreamBase+0x138>)
  30464a:	2302      	movs	r3, #2
  30464c:	3001      	adds	r0, #1
  30464e:	f77c ff67 	bl	281520 <_Z11CustomAllocjPKcii>
  304652:	6922      	ldr	r2, [r4, #16]
  304654:	1c01      	adds	r1, r0, #0
  304656:	6160      	str	r0, [r4, #20]
  304658:	2300      	movs	r3, #0
  30465a:	1c28      	adds	r0, r5, #0
  30465c:	f77d f914 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  304660:	6962      	ldr	r2, [r4, #20]
  304662:	6923      	ldr	r3, [r4, #16]
  304664:	2100      	movs	r1, #0
  304666:	b003      	add	sp, #12
  304668:	54d1      	strb	r1, [r2, r3]
  30466a:	bc0c      	pop	{r2, r3}
  30466c:	4690      	mov	r8, r2
  30466e:	469a      	mov	sl, r3
  304670:	bdf0      	pop	{r4, r5, r6, r7, pc}
  304672:	46c0      	nop			(mov r8, r8)
  304674:	0036f618 	.word	0x0036f618
  304678:	fff48c6c 	.word	0xfff48c6c
  30467c:	00000777 	.word	0x00000777
  304680:	00000781 	.word	0x00000781
