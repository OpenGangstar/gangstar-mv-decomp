/* _ZN4Data18SystemRepeatRandom4readEP11IStreamBase
 * Data::SystemRepeatRandom::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58378
 * Address: 0x002fe51d  Size: 0xe0
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::SystemRepeatRandom
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58378
 * Status: analysis listing
 */

002fe51c <_ZN4Data18SystemRepeatRandom4readEP11IStreamBase>:
  2fe51c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fe51e:	1d07      	adds	r7, r0, #4
  2fe520:	b083      	sub	sp, #12
  2fe522:	1c04      	adds	r4, r0, #0
  2fe524:	1c0e      	adds	r6, r1, #0
  2fe526:	1c08      	adds	r0, r1, #0
  2fe528:	1c39      	adds	r1, r7, #0
  2fe52a:	f7ca fd99 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe52e:	2301      	movs	r3, #1
  2fe530:	9301      	str	r3, [sp, #4]
  2fe532:	ad01      	add	r5, sp, #4
  2fe534:	782b      	ldrb	r3, [r5, #0]
  2fe536:	2b00      	cmp	r3, #0
  2fe538:	d10e      	bne.n	2fe558 <_ZN4Data18SystemRepeatRandom4readEP11IStreamBase+0x3c>
  2fe53a:	1de3      	adds	r3, r4, #7
  2fe53c:	7819      	ldrb	r1, [r3, #0]
  2fe53e:	783a      	ldrb	r2, [r7, #0]
  2fe540:	404a      	eors	r2, r1
  2fe542:	703a      	strb	r2, [r7, #0]
  2fe544:	7819      	ldrb	r1, [r3, #0]
  2fe546:	404a      	eors	r2, r1
  2fe548:	701a      	strb	r2, [r3, #0]
  2fe54a:	7839      	ldrb	r1, [r7, #0]
  2fe54c:	3b01      	subs	r3, #1
  2fe54e:	404a      	eors	r2, r1
  2fe550:	703a      	strb	r2, [r7, #0]
  2fe552:	3701      	adds	r7, #1
  2fe554:	429f      	cmp	r7, r3
  2fe556:	d3f1      	bcc.n	2fe53c <_ZN4Data18SystemRepeatRandom4readEP11IStreamBase+0x20>
  2fe558:	1c27      	adds	r7, r4, #0
  2fe55a:	3708      	adds	r7, #8
  2fe55c:	1c30      	adds	r0, r6, #0
  2fe55e:	1c39      	adds	r1, r7, #0
  2fe560:	f7ca fd7e 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe564:	2301      	movs	r3, #1
  2fe566:	9301      	str	r3, [sp, #4]
  2fe568:	782b      	ldrb	r3, [r5, #0]
  2fe56a:	2b00      	cmp	r3, #0
  2fe56c:	d10f      	bne.n	2fe58e <_ZN4Data18SystemRepeatRandom4readEP11IStreamBase+0x72>
  2fe56e:	1c23      	adds	r3, r4, #0
  2fe570:	330b      	adds	r3, #11
  2fe572:	7819      	ldrb	r1, [r3, #0]
  2fe574:	783a      	ldrb	r2, [r7, #0]
  2fe576:	404a      	eors	r2, r1
  2fe578:	703a      	strb	r2, [r7, #0]
  2fe57a:	7819      	ldrb	r1, [r3, #0]
  2fe57c:	404a      	eors	r2, r1
  2fe57e:	701a      	strb	r2, [r3, #0]
  2fe580:	7839      	ldrb	r1, [r7, #0]
  2fe582:	3b01      	subs	r3, #1
  2fe584:	404a      	eors	r2, r1
  2fe586:	703a      	strb	r2, [r7, #0]
  2fe588:	3701      	adds	r7, #1
  2fe58a:	429f      	cmp	r7, r3
  2fe58c:	d3f1      	bcc.n	2fe572 <_ZN4Data18SystemRepeatRandom4readEP11IStreamBase+0x56>
  2fe58e:	1c27      	adds	r7, r4, #0
  2fe590:	370c      	adds	r7, #12
  2fe592:	1c30      	adds	r0, r6, #0
  2fe594:	1c39      	adds	r1, r7, #0
  2fe596:	f7ca fd63 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe59a:	2301      	movs	r3, #1
  2fe59c:	9301      	str	r3, [sp, #4]
  2fe59e:	782b      	ldrb	r3, [r5, #0]
  2fe5a0:	2b00      	cmp	r3, #0
  2fe5a2:	d10f      	bne.n	2fe5c4 <_ZN4Data18SystemRepeatRandom4readEP11IStreamBase+0xa8>
  2fe5a4:	1c23      	adds	r3, r4, #0
  2fe5a6:	330f      	adds	r3, #15
  2fe5a8:	7819      	ldrb	r1, [r3, #0]
  2fe5aa:	783a      	ldrb	r2, [r7, #0]
  2fe5ac:	404a      	eors	r2, r1
  2fe5ae:	703a      	strb	r2, [r7, #0]
  2fe5b0:	7819      	ldrb	r1, [r3, #0]
  2fe5b2:	404a      	eors	r2, r1
  2fe5b4:	701a      	strb	r2, [r3, #0]
  2fe5b6:	7839      	ldrb	r1, [r7, #0]
  2fe5b8:	3b01      	subs	r3, #1
  2fe5ba:	404a      	eors	r2, r1
  2fe5bc:	703a      	strb	r2, [r7, #0]
  2fe5be:	3701      	adds	r7, #1
  2fe5c0:	429f      	cmp	r7, r3
  2fe5c2:	d3f1      	bcc.n	2fe5a8 <_ZN4Data18SystemRepeatRandom4readEP11IStreamBase+0x8c>
  2fe5c4:	1c27      	adds	r7, r4, #0
  2fe5c6:	3710      	adds	r7, #16
  2fe5c8:	1c30      	adds	r0, r6, #0
  2fe5ca:	1c39      	adds	r1, r7, #0
  2fe5cc:	f7ca fd48 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe5d0:	2301      	movs	r3, #1
  2fe5d2:	9301      	str	r3, [sp, #4]
  2fe5d4:	782b      	ldrb	r3, [r5, #0]
  2fe5d6:	2b00      	cmp	r3, #0
  2fe5d8:	d10e      	bne.n	2fe5f8 <_ZN4Data18SystemRepeatRandom4readEP11IStreamBase+0xdc>
  2fe5da:	3413      	adds	r4, #19
  2fe5dc:	7822      	ldrb	r2, [r4, #0]
  2fe5de:	783b      	ldrb	r3, [r7, #0]
  2fe5e0:	4053      	eors	r3, r2
  2fe5e2:	703b      	strb	r3, [r7, #0]
  2fe5e4:	7822      	ldrb	r2, [r4, #0]
  2fe5e6:	4053      	eors	r3, r2
  2fe5e8:	7023      	strb	r3, [r4, #0]
  2fe5ea:	783a      	ldrb	r2, [r7, #0]
  2fe5ec:	3c01      	subs	r4, #1
  2fe5ee:	4053      	eors	r3, r2
  2fe5f0:	703b      	strb	r3, [r7, #0]
  2fe5f2:	3701      	adds	r7, #1
  2fe5f4:	42a7      	cmp	r7, r4
  2fe5f6:	d3f1      	bcc.n	2fe5dc <_ZN4Data18SystemRepeatRandom4readEP11IStreamBase+0xc0>
  2fe5f8:	b003      	add	sp, #12
  2fe5fa:	bdf0      	pop	{r4, r5, r6, r7, pc}
