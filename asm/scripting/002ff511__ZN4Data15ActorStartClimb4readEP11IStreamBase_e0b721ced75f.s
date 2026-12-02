/* _ZN4Data15ActorStartClimb4readEP11IStreamBase
 * Data::ActorStartClimb::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50434
 * Address: 0x002ff511  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStartClimb
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50434
 * Status: analysis listing
 */

002ff510 <_ZN4Data15ActorStartClimb4readEP11IStreamBase>:
  2ff510:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ff512:	4647      	mov	r7, r8
  2ff514:	b480      	push	{r7}
  2ff516:	1d03      	adds	r3, r0, #4
  2ff518:	b082      	sub	sp, #8
  2ff51a:	1c04      	adds	r4, r0, #0
  2ff51c:	1c0e      	adds	r6, r1, #0
  2ff51e:	1c08      	adds	r0, r1, #0
  2ff520:	1c19      	adds	r1, r3, #0
  2ff522:	4698      	mov	r8, r3
  2ff524:	f7c9 fd9c 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ff528:	2301      	movs	r3, #1
  2ff52a:	9301      	str	r3, [sp, #4]
  2ff52c:	af01      	add	r7, sp, #4
  2ff52e:	4d27      	ldr	r5, [pc, #156]	(2ff5cc <_ZN4Data15ActorStartClimb4readEP11IStreamBase+0xbc>)
  2ff530:	783b      	ldrb	r3, [r7, #0]
  2ff532:	447d      	add	r5, pc
  2ff534:	2b00      	cmp	r3, #0
  2ff536:	d10f      	bne.n	2ff558 <_ZN4Data15ActorStartClimb4readEP11IStreamBase+0x48>
  2ff538:	4643      	mov	r3, r8
  2ff53a:	1de2      	adds	r2, r4, #7
  2ff53c:	7810      	ldrb	r0, [r2, #0]
  2ff53e:	7819      	ldrb	r1, [r3, #0]
  2ff540:	4041      	eors	r1, r0
  2ff542:	7019      	strb	r1, [r3, #0]
  2ff544:	7810      	ldrb	r0, [r2, #0]
  2ff546:	4041      	eors	r1, r0
  2ff548:	7011      	strb	r1, [r2, #0]
  2ff54a:	7818      	ldrb	r0, [r3, #0]
  2ff54c:	3a01      	subs	r2, #1
  2ff54e:	4041      	eors	r1, r0
  2ff550:	7019      	strb	r1, [r3, #0]
  2ff552:	3301      	adds	r3, #1
  2ff554:	4293      	cmp	r3, r2
  2ff556:	d3f1      	bcc.n	2ff53c <_ZN4Data15ActorStartClimb4readEP11IStreamBase+0x2c>
  2ff558:	2308      	movs	r3, #8
  2ff55a:	191b      	adds	r3, r3, r4
  2ff55c:	1c19      	adds	r1, r3, #0
  2ff55e:	1c30      	adds	r0, r6, #0
  2ff560:	4698      	mov	r8, r3
  2ff562:	f7c9 fd85 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ff566:	2301      	movs	r3, #1
  2ff568:	9301      	str	r3, [sp, #4]
  2ff56a:	783b      	ldrb	r3, [r7, #0]
  2ff56c:	2b00      	cmp	r3, #0
  2ff56e:	d110      	bne.n	2ff592 <_ZN4Data15ActorStartClimb4readEP11IStreamBase+0x82>
  2ff570:	1c22      	adds	r2, r4, #0
  2ff572:	4643      	mov	r3, r8
  2ff574:	320b      	adds	r2, #11
  2ff576:	7810      	ldrb	r0, [r2, #0]
  2ff578:	7819      	ldrb	r1, [r3, #0]
  2ff57a:	4041      	eors	r1, r0
  2ff57c:	7019      	strb	r1, [r3, #0]
  2ff57e:	7810      	ldrb	r0, [r2, #0]
  2ff580:	4041      	eors	r1, r0
  2ff582:	7011      	strb	r1, [r2, #0]
  2ff584:	7818      	ldrb	r0, [r3, #0]
  2ff586:	3a01      	subs	r2, #1
  2ff588:	4041      	eors	r1, r0
  2ff58a:	7019      	strb	r1, [r3, #0]
  2ff58c:	3301      	adds	r3, #1
  2ff58e:	4293      	cmp	r3, r2
  2ff590:	d3f1      	bcc.n	2ff576 <_ZN4Data15ActorStartClimb4readEP11IStreamBase+0x66>
  2ff592:	68e0      	ldr	r0, [r4, #12]
  2ff594:	2800      	cmp	r0, #0
  2ff596:	d001      	beq.n	2ff59c <_ZN4Data15ActorStartClimb4readEP11IStreamBase+0x8c>
  2ff598:	f781 ff3e 	bl	281418 <_ZdaPv>
  2ff59c:	68a0      	ldr	r0, [r4, #8]
  2ff59e:	490c      	ldr	r1, [pc, #48]	(2ff5d0 <_ZN4Data15ActorStartClimb4readEP11IStreamBase+0xc0>)
  2ff5a0:	4a0c      	ldr	r2, [pc, #48]	(2ff5d4 <_ZN4Data15ActorStartClimb4readEP11IStreamBase+0xc4>)
  2ff5a2:	2302      	movs	r3, #2
  2ff5a4:	1869      	adds	r1, r5, r1
  2ff5a6:	3001      	adds	r0, #1
  2ff5a8:	f781 ffba 	bl	281520 <_Z11CustomAllocjPKcii>
  2ff5ac:	68a2      	ldr	r2, [r4, #8]
  2ff5ae:	1c01      	adds	r1, r0, #0
  2ff5b0:	60e0      	str	r0, [r4, #12]
  2ff5b2:	2300      	movs	r3, #0
  2ff5b4:	1c30      	adds	r0, r6, #0
  2ff5b6:	f782 f967 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ff5ba:	68e2      	ldr	r2, [r4, #12]
  2ff5bc:	68a3      	ldr	r3, [r4, #8]
  2ff5be:	2100      	movs	r1, #0
  2ff5c0:	b002      	add	sp, #8
  2ff5c2:	54d1      	strb	r1, [r2, r3]
  2ff5c4:	bc04      	pop	{r2}
  2ff5c6:	4690      	mov	r8, r2
  2ff5c8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ff5ca:	46c0      	nop			(mov r8, r8)
  2ff5cc:	00374652 	.word	0x00374652
  2ff5d0:	fff48c6c 	.word	0xfff48c6c
  2ff5d4:	00000452 	.word	0x00000452
