/* _ZN4Data16ActorEquipWeapon4readEP11IStreamBase
 * Data::ActorEquipWeapon::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64475
 * Address: 0x0030235d  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorEquipWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64475
 * Status: analysis listing
 */

0030235c <_ZN4Data16ActorEquipWeapon4readEP11IStreamBase>:
  30235c:	b5f0      	push	{r4, r5, r6, r7, lr}
  30235e:	4647      	mov	r7, r8
  302360:	b480      	push	{r7}
  302362:	1d03      	adds	r3, r0, #4
  302364:	b082      	sub	sp, #8
  302366:	1c04      	adds	r4, r0, #0
  302368:	1c0e      	adds	r6, r1, #0
  30236a:	1c08      	adds	r0, r1, #0
  30236c:	1c19      	adds	r1, r3, #0
  30236e:	4698      	mov	r8, r3
  302370:	f7c6 fe76 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  302374:	2301      	movs	r3, #1
  302376:	9301      	str	r3, [sp, #4]
  302378:	af01      	add	r7, sp, #4
  30237a:	4d27      	ldr	r5, [pc, #156]	(302418 <_ZN4Data16ActorEquipWeapon4readEP11IStreamBase+0xbc>)
  30237c:	783b      	ldrb	r3, [r7, #0]
  30237e:	447d      	add	r5, pc
  302380:	2b00      	cmp	r3, #0
  302382:	d10f      	bne.n	3023a4 <_ZN4Data16ActorEquipWeapon4readEP11IStreamBase+0x48>
  302384:	4643      	mov	r3, r8
  302386:	1de2      	adds	r2, r4, #7
  302388:	7810      	ldrb	r0, [r2, #0]
  30238a:	7819      	ldrb	r1, [r3, #0]
  30238c:	4041      	eors	r1, r0
  30238e:	7019      	strb	r1, [r3, #0]
  302390:	7810      	ldrb	r0, [r2, #0]
  302392:	4041      	eors	r1, r0
  302394:	7011      	strb	r1, [r2, #0]
  302396:	7818      	ldrb	r0, [r3, #0]
  302398:	3a01      	subs	r2, #1
  30239a:	4041      	eors	r1, r0
  30239c:	7019      	strb	r1, [r3, #0]
  30239e:	3301      	adds	r3, #1
  3023a0:	4293      	cmp	r3, r2
  3023a2:	d3f1      	bcc.n	302388 <_ZN4Data16ActorEquipWeapon4readEP11IStreamBase+0x2c>
  3023a4:	2308      	movs	r3, #8
  3023a6:	191b      	adds	r3, r3, r4
  3023a8:	1c19      	adds	r1, r3, #0
  3023aa:	1c30      	adds	r0, r6, #0
  3023ac:	4698      	mov	r8, r3
  3023ae:	f7c6 fe5f 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3023b2:	2301      	movs	r3, #1
  3023b4:	9301      	str	r3, [sp, #4]
  3023b6:	783b      	ldrb	r3, [r7, #0]
  3023b8:	2b00      	cmp	r3, #0
  3023ba:	d110      	bne.n	3023de <_ZN4Data16ActorEquipWeapon4readEP11IStreamBase+0x82>
  3023bc:	1c22      	adds	r2, r4, #0
  3023be:	4643      	mov	r3, r8
  3023c0:	320b      	adds	r2, #11
  3023c2:	7810      	ldrb	r0, [r2, #0]
  3023c4:	7819      	ldrb	r1, [r3, #0]
  3023c6:	4041      	eors	r1, r0
  3023c8:	7019      	strb	r1, [r3, #0]
  3023ca:	7810      	ldrb	r0, [r2, #0]
  3023cc:	4041      	eors	r1, r0
  3023ce:	7011      	strb	r1, [r2, #0]
  3023d0:	7818      	ldrb	r0, [r3, #0]
  3023d2:	3a01      	subs	r2, #1
  3023d4:	4041      	eors	r1, r0
  3023d6:	7019      	strb	r1, [r3, #0]
  3023d8:	3301      	adds	r3, #1
  3023da:	4293      	cmp	r3, r2
  3023dc:	d3f1      	bcc.n	3023c2 <_ZN4Data16ActorEquipWeapon4readEP11IStreamBase+0x66>
  3023de:	68e0      	ldr	r0, [r4, #12]
  3023e0:	2800      	cmp	r0, #0
  3023e2:	d001      	beq.n	3023e8 <_ZN4Data16ActorEquipWeapon4readEP11IStreamBase+0x8c>
  3023e4:	f77f f818 	bl	281418 <_ZdaPv>
  3023e8:	68a0      	ldr	r0, [r4, #8]
  3023ea:	490c      	ldr	r1, [pc, #48]	(30241c <_ZN4Data16ActorEquipWeapon4readEP11IStreamBase+0xc0>)
  3023ec:	4a0c      	ldr	r2, [pc, #48]	(302420 <_ZN4Data16ActorEquipWeapon4readEP11IStreamBase+0xc4>)
  3023ee:	2302      	movs	r3, #2
  3023f0:	1869      	adds	r1, r5, r1
  3023f2:	3001      	adds	r0, #1
  3023f4:	f77f f894 	bl	281520 <_Z11CustomAllocjPKcii>
  3023f8:	68a2      	ldr	r2, [r4, #8]
  3023fa:	1c01      	adds	r1, r0, #0
  3023fc:	60e0      	str	r0, [r4, #12]
  3023fe:	2300      	movs	r3, #0
  302400:	1c30      	adds	r0, r6, #0
  302402:	f77f fa41 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  302406:	68e2      	ldr	r2, [r4, #12]
  302408:	68a3      	ldr	r3, [r4, #8]
  30240a:	2100      	movs	r1, #0
  30240c:	b002      	add	sp, #8
  30240e:	54d1      	strb	r1, [r2, r3]
  302410:	bc04      	pop	{r2}
  302412:	4690      	mov	r8, r2
  302414:	bdf0      	pop	{r4, r5, r6, r7, pc}
  302416:	46c0      	nop			(mov r8, r8)
  302418:	00371806 	.word	0x00371806
  30241c:	fff48c6c 	.word	0xfff48c6c
  302420:	00000177 	.word	0x00000177
