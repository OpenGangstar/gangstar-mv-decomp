/* _ZN4Data15ActorReposition4readEP11IStreamBase
 * Data::ActorReposition::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64213
 * Address: 0x003026a5  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorReposition
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64213
 * Status: analysis listing
 */

003026a4 <_ZN4Data15ActorReposition4readEP11IStreamBase>:
  3026a4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3026a6:	4647      	mov	r7, r8
  3026a8:	b480      	push	{r7}
  3026aa:	1d03      	adds	r3, r0, #4
  3026ac:	b082      	sub	sp, #8
  3026ae:	1c04      	adds	r4, r0, #0
  3026b0:	1c0e      	adds	r6, r1, #0
  3026b2:	1c08      	adds	r0, r1, #0
  3026b4:	1c19      	adds	r1, r3, #0
  3026b6:	4698      	mov	r8, r3
  3026b8:	f7c6 fcd2 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3026bc:	2301      	movs	r3, #1
  3026be:	9301      	str	r3, [sp, #4]
  3026c0:	af01      	add	r7, sp, #4
  3026c2:	4d27      	ldr	r5, [pc, #156]	(302760 <_ZN4Data15ActorReposition4readEP11IStreamBase+0xbc>)
  3026c4:	783b      	ldrb	r3, [r7, #0]
  3026c6:	447d      	add	r5, pc
  3026c8:	2b00      	cmp	r3, #0
  3026ca:	d10f      	bne.n	3026ec <_ZN4Data15ActorReposition4readEP11IStreamBase+0x48>
  3026cc:	4643      	mov	r3, r8
  3026ce:	1de2      	adds	r2, r4, #7
  3026d0:	7810      	ldrb	r0, [r2, #0]
  3026d2:	7819      	ldrb	r1, [r3, #0]
  3026d4:	4041      	eors	r1, r0
  3026d6:	7019      	strb	r1, [r3, #0]
  3026d8:	7810      	ldrb	r0, [r2, #0]
  3026da:	4041      	eors	r1, r0
  3026dc:	7011      	strb	r1, [r2, #0]
  3026de:	7818      	ldrb	r0, [r3, #0]
  3026e0:	3a01      	subs	r2, #1
  3026e2:	4041      	eors	r1, r0
  3026e4:	7019      	strb	r1, [r3, #0]
  3026e6:	3301      	adds	r3, #1
  3026e8:	4293      	cmp	r3, r2
  3026ea:	d3f1      	bcc.n	3026d0 <_ZN4Data15ActorReposition4readEP11IStreamBase+0x2c>
  3026ec:	2308      	movs	r3, #8
  3026ee:	191b      	adds	r3, r3, r4
  3026f0:	1c19      	adds	r1, r3, #0
  3026f2:	1c30      	adds	r0, r6, #0
  3026f4:	4698      	mov	r8, r3
  3026f6:	f7c6 fcbb 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3026fa:	2301      	movs	r3, #1
  3026fc:	9301      	str	r3, [sp, #4]
  3026fe:	783b      	ldrb	r3, [r7, #0]
  302700:	2b00      	cmp	r3, #0
  302702:	d110      	bne.n	302726 <_ZN4Data15ActorReposition4readEP11IStreamBase+0x82>
  302704:	1c22      	adds	r2, r4, #0
  302706:	4643      	mov	r3, r8
  302708:	320b      	adds	r2, #11
  30270a:	7810      	ldrb	r0, [r2, #0]
  30270c:	7819      	ldrb	r1, [r3, #0]
  30270e:	4041      	eors	r1, r0
  302710:	7019      	strb	r1, [r3, #0]
  302712:	7810      	ldrb	r0, [r2, #0]
  302714:	4041      	eors	r1, r0
  302716:	7011      	strb	r1, [r2, #0]
  302718:	7818      	ldrb	r0, [r3, #0]
  30271a:	3a01      	subs	r2, #1
  30271c:	4041      	eors	r1, r0
  30271e:	7019      	strb	r1, [r3, #0]
  302720:	3301      	adds	r3, #1
  302722:	4293      	cmp	r3, r2
  302724:	d3f1      	bcc.n	30270a <_ZN4Data15ActorReposition4readEP11IStreamBase+0x66>
  302726:	68e0      	ldr	r0, [r4, #12]
  302728:	2800      	cmp	r0, #0
  30272a:	d001      	beq.n	302730 <_ZN4Data15ActorReposition4readEP11IStreamBase+0x8c>
  30272c:	f77e fe74 	bl	281418 <_ZdaPv>
  302730:	68a0      	ldr	r0, [r4, #8]
  302732:	490c      	ldr	r1, [pc, #48]	(302764 <_ZN4Data15ActorReposition4readEP11IStreamBase+0xc0>)
  302734:	4a0c      	ldr	r2, [pc, #48]	(302768 <_ZN4Data15ActorReposition4readEP11IStreamBase+0xc4>)
  302736:	2302      	movs	r3, #2
  302738:	1869      	adds	r1, r5, r1
  30273a:	3001      	adds	r0, #1
  30273c:	f77e fef0 	bl	281520 <_Z11CustomAllocjPKcii>
  302740:	68a2      	ldr	r2, [r4, #8]
  302742:	1c01      	adds	r1, r0, #0
  302744:	60e0      	str	r0, [r4, #12]
  302746:	2300      	movs	r3, #0
  302748:	1c30      	adds	r0, r6, #0
  30274a:	f77f f89d 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30274e:	68e2      	ldr	r2, [r4, #12]
  302750:	68a3      	ldr	r3, [r4, #8]
  302752:	2100      	movs	r1, #0
  302754:	b002      	add	sp, #8
  302756:	54d1      	strb	r1, [r2, r3]
  302758:	bc04      	pop	{r2}
  30275a:	4690      	mov	r8, r2
  30275c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30275e:	46c0      	nop			(mov r8, r8)
  302760:	003714be 	.word	0x003714be
  302764:	fff48c6c 	.word	0xfff48c6c
  302768:	00000319 	.word	0x00000319
