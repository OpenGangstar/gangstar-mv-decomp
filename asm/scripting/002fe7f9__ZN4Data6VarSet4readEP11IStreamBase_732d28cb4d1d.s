/* _ZN4Data6VarSet4readEP11IStreamBase
 * Data::VarSet::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68168
 * Address: 0x002fe7f9  Size: 0xaa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VarSet
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68168
 * Status: analysis listing
 */

002fe7f8 <_ZN4Data6VarSet4readEP11IStreamBase>:
  2fe7f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fe7fa:	1d07      	adds	r7, r0, #4
  2fe7fc:	b083      	sub	sp, #12
  2fe7fe:	1c04      	adds	r4, r0, #0
  2fe800:	1c0e      	adds	r6, r1, #0
  2fe802:	1c08      	adds	r0, r1, #0
  2fe804:	1c39      	adds	r1, r7, #0
  2fe806:	f7ca fc2b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe80a:	2301      	movs	r3, #1
  2fe80c:	9301      	str	r3, [sp, #4]
  2fe80e:	ad01      	add	r5, sp, #4
  2fe810:	782b      	ldrb	r3, [r5, #0]
  2fe812:	2b00      	cmp	r3, #0
  2fe814:	d10e      	bne.n	2fe834 <_ZN4Data6VarSet4readEP11IStreamBase+0x3c>
  2fe816:	1de3      	adds	r3, r4, #7
  2fe818:	7819      	ldrb	r1, [r3, #0]
  2fe81a:	783a      	ldrb	r2, [r7, #0]
  2fe81c:	404a      	eors	r2, r1
  2fe81e:	703a      	strb	r2, [r7, #0]
  2fe820:	7819      	ldrb	r1, [r3, #0]
  2fe822:	404a      	eors	r2, r1
  2fe824:	701a      	strb	r2, [r3, #0]
  2fe826:	7839      	ldrb	r1, [r7, #0]
  2fe828:	3b01      	subs	r3, #1
  2fe82a:	404a      	eors	r2, r1
  2fe82c:	703a      	strb	r2, [r7, #0]
  2fe82e:	3701      	adds	r7, #1
  2fe830:	429f      	cmp	r7, r3
  2fe832:	d3f1      	bcc.n	2fe818 <_ZN4Data6VarSet4readEP11IStreamBase+0x20>
  2fe834:	1c27      	adds	r7, r4, #0
  2fe836:	3708      	adds	r7, #8
  2fe838:	1c30      	adds	r0, r6, #0
  2fe83a:	1c39      	adds	r1, r7, #0
  2fe83c:	f7ca fc10 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe840:	2301      	movs	r3, #1
  2fe842:	9301      	str	r3, [sp, #4]
  2fe844:	782b      	ldrb	r3, [r5, #0]
  2fe846:	2b00      	cmp	r3, #0
  2fe848:	d10f      	bne.n	2fe86a <_ZN4Data6VarSet4readEP11IStreamBase+0x72>
  2fe84a:	1c23      	adds	r3, r4, #0
  2fe84c:	330b      	adds	r3, #11
  2fe84e:	7819      	ldrb	r1, [r3, #0]
  2fe850:	783a      	ldrb	r2, [r7, #0]
  2fe852:	404a      	eors	r2, r1
  2fe854:	703a      	strb	r2, [r7, #0]
  2fe856:	7819      	ldrb	r1, [r3, #0]
  2fe858:	404a      	eors	r2, r1
  2fe85a:	701a      	strb	r2, [r3, #0]
  2fe85c:	7839      	ldrb	r1, [r7, #0]
  2fe85e:	3b01      	subs	r3, #1
  2fe860:	404a      	eors	r2, r1
  2fe862:	703a      	strb	r2, [r7, #0]
  2fe864:	3701      	adds	r7, #1
  2fe866:	429f      	cmp	r7, r3
  2fe868:	d3f1      	bcc.n	2fe84e <_ZN4Data6VarSet4readEP11IStreamBase+0x56>
  2fe86a:	1c27      	adds	r7, r4, #0
  2fe86c:	370c      	adds	r7, #12
  2fe86e:	1c30      	adds	r0, r6, #0
  2fe870:	1c39      	adds	r1, r7, #0
  2fe872:	f7ca fbf5 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe876:	2301      	movs	r3, #1
  2fe878:	9301      	str	r3, [sp, #4]
  2fe87a:	782b      	ldrb	r3, [r5, #0]
  2fe87c:	2b00      	cmp	r3, #0
  2fe87e:	d10e      	bne.n	2fe89e <_ZN4Data6VarSet4readEP11IStreamBase+0xa6>
  2fe880:	340f      	adds	r4, #15
  2fe882:	7822      	ldrb	r2, [r4, #0]
  2fe884:	783b      	ldrb	r3, [r7, #0]
  2fe886:	4053      	eors	r3, r2
  2fe888:	703b      	strb	r3, [r7, #0]
  2fe88a:	7822      	ldrb	r2, [r4, #0]
  2fe88c:	4053      	eors	r3, r2
  2fe88e:	7023      	strb	r3, [r4, #0]
  2fe890:	783a      	ldrb	r2, [r7, #0]
  2fe892:	3c01      	subs	r4, #1
  2fe894:	4053      	eors	r3, r2
  2fe896:	703b      	strb	r3, [r7, #0]
  2fe898:	3701      	adds	r7, #1
  2fe89a:	42a7      	cmp	r7, r4
  2fe89c:	d3f1      	bcc.n	2fe882 <_ZN4Data6VarSet4readEP11IStreamBase+0x8a>
  2fe89e:	b003      	add	sp, #12
  2fe8a0:	bdf0      	pop	{r4, r5, r6, r7, pc}
