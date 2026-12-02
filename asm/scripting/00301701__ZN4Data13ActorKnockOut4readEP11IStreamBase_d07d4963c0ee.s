/* _ZN4Data13ActorKnockOut4readEP11IStreamBase
 * Data::ActorKnockOut::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55865
 * Address: 0x00301701  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorKnockOut
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55865
 * Status: analysis listing
 */

00301700 <_ZN4Data13ActorKnockOut4readEP11IStreamBase>:
  301700:	b5f0      	push	{r4, r5, r6, r7, lr}
  301702:	4647      	mov	r7, r8
  301704:	b480      	push	{r7}
  301706:	1d03      	adds	r3, r0, #4
  301708:	b082      	sub	sp, #8
  30170a:	1c04      	adds	r4, r0, #0
  30170c:	1c0e      	adds	r6, r1, #0
  30170e:	1c08      	adds	r0, r1, #0
  301710:	1c19      	adds	r1, r3, #0
  301712:	4698      	mov	r8, r3
  301714:	f7c7 fca4 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  301718:	2301      	movs	r3, #1
  30171a:	9301      	str	r3, [sp, #4]
  30171c:	af01      	add	r7, sp, #4
  30171e:	4d27      	ldr	r5, [pc, #156]	(3017bc <_ZN4Data13ActorKnockOut4readEP11IStreamBase+0xbc>)
  301720:	783b      	ldrb	r3, [r7, #0]
  301722:	447d      	add	r5, pc
  301724:	2b00      	cmp	r3, #0
  301726:	d10f      	bne.n	301748 <_ZN4Data13ActorKnockOut4readEP11IStreamBase+0x48>
  301728:	4643      	mov	r3, r8
  30172a:	1de2      	adds	r2, r4, #7
  30172c:	7810      	ldrb	r0, [r2, #0]
  30172e:	7819      	ldrb	r1, [r3, #0]
  301730:	4041      	eors	r1, r0
  301732:	7019      	strb	r1, [r3, #0]
  301734:	7810      	ldrb	r0, [r2, #0]
  301736:	4041      	eors	r1, r0
  301738:	7011      	strb	r1, [r2, #0]
  30173a:	7818      	ldrb	r0, [r3, #0]
  30173c:	3a01      	subs	r2, #1
  30173e:	4041      	eors	r1, r0
  301740:	7019      	strb	r1, [r3, #0]
  301742:	3301      	adds	r3, #1
  301744:	4293      	cmp	r3, r2
  301746:	d3f1      	bcc.n	30172c <_ZN4Data13ActorKnockOut4readEP11IStreamBase+0x2c>
  301748:	2308      	movs	r3, #8
  30174a:	191b      	adds	r3, r3, r4
  30174c:	1c19      	adds	r1, r3, #0
  30174e:	1c30      	adds	r0, r6, #0
  301750:	4698      	mov	r8, r3
  301752:	f7c7 fc8d 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  301756:	2301      	movs	r3, #1
  301758:	9301      	str	r3, [sp, #4]
  30175a:	783b      	ldrb	r3, [r7, #0]
  30175c:	2b00      	cmp	r3, #0
  30175e:	d110      	bne.n	301782 <_ZN4Data13ActorKnockOut4readEP11IStreamBase+0x82>
  301760:	1c22      	adds	r2, r4, #0
  301762:	4643      	mov	r3, r8
  301764:	320b      	adds	r2, #11
  301766:	7810      	ldrb	r0, [r2, #0]
  301768:	7819      	ldrb	r1, [r3, #0]
  30176a:	4041      	eors	r1, r0
  30176c:	7019      	strb	r1, [r3, #0]
  30176e:	7810      	ldrb	r0, [r2, #0]
  301770:	4041      	eors	r1, r0
  301772:	7011      	strb	r1, [r2, #0]
  301774:	7818      	ldrb	r0, [r3, #0]
  301776:	3a01      	subs	r2, #1
  301778:	4041      	eors	r1, r0
  30177a:	7019      	strb	r1, [r3, #0]
  30177c:	3301      	adds	r3, #1
  30177e:	4293      	cmp	r3, r2
  301780:	d3f1      	bcc.n	301766 <_ZN4Data13ActorKnockOut4readEP11IStreamBase+0x66>
  301782:	68e0      	ldr	r0, [r4, #12]
  301784:	2800      	cmp	r0, #0
  301786:	d001      	beq.n	30178c <_ZN4Data13ActorKnockOut4readEP11IStreamBase+0x8c>
  301788:	f77f fe46 	bl	281418 <_ZdaPv>
  30178c:	68a0      	ldr	r0, [r4, #8]
  30178e:	490c      	ldr	r1, [pc, #48]	(3017c0 <_ZN4Data13ActorKnockOut4readEP11IStreamBase+0xc0>)
  301790:	4a0c      	ldr	r2, [pc, #48]	(3017c4 <_ZN4Data13ActorKnockOut4readEP11IStreamBase+0xc4>)
  301792:	2302      	movs	r3, #2
  301794:	1869      	adds	r1, r5, r1
  301796:	3001      	adds	r0, #1
  301798:	f77f fec2 	bl	281520 <_Z11CustomAllocjPKcii>
  30179c:	68a2      	ldr	r2, [r4, #8]
  30179e:	1c01      	adds	r1, r0, #0
  3017a0:	60e0      	str	r0, [r4, #12]
  3017a2:	2300      	movs	r3, #0
  3017a4:	1c30      	adds	r0, r6, #0
  3017a6:	f780 f86f 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3017aa:	68e2      	ldr	r2, [r4, #12]
  3017ac:	68a3      	ldr	r3, [r4, #8]
  3017ae:	2100      	movs	r1, #0
  3017b0:	b002      	add	sp, #8
  3017b2:	54d1      	strb	r1, [r2, r3]
  3017b4:	bc04      	pop	{r2}
  3017b6:	4690      	mov	r8, r2
  3017b8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3017ba:	46c0      	nop			(mov r8, r8)
  3017bc:	00372462 	.word	0x00372462
  3017c0:	fff48c6c 	.word	0xfff48c6c
  3017c4:	00000245 	.word	0x00000245
