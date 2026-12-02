/* _ZN4Data13ObjectDisable4readEP11IStreamBase
 * Data::ObjectDisable::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69759
 * Address: 0x00304325  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectDisable
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69759
 * Status: analysis listing
 */

00304324 <_ZN4Data13ObjectDisable4readEP11IStreamBase>:
  304324:	b5f0      	push	{r4, r5, r6, r7, lr}
  304326:	4647      	mov	r7, r8
  304328:	b480      	push	{r7}
  30432a:	1d03      	adds	r3, r0, #4
  30432c:	b082      	sub	sp, #8
  30432e:	1c04      	adds	r4, r0, #0
  304330:	1c0e      	adds	r6, r1, #0
  304332:	1c08      	adds	r0, r1, #0
  304334:	1c19      	adds	r1, r3, #0
  304336:	4698      	mov	r8, r3
  304338:	f7c4 fe92 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30433c:	2301      	movs	r3, #1
  30433e:	9301      	str	r3, [sp, #4]
  304340:	af01      	add	r7, sp, #4
  304342:	4d27      	ldr	r5, [pc, #156]	(3043e0 <_ZN4Data13ObjectDisable4readEP11IStreamBase+0xbc>)
  304344:	783b      	ldrb	r3, [r7, #0]
  304346:	447d      	add	r5, pc
  304348:	2b00      	cmp	r3, #0
  30434a:	d10f      	bne.n	30436c <_ZN4Data13ObjectDisable4readEP11IStreamBase+0x48>
  30434c:	4643      	mov	r3, r8
  30434e:	1de2      	adds	r2, r4, #7
  304350:	7810      	ldrb	r0, [r2, #0]
  304352:	7819      	ldrb	r1, [r3, #0]
  304354:	4041      	eors	r1, r0
  304356:	7019      	strb	r1, [r3, #0]
  304358:	7810      	ldrb	r0, [r2, #0]
  30435a:	4041      	eors	r1, r0
  30435c:	7011      	strb	r1, [r2, #0]
  30435e:	7818      	ldrb	r0, [r3, #0]
  304360:	3a01      	subs	r2, #1
  304362:	4041      	eors	r1, r0
  304364:	7019      	strb	r1, [r3, #0]
  304366:	3301      	adds	r3, #1
  304368:	4293      	cmp	r3, r2
  30436a:	d3f1      	bcc.n	304350 <_ZN4Data13ObjectDisable4readEP11IStreamBase+0x2c>
  30436c:	2308      	movs	r3, #8
  30436e:	191b      	adds	r3, r3, r4
  304370:	1c19      	adds	r1, r3, #0
  304372:	1c30      	adds	r0, r6, #0
  304374:	4698      	mov	r8, r3
  304376:	f7c4 fe7b 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30437a:	2301      	movs	r3, #1
  30437c:	9301      	str	r3, [sp, #4]
  30437e:	783b      	ldrb	r3, [r7, #0]
  304380:	2b00      	cmp	r3, #0
  304382:	d110      	bne.n	3043a6 <_ZN4Data13ObjectDisable4readEP11IStreamBase+0x82>
  304384:	1c22      	adds	r2, r4, #0
  304386:	4643      	mov	r3, r8
  304388:	320b      	adds	r2, #11
  30438a:	7810      	ldrb	r0, [r2, #0]
  30438c:	7819      	ldrb	r1, [r3, #0]
  30438e:	4041      	eors	r1, r0
  304390:	7019      	strb	r1, [r3, #0]
  304392:	7810      	ldrb	r0, [r2, #0]
  304394:	4041      	eors	r1, r0
  304396:	7011      	strb	r1, [r2, #0]
  304398:	7818      	ldrb	r0, [r3, #0]
  30439a:	3a01      	subs	r2, #1
  30439c:	4041      	eors	r1, r0
  30439e:	7019      	strb	r1, [r3, #0]
  3043a0:	3301      	adds	r3, #1
  3043a2:	4293      	cmp	r3, r2
  3043a4:	d3f1      	bcc.n	30438a <_ZN4Data13ObjectDisable4readEP11IStreamBase+0x66>
  3043a6:	68e0      	ldr	r0, [r4, #12]
  3043a8:	2800      	cmp	r0, #0
  3043aa:	d001      	beq.n	3043b0 <_ZN4Data13ObjectDisable4readEP11IStreamBase+0x8c>
  3043ac:	f77d f834 	bl	281418 <_ZdaPv>
  3043b0:	68a0      	ldr	r0, [r4, #8]
  3043b2:	490c      	ldr	r1, [pc, #48]	(3043e4 <_ZN4Data13ObjectDisable4readEP11IStreamBase+0xc0>)
  3043b4:	4a0c      	ldr	r2, [pc, #48]	(3043e8 <_ZN4Data13ObjectDisable4readEP11IStreamBase+0xc4>)
  3043b6:	2302      	movs	r3, #2
  3043b8:	1869      	adds	r1, r5, r1
  3043ba:	3001      	adds	r0, #1
  3043bc:	f77d f8b0 	bl	281520 <_Z11CustomAllocjPKcii>
  3043c0:	68a2      	ldr	r2, [r4, #8]
  3043c2:	1c01      	adds	r1, r0, #0
  3043c4:	60e0      	str	r0, [r4, #12]
  3043c6:	2300      	movs	r3, #0
  3043c8:	1c30      	adds	r0, r6, #0
  3043ca:	f77d fa5d 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3043ce:	68e2      	ldr	r2, [r4, #12]
  3043d0:	68a3      	ldr	r3, [r4, #8]
  3043d2:	2100      	movs	r1, #0
  3043d4:	b002      	add	sp, #8
  3043d6:	54d1      	strb	r1, [r2, r3]
  3043d8:	bc04      	pop	{r2}
  3043da:	4690      	mov	r8, r2
  3043dc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3043de:	46c0      	nop			(mov r8, r8)
  3043e0:	0036f83e 	.word	0x0036f83e
  3043e4:	fff48c6c 	.word	0xfff48c6c
  3043e8:	00000725 	.word	0x00000725
