/* _ZN4Data16ActorStartHurdle4readEP11IStreamBase
 * Data::ActorStartHurdle::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68032
 * Address: 0x002ff369  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStartHurdle
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68032
 * Status: analysis listing
 */

002ff368 <_ZN4Data16ActorStartHurdle4readEP11IStreamBase>:
  2ff368:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ff36a:	4647      	mov	r7, r8
  2ff36c:	b480      	push	{r7}
  2ff36e:	1d03      	adds	r3, r0, #4
  2ff370:	b082      	sub	sp, #8
  2ff372:	1c04      	adds	r4, r0, #0
  2ff374:	1c0e      	adds	r6, r1, #0
  2ff376:	1c08      	adds	r0, r1, #0
  2ff378:	1c19      	adds	r1, r3, #0
  2ff37a:	4698      	mov	r8, r3
  2ff37c:	f7c9 fe70 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ff380:	2301      	movs	r3, #1
  2ff382:	9301      	str	r3, [sp, #4]
  2ff384:	af01      	add	r7, sp, #4
  2ff386:	4d27      	ldr	r5, [pc, #156]	(2ff424 <_ZN4Data16ActorStartHurdle4readEP11IStreamBase+0xbc>)
  2ff388:	783b      	ldrb	r3, [r7, #0]
  2ff38a:	447d      	add	r5, pc
  2ff38c:	2b00      	cmp	r3, #0
  2ff38e:	d10f      	bne.n	2ff3b0 <_ZN4Data16ActorStartHurdle4readEP11IStreamBase+0x48>
  2ff390:	4643      	mov	r3, r8
  2ff392:	1de2      	adds	r2, r4, #7
  2ff394:	7810      	ldrb	r0, [r2, #0]
  2ff396:	7819      	ldrb	r1, [r3, #0]
  2ff398:	4041      	eors	r1, r0
  2ff39a:	7019      	strb	r1, [r3, #0]
  2ff39c:	7810      	ldrb	r0, [r2, #0]
  2ff39e:	4041      	eors	r1, r0
  2ff3a0:	7011      	strb	r1, [r2, #0]
  2ff3a2:	7818      	ldrb	r0, [r3, #0]
  2ff3a4:	3a01      	subs	r2, #1
  2ff3a6:	4041      	eors	r1, r0
  2ff3a8:	7019      	strb	r1, [r3, #0]
  2ff3aa:	3301      	adds	r3, #1
  2ff3ac:	4293      	cmp	r3, r2
  2ff3ae:	d3f1      	bcc.n	2ff394 <_ZN4Data16ActorStartHurdle4readEP11IStreamBase+0x2c>
  2ff3b0:	2308      	movs	r3, #8
  2ff3b2:	191b      	adds	r3, r3, r4
  2ff3b4:	1c19      	adds	r1, r3, #0
  2ff3b6:	1c30      	adds	r0, r6, #0
  2ff3b8:	4698      	mov	r8, r3
  2ff3ba:	f7c9 fe59 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ff3be:	2301      	movs	r3, #1
  2ff3c0:	9301      	str	r3, [sp, #4]
  2ff3c2:	783b      	ldrb	r3, [r7, #0]
  2ff3c4:	2b00      	cmp	r3, #0
  2ff3c6:	d110      	bne.n	2ff3ea <_ZN4Data16ActorStartHurdle4readEP11IStreamBase+0x82>
  2ff3c8:	1c22      	adds	r2, r4, #0
  2ff3ca:	4643      	mov	r3, r8
  2ff3cc:	320b      	adds	r2, #11
  2ff3ce:	7810      	ldrb	r0, [r2, #0]
  2ff3d0:	7819      	ldrb	r1, [r3, #0]
  2ff3d2:	4041      	eors	r1, r0
  2ff3d4:	7019      	strb	r1, [r3, #0]
  2ff3d6:	7810      	ldrb	r0, [r2, #0]
  2ff3d8:	4041      	eors	r1, r0
  2ff3da:	7011      	strb	r1, [r2, #0]
  2ff3dc:	7818      	ldrb	r0, [r3, #0]
  2ff3de:	3a01      	subs	r2, #1
  2ff3e0:	4041      	eors	r1, r0
  2ff3e2:	7019      	strb	r1, [r3, #0]
  2ff3e4:	3301      	adds	r3, #1
  2ff3e6:	4293      	cmp	r3, r2
  2ff3e8:	d3f1      	bcc.n	2ff3ce <_ZN4Data16ActorStartHurdle4readEP11IStreamBase+0x66>
  2ff3ea:	68e0      	ldr	r0, [r4, #12]
  2ff3ec:	2800      	cmp	r0, #0
  2ff3ee:	d001      	beq.n	2ff3f4 <_ZN4Data16ActorStartHurdle4readEP11IStreamBase+0x8c>
  2ff3f0:	f782 f812 	bl	281418 <_ZdaPv>
  2ff3f4:	68a0      	ldr	r0, [r4, #8]
  2ff3f6:	490c      	ldr	r1, [pc, #48]	(2ff428 <_ZN4Data16ActorStartHurdle4readEP11IStreamBase+0xc0>)
  2ff3f8:	4a0c      	ldr	r2, [pc, #48]	(2ff42c <_ZN4Data16ActorStartHurdle4readEP11IStreamBase+0xc4>)
  2ff3fa:	2302      	movs	r3, #2
  2ff3fc:	1869      	adds	r1, r5, r1
  2ff3fe:	3001      	adds	r0, #1
  2ff400:	f782 f88e 	bl	281520 <_Z11CustomAllocjPKcii>
  2ff404:	68a2      	ldr	r2, [r4, #8]
  2ff406:	1c01      	adds	r1, r0, #0
  2ff408:	60e0      	str	r0, [r4, #12]
  2ff40a:	2300      	movs	r3, #0
  2ff40c:	1c30      	adds	r0, r6, #0
  2ff40e:	f782 fa3b 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ff412:	68e2      	ldr	r2, [r4, #12]
  2ff414:	68a3      	ldr	r3, [r4, #8]
  2ff416:	2100      	movs	r1, #0
  2ff418:	b002      	add	sp, #8
  2ff41a:	54d1      	strb	r1, [r2, r3]
  2ff41c:	bc04      	pop	{r2}
  2ff41e:	4690      	mov	r8, r2
  2ff420:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ff422:	46c0      	nop			(mov r8, r8)
  2ff424:	003747fa 	.word	0x003747fa
  2ff428:	fff48c6c 	.word	0xfff48c6c
  2ff42c:	00000463 	.word	0x00000463
