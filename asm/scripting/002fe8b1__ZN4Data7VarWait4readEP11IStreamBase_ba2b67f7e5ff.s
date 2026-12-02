/* _ZN4Data7VarWait4readEP11IStreamBase
 * Data::VarWait::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53952
 * Address: 0x002fe8b1  Size: 0xaa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VarWait
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53952
 * Status: analysis listing
 */

002fe8b0 <_ZN4Data7VarWait4readEP11IStreamBase>:
  2fe8b0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fe8b2:	1d07      	adds	r7, r0, #4
  2fe8b4:	b083      	sub	sp, #12
  2fe8b6:	1c04      	adds	r4, r0, #0
  2fe8b8:	1c0e      	adds	r6, r1, #0
  2fe8ba:	1c08      	adds	r0, r1, #0
  2fe8bc:	1c39      	adds	r1, r7, #0
  2fe8be:	f7ca fbcf 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe8c2:	2301      	movs	r3, #1
  2fe8c4:	9301      	str	r3, [sp, #4]
  2fe8c6:	ad01      	add	r5, sp, #4
  2fe8c8:	782b      	ldrb	r3, [r5, #0]
  2fe8ca:	2b00      	cmp	r3, #0
  2fe8cc:	d10e      	bne.n	2fe8ec <_ZN4Data7VarWait4readEP11IStreamBase+0x3c>
  2fe8ce:	1de3      	adds	r3, r4, #7
  2fe8d0:	7819      	ldrb	r1, [r3, #0]
  2fe8d2:	783a      	ldrb	r2, [r7, #0]
  2fe8d4:	404a      	eors	r2, r1
  2fe8d6:	703a      	strb	r2, [r7, #0]
  2fe8d8:	7819      	ldrb	r1, [r3, #0]
  2fe8da:	404a      	eors	r2, r1
  2fe8dc:	701a      	strb	r2, [r3, #0]
  2fe8de:	7839      	ldrb	r1, [r7, #0]
  2fe8e0:	3b01      	subs	r3, #1
  2fe8e2:	404a      	eors	r2, r1
  2fe8e4:	703a      	strb	r2, [r7, #0]
  2fe8e6:	3701      	adds	r7, #1
  2fe8e8:	429f      	cmp	r7, r3
  2fe8ea:	d3f1      	bcc.n	2fe8d0 <_ZN4Data7VarWait4readEP11IStreamBase+0x20>
  2fe8ec:	1c27      	adds	r7, r4, #0
  2fe8ee:	3708      	adds	r7, #8
  2fe8f0:	1c30      	adds	r0, r6, #0
  2fe8f2:	1c39      	adds	r1, r7, #0
  2fe8f4:	f7ca fbb4 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe8f8:	2301      	movs	r3, #1
  2fe8fa:	9301      	str	r3, [sp, #4]
  2fe8fc:	782b      	ldrb	r3, [r5, #0]
  2fe8fe:	2b00      	cmp	r3, #0
  2fe900:	d10f      	bne.n	2fe922 <_ZN4Data7VarWait4readEP11IStreamBase+0x72>
  2fe902:	1c23      	adds	r3, r4, #0
  2fe904:	330b      	adds	r3, #11
  2fe906:	7819      	ldrb	r1, [r3, #0]
  2fe908:	783a      	ldrb	r2, [r7, #0]
  2fe90a:	404a      	eors	r2, r1
  2fe90c:	703a      	strb	r2, [r7, #0]
  2fe90e:	7819      	ldrb	r1, [r3, #0]
  2fe910:	404a      	eors	r2, r1
  2fe912:	701a      	strb	r2, [r3, #0]
  2fe914:	7839      	ldrb	r1, [r7, #0]
  2fe916:	3b01      	subs	r3, #1
  2fe918:	404a      	eors	r2, r1
  2fe91a:	703a      	strb	r2, [r7, #0]
  2fe91c:	3701      	adds	r7, #1
  2fe91e:	429f      	cmp	r7, r3
  2fe920:	d3f1      	bcc.n	2fe906 <_ZN4Data7VarWait4readEP11IStreamBase+0x56>
  2fe922:	1c27      	adds	r7, r4, #0
  2fe924:	370c      	adds	r7, #12
  2fe926:	1c30      	adds	r0, r6, #0
  2fe928:	1c39      	adds	r1, r7, #0
  2fe92a:	f7ca fb99 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe92e:	2301      	movs	r3, #1
  2fe930:	9301      	str	r3, [sp, #4]
  2fe932:	782b      	ldrb	r3, [r5, #0]
  2fe934:	2b00      	cmp	r3, #0
  2fe936:	d10e      	bne.n	2fe956 <_ZN4Data7VarWait4readEP11IStreamBase+0xa6>
  2fe938:	340f      	adds	r4, #15
  2fe93a:	7822      	ldrb	r2, [r4, #0]
  2fe93c:	783b      	ldrb	r3, [r7, #0]
  2fe93e:	4053      	eors	r3, r2
  2fe940:	703b      	strb	r3, [r7, #0]
  2fe942:	7822      	ldrb	r2, [r4, #0]
  2fe944:	4053      	eors	r3, r2
  2fe946:	7023      	strb	r3, [r4, #0]
  2fe948:	783a      	ldrb	r2, [r7, #0]
  2fe94a:	3c01      	subs	r4, #1
  2fe94c:	4053      	eors	r3, r2
  2fe94e:	703b      	strb	r3, [r7, #0]
  2fe950:	3701      	adds	r7, #1
  2fe952:	42a7      	cmp	r7, r4
  2fe954:	d3f1      	bcc.n	2fe93a <_ZN4Data7VarWait4readEP11IStreamBase+0x8a>
  2fe956:	b003      	add	sp, #12
  2fe958:	bdf0      	pop	{r4, r5, r6, r7, pc}
