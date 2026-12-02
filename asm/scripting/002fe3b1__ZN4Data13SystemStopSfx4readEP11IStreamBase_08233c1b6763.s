/* _ZN4Data13SystemStopSfx4readEP11IStreamBase
 * Data::SystemStopSfx::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54426
 * Address: 0x002fe3b1  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::SystemStopSfx
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54426
 * Status: analysis listing
 */

002fe3b0 <_ZN4Data13SystemStopSfx4readEP11IStreamBase>:
  2fe3b0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fe3b2:	1d07      	adds	r7, r0, #4
  2fe3b4:	b083      	sub	sp, #12
  2fe3b6:	1c04      	adds	r4, r0, #0
  2fe3b8:	1c0e      	adds	r6, r1, #0
  2fe3ba:	1c08      	adds	r0, r1, #0
  2fe3bc:	1c39      	adds	r1, r7, #0
  2fe3be:	f7ca fe4f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe3c2:	2301      	movs	r3, #1
  2fe3c4:	9301      	str	r3, [sp, #4]
  2fe3c6:	ad01      	add	r5, sp, #4
  2fe3c8:	782b      	ldrb	r3, [r5, #0]
  2fe3ca:	2b00      	cmp	r3, #0
  2fe3cc:	d10e      	bne.n	2fe3ec <_ZN4Data13SystemStopSfx4readEP11IStreamBase+0x3c>
  2fe3ce:	1de3      	adds	r3, r4, #7
  2fe3d0:	7819      	ldrb	r1, [r3, #0]
  2fe3d2:	783a      	ldrb	r2, [r7, #0]
  2fe3d4:	404a      	eors	r2, r1
  2fe3d6:	703a      	strb	r2, [r7, #0]
  2fe3d8:	7819      	ldrb	r1, [r3, #0]
  2fe3da:	404a      	eors	r2, r1
  2fe3dc:	701a      	strb	r2, [r3, #0]
  2fe3de:	7839      	ldrb	r1, [r7, #0]
  2fe3e0:	3b01      	subs	r3, #1
  2fe3e2:	404a      	eors	r2, r1
  2fe3e4:	703a      	strb	r2, [r7, #0]
  2fe3e6:	3701      	adds	r7, #1
  2fe3e8:	429f      	cmp	r7, r3
  2fe3ea:	d3f1      	bcc.n	2fe3d0 <_ZN4Data13SystemStopSfx4readEP11IStreamBase+0x20>
  2fe3ec:	1c27      	adds	r7, r4, #0
  2fe3ee:	3708      	adds	r7, #8
  2fe3f0:	1c30      	adds	r0, r6, #0
  2fe3f2:	1c39      	adds	r1, r7, #0
  2fe3f4:	f7ca fe34 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe3f8:	2301      	movs	r3, #1
  2fe3fa:	9301      	str	r3, [sp, #4]
  2fe3fc:	782b      	ldrb	r3, [r5, #0]
  2fe3fe:	2b00      	cmp	r3, #0
  2fe400:	d10e      	bne.n	2fe420 <_ZN4Data13SystemStopSfx4readEP11IStreamBase+0x70>
  2fe402:	340b      	adds	r4, #11
  2fe404:	7822      	ldrb	r2, [r4, #0]
  2fe406:	783b      	ldrb	r3, [r7, #0]
  2fe408:	4053      	eors	r3, r2
  2fe40a:	703b      	strb	r3, [r7, #0]
  2fe40c:	7822      	ldrb	r2, [r4, #0]
  2fe40e:	4053      	eors	r3, r2
  2fe410:	7023      	strb	r3, [r4, #0]
  2fe412:	783a      	ldrb	r2, [r7, #0]
  2fe414:	3c01      	subs	r4, #1
  2fe416:	4053      	eors	r3, r2
  2fe418:	703b      	strb	r3, [r7, #0]
  2fe41a:	3701      	adds	r7, #1
  2fe41c:	42a7      	cmp	r7, r4
  2fe41e:	d3f1      	bcc.n	2fe404 <_ZN4Data13SystemStopSfx4readEP11IStreamBase+0x54>
  2fe420:	b003      	add	sp, #12
  2fe422:	bdf0      	pop	{r4, r5, r6, r7, pc}
