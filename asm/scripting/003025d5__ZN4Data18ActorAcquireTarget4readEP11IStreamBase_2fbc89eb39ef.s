/* _ZN4Data18ActorAcquireTarget4readEP11IStreamBase
 * Data::ActorAcquireTarget::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55390
 * Address: 0x003025d5  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorAcquireTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55390
 * Status: analysis listing
 */

003025d4 <_ZN4Data18ActorAcquireTarget4readEP11IStreamBase>:
  3025d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3025d6:	4647      	mov	r7, r8
  3025d8:	b480      	push	{r7}
  3025da:	1d03      	adds	r3, r0, #4
  3025dc:	b082      	sub	sp, #8
  3025de:	1c04      	adds	r4, r0, #0
  3025e0:	1c0e      	adds	r6, r1, #0
  3025e2:	1c08      	adds	r0, r1, #0
  3025e4:	1c19      	adds	r1, r3, #0
  3025e6:	4698      	mov	r8, r3
  3025e8:	f7c6 fd3a 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3025ec:	2301      	movs	r3, #1
  3025ee:	9301      	str	r3, [sp, #4]
  3025f0:	af01      	add	r7, sp, #4
  3025f2:	4d27      	ldr	r5, [pc, #156]	(302690 <_ZN4Data18ActorAcquireTarget4readEP11IStreamBase+0xbc>)
  3025f4:	783b      	ldrb	r3, [r7, #0]
  3025f6:	447d      	add	r5, pc
  3025f8:	2b00      	cmp	r3, #0
  3025fa:	d10f      	bne.n	30261c <_ZN4Data18ActorAcquireTarget4readEP11IStreamBase+0x48>
  3025fc:	4643      	mov	r3, r8
  3025fe:	1de2      	adds	r2, r4, #7
  302600:	7810      	ldrb	r0, [r2, #0]
  302602:	7819      	ldrb	r1, [r3, #0]
  302604:	4041      	eors	r1, r0
  302606:	7019      	strb	r1, [r3, #0]
  302608:	7810      	ldrb	r0, [r2, #0]
  30260a:	4041      	eors	r1, r0
  30260c:	7011      	strb	r1, [r2, #0]
  30260e:	7818      	ldrb	r0, [r3, #0]
  302610:	3a01      	subs	r2, #1
  302612:	4041      	eors	r1, r0
  302614:	7019      	strb	r1, [r3, #0]
  302616:	3301      	adds	r3, #1
  302618:	4293      	cmp	r3, r2
  30261a:	d3f1      	bcc.n	302600 <_ZN4Data18ActorAcquireTarget4readEP11IStreamBase+0x2c>
  30261c:	2308      	movs	r3, #8
  30261e:	191b      	adds	r3, r3, r4
  302620:	1c19      	adds	r1, r3, #0
  302622:	1c30      	adds	r0, r6, #0
  302624:	4698      	mov	r8, r3
  302626:	f7c6 fd23 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30262a:	2301      	movs	r3, #1
  30262c:	9301      	str	r3, [sp, #4]
  30262e:	783b      	ldrb	r3, [r7, #0]
  302630:	2b00      	cmp	r3, #0
  302632:	d110      	bne.n	302656 <_ZN4Data18ActorAcquireTarget4readEP11IStreamBase+0x82>
  302634:	1c22      	adds	r2, r4, #0
  302636:	4643      	mov	r3, r8
  302638:	320b      	adds	r2, #11
  30263a:	7810      	ldrb	r0, [r2, #0]
  30263c:	7819      	ldrb	r1, [r3, #0]
  30263e:	4041      	eors	r1, r0
  302640:	7019      	strb	r1, [r3, #0]
  302642:	7810      	ldrb	r0, [r2, #0]
  302644:	4041      	eors	r1, r0
  302646:	7011      	strb	r1, [r2, #0]
  302648:	7818      	ldrb	r0, [r3, #0]
  30264a:	3a01      	subs	r2, #1
  30264c:	4041      	eors	r1, r0
  30264e:	7019      	strb	r1, [r3, #0]
  302650:	3301      	adds	r3, #1
  302652:	4293      	cmp	r3, r2
  302654:	d3f1      	bcc.n	30263a <_ZN4Data18ActorAcquireTarget4readEP11IStreamBase+0x66>
  302656:	68e0      	ldr	r0, [r4, #12]
  302658:	2800      	cmp	r0, #0
  30265a:	d001      	beq.n	302660 <_ZN4Data18ActorAcquireTarget4readEP11IStreamBase+0x8c>
  30265c:	f77e fedc 	bl	281418 <_ZdaPv>
  302660:	68a0      	ldr	r0, [r4, #8]
  302662:	490c      	ldr	r1, [pc, #48]	(302694 <_ZN4Data18ActorAcquireTarget4readEP11IStreamBase+0xc0>)
  302664:	221c      	movs	r2, #28
  302666:	2302      	movs	r3, #2
  302668:	1869      	adds	r1, r5, r1
  30266a:	3001      	adds	r0, #1
  30266c:	f77e ff58 	bl	281520 <_Z11CustomAllocjPKcii>
  302670:	68a2      	ldr	r2, [r4, #8]
  302672:	1c01      	adds	r1, r0, #0
  302674:	60e0      	str	r0, [r4, #12]
  302676:	2300      	movs	r3, #0
  302678:	1c30      	adds	r0, r6, #0
  30267a:	f77f f905 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30267e:	68e2      	ldr	r2, [r4, #12]
  302680:	68a3      	ldr	r3, [r4, #8]
  302682:	2100      	movs	r1, #0
  302684:	b002      	add	sp, #8
  302686:	54d1      	strb	r1, [r2, r3]
  302688:	bc04      	pop	{r2}
  30268a:	4690      	mov	r8, r2
  30268c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30268e:	46c0      	nop			(mov r8, r8)
  302690:	0037158e 	.word	0x0037158e
  302694:	fff48c6c 	.word	0xfff48c6c
