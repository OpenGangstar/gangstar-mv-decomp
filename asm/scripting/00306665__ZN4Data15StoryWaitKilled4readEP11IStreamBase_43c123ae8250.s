/* _ZN4Data15StoryWaitKilled4readEP11IStreamBase
 * Data::StoryWaitKilled::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72394
 * Address: 0x00306665  Size: 0x284
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitKilled
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72394
 * Status: analysis listing
 */

00306664 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase>:
  306664:	b5f0      	push	{r4, r5, r6, r7, lr}
  306666:	4657      	mov	r7, sl
  306668:	4646      	mov	r6, r8
  30666a:	b4c0      	push	{r6, r7}
  30666c:	1d03      	adds	r3, r0, #4
  30666e:	b083      	sub	sp, #12
  306670:	1c04      	adds	r4, r0, #0
  306672:	1c0d      	adds	r5, r1, #0
  306674:	1c08      	adds	r0, r1, #0
  306676:	1c19      	adds	r1, r3, #0
  306678:	4698      	mov	r8, r3
  30667a:	f7c2 fcf1 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30667e:	2301      	movs	r3, #1
  306680:	9301      	str	r3, [sp, #4]
  306682:	af01      	add	r7, sp, #4
  306684:	4e91      	ldr	r6, [pc, #580]	(3068cc <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x268>)
  306686:	783b      	ldrb	r3, [r7, #0]
  306688:	447e      	add	r6, pc
  30668a:	2b00      	cmp	r3, #0
  30668c:	d10f      	bne.n	3066ae <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x4a>
  30668e:	4643      	mov	r3, r8
  306690:	1de2      	adds	r2, r4, #7
  306692:	7810      	ldrb	r0, [r2, #0]
  306694:	7819      	ldrb	r1, [r3, #0]
  306696:	4041      	eors	r1, r0
  306698:	7019      	strb	r1, [r3, #0]
  30669a:	7810      	ldrb	r0, [r2, #0]
  30669c:	4041      	eors	r1, r0
  30669e:	7011      	strb	r1, [r2, #0]
  3066a0:	7818      	ldrb	r0, [r3, #0]
  3066a2:	3a01      	subs	r2, #1
  3066a4:	4041      	eors	r1, r0
  3066a6:	7019      	strb	r1, [r3, #0]
  3066a8:	3301      	adds	r3, #1
  3066aa:	4293      	cmp	r3, r2
  3066ac:	d3f1      	bcc.n	306692 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x2e>
  3066ae:	2308      	movs	r3, #8
  3066b0:	191b      	adds	r3, r3, r4
  3066b2:	1c19      	adds	r1, r3, #0
  3066b4:	1c28      	adds	r0, r5, #0
  3066b6:	4698      	mov	r8, r3
  3066b8:	f7c2 fcda 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3066bc:	2301      	movs	r3, #1
  3066be:	9301      	str	r3, [sp, #4]
  3066c0:	783b      	ldrb	r3, [r7, #0]
  3066c2:	2b00      	cmp	r3, #0
  3066c4:	d110      	bne.n	3066e8 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x84>
  3066c6:	1c22      	adds	r2, r4, #0
  3066c8:	4643      	mov	r3, r8
  3066ca:	320b      	adds	r2, #11
  3066cc:	7810      	ldrb	r0, [r2, #0]
  3066ce:	7819      	ldrb	r1, [r3, #0]
  3066d0:	4041      	eors	r1, r0
  3066d2:	7019      	strb	r1, [r3, #0]
  3066d4:	7810      	ldrb	r0, [r2, #0]
  3066d6:	4041      	eors	r1, r0
  3066d8:	7011      	strb	r1, [r2, #0]
  3066da:	7818      	ldrb	r0, [r3, #0]
  3066dc:	3a01      	subs	r2, #1
  3066de:	4041      	eors	r1, r0
  3066e0:	7019      	strb	r1, [r3, #0]
  3066e2:	3301      	adds	r3, #1
  3066e4:	4293      	cmp	r3, r2
  3066e6:	d3f1      	bcc.n	3066cc <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x68>
  3066e8:	68e0      	ldr	r0, [r4, #12]
  3066ea:	2800      	cmp	r0, #0
  3066ec:	d001      	beq.n	3066f2 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x8e>
  3066ee:	f77a fe93 	bl	281418 <_ZdaPv>
  3066f2:	4b77      	ldr	r3, [pc, #476]	(3068d0 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x26c>)
  3066f4:	68a0      	ldr	r0, [r4, #8]
  3066f6:	4a77      	ldr	r2, [pc, #476]	(3068d4 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x270>)
  3066f8:	18f1      	adds	r1, r6, r3
  3066fa:	3001      	adds	r0, #1
  3066fc:	4698      	mov	r8, r3
  3066fe:	2302      	movs	r3, #2
  306700:	f77a ff0e 	bl	281520 <_Z11CustomAllocjPKcii>
  306704:	68a2      	ldr	r2, [r4, #8]
  306706:	1c01      	adds	r1, r0, #0
  306708:	60e0      	str	r0, [r4, #12]
  30670a:	2300      	movs	r3, #0
  30670c:	1c28      	adds	r0, r5, #0
  30670e:	f77b f8bb 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  306712:	68a3      	ldr	r3, [r4, #8]
  306714:	68e2      	ldr	r2, [r4, #12]
  306716:	2100      	movs	r1, #0
  306718:	1c28      	adds	r0, r5, #0
  30671a:	54d1      	strb	r1, [r2, r3]
  30671c:	2310      	movs	r3, #16
  30671e:	191b      	adds	r3, r3, r4
  306720:	1c19      	adds	r1, r3, #0
  306722:	469a      	mov	sl, r3
  306724:	f7c2 fca4 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  306728:	2301      	movs	r3, #1
  30672a:	9301      	str	r3, [sp, #4]
  30672c:	783b      	ldrb	r3, [r7, #0]
  30672e:	2b00      	cmp	r3, #0
  306730:	d110      	bne.n	306754 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0xf0>
  306732:	1c22      	adds	r2, r4, #0
  306734:	4653      	mov	r3, sl
  306736:	3213      	adds	r2, #19
  306738:	7810      	ldrb	r0, [r2, #0]
  30673a:	7819      	ldrb	r1, [r3, #0]
  30673c:	4041      	eors	r1, r0
  30673e:	7019      	strb	r1, [r3, #0]
  306740:	7810      	ldrb	r0, [r2, #0]
  306742:	4041      	eors	r1, r0
  306744:	7011      	strb	r1, [r2, #0]
  306746:	7818      	ldrb	r0, [r3, #0]
  306748:	3a01      	subs	r2, #1
  30674a:	4041      	eors	r1, r0
  30674c:	7019      	strb	r1, [r3, #0]
  30674e:	3301      	adds	r3, #1
  306750:	4293      	cmp	r3, r2
  306752:	d3f1      	bcc.n	306738 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0xd4>
  306754:	6960      	ldr	r0, [r4, #20]
  306756:	2800      	cmp	r0, #0
  306758:	d001      	beq.n	30675e <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0xfa>
  30675a:	f77a fe5d 	bl	281418 <_ZdaPv>
  30675e:	6920      	ldr	r0, [r4, #16]
  306760:	4643      	mov	r3, r8
  306762:	18f1      	adds	r1, r6, r3
  306764:	4a5c      	ldr	r2, [pc, #368]	(3068d8 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x274>)
  306766:	2302      	movs	r3, #2
  306768:	3001      	adds	r0, #1
  30676a:	f77a fed9 	bl	281520 <_Z11CustomAllocjPKcii>
  30676e:	6922      	ldr	r2, [r4, #16]
  306770:	1c01      	adds	r1, r0, #0
  306772:	6160      	str	r0, [r4, #20]
  306774:	2300      	movs	r3, #0
  306776:	1c28      	adds	r0, r5, #0
  306778:	f77b f886 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30677c:	6923      	ldr	r3, [r4, #16]
  30677e:	6962      	ldr	r2, [r4, #20]
  306780:	2100      	movs	r1, #0
  306782:	1c28      	adds	r0, r5, #0
  306784:	54d1      	strb	r1, [r2, r3]
  306786:	2318      	movs	r3, #24
  306788:	191b      	adds	r3, r3, r4
  30678a:	1c19      	adds	r1, r3, #0
  30678c:	469a      	mov	sl, r3
  30678e:	f7c2 fc6f 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  306792:	2301      	movs	r3, #1
  306794:	9301      	str	r3, [sp, #4]
  306796:	783b      	ldrb	r3, [r7, #0]
  306798:	2b00      	cmp	r3, #0
  30679a:	d110      	bne.n	3067be <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x15a>
  30679c:	1c22      	adds	r2, r4, #0
  30679e:	4653      	mov	r3, sl
  3067a0:	321b      	adds	r2, #27
  3067a2:	7810      	ldrb	r0, [r2, #0]
  3067a4:	7819      	ldrb	r1, [r3, #0]
  3067a6:	4041      	eors	r1, r0
  3067a8:	7019      	strb	r1, [r3, #0]
  3067aa:	7810      	ldrb	r0, [r2, #0]
  3067ac:	4041      	eors	r1, r0
  3067ae:	7011      	strb	r1, [r2, #0]
  3067b0:	7818      	ldrb	r0, [r3, #0]
  3067b2:	3a01      	subs	r2, #1
  3067b4:	4041      	eors	r1, r0
  3067b6:	7019      	strb	r1, [r3, #0]
  3067b8:	3301      	adds	r3, #1
  3067ba:	4293      	cmp	r3, r2
  3067bc:	d3f1      	bcc.n	3067a2 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x13e>
  3067be:	69e0      	ldr	r0, [r4, #28]
  3067c0:	2800      	cmp	r0, #0
  3067c2:	d001      	beq.n	3067c8 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x164>
  3067c4:	f77a fe28 	bl	281418 <_ZdaPv>
  3067c8:	69a0      	ldr	r0, [r4, #24]
  3067ca:	4643      	mov	r3, r8
  3067cc:	18f1      	adds	r1, r6, r3
  3067ce:	4a43      	ldr	r2, [pc, #268]	(3068dc <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x278>)
  3067d0:	2302      	movs	r3, #2
  3067d2:	3001      	adds	r0, #1
  3067d4:	f77a fea4 	bl	281520 <_Z11CustomAllocjPKcii>
  3067d8:	69a2      	ldr	r2, [r4, #24]
  3067da:	1c01      	adds	r1, r0, #0
  3067dc:	61e0      	str	r0, [r4, #28]
  3067de:	2300      	movs	r3, #0
  3067e0:	1c28      	adds	r0, r5, #0
  3067e2:	f77b f851 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3067e6:	69a3      	ldr	r3, [r4, #24]
  3067e8:	69e2      	ldr	r2, [r4, #28]
  3067ea:	2100      	movs	r1, #0
  3067ec:	1c28      	adds	r0, r5, #0
  3067ee:	54d1      	strb	r1, [r2, r3]
  3067f0:	2320      	movs	r3, #32
  3067f2:	191b      	adds	r3, r3, r4
  3067f4:	1c19      	adds	r1, r3, #0
  3067f6:	469a      	mov	sl, r3
  3067f8:	f7c2 fc3a 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3067fc:	2301      	movs	r3, #1
  3067fe:	9301      	str	r3, [sp, #4]
  306800:	783b      	ldrb	r3, [r7, #0]
  306802:	2b00      	cmp	r3, #0
  306804:	d110      	bne.n	306828 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x1c4>
  306806:	1c22      	adds	r2, r4, #0
  306808:	4653      	mov	r3, sl
  30680a:	3223      	adds	r2, #35
  30680c:	7810      	ldrb	r0, [r2, #0]
  30680e:	7819      	ldrb	r1, [r3, #0]
  306810:	4041      	eors	r1, r0
  306812:	7019      	strb	r1, [r3, #0]
  306814:	7810      	ldrb	r0, [r2, #0]
  306816:	4041      	eors	r1, r0
  306818:	7011      	strb	r1, [r2, #0]
  30681a:	7818      	ldrb	r0, [r3, #0]
  30681c:	3a01      	subs	r2, #1
  30681e:	4041      	eors	r1, r0
  306820:	7019      	strb	r1, [r3, #0]
  306822:	3301      	adds	r3, #1
  306824:	4293      	cmp	r3, r2
  306826:	d3f1      	bcc.n	30680c <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x1a8>
  306828:	6a60      	ldr	r0, [r4, #36]
  30682a:	2800      	cmp	r0, #0
  30682c:	d001      	beq.n	306832 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x1ce>
  30682e:	f77a fdf3 	bl	281418 <_ZdaPv>
  306832:	6a20      	ldr	r0, [r4, #32]
  306834:	4643      	mov	r3, r8
  306836:	18f1      	adds	r1, r6, r3
  306838:	4a29      	ldr	r2, [pc, #164]	(3068e0 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x27c>)
  30683a:	2302      	movs	r3, #2
  30683c:	3001      	adds	r0, #1
  30683e:	f77a fe6f 	bl	281520 <_Z11CustomAllocjPKcii>
  306842:	6a22      	ldr	r2, [r4, #32]
  306844:	1c01      	adds	r1, r0, #0
  306846:	6260      	str	r0, [r4, #36]
  306848:	2300      	movs	r3, #0
  30684a:	1c28      	adds	r0, r5, #0
  30684c:	f77b f81c 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  306850:	6a23      	ldr	r3, [r4, #32]
  306852:	6a62      	ldr	r2, [r4, #36]
  306854:	2100      	movs	r1, #0
  306856:	1c28      	adds	r0, r5, #0
  306858:	54d1      	strb	r1, [r2, r3]
  30685a:	2328      	movs	r3, #40
  30685c:	191b      	adds	r3, r3, r4
  30685e:	1c19      	adds	r1, r3, #0
  306860:	469a      	mov	sl, r3
  306862:	f7c2 fc05 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  306866:	2301      	movs	r3, #1
  306868:	9301      	str	r3, [sp, #4]
  30686a:	783b      	ldrb	r3, [r7, #0]
  30686c:	2b00      	cmp	r3, #0
  30686e:	d110      	bne.n	306892 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x22e>
  306870:	1c22      	adds	r2, r4, #0
  306872:	4653      	mov	r3, sl
  306874:	322b      	adds	r2, #43
  306876:	7810      	ldrb	r0, [r2, #0]
  306878:	7819      	ldrb	r1, [r3, #0]
  30687a:	4041      	eors	r1, r0
  30687c:	7019      	strb	r1, [r3, #0]
  30687e:	7810      	ldrb	r0, [r2, #0]
  306880:	4041      	eors	r1, r0
  306882:	7011      	strb	r1, [r2, #0]
  306884:	7818      	ldrb	r0, [r3, #0]
  306886:	3a01      	subs	r2, #1
  306888:	4041      	eors	r1, r0
  30688a:	7019      	strb	r1, [r3, #0]
  30688c:	3301      	adds	r3, #1
  30688e:	4293      	cmp	r3, r2
  306890:	d3f1      	bcc.n	306876 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x212>
  306892:	6ae0      	ldr	r0, [r4, #44]
  306894:	2800      	cmp	r0, #0
  306896:	d001      	beq.n	30689c <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x238>
  306898:	f77a fdbe 	bl	281418 <_ZdaPv>
  30689c:	6aa0      	ldr	r0, [r4, #40]
  30689e:	4643      	mov	r3, r8
  3068a0:	18f1      	adds	r1, r6, r3
  3068a2:	4a10      	ldr	r2, [pc, #64]	(3068e4 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x280>)
  3068a4:	2302      	movs	r3, #2
  3068a6:	3001      	adds	r0, #1
  3068a8:	f77a fe3a 	bl	281520 <_Z11CustomAllocjPKcii>
  3068ac:	6aa2      	ldr	r2, [r4, #40]
  3068ae:	1c01      	adds	r1, r0, #0
  3068b0:	62e0      	str	r0, [r4, #44]
  3068b2:	2300      	movs	r3, #0
  3068b4:	1c28      	adds	r0, r5, #0
  3068b6:	f77a ffe7 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3068ba:	6ae2      	ldr	r2, [r4, #44]
  3068bc:	6aa3      	ldr	r3, [r4, #40]
  3068be:	2100      	movs	r1, #0
  3068c0:	b003      	add	sp, #12
  3068c2:	54d1      	strb	r1, [r2, r3]
  3068c4:	bc0c      	pop	{r2, r3}
  3068c6:	4690      	mov	r8, r2
  3068c8:	469a      	mov	sl, r3
  3068ca:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3068cc:	0036d4fc 	.word	0x0036d4fc
  3068d0:	fff48c6c 	.word	0xfff48c6c
  3068d4:	00000a2a 	.word	0x00000a2a
  3068d8:	00000a34 	.word	0x00000a34
  3068dc:	00000a3e 	.word	0x00000a3e
  3068e0:	00000a48 	.word	0x00000a48
  3068e4:	00000a52 	.word	0x00000a52
