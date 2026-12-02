/* _ZN4Data11TutorialPop4readEP11IStreamBase
 * Data::TutorialPop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58895
 * Address: 0x002fe689  Size: 0xaa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::TutorialPop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58895
 * Status: analysis listing
 */

002fe688 <_ZN4Data11TutorialPop4readEP11IStreamBase>:
  2fe688:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fe68a:	1d07      	adds	r7, r0, #4
  2fe68c:	b083      	sub	sp, #12
  2fe68e:	1c04      	adds	r4, r0, #0
  2fe690:	1c0e      	adds	r6, r1, #0
  2fe692:	1c08      	adds	r0, r1, #0
  2fe694:	1c39      	adds	r1, r7, #0
  2fe696:	f7ca fce3 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe69a:	2301      	movs	r3, #1
  2fe69c:	9301      	str	r3, [sp, #4]
  2fe69e:	ad01      	add	r5, sp, #4
  2fe6a0:	782b      	ldrb	r3, [r5, #0]
  2fe6a2:	2b00      	cmp	r3, #0
  2fe6a4:	d10e      	bne.n	2fe6c4 <_ZN4Data11TutorialPop4readEP11IStreamBase+0x3c>
  2fe6a6:	1de3      	adds	r3, r4, #7
  2fe6a8:	7819      	ldrb	r1, [r3, #0]
  2fe6aa:	783a      	ldrb	r2, [r7, #0]
  2fe6ac:	404a      	eors	r2, r1
  2fe6ae:	703a      	strb	r2, [r7, #0]
  2fe6b0:	7819      	ldrb	r1, [r3, #0]
  2fe6b2:	404a      	eors	r2, r1
  2fe6b4:	701a      	strb	r2, [r3, #0]
  2fe6b6:	7839      	ldrb	r1, [r7, #0]
  2fe6b8:	3b01      	subs	r3, #1
  2fe6ba:	404a      	eors	r2, r1
  2fe6bc:	703a      	strb	r2, [r7, #0]
  2fe6be:	3701      	adds	r7, #1
  2fe6c0:	429f      	cmp	r7, r3
  2fe6c2:	d3f1      	bcc.n	2fe6a8 <_ZN4Data11TutorialPop4readEP11IStreamBase+0x20>
  2fe6c4:	1c27      	adds	r7, r4, #0
  2fe6c6:	3708      	adds	r7, #8
  2fe6c8:	1c30      	adds	r0, r6, #0
  2fe6ca:	1c39      	adds	r1, r7, #0
  2fe6cc:	f7ca fcc8 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe6d0:	2301      	movs	r3, #1
  2fe6d2:	9301      	str	r3, [sp, #4]
  2fe6d4:	782b      	ldrb	r3, [r5, #0]
  2fe6d6:	2b00      	cmp	r3, #0
  2fe6d8:	d10f      	bne.n	2fe6fa <_ZN4Data11TutorialPop4readEP11IStreamBase+0x72>
  2fe6da:	1c23      	adds	r3, r4, #0
  2fe6dc:	330b      	adds	r3, #11
  2fe6de:	7819      	ldrb	r1, [r3, #0]
  2fe6e0:	783a      	ldrb	r2, [r7, #0]
  2fe6e2:	404a      	eors	r2, r1
  2fe6e4:	703a      	strb	r2, [r7, #0]
  2fe6e6:	7819      	ldrb	r1, [r3, #0]
  2fe6e8:	404a      	eors	r2, r1
  2fe6ea:	701a      	strb	r2, [r3, #0]
  2fe6ec:	7839      	ldrb	r1, [r7, #0]
  2fe6ee:	3b01      	subs	r3, #1
  2fe6f0:	404a      	eors	r2, r1
  2fe6f2:	703a      	strb	r2, [r7, #0]
  2fe6f4:	3701      	adds	r7, #1
  2fe6f6:	429f      	cmp	r7, r3
  2fe6f8:	d3f1      	bcc.n	2fe6de <_ZN4Data11TutorialPop4readEP11IStreamBase+0x56>
  2fe6fa:	1c27      	adds	r7, r4, #0
  2fe6fc:	370c      	adds	r7, #12
  2fe6fe:	1c30      	adds	r0, r6, #0
  2fe700:	1c39      	adds	r1, r7, #0
  2fe702:	f7ca fcad 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe706:	2301      	movs	r3, #1
  2fe708:	9301      	str	r3, [sp, #4]
  2fe70a:	782b      	ldrb	r3, [r5, #0]
  2fe70c:	2b00      	cmp	r3, #0
  2fe70e:	d10e      	bne.n	2fe72e <_ZN4Data11TutorialPop4readEP11IStreamBase+0xa6>
  2fe710:	340f      	adds	r4, #15
  2fe712:	7822      	ldrb	r2, [r4, #0]
  2fe714:	783b      	ldrb	r3, [r7, #0]
  2fe716:	4053      	eors	r3, r2
  2fe718:	703b      	strb	r3, [r7, #0]
  2fe71a:	7822      	ldrb	r2, [r4, #0]
  2fe71c:	4053      	eors	r3, r2
  2fe71e:	7023      	strb	r3, [r4, #0]
  2fe720:	783a      	ldrb	r2, [r7, #0]
  2fe722:	3c01      	subs	r4, #1
  2fe724:	4053      	eors	r3, r2
  2fe726:	703b      	strb	r3, [r7, #0]
  2fe728:	3701      	adds	r7, #1
  2fe72a:	42a7      	cmp	r7, r4
  2fe72c:	d3f1      	bcc.n	2fe712 <_ZN4Data11TutorialPop4readEP11IStreamBase+0x8a>
  2fe72e:	b003      	add	sp, #12
  2fe730:	bdf0      	pop	{r4, r5, r6, r7, pc}
