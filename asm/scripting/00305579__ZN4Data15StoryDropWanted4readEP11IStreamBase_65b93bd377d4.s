/* _ZN4Data15StoryDropWanted4readEP11IStreamBase
 * Data::StoryDropWanted::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52468
 * Address: 0x00305579  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryDropWanted
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52468
 * Status: analysis listing
 */

00305578 <_ZN4Data15StoryDropWanted4readEP11IStreamBase>:
  305578:	b5f0      	push	{r4, r5, r6, r7, lr}
  30557a:	1d07      	adds	r7, r0, #4
  30557c:	b083      	sub	sp, #12
  30557e:	1c04      	adds	r4, r0, #0
  305580:	1c0e      	adds	r6, r1, #0
  305582:	1c08      	adds	r0, r1, #0
  305584:	1c39      	adds	r1, r7, #0
  305586:	f7c3 fd6b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30558a:	2301      	movs	r3, #1
  30558c:	9301      	str	r3, [sp, #4]
  30558e:	ad01      	add	r5, sp, #4
  305590:	782b      	ldrb	r3, [r5, #0]
  305592:	2b00      	cmp	r3, #0
  305594:	d10e      	bne.n	3055b4 <_ZN4Data15StoryDropWanted4readEP11IStreamBase+0x3c>
  305596:	1de3      	adds	r3, r4, #7
  305598:	7819      	ldrb	r1, [r3, #0]
  30559a:	783a      	ldrb	r2, [r7, #0]
  30559c:	404a      	eors	r2, r1
  30559e:	703a      	strb	r2, [r7, #0]
  3055a0:	7819      	ldrb	r1, [r3, #0]
  3055a2:	404a      	eors	r2, r1
  3055a4:	701a      	strb	r2, [r3, #0]
  3055a6:	7839      	ldrb	r1, [r7, #0]
  3055a8:	3b01      	subs	r3, #1
  3055aa:	404a      	eors	r2, r1
  3055ac:	703a      	strb	r2, [r7, #0]
  3055ae:	3701      	adds	r7, #1
  3055b0:	429f      	cmp	r7, r3
  3055b2:	d3f1      	bcc.n	305598 <_ZN4Data15StoryDropWanted4readEP11IStreamBase+0x20>
  3055b4:	1c27      	adds	r7, r4, #0
  3055b6:	3708      	adds	r7, #8
  3055b8:	1c30      	adds	r0, r6, #0
  3055ba:	1c39      	adds	r1, r7, #0
  3055bc:	f7c3 fd50 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3055c0:	2301      	movs	r3, #1
  3055c2:	9301      	str	r3, [sp, #4]
  3055c4:	782b      	ldrb	r3, [r5, #0]
  3055c6:	2b00      	cmp	r3, #0
  3055c8:	d10e      	bne.n	3055e8 <_ZN4Data15StoryDropWanted4readEP11IStreamBase+0x70>
  3055ca:	340b      	adds	r4, #11
  3055cc:	7822      	ldrb	r2, [r4, #0]
  3055ce:	783b      	ldrb	r3, [r7, #0]
  3055d0:	4053      	eors	r3, r2
  3055d2:	703b      	strb	r3, [r7, #0]
  3055d4:	7822      	ldrb	r2, [r4, #0]
  3055d6:	4053      	eors	r3, r2
  3055d8:	7023      	strb	r3, [r4, #0]
  3055da:	783a      	ldrb	r2, [r7, #0]
  3055dc:	3c01      	subs	r4, #1
  3055de:	4053      	eors	r3, r2
  3055e0:	703b      	strb	r3, [r7, #0]
  3055e2:	3701      	adds	r7, #1
  3055e4:	42a7      	cmp	r7, r4
  3055e6:	d3f1      	bcc.n	3055cc <_ZN4Data15StoryDropWanted4readEP11IStreamBase+0x54>
  3055e8:	b003      	add	sp, #12
  3055ea:	bdf0      	pop	{r4, r5, r6, r7, pc}
