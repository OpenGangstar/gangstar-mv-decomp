/* _ZN4Data10CineFadeIn4readEP11IStreamBase
 * Data::CineFadeIn::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71396
 * Address: 0x002fe2b1  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::CineFadeIn
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71396
 * Status: analysis listing
 */

002fe2b0 <_ZN4Data10CineFadeIn4readEP11IStreamBase>:
  2fe2b0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fe2b2:	1d07      	adds	r7, r0, #4
  2fe2b4:	b083      	sub	sp, #12
  2fe2b6:	1c04      	adds	r4, r0, #0
  2fe2b8:	1c0e      	adds	r6, r1, #0
  2fe2ba:	1c08      	adds	r0, r1, #0
  2fe2bc:	1c39      	adds	r1, r7, #0
  2fe2be:	f7ca fecf 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe2c2:	2301      	movs	r3, #1
  2fe2c4:	9301      	str	r3, [sp, #4]
  2fe2c6:	ad01      	add	r5, sp, #4
  2fe2c8:	782b      	ldrb	r3, [r5, #0]
  2fe2ca:	2b00      	cmp	r3, #0
  2fe2cc:	d10e      	bne.n	2fe2ec <_ZN4Data10CineFadeIn4readEP11IStreamBase+0x3c>
  2fe2ce:	1de3      	adds	r3, r4, #7
  2fe2d0:	7819      	ldrb	r1, [r3, #0]
  2fe2d2:	783a      	ldrb	r2, [r7, #0]
  2fe2d4:	404a      	eors	r2, r1
  2fe2d6:	703a      	strb	r2, [r7, #0]
  2fe2d8:	7819      	ldrb	r1, [r3, #0]
  2fe2da:	404a      	eors	r2, r1
  2fe2dc:	701a      	strb	r2, [r3, #0]
  2fe2de:	7839      	ldrb	r1, [r7, #0]
  2fe2e0:	3b01      	subs	r3, #1
  2fe2e2:	404a      	eors	r2, r1
  2fe2e4:	703a      	strb	r2, [r7, #0]
  2fe2e6:	3701      	adds	r7, #1
  2fe2e8:	429f      	cmp	r7, r3
  2fe2ea:	d3f1      	bcc.n	2fe2d0 <_ZN4Data10CineFadeIn4readEP11IStreamBase+0x20>
  2fe2ec:	1c27      	adds	r7, r4, #0
  2fe2ee:	3708      	adds	r7, #8
  2fe2f0:	1c30      	adds	r0, r6, #0
  2fe2f2:	1c39      	adds	r1, r7, #0
  2fe2f4:	f7ca feb4 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe2f8:	2301      	movs	r3, #1
  2fe2fa:	9301      	str	r3, [sp, #4]
  2fe2fc:	782b      	ldrb	r3, [r5, #0]
  2fe2fe:	2b00      	cmp	r3, #0
  2fe300:	d10e      	bne.n	2fe320 <_ZN4Data10CineFadeIn4readEP11IStreamBase+0x70>
  2fe302:	340b      	adds	r4, #11
  2fe304:	7822      	ldrb	r2, [r4, #0]
  2fe306:	783b      	ldrb	r3, [r7, #0]
  2fe308:	4053      	eors	r3, r2
  2fe30a:	703b      	strb	r3, [r7, #0]
  2fe30c:	7822      	ldrb	r2, [r4, #0]
  2fe30e:	4053      	eors	r3, r2
  2fe310:	7023      	strb	r3, [r4, #0]
  2fe312:	783a      	ldrb	r2, [r7, #0]
  2fe314:	3c01      	subs	r4, #1
  2fe316:	4053      	eors	r3, r2
  2fe318:	703b      	strb	r3, [r7, #0]
  2fe31a:	3701      	adds	r7, #1
  2fe31c:	42a7      	cmp	r7, r4
  2fe31e:	d3f1      	bcc.n	2fe304 <_ZN4Data10CineFadeIn4readEP11IStreamBase+0x54>
  2fe320:	b003      	add	sp, #12
  2fe322:	bdf0      	pop	{r4, r5, r6, r7, pc}
