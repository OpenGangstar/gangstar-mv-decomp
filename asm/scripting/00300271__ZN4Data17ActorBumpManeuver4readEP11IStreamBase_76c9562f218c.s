/* _ZN4Data17ActorBumpManeuver4readEP11IStreamBase
 * Data::ActorBumpManeuver::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50460
 * Address: 0x00300271  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorBumpManeuver
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50460
 * Status: analysis listing
 */

00300270 <_ZN4Data17ActorBumpManeuver4readEP11IStreamBase>:
  300270:	b5f0      	push	{r4, r5, r6, r7, lr}
  300272:	4647      	mov	r7, r8
  300274:	b480      	push	{r7}
  300276:	1d03      	adds	r3, r0, #4
  300278:	b082      	sub	sp, #8
  30027a:	1c04      	adds	r4, r0, #0
  30027c:	1c0e      	adds	r6, r1, #0
  30027e:	1c08      	adds	r0, r1, #0
  300280:	1c19      	adds	r1, r3, #0
  300282:	4698      	mov	r8, r3
  300284:	f7c8 feec 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300288:	2301      	movs	r3, #1
  30028a:	9301      	str	r3, [sp, #4]
  30028c:	af01      	add	r7, sp, #4
  30028e:	4d27      	ldr	r5, [pc, #156]	(30032c <_ZN4Data17ActorBumpManeuver4readEP11IStreamBase+0xbc>)
  300290:	783b      	ldrb	r3, [r7, #0]
  300292:	447d      	add	r5, pc
  300294:	2b00      	cmp	r3, #0
  300296:	d10f      	bne.n	3002b8 <_ZN4Data17ActorBumpManeuver4readEP11IStreamBase+0x48>
  300298:	4643      	mov	r3, r8
  30029a:	1de2      	adds	r2, r4, #7
  30029c:	7810      	ldrb	r0, [r2, #0]
  30029e:	7819      	ldrb	r1, [r3, #0]
  3002a0:	4041      	eors	r1, r0
  3002a2:	7019      	strb	r1, [r3, #0]
  3002a4:	7810      	ldrb	r0, [r2, #0]
  3002a6:	4041      	eors	r1, r0
  3002a8:	7011      	strb	r1, [r2, #0]
  3002aa:	7818      	ldrb	r0, [r3, #0]
  3002ac:	3a01      	subs	r2, #1
  3002ae:	4041      	eors	r1, r0
  3002b0:	7019      	strb	r1, [r3, #0]
  3002b2:	3301      	adds	r3, #1
  3002b4:	4293      	cmp	r3, r2
  3002b6:	d3f1      	bcc.n	30029c <_ZN4Data17ActorBumpManeuver4readEP11IStreamBase+0x2c>
  3002b8:	2308      	movs	r3, #8
  3002ba:	191b      	adds	r3, r3, r4
  3002bc:	1c19      	adds	r1, r3, #0
  3002be:	1c30      	adds	r0, r6, #0
  3002c0:	4698      	mov	r8, r3
  3002c2:	f7c8 fed5 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3002c6:	2301      	movs	r3, #1
  3002c8:	9301      	str	r3, [sp, #4]
  3002ca:	783b      	ldrb	r3, [r7, #0]
  3002cc:	2b00      	cmp	r3, #0
  3002ce:	d110      	bne.n	3002f2 <_ZN4Data17ActorBumpManeuver4readEP11IStreamBase+0x82>
  3002d0:	1c22      	adds	r2, r4, #0
  3002d2:	4643      	mov	r3, r8
  3002d4:	320b      	adds	r2, #11
  3002d6:	7810      	ldrb	r0, [r2, #0]
  3002d8:	7819      	ldrb	r1, [r3, #0]
  3002da:	4041      	eors	r1, r0
  3002dc:	7019      	strb	r1, [r3, #0]
  3002de:	7810      	ldrb	r0, [r2, #0]
  3002e0:	4041      	eors	r1, r0
  3002e2:	7011      	strb	r1, [r2, #0]
  3002e4:	7818      	ldrb	r0, [r3, #0]
  3002e6:	3a01      	subs	r2, #1
  3002e8:	4041      	eors	r1, r0
  3002ea:	7019      	strb	r1, [r3, #0]
  3002ec:	3301      	adds	r3, #1
  3002ee:	4293      	cmp	r3, r2
  3002f0:	d3f1      	bcc.n	3002d6 <_ZN4Data17ActorBumpManeuver4readEP11IStreamBase+0x66>
  3002f2:	68e0      	ldr	r0, [r4, #12]
  3002f4:	2800      	cmp	r0, #0
  3002f6:	d001      	beq.n	3002fc <_ZN4Data17ActorBumpManeuver4readEP11IStreamBase+0x8c>
  3002f8:	f781 f88e 	bl	281418 <_ZdaPv>
  3002fc:	68a0      	ldr	r0, [r4, #8]
  3002fe:	490c      	ldr	r1, [pc, #48]	(300330 <_ZN4Data17ActorBumpManeuver4readEP11IStreamBase+0xc0>)
  300300:	227f      	movs	r2, #127
  300302:	2302      	movs	r3, #2
  300304:	1869      	adds	r1, r5, r1
  300306:	3001      	adds	r0, #1
  300308:	f781 f90a 	bl	281520 <_Z11CustomAllocjPKcii>
  30030c:	68a2      	ldr	r2, [r4, #8]
  30030e:	1c01      	adds	r1, r0, #0
  300310:	60e0      	str	r0, [r4, #12]
  300312:	2300      	movs	r3, #0
  300314:	1c30      	adds	r0, r6, #0
  300316:	f781 fab7 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30031a:	68e2      	ldr	r2, [r4, #12]
  30031c:	68a3      	ldr	r3, [r4, #8]
  30031e:	2100      	movs	r1, #0
  300320:	b002      	add	sp, #8
  300322:	54d1      	strb	r1, [r2, r3]
  300324:	bc04      	pop	{r2}
  300326:	4690      	mov	r8, r2
  300328:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30032a:	46c0      	nop			(mov r8, r8)
  30032c:	003738f2 	.word	0x003738f2
  300330:	fff48c6c 	.word	0xfff48c6c
