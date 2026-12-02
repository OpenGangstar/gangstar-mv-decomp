/* _ZN4Data14VehicleDestroy4readEP11IStreamBase
 * Data::VehicleDestroy::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63495
 * Address: 0x003034f5  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleDestroy
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63495
 * Status: analysis listing
 */

003034f4 <_ZN4Data14VehicleDestroy4readEP11IStreamBase>:
  3034f4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3034f6:	4647      	mov	r7, r8
  3034f8:	b480      	push	{r7}
  3034fa:	1d03      	adds	r3, r0, #4
  3034fc:	b082      	sub	sp, #8
  3034fe:	1c04      	adds	r4, r0, #0
  303500:	1c0e      	adds	r6, r1, #0
  303502:	1c08      	adds	r0, r1, #0
  303504:	1c19      	adds	r1, r3, #0
  303506:	4698      	mov	r8, r3
  303508:	f7c5 fdaa 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30350c:	2301      	movs	r3, #1
  30350e:	9301      	str	r3, [sp, #4]
  303510:	af01      	add	r7, sp, #4
  303512:	4d27      	ldr	r5, [pc, #156]	(3035b0 <_ZN4Data14VehicleDestroy4readEP11IStreamBase+0xbc>)
  303514:	783b      	ldrb	r3, [r7, #0]
  303516:	447d      	add	r5, pc
  303518:	2b00      	cmp	r3, #0
  30351a:	d10f      	bne.n	30353c <_ZN4Data14VehicleDestroy4readEP11IStreamBase+0x48>
  30351c:	4643      	mov	r3, r8
  30351e:	1de2      	adds	r2, r4, #7
  303520:	7810      	ldrb	r0, [r2, #0]
  303522:	7819      	ldrb	r1, [r3, #0]
  303524:	4041      	eors	r1, r0
  303526:	7019      	strb	r1, [r3, #0]
  303528:	7810      	ldrb	r0, [r2, #0]
  30352a:	4041      	eors	r1, r0
  30352c:	7011      	strb	r1, [r2, #0]
  30352e:	7818      	ldrb	r0, [r3, #0]
  303530:	3a01      	subs	r2, #1
  303532:	4041      	eors	r1, r0
  303534:	7019      	strb	r1, [r3, #0]
  303536:	3301      	adds	r3, #1
  303538:	4293      	cmp	r3, r2
  30353a:	d3f1      	bcc.n	303520 <_ZN4Data14VehicleDestroy4readEP11IStreamBase+0x2c>
  30353c:	2308      	movs	r3, #8
  30353e:	191b      	adds	r3, r3, r4
  303540:	1c19      	adds	r1, r3, #0
  303542:	1c30      	adds	r0, r6, #0
  303544:	4698      	mov	r8, r3
  303546:	f7c5 fd93 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30354a:	2301      	movs	r3, #1
  30354c:	9301      	str	r3, [sp, #4]
  30354e:	783b      	ldrb	r3, [r7, #0]
  303550:	2b00      	cmp	r3, #0
  303552:	d110      	bne.n	303576 <_ZN4Data14VehicleDestroy4readEP11IStreamBase+0x82>
  303554:	1c22      	adds	r2, r4, #0
  303556:	4643      	mov	r3, r8
  303558:	320b      	adds	r2, #11
  30355a:	7810      	ldrb	r0, [r2, #0]
  30355c:	7819      	ldrb	r1, [r3, #0]
  30355e:	4041      	eors	r1, r0
  303560:	7019      	strb	r1, [r3, #0]
  303562:	7810      	ldrb	r0, [r2, #0]
  303564:	4041      	eors	r1, r0
  303566:	7011      	strb	r1, [r2, #0]
  303568:	7818      	ldrb	r0, [r3, #0]
  30356a:	3a01      	subs	r2, #1
  30356c:	4041      	eors	r1, r0
  30356e:	7019      	strb	r1, [r3, #0]
  303570:	3301      	adds	r3, #1
  303572:	4293      	cmp	r3, r2
  303574:	d3f1      	bcc.n	30355a <_ZN4Data14VehicleDestroy4readEP11IStreamBase+0x66>
  303576:	68e0      	ldr	r0, [r4, #12]
  303578:	2800      	cmp	r0, #0
  30357a:	d001      	beq.n	303580 <_ZN4Data14VehicleDestroy4readEP11IStreamBase+0x8c>
  30357c:	f77d ff4c 	bl	281418 <_ZdaPv>
  303580:	68a0      	ldr	r0, [r4, #8]
  303582:	490c      	ldr	r1, [pc, #48]	(3035b4 <_ZN4Data14VehicleDestroy4readEP11IStreamBase+0xc0>)
  303584:	4a0c      	ldr	r2, [pc, #48]	(3035b8 <_ZN4Data14VehicleDestroy4readEP11IStreamBase+0xc4>)
  303586:	2302      	movs	r3, #2
  303588:	1869      	adds	r1, r5, r1
  30358a:	3001      	adds	r0, #1
  30358c:	f77d ffc8 	bl	281520 <_Z11CustomAllocjPKcii>
  303590:	68a2      	ldr	r2, [r4, #8]
  303592:	1c01      	adds	r1, r0, #0
  303594:	60e0      	str	r0, [r4, #12]
  303596:	2300      	movs	r3, #0
  303598:	1c30      	adds	r0, r6, #0
  30359a:	f77e f975 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30359e:	68e2      	ldr	r2, [r4, #12]
  3035a0:	68a3      	ldr	r3, [r4, #8]
  3035a2:	2100      	movs	r1, #0
  3035a4:	b002      	add	sp, #8
  3035a6:	54d1      	strb	r1, [r2, r3]
  3035a8:	bc04      	pop	{r2}
  3035aa:	4690      	mov	r8, r2
  3035ac:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3035ae:	46c0      	nop			(mov r8, r8)
  3035b0:	0037066e 	.word	0x0037066e
  3035b4:	fff48c6c 	.word	0xfff48c6c
  3035b8:	00000ba8 	.word	0x00000ba8
