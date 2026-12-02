/* _ZN4Data21ActorEquipMeleeWeapon4readEP11IStreamBase
 * Data::ActorEquipMeleeWeapon::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58134
 * Address: 0x00302431  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorEquipMeleeWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58134
 * Status: analysis listing
 */

00302430 <_ZN4Data21ActorEquipMeleeWeapon4readEP11IStreamBase>:
  302430:	b5f0      	push	{r4, r5, r6, r7, lr}
  302432:	4647      	mov	r7, r8
  302434:	b480      	push	{r7}
  302436:	1d03      	adds	r3, r0, #4
  302438:	b082      	sub	sp, #8
  30243a:	1c04      	adds	r4, r0, #0
  30243c:	1c0e      	adds	r6, r1, #0
  30243e:	1c08      	adds	r0, r1, #0
  302440:	1c19      	adds	r1, r3, #0
  302442:	4698      	mov	r8, r3
  302444:	f7c6 fe0c 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  302448:	2301      	movs	r3, #1
  30244a:	9301      	str	r3, [sp, #4]
  30244c:	af01      	add	r7, sp, #4
  30244e:	4d27      	ldr	r5, [pc, #156]	(3024ec <_ZN4Data21ActorEquipMeleeWeapon4readEP11IStreamBase+0xbc>)
  302450:	783b      	ldrb	r3, [r7, #0]
  302452:	447d      	add	r5, pc
  302454:	2b00      	cmp	r3, #0
  302456:	d10f      	bne.n	302478 <_ZN4Data21ActorEquipMeleeWeapon4readEP11IStreamBase+0x48>
  302458:	4643      	mov	r3, r8
  30245a:	1de2      	adds	r2, r4, #7
  30245c:	7810      	ldrb	r0, [r2, #0]
  30245e:	7819      	ldrb	r1, [r3, #0]
  302460:	4041      	eors	r1, r0
  302462:	7019      	strb	r1, [r3, #0]
  302464:	7810      	ldrb	r0, [r2, #0]
  302466:	4041      	eors	r1, r0
  302468:	7011      	strb	r1, [r2, #0]
  30246a:	7818      	ldrb	r0, [r3, #0]
  30246c:	3a01      	subs	r2, #1
  30246e:	4041      	eors	r1, r0
  302470:	7019      	strb	r1, [r3, #0]
  302472:	3301      	adds	r3, #1
  302474:	4293      	cmp	r3, r2
  302476:	d3f1      	bcc.n	30245c <_ZN4Data21ActorEquipMeleeWeapon4readEP11IStreamBase+0x2c>
  302478:	2308      	movs	r3, #8
  30247a:	191b      	adds	r3, r3, r4
  30247c:	1c19      	adds	r1, r3, #0
  30247e:	1c30      	adds	r0, r6, #0
  302480:	4698      	mov	r8, r3
  302482:	f7c6 fdf5 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  302486:	2301      	movs	r3, #1
  302488:	9301      	str	r3, [sp, #4]
  30248a:	783b      	ldrb	r3, [r7, #0]
  30248c:	2b00      	cmp	r3, #0
  30248e:	d110      	bne.n	3024b2 <_ZN4Data21ActorEquipMeleeWeapon4readEP11IStreamBase+0x82>
  302490:	1c22      	adds	r2, r4, #0
  302492:	4643      	mov	r3, r8
  302494:	320b      	adds	r2, #11
  302496:	7810      	ldrb	r0, [r2, #0]
  302498:	7819      	ldrb	r1, [r3, #0]
  30249a:	4041      	eors	r1, r0
  30249c:	7019      	strb	r1, [r3, #0]
  30249e:	7810      	ldrb	r0, [r2, #0]
  3024a0:	4041      	eors	r1, r0
  3024a2:	7011      	strb	r1, [r2, #0]
  3024a4:	7818      	ldrb	r0, [r3, #0]
  3024a6:	3a01      	subs	r2, #1
  3024a8:	4041      	eors	r1, r0
  3024aa:	7019      	strb	r1, [r3, #0]
  3024ac:	3301      	adds	r3, #1
  3024ae:	4293      	cmp	r3, r2
  3024b0:	d3f1      	bcc.n	302496 <_ZN4Data21ActorEquipMeleeWeapon4readEP11IStreamBase+0x66>
  3024b2:	68e0      	ldr	r0, [r4, #12]
  3024b4:	2800      	cmp	r0, #0
  3024b6:	d001      	beq.n	3024bc <_ZN4Data21ActorEquipMeleeWeapon4readEP11IStreamBase+0x8c>
  3024b8:	f77e ffae 	bl	281418 <_ZdaPv>
  3024bc:	68a0      	ldr	r0, [r4, #8]
  3024be:	490c      	ldr	r1, [pc, #48]	(3024f0 <_ZN4Data21ActorEquipMeleeWeapon4readEP11IStreamBase+0xc0>)
  3024c0:	22b3      	movs	r2, #179
  3024c2:	0052      	lsls	r2, r2, #1
  3024c4:	1869      	adds	r1, r5, r1
  3024c6:	2302      	movs	r3, #2
  3024c8:	3001      	adds	r0, #1
  3024ca:	f77f f829 	bl	281520 <_Z11CustomAllocjPKcii>
  3024ce:	68a2      	ldr	r2, [r4, #8]
  3024d0:	1c01      	adds	r1, r0, #0
  3024d2:	60e0      	str	r0, [r4, #12]
  3024d4:	2300      	movs	r3, #0
  3024d6:	1c30      	adds	r0, r6, #0
  3024d8:	f77f f9d6 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3024dc:	68e2      	ldr	r2, [r4, #12]
  3024de:	68a3      	ldr	r3, [r4, #8]
  3024e0:	2100      	movs	r1, #0
  3024e2:	b002      	add	sp, #8
  3024e4:	54d1      	strb	r1, [r2, r3]
  3024e6:	bc04      	pop	{r2}
  3024e8:	4690      	mov	r8, r2
  3024ea:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3024ec:	00371732 	.word	0x00371732
  3024f0:	fff48c6c 	.word	0xfff48c6c
