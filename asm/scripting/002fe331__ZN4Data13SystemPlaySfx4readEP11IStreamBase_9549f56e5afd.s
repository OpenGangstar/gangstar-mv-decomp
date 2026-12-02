/* _ZN4Data13SystemPlaySfx4readEP11IStreamBase
 * Data::SystemPlaySfx::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52942
 * Address: 0x002fe331  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::SystemPlaySfx
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52942
 * Status: analysis listing
 */

002fe330 <_ZN4Data13SystemPlaySfx4readEP11IStreamBase>:
  2fe330:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fe332:	1d07      	adds	r7, r0, #4
  2fe334:	b083      	sub	sp, #12
  2fe336:	1c04      	adds	r4, r0, #0
  2fe338:	1c0e      	adds	r6, r1, #0
  2fe33a:	1c08      	adds	r0, r1, #0
  2fe33c:	1c39      	adds	r1, r7, #0
  2fe33e:	f7ca fe8f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe342:	2301      	movs	r3, #1
  2fe344:	9301      	str	r3, [sp, #4]
  2fe346:	ad01      	add	r5, sp, #4
  2fe348:	782b      	ldrb	r3, [r5, #0]
  2fe34a:	2b00      	cmp	r3, #0
  2fe34c:	d10e      	bne.n	2fe36c <_ZN4Data13SystemPlaySfx4readEP11IStreamBase+0x3c>
  2fe34e:	1de3      	adds	r3, r4, #7
  2fe350:	7819      	ldrb	r1, [r3, #0]
  2fe352:	783a      	ldrb	r2, [r7, #0]
  2fe354:	404a      	eors	r2, r1
  2fe356:	703a      	strb	r2, [r7, #0]
  2fe358:	7819      	ldrb	r1, [r3, #0]
  2fe35a:	404a      	eors	r2, r1
  2fe35c:	701a      	strb	r2, [r3, #0]
  2fe35e:	7839      	ldrb	r1, [r7, #0]
  2fe360:	3b01      	subs	r3, #1
  2fe362:	404a      	eors	r2, r1
  2fe364:	703a      	strb	r2, [r7, #0]
  2fe366:	3701      	adds	r7, #1
  2fe368:	429f      	cmp	r7, r3
  2fe36a:	d3f1      	bcc.n	2fe350 <_ZN4Data13SystemPlaySfx4readEP11IStreamBase+0x20>
  2fe36c:	1c27      	adds	r7, r4, #0
  2fe36e:	3708      	adds	r7, #8
  2fe370:	1c30      	adds	r0, r6, #0
  2fe372:	1c39      	adds	r1, r7, #0
  2fe374:	f7ca fe74 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe378:	2301      	movs	r3, #1
  2fe37a:	9301      	str	r3, [sp, #4]
  2fe37c:	782b      	ldrb	r3, [r5, #0]
  2fe37e:	2b00      	cmp	r3, #0
  2fe380:	d10e      	bne.n	2fe3a0 <_ZN4Data13SystemPlaySfx4readEP11IStreamBase+0x70>
  2fe382:	340b      	adds	r4, #11
  2fe384:	7822      	ldrb	r2, [r4, #0]
  2fe386:	783b      	ldrb	r3, [r7, #0]
  2fe388:	4053      	eors	r3, r2
  2fe38a:	703b      	strb	r3, [r7, #0]
  2fe38c:	7822      	ldrb	r2, [r4, #0]
  2fe38e:	4053      	eors	r3, r2
  2fe390:	7023      	strb	r3, [r4, #0]
  2fe392:	783a      	ldrb	r2, [r7, #0]
  2fe394:	3c01      	subs	r4, #1
  2fe396:	4053      	eors	r3, r2
  2fe398:	703b      	strb	r3, [r7, #0]
  2fe39a:	3701      	adds	r7, #1
  2fe39c:	42a7      	cmp	r7, r4
  2fe39e:	d3f1      	bcc.n	2fe384 <_ZN4Data13SystemPlaySfx4readEP11IStreamBase+0x54>
  2fe3a0:	b003      	add	sp, #12
  2fe3a2:	bdf0      	pop	{r4, r5, r6, r7, pc}
