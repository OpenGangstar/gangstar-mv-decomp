/* _ZN4Data17ActorUpdateHurdle4readEP11IStreamBase
 * Data::ActorUpdateHurdle::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57760
 * Address: 0x002ff43d  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorUpdateHurdle
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57760
 * Status: analysis listing
 */

002ff43c <_ZN4Data17ActorUpdateHurdle4readEP11IStreamBase>:
  2ff43c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ff43e:	4647      	mov	r7, r8
  2ff440:	b480      	push	{r7}
  2ff442:	1d03      	adds	r3, r0, #4
  2ff444:	b082      	sub	sp, #8
  2ff446:	1c04      	adds	r4, r0, #0
  2ff448:	1c0e      	adds	r6, r1, #0
  2ff44a:	1c08      	adds	r0, r1, #0
  2ff44c:	1c19      	adds	r1, r3, #0
  2ff44e:	4698      	mov	r8, r3
  2ff450:	f7c9 fe06 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ff454:	2301      	movs	r3, #1
  2ff456:	9301      	str	r3, [sp, #4]
  2ff458:	af01      	add	r7, sp, #4
  2ff45a:	4d27      	ldr	r5, [pc, #156]	(2ff4f8 <_ZN4Data17ActorUpdateHurdle4readEP11IStreamBase+0xbc>)
  2ff45c:	783b      	ldrb	r3, [r7, #0]
  2ff45e:	447d      	add	r5, pc
  2ff460:	2b00      	cmp	r3, #0
  2ff462:	d10f      	bne.n	2ff484 <_ZN4Data17ActorUpdateHurdle4readEP11IStreamBase+0x48>
  2ff464:	4643      	mov	r3, r8
  2ff466:	1de2      	adds	r2, r4, #7
  2ff468:	7810      	ldrb	r0, [r2, #0]
  2ff46a:	7819      	ldrb	r1, [r3, #0]
  2ff46c:	4041      	eors	r1, r0
  2ff46e:	7019      	strb	r1, [r3, #0]
  2ff470:	7810      	ldrb	r0, [r2, #0]
  2ff472:	4041      	eors	r1, r0
  2ff474:	7011      	strb	r1, [r2, #0]
  2ff476:	7818      	ldrb	r0, [r3, #0]
  2ff478:	3a01      	subs	r2, #1
  2ff47a:	4041      	eors	r1, r0
  2ff47c:	7019      	strb	r1, [r3, #0]
  2ff47e:	3301      	adds	r3, #1
  2ff480:	4293      	cmp	r3, r2
  2ff482:	d3f1      	bcc.n	2ff468 <_ZN4Data17ActorUpdateHurdle4readEP11IStreamBase+0x2c>
  2ff484:	2308      	movs	r3, #8
  2ff486:	191b      	adds	r3, r3, r4
  2ff488:	1c19      	adds	r1, r3, #0
  2ff48a:	1c30      	adds	r0, r6, #0
  2ff48c:	4698      	mov	r8, r3
  2ff48e:	f7c9 fdef 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ff492:	2301      	movs	r3, #1
  2ff494:	9301      	str	r3, [sp, #4]
  2ff496:	783b      	ldrb	r3, [r7, #0]
  2ff498:	2b00      	cmp	r3, #0
  2ff49a:	d110      	bne.n	2ff4be <_ZN4Data17ActorUpdateHurdle4readEP11IStreamBase+0x82>
  2ff49c:	1c22      	adds	r2, r4, #0
  2ff49e:	4643      	mov	r3, r8
  2ff4a0:	320b      	adds	r2, #11
  2ff4a2:	7810      	ldrb	r0, [r2, #0]
  2ff4a4:	7819      	ldrb	r1, [r3, #0]
  2ff4a6:	4041      	eors	r1, r0
  2ff4a8:	7019      	strb	r1, [r3, #0]
  2ff4aa:	7810      	ldrb	r0, [r2, #0]
  2ff4ac:	4041      	eors	r1, r0
  2ff4ae:	7011      	strb	r1, [r2, #0]
  2ff4b0:	7818      	ldrb	r0, [r3, #0]
  2ff4b2:	3a01      	subs	r2, #1
  2ff4b4:	4041      	eors	r1, r0
  2ff4b6:	7019      	strb	r1, [r3, #0]
  2ff4b8:	3301      	adds	r3, #1
  2ff4ba:	4293      	cmp	r3, r2
  2ff4bc:	d3f1      	bcc.n	2ff4a2 <_ZN4Data17ActorUpdateHurdle4readEP11IStreamBase+0x66>
  2ff4be:	68e0      	ldr	r0, [r4, #12]
  2ff4c0:	2800      	cmp	r0, #0
  2ff4c2:	d001      	beq.n	2ff4c8 <_ZN4Data17ActorUpdateHurdle4readEP11IStreamBase+0x8c>
  2ff4c4:	f781 ffa8 	bl	281418 <_ZdaPv>
  2ff4c8:	68a0      	ldr	r0, [r4, #8]
  2ff4ca:	490c      	ldr	r1, [pc, #48]	(2ff4fc <_ZN4Data17ActorUpdateHurdle4readEP11IStreamBase+0xc0>)
  2ff4cc:	4a0c      	ldr	r2, [pc, #48]	(2ff500 <_ZN4Data17ActorUpdateHurdle4readEP11IStreamBase+0xc4>)
  2ff4ce:	2302      	movs	r3, #2
  2ff4d0:	1869      	adds	r1, r5, r1
  2ff4d2:	3001      	adds	r0, #1
  2ff4d4:	f782 f824 	bl	281520 <_Z11CustomAllocjPKcii>
  2ff4d8:	68a2      	ldr	r2, [r4, #8]
  2ff4da:	1c01      	adds	r1, r0, #0
  2ff4dc:	60e0      	str	r0, [r4, #12]
  2ff4de:	2300      	movs	r3, #0
  2ff4e0:	1c30      	adds	r0, r6, #0
  2ff4e2:	f782 f9d1 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ff4e6:	68e2      	ldr	r2, [r4, #12]
  2ff4e8:	68a3      	ldr	r3, [r4, #8]
  2ff4ea:	2100      	movs	r1, #0
  2ff4ec:	b002      	add	sp, #8
  2ff4ee:	54d1      	strb	r1, [r2, r3]
  2ff4f0:	bc04      	pop	{r2}
  2ff4f2:	4690      	mov	r8, r2
  2ff4f4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ff4f6:	46c0      	nop			(mov r8, r8)
  2ff4f8:	00374726 	.word	0x00374726
  2ff4fc:	fff48c6c 	.word	0xfff48c6c
  2ff500:	00000504 	.word	0x00000504
