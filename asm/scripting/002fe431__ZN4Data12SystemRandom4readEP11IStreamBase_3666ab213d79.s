/* _ZN4Data12SystemRandom4readEP11IStreamBase
 * Data::SystemRandom::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69058
 * Address: 0x002fe431  Size: 0xe0
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::SystemRandom
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69058
 * Status: analysis listing
 */

002fe430 <_ZN4Data12SystemRandom4readEP11IStreamBase>:
  2fe430:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fe432:	1d07      	adds	r7, r0, #4
  2fe434:	b083      	sub	sp, #12
  2fe436:	1c04      	adds	r4, r0, #0
  2fe438:	1c0e      	adds	r6, r1, #0
  2fe43a:	1c08      	adds	r0, r1, #0
  2fe43c:	1c39      	adds	r1, r7, #0
  2fe43e:	f7ca fe0f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe442:	2301      	movs	r3, #1
  2fe444:	9301      	str	r3, [sp, #4]
  2fe446:	ad01      	add	r5, sp, #4
  2fe448:	782b      	ldrb	r3, [r5, #0]
  2fe44a:	2b00      	cmp	r3, #0
  2fe44c:	d10e      	bne.n	2fe46c <_ZN4Data12SystemRandom4readEP11IStreamBase+0x3c>
  2fe44e:	1de3      	adds	r3, r4, #7
  2fe450:	7819      	ldrb	r1, [r3, #0]
  2fe452:	783a      	ldrb	r2, [r7, #0]
  2fe454:	404a      	eors	r2, r1
  2fe456:	703a      	strb	r2, [r7, #0]
  2fe458:	7819      	ldrb	r1, [r3, #0]
  2fe45a:	404a      	eors	r2, r1
  2fe45c:	701a      	strb	r2, [r3, #0]
  2fe45e:	7839      	ldrb	r1, [r7, #0]
  2fe460:	3b01      	subs	r3, #1
  2fe462:	404a      	eors	r2, r1
  2fe464:	703a      	strb	r2, [r7, #0]
  2fe466:	3701      	adds	r7, #1
  2fe468:	429f      	cmp	r7, r3
  2fe46a:	d3f1      	bcc.n	2fe450 <_ZN4Data12SystemRandom4readEP11IStreamBase+0x20>
  2fe46c:	1c27      	adds	r7, r4, #0
  2fe46e:	3708      	adds	r7, #8
  2fe470:	1c30      	adds	r0, r6, #0
  2fe472:	1c39      	adds	r1, r7, #0
  2fe474:	f7ca fdf4 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe478:	2301      	movs	r3, #1
  2fe47a:	9301      	str	r3, [sp, #4]
  2fe47c:	782b      	ldrb	r3, [r5, #0]
  2fe47e:	2b00      	cmp	r3, #0
  2fe480:	d10f      	bne.n	2fe4a2 <_ZN4Data12SystemRandom4readEP11IStreamBase+0x72>
  2fe482:	1c23      	adds	r3, r4, #0
  2fe484:	330b      	adds	r3, #11
  2fe486:	7819      	ldrb	r1, [r3, #0]
  2fe488:	783a      	ldrb	r2, [r7, #0]
  2fe48a:	404a      	eors	r2, r1
  2fe48c:	703a      	strb	r2, [r7, #0]
  2fe48e:	7819      	ldrb	r1, [r3, #0]
  2fe490:	404a      	eors	r2, r1
  2fe492:	701a      	strb	r2, [r3, #0]
  2fe494:	7839      	ldrb	r1, [r7, #0]
  2fe496:	3b01      	subs	r3, #1
  2fe498:	404a      	eors	r2, r1
  2fe49a:	703a      	strb	r2, [r7, #0]
  2fe49c:	3701      	adds	r7, #1
  2fe49e:	429f      	cmp	r7, r3
  2fe4a0:	d3f1      	bcc.n	2fe486 <_ZN4Data12SystemRandom4readEP11IStreamBase+0x56>
  2fe4a2:	1c27      	adds	r7, r4, #0
  2fe4a4:	370c      	adds	r7, #12
  2fe4a6:	1c30      	adds	r0, r6, #0
  2fe4a8:	1c39      	adds	r1, r7, #0
  2fe4aa:	f7ca fdd9 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe4ae:	2301      	movs	r3, #1
  2fe4b0:	9301      	str	r3, [sp, #4]
  2fe4b2:	782b      	ldrb	r3, [r5, #0]
  2fe4b4:	2b00      	cmp	r3, #0
  2fe4b6:	d10f      	bne.n	2fe4d8 <_ZN4Data12SystemRandom4readEP11IStreamBase+0xa8>
  2fe4b8:	1c23      	adds	r3, r4, #0
  2fe4ba:	330f      	adds	r3, #15
  2fe4bc:	7819      	ldrb	r1, [r3, #0]
  2fe4be:	783a      	ldrb	r2, [r7, #0]
  2fe4c0:	404a      	eors	r2, r1
  2fe4c2:	703a      	strb	r2, [r7, #0]
  2fe4c4:	7819      	ldrb	r1, [r3, #0]
  2fe4c6:	404a      	eors	r2, r1
  2fe4c8:	701a      	strb	r2, [r3, #0]
  2fe4ca:	7839      	ldrb	r1, [r7, #0]
  2fe4cc:	3b01      	subs	r3, #1
  2fe4ce:	404a      	eors	r2, r1
  2fe4d0:	703a      	strb	r2, [r7, #0]
  2fe4d2:	3701      	adds	r7, #1
  2fe4d4:	429f      	cmp	r7, r3
  2fe4d6:	d3f1      	bcc.n	2fe4bc <_ZN4Data12SystemRandom4readEP11IStreamBase+0x8c>
  2fe4d8:	1c27      	adds	r7, r4, #0
  2fe4da:	3710      	adds	r7, #16
  2fe4dc:	1c30      	adds	r0, r6, #0
  2fe4de:	1c39      	adds	r1, r7, #0
  2fe4e0:	f7ca fdbe 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe4e4:	2301      	movs	r3, #1
  2fe4e6:	9301      	str	r3, [sp, #4]
  2fe4e8:	782b      	ldrb	r3, [r5, #0]
  2fe4ea:	2b00      	cmp	r3, #0
  2fe4ec:	d10e      	bne.n	2fe50c <_ZN4Data12SystemRandom4readEP11IStreamBase+0xdc>
  2fe4ee:	3413      	adds	r4, #19
  2fe4f0:	7822      	ldrb	r2, [r4, #0]
  2fe4f2:	783b      	ldrb	r3, [r7, #0]
  2fe4f4:	4053      	eors	r3, r2
  2fe4f6:	703b      	strb	r3, [r7, #0]
  2fe4f8:	7822      	ldrb	r2, [r4, #0]
  2fe4fa:	4053      	eors	r3, r2
  2fe4fc:	7023      	strb	r3, [r4, #0]
  2fe4fe:	783a      	ldrb	r2, [r7, #0]
  2fe500:	3c01      	subs	r4, #1
  2fe502:	4053      	eors	r3, r2
  2fe504:	703b      	strb	r3, [r7, #0]
  2fe506:	3701      	adds	r7, #1
  2fe508:	42a7      	cmp	r7, r4
  2fe50a:	d3f1      	bcc.n	2fe4f0 <_ZN4Data12SystemRandom4readEP11IStreamBase+0xc0>
  2fe50c:	b003      	add	sp, #12
  2fe50e:	bdf0      	pop	{r4, r5, r6, r7, pc}
