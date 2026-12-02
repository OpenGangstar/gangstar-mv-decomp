/* _ZN4Data12ObjectEnable4readEP11IStreamBase
 * Data::ObjectEnable::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57658
 * Address: 0x003043f9  Size: 0x144
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectEnable
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57658
 * Status: analysis listing
 */

003043f8 <_ZN4Data12ObjectEnable4readEP11IStreamBase>:
  3043f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3043fa:	4657      	mov	r7, sl
  3043fc:	4646      	mov	r6, r8
  3043fe:	b4c0      	push	{r6, r7}
  304400:	1d03      	adds	r3, r0, #4
  304402:	b083      	sub	sp, #12
  304404:	1c04      	adds	r4, r0, #0
  304406:	1c0d      	adds	r5, r1, #0
  304408:	1c08      	adds	r0, r1, #0
  30440a:	1c19      	adds	r1, r3, #0
  30440c:	4698      	mov	r8, r3
  30440e:	f7c4 fe27 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  304412:	2301      	movs	r3, #1
  304414:	9301      	str	r3, [sp, #4]
  304416:	af01      	add	r7, sp, #4
  304418:	4e44      	ldr	r6, [pc, #272]	(30452c <_ZN4Data12ObjectEnable4readEP11IStreamBase+0x134>)
  30441a:	783b      	ldrb	r3, [r7, #0]
  30441c:	447e      	add	r6, pc
  30441e:	2b00      	cmp	r3, #0
  304420:	d10f      	bne.n	304442 <_ZN4Data12ObjectEnable4readEP11IStreamBase+0x4a>
  304422:	4643      	mov	r3, r8
  304424:	1de2      	adds	r2, r4, #7
  304426:	7810      	ldrb	r0, [r2, #0]
  304428:	7819      	ldrb	r1, [r3, #0]
  30442a:	4041      	eors	r1, r0
  30442c:	7019      	strb	r1, [r3, #0]
  30442e:	7810      	ldrb	r0, [r2, #0]
  304430:	4041      	eors	r1, r0
  304432:	7011      	strb	r1, [r2, #0]
  304434:	7818      	ldrb	r0, [r3, #0]
  304436:	3a01      	subs	r2, #1
  304438:	4041      	eors	r1, r0
  30443a:	7019      	strb	r1, [r3, #0]
  30443c:	3301      	adds	r3, #1
  30443e:	4293      	cmp	r3, r2
  304440:	d3f1      	bcc.n	304426 <_ZN4Data12ObjectEnable4readEP11IStreamBase+0x2e>
  304442:	2308      	movs	r3, #8
  304444:	191b      	adds	r3, r3, r4
  304446:	1c19      	adds	r1, r3, #0
  304448:	1c28      	adds	r0, r5, #0
  30444a:	4698      	mov	r8, r3
  30444c:	f7c4 fe10 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  304450:	2301      	movs	r3, #1
  304452:	9301      	str	r3, [sp, #4]
  304454:	783b      	ldrb	r3, [r7, #0]
  304456:	2b00      	cmp	r3, #0
  304458:	d110      	bne.n	30447c <_ZN4Data12ObjectEnable4readEP11IStreamBase+0x84>
  30445a:	1c22      	adds	r2, r4, #0
  30445c:	4643      	mov	r3, r8
  30445e:	320b      	adds	r2, #11
  304460:	7810      	ldrb	r0, [r2, #0]
  304462:	7819      	ldrb	r1, [r3, #0]
  304464:	4041      	eors	r1, r0
  304466:	7019      	strb	r1, [r3, #0]
  304468:	7810      	ldrb	r0, [r2, #0]
  30446a:	4041      	eors	r1, r0
  30446c:	7011      	strb	r1, [r2, #0]
  30446e:	7818      	ldrb	r0, [r3, #0]
  304470:	3a01      	subs	r2, #1
  304472:	4041      	eors	r1, r0
  304474:	7019      	strb	r1, [r3, #0]
  304476:	3301      	adds	r3, #1
  304478:	4293      	cmp	r3, r2
  30447a:	d3f1      	bcc.n	304460 <_ZN4Data12ObjectEnable4readEP11IStreamBase+0x68>
  30447c:	68e0      	ldr	r0, [r4, #12]
  30447e:	2800      	cmp	r0, #0
  304480:	d001      	beq.n	304486 <_ZN4Data12ObjectEnable4readEP11IStreamBase+0x8e>
  304482:	f77c ffc9 	bl	281418 <_ZdaPv>
  304486:	4b2a      	ldr	r3, [pc, #168]	(304530 <_ZN4Data12ObjectEnable4readEP11IStreamBase+0x138>)
  304488:	68a0      	ldr	r0, [r4, #8]
  30448a:	4a2a      	ldr	r2, [pc, #168]	(304534 <_ZN4Data12ObjectEnable4readEP11IStreamBase+0x13c>)
  30448c:	18f1      	adds	r1, r6, r3
  30448e:	3001      	adds	r0, #1
  304490:	4698      	mov	r8, r3
  304492:	2302      	movs	r3, #2
  304494:	f77d f844 	bl	281520 <_Z11CustomAllocjPKcii>
  304498:	68a2      	ldr	r2, [r4, #8]
  30449a:	1c01      	adds	r1, r0, #0
  30449c:	60e0      	str	r0, [r4, #12]
  30449e:	2300      	movs	r3, #0
  3044a0:	1c28      	adds	r0, r5, #0
  3044a2:	f77d f9f1 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3044a6:	68a3      	ldr	r3, [r4, #8]
  3044a8:	68e2      	ldr	r2, [r4, #12]
  3044aa:	2100      	movs	r1, #0
  3044ac:	1c28      	adds	r0, r5, #0
  3044ae:	54d1      	strb	r1, [r2, r3]
  3044b0:	2310      	movs	r3, #16
  3044b2:	191b      	adds	r3, r3, r4
  3044b4:	1c19      	adds	r1, r3, #0
  3044b6:	469a      	mov	sl, r3
  3044b8:	f7c4 fdda 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3044bc:	2301      	movs	r3, #1
  3044be:	9301      	str	r3, [sp, #4]
  3044c0:	783b      	ldrb	r3, [r7, #0]
  3044c2:	2b00      	cmp	r3, #0
  3044c4:	d110      	bne.n	3044e8 <_ZN4Data12ObjectEnable4readEP11IStreamBase+0xf0>
  3044c6:	1c22      	adds	r2, r4, #0
  3044c8:	4653      	mov	r3, sl
  3044ca:	3213      	adds	r2, #19
  3044cc:	7810      	ldrb	r0, [r2, #0]
  3044ce:	7819      	ldrb	r1, [r3, #0]
  3044d0:	4041      	eors	r1, r0
  3044d2:	7019      	strb	r1, [r3, #0]
  3044d4:	7810      	ldrb	r0, [r2, #0]
  3044d6:	4041      	eors	r1, r0
  3044d8:	7011      	strb	r1, [r2, #0]
  3044da:	7818      	ldrb	r0, [r3, #0]
  3044dc:	3a01      	subs	r2, #1
  3044de:	4041      	eors	r1, r0
  3044e0:	7019      	strb	r1, [r3, #0]
  3044e2:	3301      	adds	r3, #1
  3044e4:	4293      	cmp	r3, r2
  3044e6:	d3f1      	bcc.n	3044cc <_ZN4Data12ObjectEnable4readEP11IStreamBase+0xd4>
  3044e8:	6960      	ldr	r0, [r4, #20]
  3044ea:	2800      	cmp	r0, #0
  3044ec:	d001      	beq.n	3044f2 <_ZN4Data12ObjectEnable4readEP11IStreamBase+0xfa>
  3044ee:	f77c ff93 	bl	281418 <_ZdaPv>
  3044f2:	6920      	ldr	r0, [r4, #16]
  3044f4:	4643      	mov	r3, r8
  3044f6:	18f1      	adds	r1, r6, r3
  3044f8:	4a0f      	ldr	r2, [pc, #60]	(304538 <_ZN4Data12ObjectEnable4readEP11IStreamBase+0x140>)
  3044fa:	2302      	movs	r3, #2
  3044fc:	3001      	adds	r0, #1
  3044fe:	f77d f80f 	bl	281520 <_Z11CustomAllocjPKcii>
  304502:	6922      	ldr	r2, [r4, #16]
  304504:	1c01      	adds	r1, r0, #0
  304506:	6160      	str	r0, [r4, #20]
  304508:	2300      	movs	r3, #0
  30450a:	1c28      	adds	r0, r5, #0
  30450c:	f77d f9bc 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  304510:	6962      	ldr	r2, [r4, #20]
  304512:	6923      	ldr	r3, [r4, #16]
  304514:	2100      	movs	r1, #0
  304516:	1c28      	adds	r0, r5, #0
  304518:	54d1      	strb	r1, [r2, r3]
  30451a:	1c21      	adds	r1, r4, #0
  30451c:	3118      	adds	r1, #24
  30451e:	f7e6 feaf 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  304522:	b003      	add	sp, #12
  304524:	bc0c      	pop	{r2, r3}
  304526:	4690      	mov	r8, r2
  304528:	469a      	mov	sl, r3
  30452a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30452c:	0036f768 	.word	0x0036f768
  304530:	fff48c6c 	.word	0xfff48c6c
  304534:	00000747 	.word	0x00000747
  304538:	00000751 	.word	0x00000751
