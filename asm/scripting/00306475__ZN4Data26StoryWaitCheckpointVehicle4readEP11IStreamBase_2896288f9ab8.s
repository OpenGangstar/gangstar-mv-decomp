/* _ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase
 * Data::StoryWaitCheckpointVehicle::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62680
 * Address: 0x00306475  Size: 0x1e4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitCheckpointVehicle
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62680
 * Status: analysis listing
 */

00306474 <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase>:
  306474:	b5f0      	push	{r4, r5, r6, r7, lr}
  306476:	4657      	mov	r7, sl
  306478:	4646      	mov	r6, r8
  30647a:	b4c0      	push	{r6, r7}
  30647c:	1d03      	adds	r3, r0, #4
  30647e:	b083      	sub	sp, #12
  306480:	1c04      	adds	r4, r0, #0
  306482:	1c0d      	adds	r5, r1, #0
  306484:	1c08      	adds	r0, r1, #0
  306486:	1c19      	adds	r1, r3, #0
  306488:	4698      	mov	r8, r3
  30648a:	f7c2 fde9 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30648e:	2301      	movs	r3, #1
  306490:	9301      	str	r3, [sp, #4]
  306492:	af01      	add	r7, sp, #4
  306494:	4e6c      	ldr	r6, [pc, #432]	(306648 <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x1d4>)
  306496:	783b      	ldrb	r3, [r7, #0]
  306498:	447e      	add	r6, pc
  30649a:	2b00      	cmp	r3, #0
  30649c:	d10f      	bne.n	3064be <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x4a>
  30649e:	4643      	mov	r3, r8
  3064a0:	1de2      	adds	r2, r4, #7
  3064a2:	7810      	ldrb	r0, [r2, #0]
  3064a4:	7819      	ldrb	r1, [r3, #0]
  3064a6:	4041      	eors	r1, r0
  3064a8:	7019      	strb	r1, [r3, #0]
  3064aa:	7810      	ldrb	r0, [r2, #0]
  3064ac:	4041      	eors	r1, r0
  3064ae:	7011      	strb	r1, [r2, #0]
  3064b0:	7818      	ldrb	r0, [r3, #0]
  3064b2:	3a01      	subs	r2, #1
  3064b4:	4041      	eors	r1, r0
  3064b6:	7019      	strb	r1, [r3, #0]
  3064b8:	3301      	adds	r3, #1
  3064ba:	4293      	cmp	r3, r2
  3064bc:	d3f1      	bcc.n	3064a2 <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x2e>
  3064be:	2308      	movs	r3, #8
  3064c0:	191b      	adds	r3, r3, r4
  3064c2:	1c19      	adds	r1, r3, #0
  3064c4:	1c28      	adds	r0, r5, #0
  3064c6:	4698      	mov	r8, r3
  3064c8:	f7c2 fdd2 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3064cc:	2301      	movs	r3, #1
  3064ce:	9301      	str	r3, [sp, #4]
  3064d0:	783b      	ldrb	r3, [r7, #0]
  3064d2:	2b00      	cmp	r3, #0
  3064d4:	d110      	bne.n	3064f8 <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x84>
  3064d6:	1c22      	adds	r2, r4, #0
  3064d8:	4643      	mov	r3, r8
  3064da:	320b      	adds	r2, #11
  3064dc:	7810      	ldrb	r0, [r2, #0]
  3064de:	7819      	ldrb	r1, [r3, #0]
  3064e0:	4041      	eors	r1, r0
  3064e2:	7019      	strb	r1, [r3, #0]
  3064e4:	7810      	ldrb	r0, [r2, #0]
  3064e6:	4041      	eors	r1, r0
  3064e8:	7011      	strb	r1, [r2, #0]
  3064ea:	7818      	ldrb	r0, [r3, #0]
  3064ec:	3a01      	subs	r2, #1
  3064ee:	4041      	eors	r1, r0
  3064f0:	7019      	strb	r1, [r3, #0]
  3064f2:	3301      	adds	r3, #1
  3064f4:	4293      	cmp	r3, r2
  3064f6:	d3f1      	bcc.n	3064dc <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x68>
  3064f8:	68e0      	ldr	r0, [r4, #12]
  3064fa:	2800      	cmp	r0, #0
  3064fc:	d001      	beq.n	306502 <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x8e>
  3064fe:	f77a ff8b 	bl	281418 <_ZdaPv>
  306502:	4b52      	ldr	r3, [pc, #328]	(30664c <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x1d8>)
  306504:	68a0      	ldr	r0, [r4, #8]
  306506:	4a52      	ldr	r2, [pc, #328]	(306650 <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x1dc>)
  306508:	18f1      	adds	r1, r6, r3
  30650a:	3001      	adds	r0, #1
  30650c:	469a      	mov	sl, r3
  30650e:	2302      	movs	r3, #2
  306510:	f77b f806 	bl	281520 <_Z11CustomAllocjPKcii>
  306514:	68a2      	ldr	r2, [r4, #8]
  306516:	1c01      	adds	r1, r0, #0
  306518:	60e0      	str	r0, [r4, #12]
  30651a:	2300      	movs	r3, #0
  30651c:	1c28      	adds	r0, r5, #0
  30651e:	f77b f9b3 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  306522:	68a3      	ldr	r3, [r4, #8]
  306524:	68e2      	ldr	r2, [r4, #12]
  306526:	2100      	movs	r1, #0
  306528:	1c28      	adds	r0, r5, #0
  30652a:	54d1      	strb	r1, [r2, r3]
  30652c:	2310      	movs	r3, #16
  30652e:	191b      	adds	r3, r3, r4
  306530:	1c19      	adds	r1, r3, #0
  306532:	4698      	mov	r8, r3
  306534:	f7c2 fd94 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  306538:	2301      	movs	r3, #1
  30653a:	9301      	str	r3, [sp, #4]
  30653c:	783b      	ldrb	r3, [r7, #0]
  30653e:	2b00      	cmp	r3, #0
  306540:	d110      	bne.n	306564 <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0xf0>
  306542:	1c22      	adds	r2, r4, #0
  306544:	4643      	mov	r3, r8
  306546:	3213      	adds	r2, #19
  306548:	7810      	ldrb	r0, [r2, #0]
  30654a:	7819      	ldrb	r1, [r3, #0]
  30654c:	4041      	eors	r1, r0
  30654e:	7019      	strb	r1, [r3, #0]
  306550:	7810      	ldrb	r0, [r2, #0]
  306552:	4041      	eors	r1, r0
  306554:	7011      	strb	r1, [r2, #0]
  306556:	7818      	ldrb	r0, [r3, #0]
  306558:	3a01      	subs	r2, #1
  30655a:	4041      	eors	r1, r0
  30655c:	7019      	strb	r1, [r3, #0]
  30655e:	3301      	adds	r3, #1
  306560:	4293      	cmp	r3, r2
  306562:	d3f1      	bcc.n	306548 <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0xd4>
  306564:	2314      	movs	r3, #20
  306566:	191b      	adds	r3, r3, r4
  306568:	1c19      	adds	r1, r3, #0
  30656a:	1c28      	adds	r0, r5, #0
  30656c:	4698      	mov	r8, r3
  30656e:	f7c2 fd77 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  306572:	2301      	movs	r3, #1
  306574:	9301      	str	r3, [sp, #4]
  306576:	783b      	ldrb	r3, [r7, #0]
  306578:	2b00      	cmp	r3, #0
  30657a:	d110      	bne.n	30659e <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x12a>
  30657c:	1c22      	adds	r2, r4, #0
  30657e:	4643      	mov	r3, r8
  306580:	3217      	adds	r2, #23
  306582:	7810      	ldrb	r0, [r2, #0]
  306584:	7819      	ldrb	r1, [r3, #0]
  306586:	4041      	eors	r1, r0
  306588:	7019      	strb	r1, [r3, #0]
  30658a:	7810      	ldrb	r0, [r2, #0]
  30658c:	4041      	eors	r1, r0
  30658e:	7011      	strb	r1, [r2, #0]
  306590:	7818      	ldrb	r0, [r3, #0]
  306592:	3a01      	subs	r2, #1
  306594:	4041      	eors	r1, r0
  306596:	7019      	strb	r1, [r3, #0]
  306598:	3301      	adds	r3, #1
  30659a:	4293      	cmp	r3, r2
  30659c:	d3f1      	bcc.n	306582 <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x10e>
  30659e:	2318      	movs	r3, #24
  3065a0:	191b      	adds	r3, r3, r4
  3065a2:	1c19      	adds	r1, r3, #0
  3065a4:	1c28      	adds	r0, r5, #0
  3065a6:	4698      	mov	r8, r3
  3065a8:	f7c2 fd62 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3065ac:	2301      	movs	r3, #1
  3065ae:	9301      	str	r3, [sp, #4]
  3065b0:	783b      	ldrb	r3, [r7, #0]
  3065b2:	2b00      	cmp	r3, #0
  3065b4:	d110      	bne.n	3065d8 <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x164>
  3065b6:	1c22      	adds	r2, r4, #0
  3065b8:	4643      	mov	r3, r8
  3065ba:	321b      	adds	r2, #27
  3065bc:	7810      	ldrb	r0, [r2, #0]
  3065be:	7819      	ldrb	r1, [r3, #0]
  3065c0:	4041      	eors	r1, r0
  3065c2:	7019      	strb	r1, [r3, #0]
  3065c4:	7810      	ldrb	r0, [r2, #0]
  3065c6:	4041      	eors	r1, r0
  3065c8:	7011      	strb	r1, [r2, #0]
  3065ca:	7818      	ldrb	r0, [r3, #0]
  3065cc:	3a01      	subs	r2, #1
  3065ce:	4041      	eors	r1, r0
  3065d0:	7019      	strb	r1, [r3, #0]
  3065d2:	3301      	adds	r3, #1
  3065d4:	4293      	cmp	r3, r2
  3065d6:	d3f1      	bcc.n	3065bc <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x148>
  3065d8:	69e0      	ldr	r0, [r4, #28]
  3065da:	2800      	cmp	r0, #0
  3065dc:	d001      	beq.n	3065e2 <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x16e>
  3065de:	f77a ff1b 	bl	281418 <_ZdaPv>
  3065e2:	69a0      	ldr	r0, [r4, #24]
  3065e4:	4653      	mov	r3, sl
  3065e6:	18f1      	adds	r1, r6, r3
  3065e8:	4a1a      	ldr	r2, [pc, #104]	(306654 <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x1e0>)
  3065ea:	2302      	movs	r3, #2
  3065ec:	3001      	adds	r0, #1
  3065ee:	f77a ff97 	bl	281520 <_Z11CustomAllocjPKcii>
  3065f2:	69a2      	ldr	r2, [r4, #24]
  3065f4:	1c01      	adds	r1, r0, #0
  3065f6:	61e0      	str	r0, [r4, #28]
  3065f8:	2300      	movs	r3, #0
  3065fa:	1c28      	adds	r0, r5, #0
  3065fc:	f77b f944 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  306600:	69a3      	ldr	r3, [r4, #24]
  306602:	69e2      	ldr	r2, [r4, #28]
  306604:	1c26      	adds	r6, r4, #0
  306606:	2100      	movs	r1, #0
  306608:	3620      	adds	r6, #32
  30660a:	54d1      	strb	r1, [r2, r3]
  30660c:	1c28      	adds	r0, r5, #0
  30660e:	1c31      	adds	r1, r6, #0
  306610:	f7c2 fd26 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  306614:	2301      	movs	r3, #1
  306616:	9301      	str	r3, [sp, #4]
  306618:	783b      	ldrb	r3, [r7, #0]
  30661a:	2b00      	cmp	r3, #0
  30661c:	d10e      	bne.n	30663c <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x1c8>
  30661e:	3423      	adds	r4, #35
  306620:	7822      	ldrb	r2, [r4, #0]
  306622:	7833      	ldrb	r3, [r6, #0]
  306624:	4053      	eors	r3, r2
  306626:	7033      	strb	r3, [r6, #0]
  306628:	7822      	ldrb	r2, [r4, #0]
  30662a:	4053      	eors	r3, r2
  30662c:	7023      	strb	r3, [r4, #0]
  30662e:	7832      	ldrb	r2, [r6, #0]
  306630:	3c01      	subs	r4, #1
  306632:	4053      	eors	r3, r2
  306634:	7033      	strb	r3, [r6, #0]
  306636:	3601      	adds	r6, #1
  306638:	42a6      	cmp	r6, r4
  30663a:	d3f1      	bcc.n	306620 <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x1ac>
  30663c:	b003      	add	sp, #12
  30663e:	bc0c      	pop	{r2, r3}
  306640:	4690      	mov	r8, r2
  306642:	469a      	mov	sl, r3
  306644:	bdf0      	pop	{r4, r5, r6, r7, pc}
  306646:	46c0      	nop			(mov r8, r8)
  306648:	0036d6ec 	.word	0x0036d6ec
  30664c:	fff48c6c 	.word	0xfff48c6c
  306650:	000009fc 	.word	0x000009fc
  306654:	00000a0e 	.word	0x00000a0e
