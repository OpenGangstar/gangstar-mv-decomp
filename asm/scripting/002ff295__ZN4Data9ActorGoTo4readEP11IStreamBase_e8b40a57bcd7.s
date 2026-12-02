/* _ZN4Data9ActorGoTo4readEP11IStreamBase
 * Data::ActorGoTo::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50392
 * Address: 0x002ff295  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGoTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50392
 * Status: analysis listing
 */

002ff294 <_ZN4Data9ActorGoTo4readEP11IStreamBase>:
  2ff294:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ff296:	4647      	mov	r7, r8
  2ff298:	b480      	push	{r7}
  2ff29a:	1d03      	adds	r3, r0, #4
  2ff29c:	b082      	sub	sp, #8
  2ff29e:	1c04      	adds	r4, r0, #0
  2ff2a0:	1c0e      	adds	r6, r1, #0
  2ff2a2:	1c08      	adds	r0, r1, #0
  2ff2a4:	1c19      	adds	r1, r3, #0
  2ff2a6:	4698      	mov	r8, r3
  2ff2a8:	f7c9 feda 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ff2ac:	2301      	movs	r3, #1
  2ff2ae:	9301      	str	r3, [sp, #4]
  2ff2b0:	af01      	add	r7, sp, #4
  2ff2b2:	4d27      	ldr	r5, [pc, #156]	(2ff350 <_ZN4Data9ActorGoTo4readEP11IStreamBase+0xbc>)
  2ff2b4:	783b      	ldrb	r3, [r7, #0]
  2ff2b6:	447d      	add	r5, pc
  2ff2b8:	2b00      	cmp	r3, #0
  2ff2ba:	d10f      	bne.n	2ff2dc <_ZN4Data9ActorGoTo4readEP11IStreamBase+0x48>
  2ff2bc:	4643      	mov	r3, r8
  2ff2be:	1de2      	adds	r2, r4, #7
  2ff2c0:	7810      	ldrb	r0, [r2, #0]
  2ff2c2:	7819      	ldrb	r1, [r3, #0]
  2ff2c4:	4041      	eors	r1, r0
  2ff2c6:	7019      	strb	r1, [r3, #0]
  2ff2c8:	7810      	ldrb	r0, [r2, #0]
  2ff2ca:	4041      	eors	r1, r0
  2ff2cc:	7011      	strb	r1, [r2, #0]
  2ff2ce:	7818      	ldrb	r0, [r3, #0]
  2ff2d0:	3a01      	subs	r2, #1
  2ff2d2:	4041      	eors	r1, r0
  2ff2d4:	7019      	strb	r1, [r3, #0]
  2ff2d6:	3301      	adds	r3, #1
  2ff2d8:	4293      	cmp	r3, r2
  2ff2da:	d3f1      	bcc.n	2ff2c0 <_ZN4Data9ActorGoTo4readEP11IStreamBase+0x2c>
  2ff2dc:	2308      	movs	r3, #8
  2ff2de:	191b      	adds	r3, r3, r4
  2ff2e0:	1c19      	adds	r1, r3, #0
  2ff2e2:	1c30      	adds	r0, r6, #0
  2ff2e4:	4698      	mov	r8, r3
  2ff2e6:	f7c9 fec3 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ff2ea:	2301      	movs	r3, #1
  2ff2ec:	9301      	str	r3, [sp, #4]
  2ff2ee:	783b      	ldrb	r3, [r7, #0]
  2ff2f0:	2b00      	cmp	r3, #0
  2ff2f2:	d110      	bne.n	2ff316 <_ZN4Data9ActorGoTo4readEP11IStreamBase+0x82>
  2ff2f4:	1c22      	adds	r2, r4, #0
  2ff2f6:	4643      	mov	r3, r8
  2ff2f8:	320b      	adds	r2, #11
  2ff2fa:	7810      	ldrb	r0, [r2, #0]
  2ff2fc:	7819      	ldrb	r1, [r3, #0]
  2ff2fe:	4041      	eors	r1, r0
  2ff300:	7019      	strb	r1, [r3, #0]
  2ff302:	7810      	ldrb	r0, [r2, #0]
  2ff304:	4041      	eors	r1, r0
  2ff306:	7011      	strb	r1, [r2, #0]
  2ff308:	7818      	ldrb	r0, [r3, #0]
  2ff30a:	3a01      	subs	r2, #1
  2ff30c:	4041      	eors	r1, r0
  2ff30e:	7019      	strb	r1, [r3, #0]
  2ff310:	3301      	adds	r3, #1
  2ff312:	4293      	cmp	r3, r2
  2ff314:	d3f1      	bcc.n	2ff2fa <_ZN4Data9ActorGoTo4readEP11IStreamBase+0x66>
  2ff316:	68e0      	ldr	r0, [r4, #12]
  2ff318:	2800      	cmp	r0, #0
  2ff31a:	d001      	beq.n	2ff320 <_ZN4Data9ActorGoTo4readEP11IStreamBase+0x8c>
  2ff31c:	f782 f87c 	bl	281418 <_ZdaPv>
  2ff320:	68a0      	ldr	r0, [r4, #8]
  2ff322:	490c      	ldr	r1, [pc, #48]	(2ff354 <_ZN4Data9ActorGoTo4readEP11IStreamBase+0xc0>)
  2ff324:	4a0c      	ldr	r2, [pc, #48]	(2ff358 <_ZN4Data9ActorGoTo4readEP11IStreamBase+0xc4>)
  2ff326:	2302      	movs	r3, #2
  2ff328:	1869      	adds	r1, r5, r1
  2ff32a:	3001      	adds	r0, #1
  2ff32c:	f782 f8f8 	bl	281520 <_Z11CustomAllocjPKcii>
  2ff330:	68a2      	ldr	r2, [r4, #8]
  2ff332:	1c01      	adds	r1, r0, #0
  2ff334:	60e0      	str	r0, [r4, #12]
  2ff336:	2300      	movs	r3, #0
  2ff338:	1c30      	adds	r0, r6, #0
  2ff33a:	f782 faa5 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ff33e:	68e2      	ldr	r2, [r4, #12]
  2ff340:	68a3      	ldr	r3, [r4, #8]
  2ff342:	2100      	movs	r1, #0
  2ff344:	b002      	add	sp, #8
  2ff346:	54d1      	strb	r1, [r2, r3]
  2ff348:	bc04      	pop	{r2}
  2ff34a:	4690      	mov	r8, r2
  2ff34c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ff34e:	46c0      	nop			(mov r8, r8)
  2ff350:	003748ce 	.word	0x003748ce
  2ff354:	fff48c6c 	.word	0xfff48c6c
  2ff358:	00000223 	.word	0x00000223
