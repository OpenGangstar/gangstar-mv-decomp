/* _ZN4Data13BehaviorChild4readEP11IStreamBase
 * Data::BehaviorChild::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65729
 * Address: 0x002c9635  Size: 0x174
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:BehaviorChild:Data::BehaviorChild
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65729
 * Status: analysis listing
 */

002c9634 <_ZN4Data13BehaviorChild4readEP11IStreamBase>:
  2c9634:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c9636:	4657      	mov	r7, sl
  2c9638:	4646      	mov	r6, r8
  2c963a:	b4c0      	push	{r6, r7}
  2c963c:	1d02      	adds	r2, r0, #4
  2c963e:	b083      	sub	sp, #12
  2c9640:	1c04      	adds	r4, r0, #0
  2c9642:	1c0e      	adds	r6, r1, #0
  2c9644:	1c08      	adds	r0, r1, #0
  2c9646:	1c11      	adds	r1, r2, #0
  2c9648:	4690      	mov	r8, r2
  2c964a:	f7ff fd09 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2c964e:	2301      	movs	r3, #1
  2c9650:	9301      	str	r3, [sp, #4]
  2c9652:	af01      	add	r7, sp, #4
  2c9654:	4d52      	ldr	r5, [pc, #328]	(2c97a0 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x16c>)
  2c9656:	783b      	ldrb	r3, [r7, #0]
  2c9658:	447d      	add	r5, pc
  2c965a:	2b00      	cmp	r3, #0
  2c965c:	d10f      	bne.n	2c967e <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x4a>
  2c965e:	4643      	mov	r3, r8
  2c9660:	1de2      	adds	r2, r4, #7
  2c9662:	7810      	ldrb	r0, [r2, #0]
  2c9664:	7819      	ldrb	r1, [r3, #0]
  2c9666:	4041      	eors	r1, r0
  2c9668:	7019      	strb	r1, [r3, #0]
  2c966a:	7810      	ldrb	r0, [r2, #0]
  2c966c:	4041      	eors	r1, r0
  2c966e:	7011      	strb	r1, [r2, #0]
  2c9670:	7818      	ldrb	r0, [r3, #0]
  2c9672:	3a01      	subs	r2, #1
  2c9674:	4041      	eors	r1, r0
  2c9676:	7019      	strb	r1, [r3, #0]
  2c9678:	3301      	adds	r3, #1
  2c967a:	4293      	cmp	r3, r2
  2c967c:	d3f1      	bcc.n	2c9662 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x2e>
  2c967e:	2308      	movs	r3, #8
  2c9680:	191b      	adds	r3, r3, r4
  2c9682:	1c19      	adds	r1, r3, #0
  2c9684:	1c30      	adds	r0, r6, #0
  2c9686:	4698      	mov	r8, r3
  2c9688:	f7ff fcf2 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2c968c:	2301      	movs	r3, #1
  2c968e:	9301      	str	r3, [sp, #4]
  2c9690:	783b      	ldrb	r3, [r7, #0]
  2c9692:	2b00      	cmp	r3, #0
  2c9694:	d110      	bne.n	2c96b8 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x84>
  2c9696:	1c22      	adds	r2, r4, #0
  2c9698:	4643      	mov	r3, r8
  2c969a:	320b      	adds	r2, #11
  2c969c:	7810      	ldrb	r0, [r2, #0]
  2c969e:	7819      	ldrb	r1, [r3, #0]
  2c96a0:	4041      	eors	r1, r0
  2c96a2:	7019      	strb	r1, [r3, #0]
  2c96a4:	7810      	ldrb	r0, [r2, #0]
  2c96a6:	4041      	eors	r1, r0
  2c96a8:	7011      	strb	r1, [r2, #0]
  2c96aa:	7818      	ldrb	r0, [r3, #0]
  2c96ac:	3a01      	subs	r2, #1
  2c96ae:	4041      	eors	r1, r0
  2c96b0:	7019      	strb	r1, [r3, #0]
  2c96b2:	3301      	adds	r3, #1
  2c96b4:	4293      	cmp	r3, r2
  2c96b6:	d3f1      	bcc.n	2c969c <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x68>
  2c96b8:	68e0      	ldr	r0, [r4, #12]
  2c96ba:	2800      	cmp	r0, #0
  2c96bc:	d001      	beq.n	2c96c2 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x8e>
  2c96be:	f7b7 feab 	bl	281418 <_ZdaPv>
  2c96c2:	68a0      	ldr	r0, [r4, #8]
  2c96c4:	1e43      	subs	r3, r0, #1
  2c96c6:	3303      	adds	r3, #3
  2c96c8:	d939      	bls.n	2c973e <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x10a>
  2c96ca:	1c25      	adds	r5, r4, #0
  2c96cc:	3510      	adds	r5, #16
  2c96ce:	1c30      	adds	r0, r6, #0
  2c96d0:	1c29      	adds	r1, r5, #0
  2c96d2:	f7ff fcc5 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2c96d6:	2301      	movs	r3, #1
  2c96d8:	9301      	str	r3, [sp, #4]
  2c96da:	783b      	ldrb	r3, [r7, #0]
  2c96dc:	2b00      	cmp	r3, #0
  2c96de:	d10f      	bne.n	2c9700 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0xcc>
  2c96e0:	1c23      	adds	r3, r4, #0
  2c96e2:	3313      	adds	r3, #19
  2c96e4:	7819      	ldrb	r1, [r3, #0]
  2c96e6:	782a      	ldrb	r2, [r5, #0]
  2c96e8:	404a      	eors	r2, r1
  2c96ea:	702a      	strb	r2, [r5, #0]
  2c96ec:	7819      	ldrb	r1, [r3, #0]
  2c96ee:	404a      	eors	r2, r1
  2c96f0:	701a      	strb	r2, [r3, #0]
  2c96f2:	7829      	ldrb	r1, [r5, #0]
  2c96f4:	3b01      	subs	r3, #1
  2c96f6:	404a      	eors	r2, r1
  2c96f8:	702a      	strb	r2, [r5, #0]
  2c96fa:	3501      	adds	r5, #1
  2c96fc:	429d      	cmp	r5, r3
  2c96fe:	d3f1      	bcc.n	2c96e4 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0xb0>
  2c9700:	1c25      	adds	r5, r4, #0
  2c9702:	3514      	adds	r5, #20
  2c9704:	1c30      	adds	r0, r6, #0
  2c9706:	1c29      	adds	r1, r5, #0
  2c9708:	f7ff fcaa 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2c970c:	2301      	movs	r3, #1
  2c970e:	9301      	str	r3, [sp, #4]
  2c9710:	783b      	ldrb	r3, [r7, #0]
  2c9712:	2b00      	cmp	r3, #0
  2c9714:	d10e      	bne.n	2c9734 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x100>
  2c9716:	3417      	adds	r4, #23
  2c9718:	7822      	ldrb	r2, [r4, #0]
  2c971a:	782b      	ldrb	r3, [r5, #0]
  2c971c:	4053      	eors	r3, r2
  2c971e:	702b      	strb	r3, [r5, #0]
  2c9720:	7822      	ldrb	r2, [r4, #0]
  2c9722:	4053      	eors	r3, r2
  2c9724:	7023      	strb	r3, [r4, #0]
  2c9726:	782a      	ldrb	r2, [r5, #0]
  2c9728:	3c01      	subs	r4, #1
  2c972a:	4053      	eors	r3, r2
  2c972c:	702b      	strb	r3, [r5, #0]
  2c972e:	3501      	adds	r5, #1
  2c9730:	42a5      	cmp	r5, r4
  2c9732:	d3f1      	bcc.n	2c9718 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0xe4>
  2c9734:	b003      	add	sp, #12
  2c9736:	bc0c      	pop	{r2, r3}
  2c9738:	4690      	mov	r8, r2
  2c973a:	469a      	mov	sl, r3
  2c973c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c973e:	4919      	ldr	r1, [pc, #100]	(2c97a4 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x170>)
  2c9740:	2302      	movs	r3, #2
  2c9742:	0080      	lsls	r0, r0, #2
  2c9744:	1869      	adds	r1, r5, r1
  2c9746:	2217      	movs	r2, #23
  2c9748:	f7b7 feea 	bl	281520 <_Z11CustomAllocjPKcii>
  2c974c:	68a3      	ldr	r3, [r4, #8]
  2c974e:	60e0      	str	r0, [r4, #12]
  2c9750:	2b00      	cmp	r3, #0
  2c9752:	d0ba      	beq.n	2c96ca <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x96>
  2c9754:	2201      	movs	r2, #1
  2c9756:	2500      	movs	r5, #0
  2c9758:	4692      	mov	sl, r2
  2c975a:	00ab      	lsls	r3, r5, #2
  2c975c:	18c1      	adds	r1, r0, r3
  2c975e:	1c30      	adds	r0, r6, #0
  2c9760:	4698      	mov	r8, r3
  2c9762:	f7ff fc7d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2c9766:	4652      	mov	r2, sl
  2c9768:	68e3      	ldr	r3, [r4, #12]
  2c976a:	9201      	str	r2, [sp, #4]
  2c976c:	783a      	ldrb	r2, [r7, #0]
  2c976e:	2a00      	cmp	r2, #0
  2c9770:	d10f      	bne.n	2c9792 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x15e>
  2c9772:	4443      	add	r3, r8
  2c9774:	1cda      	adds	r2, r3, #3
  2c9776:	7810      	ldrb	r0, [r2, #0]
  2c9778:	7819      	ldrb	r1, [r3, #0]
  2c977a:	4041      	eors	r1, r0
  2c977c:	7019      	strb	r1, [r3, #0]
  2c977e:	7810      	ldrb	r0, [r2, #0]
  2c9780:	4041      	eors	r1, r0
  2c9782:	7011      	strb	r1, [r2, #0]
  2c9784:	7818      	ldrb	r0, [r3, #0]
  2c9786:	3a01      	subs	r2, #1
  2c9788:	4041      	eors	r1, r0
  2c978a:	7019      	strb	r1, [r3, #0]
  2c978c:	3301      	adds	r3, #1
  2c978e:	4293      	cmp	r3, r2
  2c9790:	d3f1      	bcc.n	2c9776 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x142>
  2c9792:	68a3      	ldr	r3, [r4, #8]
  2c9794:	3501      	adds	r5, #1
  2c9796:	42ab      	cmp	r3, r5
  2c9798:	d997      	bls.n	2c96ca <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x96>
  2c979a:	68e0      	ldr	r0, [r4, #12]
  2c979c:	e7dd      	b.n	2c975a <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x126>
  2c979e:	46c0      	nop			(mov r8, r8)
  2c97a0:	003aa52c 	.word	0x003aa52c
  2c97a4:	fff46c78 	.word	0xfff46c78
