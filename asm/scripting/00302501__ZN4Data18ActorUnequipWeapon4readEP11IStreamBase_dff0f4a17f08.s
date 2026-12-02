/* _ZN4Data18ActorUnequipWeapon4readEP11IStreamBase
 * Data::ActorUnequipWeapon::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54364
 * Address: 0x00302501  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorUnequipWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54364
 * Status: analysis listing
 */

00302500 <_ZN4Data18ActorUnequipWeapon4readEP11IStreamBase>:
  302500:	b5f0      	push	{r4, r5, r6, r7, lr}
  302502:	4647      	mov	r7, r8
  302504:	b480      	push	{r7}
  302506:	1d03      	adds	r3, r0, #4
  302508:	b082      	sub	sp, #8
  30250a:	1c04      	adds	r4, r0, #0
  30250c:	1c0e      	adds	r6, r1, #0
  30250e:	1c08      	adds	r0, r1, #0
  302510:	1c19      	adds	r1, r3, #0
  302512:	4698      	mov	r8, r3
  302514:	f7c6 fda4 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  302518:	2301      	movs	r3, #1
  30251a:	9301      	str	r3, [sp, #4]
  30251c:	af01      	add	r7, sp, #4
  30251e:	4d27      	ldr	r5, [pc, #156]	(3025bc <_ZN4Data18ActorUnequipWeapon4readEP11IStreamBase+0xbc>)
  302520:	783b      	ldrb	r3, [r7, #0]
  302522:	447d      	add	r5, pc
  302524:	2b00      	cmp	r3, #0
  302526:	d10f      	bne.n	302548 <_ZN4Data18ActorUnequipWeapon4readEP11IStreamBase+0x48>
  302528:	4643      	mov	r3, r8
  30252a:	1de2      	adds	r2, r4, #7
  30252c:	7810      	ldrb	r0, [r2, #0]
  30252e:	7819      	ldrb	r1, [r3, #0]
  302530:	4041      	eors	r1, r0
  302532:	7019      	strb	r1, [r3, #0]
  302534:	7810      	ldrb	r0, [r2, #0]
  302536:	4041      	eors	r1, r0
  302538:	7011      	strb	r1, [r2, #0]
  30253a:	7818      	ldrb	r0, [r3, #0]
  30253c:	3a01      	subs	r2, #1
  30253e:	4041      	eors	r1, r0
  302540:	7019      	strb	r1, [r3, #0]
  302542:	3301      	adds	r3, #1
  302544:	4293      	cmp	r3, r2
  302546:	d3f1      	bcc.n	30252c <_ZN4Data18ActorUnequipWeapon4readEP11IStreamBase+0x2c>
  302548:	2308      	movs	r3, #8
  30254a:	191b      	adds	r3, r3, r4
  30254c:	1c19      	adds	r1, r3, #0
  30254e:	1c30      	adds	r0, r6, #0
  302550:	4698      	mov	r8, r3
  302552:	f7c6 fd8d 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  302556:	2301      	movs	r3, #1
  302558:	9301      	str	r3, [sp, #4]
  30255a:	783b      	ldrb	r3, [r7, #0]
  30255c:	2b00      	cmp	r3, #0
  30255e:	d110      	bne.n	302582 <_ZN4Data18ActorUnequipWeapon4readEP11IStreamBase+0x82>
  302560:	1c22      	adds	r2, r4, #0
  302562:	4643      	mov	r3, r8
  302564:	320b      	adds	r2, #11
  302566:	7810      	ldrb	r0, [r2, #0]
  302568:	7819      	ldrb	r1, [r3, #0]
  30256a:	4041      	eors	r1, r0
  30256c:	7019      	strb	r1, [r3, #0]
  30256e:	7810      	ldrb	r0, [r2, #0]
  302570:	4041      	eors	r1, r0
  302572:	7011      	strb	r1, [r2, #0]
  302574:	7818      	ldrb	r0, [r3, #0]
  302576:	3a01      	subs	r2, #1
  302578:	4041      	eors	r1, r0
  30257a:	7019      	strb	r1, [r3, #0]
  30257c:	3301      	adds	r3, #1
  30257e:	4293      	cmp	r3, r2
  302580:	d3f1      	bcc.n	302566 <_ZN4Data18ActorUnequipWeapon4readEP11IStreamBase+0x66>
  302582:	68e0      	ldr	r0, [r4, #12]
  302584:	2800      	cmp	r0, #0
  302586:	d001      	beq.n	30258c <_ZN4Data18ActorUnequipWeapon4readEP11IStreamBase+0x8c>
  302588:	f77e ff46 	bl	281418 <_ZdaPv>
  30258c:	68a0      	ldr	r0, [r4, #8]
  30258e:	490c      	ldr	r1, [pc, #48]	(3025c0 <_ZN4Data18ActorUnequipWeapon4readEP11IStreamBase+0xc0>)
  302590:	4a0c      	ldr	r2, [pc, #48]	(3025c4 <_ZN4Data18ActorUnequipWeapon4readEP11IStreamBase+0xc4>)
  302592:	2302      	movs	r3, #2
  302594:	1869      	adds	r1, r5, r1
  302596:	3001      	adds	r0, #1
  302598:	f77e ffc2 	bl	281520 <_Z11CustomAllocjPKcii>
  30259c:	68a2      	ldr	r2, [r4, #8]
  30259e:	1c01      	adds	r1, r0, #0
  3025a0:	60e0      	str	r0, [r4, #12]
  3025a2:	2300      	movs	r3, #0
  3025a4:	1c30      	adds	r0, r6, #0
  3025a6:	f77f f96f 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3025aa:	68e2      	ldr	r2, [r4, #12]
  3025ac:	68a3      	ldr	r3, [r4, #8]
  3025ae:	2100      	movs	r1, #0
  3025b0:	b002      	add	sp, #8
  3025b2:	54d1      	strb	r1, [r2, r3]
  3025b4:	bc04      	pop	{r2}
  3025b6:	4690      	mov	r8, r2
  3025b8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3025ba:	46c0      	nop			(mov r8, r8)
  3025bc:	00371662 	.word	0x00371662
  3025c0:	fff48c6c 	.word	0xfff48c6c
  3025c4:	000004f3 	.word	0x000004f3
