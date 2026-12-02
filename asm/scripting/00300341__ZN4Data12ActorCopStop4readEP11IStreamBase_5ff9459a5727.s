/* _ZN4Data12ActorCopStop4readEP11IStreamBase
 * Data::ActorCopStop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47169
 * Address: 0x00300341  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCopStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47169
 * Status: analysis listing
 */

00300340 <_ZN4Data12ActorCopStop4readEP11IStreamBase>:
  300340:	b5f0      	push	{r4, r5, r6, r7, lr}
  300342:	4647      	mov	r7, r8
  300344:	b480      	push	{r7}
  300346:	1d03      	adds	r3, r0, #4
  300348:	b082      	sub	sp, #8
  30034a:	1c04      	adds	r4, r0, #0
  30034c:	1c0e      	adds	r6, r1, #0
  30034e:	1c08      	adds	r0, r1, #0
  300350:	1c19      	adds	r1, r3, #0
  300352:	4698      	mov	r8, r3
  300354:	f7c8 fe84 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300358:	2301      	movs	r3, #1
  30035a:	9301      	str	r3, [sp, #4]
  30035c:	af01      	add	r7, sp, #4
  30035e:	4d27      	ldr	r5, [pc, #156]	(3003fc <_ZN4Data12ActorCopStop4readEP11IStreamBase+0xbc>)
  300360:	783b      	ldrb	r3, [r7, #0]
  300362:	447d      	add	r5, pc
  300364:	2b00      	cmp	r3, #0
  300366:	d10f      	bne.n	300388 <_ZN4Data12ActorCopStop4readEP11IStreamBase+0x48>
  300368:	4643      	mov	r3, r8
  30036a:	1de2      	adds	r2, r4, #7
  30036c:	7810      	ldrb	r0, [r2, #0]
  30036e:	7819      	ldrb	r1, [r3, #0]
  300370:	4041      	eors	r1, r0
  300372:	7019      	strb	r1, [r3, #0]
  300374:	7810      	ldrb	r0, [r2, #0]
  300376:	4041      	eors	r1, r0
  300378:	7011      	strb	r1, [r2, #0]
  30037a:	7818      	ldrb	r0, [r3, #0]
  30037c:	3a01      	subs	r2, #1
  30037e:	4041      	eors	r1, r0
  300380:	7019      	strb	r1, [r3, #0]
  300382:	3301      	adds	r3, #1
  300384:	4293      	cmp	r3, r2
  300386:	d3f1      	bcc.n	30036c <_ZN4Data12ActorCopStop4readEP11IStreamBase+0x2c>
  300388:	2308      	movs	r3, #8
  30038a:	191b      	adds	r3, r3, r4
  30038c:	1c19      	adds	r1, r3, #0
  30038e:	1c30      	adds	r0, r6, #0
  300390:	4698      	mov	r8, r3
  300392:	f7c8 fe6d 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  300396:	2301      	movs	r3, #1
  300398:	9301      	str	r3, [sp, #4]
  30039a:	783b      	ldrb	r3, [r7, #0]
  30039c:	2b00      	cmp	r3, #0
  30039e:	d110      	bne.n	3003c2 <_ZN4Data12ActorCopStop4readEP11IStreamBase+0x82>
  3003a0:	1c22      	adds	r2, r4, #0
  3003a2:	4643      	mov	r3, r8
  3003a4:	320b      	adds	r2, #11
  3003a6:	7810      	ldrb	r0, [r2, #0]
  3003a8:	7819      	ldrb	r1, [r3, #0]
  3003aa:	4041      	eors	r1, r0
  3003ac:	7019      	strb	r1, [r3, #0]
  3003ae:	7810      	ldrb	r0, [r2, #0]
  3003b0:	4041      	eors	r1, r0
  3003b2:	7011      	strb	r1, [r2, #0]
  3003b4:	7818      	ldrb	r0, [r3, #0]
  3003b6:	3a01      	subs	r2, #1
  3003b8:	4041      	eors	r1, r0
  3003ba:	7019      	strb	r1, [r3, #0]
  3003bc:	3301      	adds	r3, #1
  3003be:	4293      	cmp	r3, r2
  3003c0:	d3f1      	bcc.n	3003a6 <_ZN4Data12ActorCopStop4readEP11IStreamBase+0x66>
  3003c2:	68e0      	ldr	r0, [r4, #12]
  3003c4:	2800      	cmp	r0, #0
  3003c6:	d001      	beq.n	3003cc <_ZN4Data12ActorCopStop4readEP11IStreamBase+0x8c>
  3003c8:	f781 f826 	bl	281418 <_ZdaPv>
  3003cc:	68a0      	ldr	r0, [r4, #8]
  3003ce:	490c      	ldr	r1, [pc, #48]	(300400 <_ZN4Data12ActorCopStop4readEP11IStreamBase+0xc0>)
  3003d0:	22ba      	movs	r2, #186
  3003d2:	2302      	movs	r3, #2
  3003d4:	1869      	adds	r1, r5, r1
  3003d6:	3001      	adds	r0, #1
  3003d8:	f781 f8a2 	bl	281520 <_Z11CustomAllocjPKcii>
  3003dc:	68a2      	ldr	r2, [r4, #8]
  3003de:	1c01      	adds	r1, r0, #0
  3003e0:	60e0      	str	r0, [r4, #12]
  3003e2:	2300      	movs	r3, #0
  3003e4:	1c30      	adds	r0, r6, #0
  3003e6:	f781 fa4f 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3003ea:	68e2      	ldr	r2, [r4, #12]
  3003ec:	68a3      	ldr	r3, [r4, #8]
  3003ee:	2100      	movs	r1, #0
  3003f0:	b002      	add	sp, #8
  3003f2:	54d1      	strb	r1, [r2, r3]
  3003f4:	bc04      	pop	{r2}
  3003f6:	4690      	mov	r8, r2
  3003f8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3003fa:	46c0      	nop			(mov r8, r8)
  3003fc:	00373822 	.word	0x00373822
  300400:	fff48c6c 	.word	0xfff48c6c
