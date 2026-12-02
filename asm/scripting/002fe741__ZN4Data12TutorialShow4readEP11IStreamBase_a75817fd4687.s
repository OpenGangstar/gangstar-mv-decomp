/* _ZN4Data12TutorialShow4readEP11IStreamBase
 * Data::TutorialShow::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59629
 * Address: 0x002fe741  Size: 0xaa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::TutorialShow
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59629
 * Status: analysis listing
 */

002fe740 <_ZN4Data12TutorialShow4readEP11IStreamBase>:
  2fe740:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fe742:	1d07      	adds	r7, r0, #4
  2fe744:	b083      	sub	sp, #12
  2fe746:	1c04      	adds	r4, r0, #0
  2fe748:	1c0e      	adds	r6, r1, #0
  2fe74a:	1c08      	adds	r0, r1, #0
  2fe74c:	1c39      	adds	r1, r7, #0
  2fe74e:	f7ca fc87 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe752:	2301      	movs	r3, #1
  2fe754:	9301      	str	r3, [sp, #4]
  2fe756:	ad01      	add	r5, sp, #4
  2fe758:	782b      	ldrb	r3, [r5, #0]
  2fe75a:	2b00      	cmp	r3, #0
  2fe75c:	d10e      	bne.n	2fe77c <_ZN4Data12TutorialShow4readEP11IStreamBase+0x3c>
  2fe75e:	1de3      	adds	r3, r4, #7
  2fe760:	7819      	ldrb	r1, [r3, #0]
  2fe762:	783a      	ldrb	r2, [r7, #0]
  2fe764:	404a      	eors	r2, r1
  2fe766:	703a      	strb	r2, [r7, #0]
  2fe768:	7819      	ldrb	r1, [r3, #0]
  2fe76a:	404a      	eors	r2, r1
  2fe76c:	701a      	strb	r2, [r3, #0]
  2fe76e:	7839      	ldrb	r1, [r7, #0]
  2fe770:	3b01      	subs	r3, #1
  2fe772:	404a      	eors	r2, r1
  2fe774:	703a      	strb	r2, [r7, #0]
  2fe776:	3701      	adds	r7, #1
  2fe778:	429f      	cmp	r7, r3
  2fe77a:	d3f1      	bcc.n	2fe760 <_ZN4Data12TutorialShow4readEP11IStreamBase+0x20>
  2fe77c:	1c27      	adds	r7, r4, #0
  2fe77e:	3708      	adds	r7, #8
  2fe780:	1c30      	adds	r0, r6, #0
  2fe782:	1c39      	adds	r1, r7, #0
  2fe784:	f7ca fc6c 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe788:	2301      	movs	r3, #1
  2fe78a:	9301      	str	r3, [sp, #4]
  2fe78c:	782b      	ldrb	r3, [r5, #0]
  2fe78e:	2b00      	cmp	r3, #0
  2fe790:	d10f      	bne.n	2fe7b2 <_ZN4Data12TutorialShow4readEP11IStreamBase+0x72>
  2fe792:	1c23      	adds	r3, r4, #0
  2fe794:	330b      	adds	r3, #11
  2fe796:	7819      	ldrb	r1, [r3, #0]
  2fe798:	783a      	ldrb	r2, [r7, #0]
  2fe79a:	404a      	eors	r2, r1
  2fe79c:	703a      	strb	r2, [r7, #0]
  2fe79e:	7819      	ldrb	r1, [r3, #0]
  2fe7a0:	404a      	eors	r2, r1
  2fe7a2:	701a      	strb	r2, [r3, #0]
  2fe7a4:	7839      	ldrb	r1, [r7, #0]
  2fe7a6:	3b01      	subs	r3, #1
  2fe7a8:	404a      	eors	r2, r1
  2fe7aa:	703a      	strb	r2, [r7, #0]
  2fe7ac:	3701      	adds	r7, #1
  2fe7ae:	429f      	cmp	r7, r3
  2fe7b0:	d3f1      	bcc.n	2fe796 <_ZN4Data12TutorialShow4readEP11IStreamBase+0x56>
  2fe7b2:	1c27      	adds	r7, r4, #0
  2fe7b4:	370c      	adds	r7, #12
  2fe7b6:	1c30      	adds	r0, r6, #0
  2fe7b8:	1c39      	adds	r1, r7, #0
  2fe7ba:	f7ca fc51 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe7be:	2301      	movs	r3, #1
  2fe7c0:	9301      	str	r3, [sp, #4]
  2fe7c2:	782b      	ldrb	r3, [r5, #0]
  2fe7c4:	2b00      	cmp	r3, #0
  2fe7c6:	d10e      	bne.n	2fe7e6 <_ZN4Data12TutorialShow4readEP11IStreamBase+0xa6>
  2fe7c8:	340f      	adds	r4, #15
  2fe7ca:	7822      	ldrb	r2, [r4, #0]
  2fe7cc:	783b      	ldrb	r3, [r7, #0]
  2fe7ce:	4053      	eors	r3, r2
  2fe7d0:	703b      	strb	r3, [r7, #0]
  2fe7d2:	7822      	ldrb	r2, [r4, #0]
  2fe7d4:	4053      	eors	r3, r2
  2fe7d6:	7023      	strb	r3, [r4, #0]
  2fe7d8:	783a      	ldrb	r2, [r7, #0]
  2fe7da:	3c01      	subs	r4, #1
  2fe7dc:	4053      	eors	r3, r2
  2fe7de:	703b      	strb	r3, [r7, #0]
  2fe7e0:	3701      	adds	r7, #1
  2fe7e2:	42a7      	cmp	r7, r4
  2fe7e4:	d3f1      	bcc.n	2fe7ca <_ZN4Data12TutorialShow4readEP11IStreamBase+0x8a>
  2fe7e6:	b003      	add	sp, #12
  2fe7e8:	bdf0      	pop	{r4, r5, r6, r7, pc}
