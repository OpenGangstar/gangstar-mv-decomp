/* _ZN4Data13ActorCanFight4readEP11IStreamBase
 * Data::ActorCanFight::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68400
 * Address: 0x00303411  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCanFight
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68400
 * Status: analysis listing
 */

00303410 <_ZN4Data13ActorCanFight4readEP11IStreamBase>:
  303410:	b5f0      	push	{r4, r5, r6, r7, lr}
  303412:	4647      	mov	r7, r8
  303414:	b480      	push	{r7}
  303416:	1d03      	adds	r3, r0, #4
  303418:	b082      	sub	sp, #8
  30341a:	1c04      	adds	r4, r0, #0
  30341c:	1c0d      	adds	r5, r1, #0
  30341e:	1c08      	adds	r0, r1, #0
  303420:	1c19      	adds	r1, r3, #0
  303422:	4698      	mov	r8, r3
  303424:	f7c5 fe1c 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  303428:	2301      	movs	r3, #1
  30342a:	9301      	str	r3, [sp, #4]
  30342c:	af01      	add	r7, sp, #4
  30342e:	4e2c      	ldr	r6, [pc, #176]	(3034e0 <_ZN4Data13ActorCanFight4readEP11IStreamBase+0xd0>)
  303430:	783b      	ldrb	r3, [r7, #0]
  303432:	447e      	add	r6, pc
  303434:	2b00      	cmp	r3, #0
  303436:	d10f      	bne.n	303458 <_ZN4Data13ActorCanFight4readEP11IStreamBase+0x48>
  303438:	4643      	mov	r3, r8
  30343a:	1de2      	adds	r2, r4, #7
  30343c:	7810      	ldrb	r0, [r2, #0]
  30343e:	7819      	ldrb	r1, [r3, #0]
  303440:	4041      	eors	r1, r0
  303442:	7019      	strb	r1, [r3, #0]
  303444:	7810      	ldrb	r0, [r2, #0]
  303446:	4041      	eors	r1, r0
  303448:	7011      	strb	r1, [r2, #0]
  30344a:	7818      	ldrb	r0, [r3, #0]
  30344c:	3a01      	subs	r2, #1
  30344e:	4041      	eors	r1, r0
  303450:	7019      	strb	r1, [r3, #0]
  303452:	3301      	adds	r3, #1
  303454:	4293      	cmp	r3, r2
  303456:	d3f1      	bcc.n	30343c <_ZN4Data13ActorCanFight4readEP11IStreamBase+0x2c>
  303458:	1c21      	adds	r1, r4, #0
  30345a:	3108      	adds	r1, #8
  30345c:	1c28      	adds	r0, r5, #0
  30345e:	f7e7 ff0f 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  303462:	1c21      	adds	r1, r4, #0
  303464:	3109      	adds	r1, #9
  303466:	1c28      	adds	r0, r5, #0
  303468:	f7e7 ff0a 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  30346c:	230c      	movs	r3, #12
  30346e:	191b      	adds	r3, r3, r4
  303470:	1c19      	adds	r1, r3, #0
  303472:	1c28      	adds	r0, r5, #0
  303474:	4698      	mov	r8, r3
  303476:	f7c5 fdfb 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30347a:	2301      	movs	r3, #1
  30347c:	9301      	str	r3, [sp, #4]
  30347e:	783b      	ldrb	r3, [r7, #0]
  303480:	2b00      	cmp	r3, #0
  303482:	d110      	bne.n	3034a6 <_ZN4Data13ActorCanFight4readEP11IStreamBase+0x96>
  303484:	1c22      	adds	r2, r4, #0
  303486:	4643      	mov	r3, r8
  303488:	320f      	adds	r2, #15
  30348a:	7810      	ldrb	r0, [r2, #0]
  30348c:	7819      	ldrb	r1, [r3, #0]
  30348e:	4041      	eors	r1, r0
  303490:	7019      	strb	r1, [r3, #0]
  303492:	7810      	ldrb	r0, [r2, #0]
  303494:	4041      	eors	r1, r0
  303496:	7011      	strb	r1, [r2, #0]
  303498:	7818      	ldrb	r0, [r3, #0]
  30349a:	3a01      	subs	r2, #1
  30349c:	4041      	eors	r1, r0
  30349e:	7019      	strb	r1, [r3, #0]
  3034a0:	3301      	adds	r3, #1
  3034a2:	4293      	cmp	r3, r2
  3034a4:	d3f1      	bcc.n	30348a <_ZN4Data13ActorCanFight4readEP11IStreamBase+0x7a>
  3034a6:	6920      	ldr	r0, [r4, #16]
  3034a8:	2800      	cmp	r0, #0
  3034aa:	d001      	beq.n	3034b0 <_ZN4Data13ActorCanFight4readEP11IStreamBase+0xa0>
  3034ac:	f77d ffb4 	bl	281418 <_ZdaPv>
  3034b0:	68e0      	ldr	r0, [r4, #12]
  3034b2:	490c      	ldr	r1, [pc, #48]	(3034e4 <_ZN4Data13ActorCanFight4readEP11IStreamBase+0xd4>)
  3034b4:	2298      	movs	r2, #152
  3034b6:	2302      	movs	r3, #2
  3034b8:	1871      	adds	r1, r6, r1
  3034ba:	3001      	adds	r0, #1
  3034bc:	f77e f830 	bl	281520 <_Z11CustomAllocjPKcii>
  3034c0:	68e2      	ldr	r2, [r4, #12]
  3034c2:	1c01      	adds	r1, r0, #0
  3034c4:	6120      	str	r0, [r4, #16]
  3034c6:	2300      	movs	r3, #0
  3034c8:	1c28      	adds	r0, r5, #0
  3034ca:	f77e f9dd 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3034ce:	6922      	ldr	r2, [r4, #16]
  3034d0:	68e3      	ldr	r3, [r4, #12]
  3034d2:	2100      	movs	r1, #0
  3034d4:	b002      	add	sp, #8
  3034d6:	54d1      	strb	r1, [r2, r3]
  3034d8:	bc04      	pop	{r2}
  3034da:	4690      	mov	r8, r2
  3034dc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3034de:	46c0      	nop			(mov r8, r8)
  3034e0:	00370752 	.word	0x00370752
  3034e4:	fff48c6c 	.word	0xfff48c6c
