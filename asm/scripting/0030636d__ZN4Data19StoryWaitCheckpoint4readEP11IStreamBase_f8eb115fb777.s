/* _ZN4Data19StoryWaitCheckpoint4readEP11IStreamBase
 * Data::StoryWaitCheckpoint::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62240
 * Address: 0x0030636d  Size: 0xfc
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitCheckpoint
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62240
 * Status: analysis listing
 */

0030636c <_ZN4Data19StoryWaitCheckpoint4readEP11IStreamBase>:
  30636c:	b5f0      	push	{r4, r5, r6, r7, lr}
  30636e:	4647      	mov	r7, r8
  306370:	b480      	push	{r7}
  306372:	1d03      	adds	r3, r0, #4
  306374:	b082      	sub	sp, #8
  306376:	1c04      	adds	r4, r0, #0
  306378:	1c0d      	adds	r5, r1, #0
  30637a:	1c08      	adds	r0, r1, #0
  30637c:	1c19      	adds	r1, r3, #0
  30637e:	4698      	mov	r8, r3
  306380:	f7c2 fe6e 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  306384:	2301      	movs	r3, #1
  306386:	9301      	str	r3, [sp, #4]
  306388:	af01      	add	r7, sp, #4
  30638a:	4e34      	ldr	r6, [pc, #208]	(30645c <_ZN4Data19StoryWaitCheckpoint4readEP11IStreamBase+0xf0>)
  30638c:	783b      	ldrb	r3, [r7, #0]
  30638e:	447e      	add	r6, pc
  306390:	2b00      	cmp	r3, #0
  306392:	d10f      	bne.n	3063b4 <_ZN4Data19StoryWaitCheckpoint4readEP11IStreamBase+0x48>
  306394:	4643      	mov	r3, r8
  306396:	1de2      	adds	r2, r4, #7
  306398:	7810      	ldrb	r0, [r2, #0]
  30639a:	7819      	ldrb	r1, [r3, #0]
  30639c:	4041      	eors	r1, r0
  30639e:	7019      	strb	r1, [r3, #0]
  3063a0:	7810      	ldrb	r0, [r2, #0]
  3063a2:	4041      	eors	r1, r0
  3063a4:	7011      	strb	r1, [r2, #0]
  3063a6:	7818      	ldrb	r0, [r3, #0]
  3063a8:	3a01      	subs	r2, #1
  3063aa:	4041      	eors	r1, r0
  3063ac:	7019      	strb	r1, [r3, #0]
  3063ae:	3301      	adds	r3, #1
  3063b0:	4293      	cmp	r3, r2
  3063b2:	d3f1      	bcc.n	306398 <_ZN4Data19StoryWaitCheckpoint4readEP11IStreamBase+0x2c>
  3063b4:	2308      	movs	r3, #8
  3063b6:	191b      	adds	r3, r3, r4
  3063b8:	1c19      	adds	r1, r3, #0
  3063ba:	1c28      	adds	r0, r5, #0
  3063bc:	4698      	mov	r8, r3
  3063be:	f7c2 fe57 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3063c2:	2301      	movs	r3, #1
  3063c4:	9301      	str	r3, [sp, #4]
  3063c6:	783b      	ldrb	r3, [r7, #0]
  3063c8:	2b00      	cmp	r3, #0
  3063ca:	d110      	bne.n	3063ee <_ZN4Data19StoryWaitCheckpoint4readEP11IStreamBase+0x82>
  3063cc:	1c22      	adds	r2, r4, #0
  3063ce:	4643      	mov	r3, r8
  3063d0:	320b      	adds	r2, #11
  3063d2:	7810      	ldrb	r0, [r2, #0]
  3063d4:	7819      	ldrb	r1, [r3, #0]
  3063d6:	4041      	eors	r1, r0
  3063d8:	7019      	strb	r1, [r3, #0]
  3063da:	7810      	ldrb	r0, [r2, #0]
  3063dc:	4041      	eors	r1, r0
  3063de:	7011      	strb	r1, [r2, #0]
  3063e0:	7818      	ldrb	r0, [r3, #0]
  3063e2:	3a01      	subs	r2, #1
  3063e4:	4041      	eors	r1, r0
  3063e6:	7019      	strb	r1, [r3, #0]
  3063e8:	3301      	adds	r3, #1
  3063ea:	4293      	cmp	r3, r2
  3063ec:	d3f1      	bcc.n	3063d2 <_ZN4Data19StoryWaitCheckpoint4readEP11IStreamBase+0x66>
  3063ee:	68e0      	ldr	r0, [r4, #12]
  3063f0:	2800      	cmp	r0, #0
  3063f2:	d001      	beq.n	3063f8 <_ZN4Data19StoryWaitCheckpoint4readEP11IStreamBase+0x8c>
  3063f4:	f77b f810 	bl	281418 <_ZdaPv>
  3063f8:	68a0      	ldr	r0, [r4, #8]
  3063fa:	4919      	ldr	r1, [pc, #100]	(306460 <_ZN4Data19StoryWaitCheckpoint4readEP11IStreamBase+0xf4>)
  3063fc:	4a19      	ldr	r2, [pc, #100]	(306464 <_ZN4Data19StoryWaitCheckpoint4readEP11IStreamBase+0xf8>)
  3063fe:	2302      	movs	r3, #2
  306400:	1871      	adds	r1, r6, r1
  306402:	3001      	adds	r0, #1
  306404:	f77b f88c 	bl	281520 <_Z11CustomAllocjPKcii>
  306408:	68a2      	ldr	r2, [r4, #8]
  30640a:	1c01      	adds	r1, r0, #0
  30640c:	60e0      	str	r0, [r4, #12]
  30640e:	2300      	movs	r3, #0
  306410:	1c28      	adds	r0, r5, #0
  306412:	f77b fa39 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  306416:	68a3      	ldr	r3, [r4, #8]
  306418:	68e2      	ldr	r2, [r4, #12]
  30641a:	1c26      	adds	r6, r4, #0
  30641c:	2100      	movs	r1, #0
  30641e:	3610      	adds	r6, #16
  306420:	54d1      	strb	r1, [r2, r3]
  306422:	1c28      	adds	r0, r5, #0
  306424:	1c31      	adds	r1, r6, #0
  306426:	f7c2 fe1b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30642a:	2301      	movs	r3, #1
  30642c:	9301      	str	r3, [sp, #4]
  30642e:	783b      	ldrb	r3, [r7, #0]
  306430:	2b00      	cmp	r3, #0
  306432:	d10e      	bne.n	306452 <_ZN4Data19StoryWaitCheckpoint4readEP11IStreamBase+0xe6>
  306434:	3413      	adds	r4, #19
  306436:	7822      	ldrb	r2, [r4, #0]
  306438:	7833      	ldrb	r3, [r6, #0]
  30643a:	4053      	eors	r3, r2
  30643c:	7033      	strb	r3, [r6, #0]
  30643e:	7822      	ldrb	r2, [r4, #0]
  306440:	4053      	eors	r3, r2
  306442:	7023      	strb	r3, [r4, #0]
  306444:	7832      	ldrb	r2, [r6, #0]
  306446:	3c01      	subs	r4, #1
  306448:	4053      	eors	r3, r2
  30644a:	7033      	strb	r3, [r6, #0]
  30644c:	3601      	adds	r6, #1
  30644e:	42a6      	cmp	r6, r4
  306450:	d3f1      	bcc.n	306436 <_ZN4Data19StoryWaitCheckpoint4readEP11IStreamBase+0xca>
  306452:	b002      	add	sp, #8
  306454:	bc04      	pop	{r2}
  306456:	4690      	mov	r8, r2
  306458:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30645a:	46c0      	nop			(mov r8, r8)
  30645c:	0036d7f6 	.word	0x0036d7f6
  306460:	fff48c6c 	.word	0xfff48c6c
  306464:	000009e7 	.word	0x000009e7
