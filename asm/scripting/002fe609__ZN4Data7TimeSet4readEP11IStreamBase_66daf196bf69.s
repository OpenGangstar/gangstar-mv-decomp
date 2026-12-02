/* _ZN4Data7TimeSet4readEP11IStreamBase
 * Data::TimeSet::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66378
 * Address: 0x002fe609  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::TimeSet
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66378
 * Status: analysis listing
 */

002fe608 <_ZN4Data7TimeSet4readEP11IStreamBase>:
  2fe608:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fe60a:	1d07      	adds	r7, r0, #4
  2fe60c:	b083      	sub	sp, #12
  2fe60e:	1c04      	adds	r4, r0, #0
  2fe610:	1c0e      	adds	r6, r1, #0
  2fe612:	1c08      	adds	r0, r1, #0
  2fe614:	1c39      	adds	r1, r7, #0
  2fe616:	f7ca fd23 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe61a:	2301      	movs	r3, #1
  2fe61c:	9301      	str	r3, [sp, #4]
  2fe61e:	ad01      	add	r5, sp, #4
  2fe620:	782b      	ldrb	r3, [r5, #0]
  2fe622:	2b00      	cmp	r3, #0
  2fe624:	d10e      	bne.n	2fe644 <_ZN4Data7TimeSet4readEP11IStreamBase+0x3c>
  2fe626:	1de3      	adds	r3, r4, #7
  2fe628:	7819      	ldrb	r1, [r3, #0]
  2fe62a:	783a      	ldrb	r2, [r7, #0]
  2fe62c:	404a      	eors	r2, r1
  2fe62e:	703a      	strb	r2, [r7, #0]
  2fe630:	7819      	ldrb	r1, [r3, #0]
  2fe632:	404a      	eors	r2, r1
  2fe634:	701a      	strb	r2, [r3, #0]
  2fe636:	7839      	ldrb	r1, [r7, #0]
  2fe638:	3b01      	subs	r3, #1
  2fe63a:	404a      	eors	r2, r1
  2fe63c:	703a      	strb	r2, [r7, #0]
  2fe63e:	3701      	adds	r7, #1
  2fe640:	429f      	cmp	r7, r3
  2fe642:	d3f1      	bcc.n	2fe628 <_ZN4Data7TimeSet4readEP11IStreamBase+0x20>
  2fe644:	1c27      	adds	r7, r4, #0
  2fe646:	3708      	adds	r7, #8
  2fe648:	1c30      	adds	r0, r6, #0
  2fe64a:	1c39      	adds	r1, r7, #0
  2fe64c:	f7ca fd08 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe650:	2301      	movs	r3, #1
  2fe652:	9301      	str	r3, [sp, #4]
  2fe654:	782b      	ldrb	r3, [r5, #0]
  2fe656:	2b00      	cmp	r3, #0
  2fe658:	d10e      	bne.n	2fe678 <_ZN4Data7TimeSet4readEP11IStreamBase+0x70>
  2fe65a:	340b      	adds	r4, #11
  2fe65c:	7822      	ldrb	r2, [r4, #0]
  2fe65e:	783b      	ldrb	r3, [r7, #0]
  2fe660:	4053      	eors	r3, r2
  2fe662:	703b      	strb	r3, [r7, #0]
  2fe664:	7822      	ldrb	r2, [r4, #0]
  2fe666:	4053      	eors	r3, r2
  2fe668:	7023      	strb	r3, [r4, #0]
  2fe66a:	783a      	ldrb	r2, [r7, #0]
  2fe66c:	3c01      	subs	r4, #1
  2fe66e:	4053      	eors	r3, r2
  2fe670:	703b      	strb	r3, [r7, #0]
  2fe672:	3701      	adds	r7, #1
  2fe674:	42a7      	cmp	r7, r4
  2fe676:	d3f1      	bcc.n	2fe65c <_ZN4Data7TimeSet4readEP11IStreamBase+0x54>
  2fe678:	b003      	add	sp, #12
  2fe67a:	bdf0      	pop	{r4, r5, r6, r7, pc}
