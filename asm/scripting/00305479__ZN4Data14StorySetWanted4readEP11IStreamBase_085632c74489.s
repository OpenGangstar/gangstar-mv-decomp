/* _ZN4Data14StorySetWanted4readEP11IStreamBase
 * Data::StorySetWanted::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46551
 * Address: 0x00305479  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StorySetWanted
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46551
 * Status: analysis listing
 */

00305478 <_ZN4Data14StorySetWanted4readEP11IStreamBase>:
  305478:	b5f0      	push	{r4, r5, r6, r7, lr}
  30547a:	1d07      	adds	r7, r0, #4
  30547c:	b083      	sub	sp, #12
  30547e:	1c04      	adds	r4, r0, #0
  305480:	1c0e      	adds	r6, r1, #0
  305482:	1c08      	adds	r0, r1, #0
  305484:	1c39      	adds	r1, r7, #0
  305486:	f7c3 fdeb 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30548a:	2301      	movs	r3, #1
  30548c:	9301      	str	r3, [sp, #4]
  30548e:	ad01      	add	r5, sp, #4
  305490:	782b      	ldrb	r3, [r5, #0]
  305492:	2b00      	cmp	r3, #0
  305494:	d10e      	bne.n	3054b4 <_ZN4Data14StorySetWanted4readEP11IStreamBase+0x3c>
  305496:	1de3      	adds	r3, r4, #7
  305498:	7819      	ldrb	r1, [r3, #0]
  30549a:	783a      	ldrb	r2, [r7, #0]
  30549c:	404a      	eors	r2, r1
  30549e:	703a      	strb	r2, [r7, #0]
  3054a0:	7819      	ldrb	r1, [r3, #0]
  3054a2:	404a      	eors	r2, r1
  3054a4:	701a      	strb	r2, [r3, #0]
  3054a6:	7839      	ldrb	r1, [r7, #0]
  3054a8:	3b01      	subs	r3, #1
  3054aa:	404a      	eors	r2, r1
  3054ac:	703a      	strb	r2, [r7, #0]
  3054ae:	3701      	adds	r7, #1
  3054b0:	429f      	cmp	r7, r3
  3054b2:	d3f1      	bcc.n	305498 <_ZN4Data14StorySetWanted4readEP11IStreamBase+0x20>
  3054b4:	1c27      	adds	r7, r4, #0
  3054b6:	3708      	adds	r7, #8
  3054b8:	1c30      	adds	r0, r6, #0
  3054ba:	1c39      	adds	r1, r7, #0
  3054bc:	f7c3 fdd0 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3054c0:	2301      	movs	r3, #1
  3054c2:	9301      	str	r3, [sp, #4]
  3054c4:	782b      	ldrb	r3, [r5, #0]
  3054c6:	2b00      	cmp	r3, #0
  3054c8:	d10e      	bne.n	3054e8 <_ZN4Data14StorySetWanted4readEP11IStreamBase+0x70>
  3054ca:	340b      	adds	r4, #11
  3054cc:	7822      	ldrb	r2, [r4, #0]
  3054ce:	783b      	ldrb	r3, [r7, #0]
  3054d0:	4053      	eors	r3, r2
  3054d2:	703b      	strb	r3, [r7, #0]
  3054d4:	7822      	ldrb	r2, [r4, #0]
  3054d6:	4053      	eors	r3, r2
  3054d8:	7023      	strb	r3, [r4, #0]
  3054da:	783a      	ldrb	r2, [r7, #0]
  3054dc:	3c01      	subs	r4, #1
  3054de:	4053      	eors	r3, r2
  3054e0:	703b      	strb	r3, [r7, #0]
  3054e2:	3701      	adds	r7, #1
  3054e4:	42a7      	cmp	r7, r4
  3054e6:	d3f1      	bcc.n	3054cc <_ZN4Data14StorySetWanted4readEP11IStreamBase+0x54>
  3054e8:	b003      	add	sp, #12
  3054ea:	bdf0      	pop	{r4, r5, r6, r7, pc}
