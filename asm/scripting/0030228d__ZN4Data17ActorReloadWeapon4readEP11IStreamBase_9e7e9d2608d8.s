/* _ZN4Data17ActorReloadWeapon4readEP11IStreamBase
 * Data::ActorReloadWeapon::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57689
 * Address: 0x0030228d  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorReloadWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57689
 * Status: analysis listing
 */

0030228c <_ZN4Data17ActorReloadWeapon4readEP11IStreamBase>:
  30228c:	b5f0      	push	{r4, r5, r6, r7, lr}
  30228e:	4647      	mov	r7, r8
  302290:	b480      	push	{r7}
  302292:	1d03      	adds	r3, r0, #4
  302294:	b082      	sub	sp, #8
  302296:	1c04      	adds	r4, r0, #0
  302298:	1c0e      	adds	r6, r1, #0
  30229a:	1c08      	adds	r0, r1, #0
  30229c:	1c19      	adds	r1, r3, #0
  30229e:	4698      	mov	r8, r3
  3022a0:	f7c6 fede 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3022a4:	2301      	movs	r3, #1
  3022a6:	9301      	str	r3, [sp, #4]
  3022a8:	af01      	add	r7, sp, #4
  3022aa:	4d27      	ldr	r5, [pc, #156]	(302348 <_ZN4Data17ActorReloadWeapon4readEP11IStreamBase+0xbc>)
  3022ac:	783b      	ldrb	r3, [r7, #0]
  3022ae:	447d      	add	r5, pc
  3022b0:	2b00      	cmp	r3, #0
  3022b2:	d10f      	bne.n	3022d4 <_ZN4Data17ActorReloadWeapon4readEP11IStreamBase+0x48>
  3022b4:	4643      	mov	r3, r8
  3022b6:	1de2      	adds	r2, r4, #7
  3022b8:	7810      	ldrb	r0, [r2, #0]
  3022ba:	7819      	ldrb	r1, [r3, #0]
  3022bc:	4041      	eors	r1, r0
  3022be:	7019      	strb	r1, [r3, #0]
  3022c0:	7810      	ldrb	r0, [r2, #0]
  3022c2:	4041      	eors	r1, r0
  3022c4:	7011      	strb	r1, [r2, #0]
  3022c6:	7818      	ldrb	r0, [r3, #0]
  3022c8:	3a01      	subs	r2, #1
  3022ca:	4041      	eors	r1, r0
  3022cc:	7019      	strb	r1, [r3, #0]
  3022ce:	3301      	adds	r3, #1
  3022d0:	4293      	cmp	r3, r2
  3022d2:	d3f1      	bcc.n	3022b8 <_ZN4Data17ActorReloadWeapon4readEP11IStreamBase+0x2c>
  3022d4:	2308      	movs	r3, #8
  3022d6:	191b      	adds	r3, r3, r4
  3022d8:	1c19      	adds	r1, r3, #0
  3022da:	1c30      	adds	r0, r6, #0
  3022dc:	4698      	mov	r8, r3
  3022de:	f7c6 fec7 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3022e2:	2301      	movs	r3, #1
  3022e4:	9301      	str	r3, [sp, #4]
  3022e6:	783b      	ldrb	r3, [r7, #0]
  3022e8:	2b00      	cmp	r3, #0
  3022ea:	d110      	bne.n	30230e <_ZN4Data17ActorReloadWeapon4readEP11IStreamBase+0x82>
  3022ec:	1c22      	adds	r2, r4, #0
  3022ee:	4643      	mov	r3, r8
  3022f0:	320b      	adds	r2, #11
  3022f2:	7810      	ldrb	r0, [r2, #0]
  3022f4:	7819      	ldrb	r1, [r3, #0]
  3022f6:	4041      	eors	r1, r0
  3022f8:	7019      	strb	r1, [r3, #0]
  3022fa:	7810      	ldrb	r0, [r2, #0]
  3022fc:	4041      	eors	r1, r0
  3022fe:	7011      	strb	r1, [r2, #0]
  302300:	7818      	ldrb	r0, [r3, #0]
  302302:	3a01      	subs	r2, #1
  302304:	4041      	eors	r1, r0
  302306:	7019      	strb	r1, [r3, #0]
  302308:	3301      	adds	r3, #1
  30230a:	4293      	cmp	r3, r2
  30230c:	d3f1      	bcc.n	3022f2 <_ZN4Data17ActorReloadWeapon4readEP11IStreamBase+0x66>
  30230e:	68e0      	ldr	r0, [r4, #12]
  302310:	2800      	cmp	r0, #0
  302312:	d001      	beq.n	302318 <_ZN4Data17ActorReloadWeapon4readEP11IStreamBase+0x8c>
  302314:	f77f f880 	bl	281418 <_ZdaPv>
  302318:	68a0      	ldr	r0, [r4, #8]
  30231a:	490c      	ldr	r1, [pc, #48]	(30234c <_ZN4Data17ActorReloadWeapon4readEP11IStreamBase+0xc0>)
  30231c:	22c2      	movs	r2, #194
  30231e:	0092      	lsls	r2, r2, #2
  302320:	1869      	adds	r1, r5, r1
  302322:	2302      	movs	r3, #2
  302324:	3001      	adds	r0, #1
  302326:	f77f f8fb 	bl	281520 <_Z11CustomAllocjPKcii>
  30232a:	68a2      	ldr	r2, [r4, #8]
  30232c:	1c01      	adds	r1, r0, #0
  30232e:	60e0      	str	r0, [r4, #12]
  302330:	2300      	movs	r3, #0
  302332:	1c30      	adds	r0, r6, #0
  302334:	f77f faa8 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  302338:	68e2      	ldr	r2, [r4, #12]
  30233a:	68a3      	ldr	r3, [r4, #8]
  30233c:	2100      	movs	r1, #0
  30233e:	b002      	add	sp, #8
  302340:	54d1      	strb	r1, [r2, r3]
  302342:	bc04      	pop	{r2}
  302344:	4690      	mov	r8, r2
  302346:	bdf0      	pop	{r4, r5, r6, r7, pc}
  302348:	003718d6 	.word	0x003718d6
  30234c:	fff48c6c 	.word	0xfff48c6c
