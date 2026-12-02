/* _ZN4Data11ActorCombat4readEP11IStreamBase
 * Data::ActorCombat::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64836
 * Address: 0x00302779  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCombat
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64836
 * Status: analysis listing
 */

00302778 <_ZN4Data11ActorCombat4readEP11IStreamBase>:
  302778:	b5f0      	push	{r4, r5, r6, r7, lr}
  30277a:	4647      	mov	r7, r8
  30277c:	b480      	push	{r7}
  30277e:	1d03      	adds	r3, r0, #4
  302780:	b082      	sub	sp, #8
  302782:	1c04      	adds	r4, r0, #0
  302784:	1c0e      	adds	r6, r1, #0
  302786:	1c08      	adds	r0, r1, #0
  302788:	1c19      	adds	r1, r3, #0
  30278a:	4698      	mov	r8, r3
  30278c:	f7c6 fc68 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  302790:	2301      	movs	r3, #1
  302792:	9301      	str	r3, [sp, #4]
  302794:	af01      	add	r7, sp, #4
  302796:	4d27      	ldr	r5, [pc, #156]	(302834 <_ZN4Data11ActorCombat4readEP11IStreamBase+0xbc>)
  302798:	783b      	ldrb	r3, [r7, #0]
  30279a:	447d      	add	r5, pc
  30279c:	2b00      	cmp	r3, #0
  30279e:	d10f      	bne.n	3027c0 <_ZN4Data11ActorCombat4readEP11IStreamBase+0x48>
  3027a0:	4643      	mov	r3, r8
  3027a2:	1de2      	adds	r2, r4, #7
  3027a4:	7810      	ldrb	r0, [r2, #0]
  3027a6:	7819      	ldrb	r1, [r3, #0]
  3027a8:	4041      	eors	r1, r0
  3027aa:	7019      	strb	r1, [r3, #0]
  3027ac:	7810      	ldrb	r0, [r2, #0]
  3027ae:	4041      	eors	r1, r0
  3027b0:	7011      	strb	r1, [r2, #0]
  3027b2:	7818      	ldrb	r0, [r3, #0]
  3027b4:	3a01      	subs	r2, #1
  3027b6:	4041      	eors	r1, r0
  3027b8:	7019      	strb	r1, [r3, #0]
  3027ba:	3301      	adds	r3, #1
  3027bc:	4293      	cmp	r3, r2
  3027be:	d3f1      	bcc.n	3027a4 <_ZN4Data11ActorCombat4readEP11IStreamBase+0x2c>
  3027c0:	2308      	movs	r3, #8
  3027c2:	191b      	adds	r3, r3, r4
  3027c4:	1c19      	adds	r1, r3, #0
  3027c6:	1c30      	adds	r0, r6, #0
  3027c8:	4698      	mov	r8, r3
  3027ca:	f7c6 fc51 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3027ce:	2301      	movs	r3, #1
  3027d0:	9301      	str	r3, [sp, #4]
  3027d2:	783b      	ldrb	r3, [r7, #0]
  3027d4:	2b00      	cmp	r3, #0
  3027d6:	d110      	bne.n	3027fa <_ZN4Data11ActorCombat4readEP11IStreamBase+0x82>
  3027d8:	1c22      	adds	r2, r4, #0
  3027da:	4643      	mov	r3, r8
  3027dc:	320b      	adds	r2, #11
  3027de:	7810      	ldrb	r0, [r2, #0]
  3027e0:	7819      	ldrb	r1, [r3, #0]
  3027e2:	4041      	eors	r1, r0
  3027e4:	7019      	strb	r1, [r3, #0]
  3027e6:	7810      	ldrb	r0, [r2, #0]
  3027e8:	4041      	eors	r1, r0
  3027ea:	7011      	strb	r1, [r2, #0]
  3027ec:	7818      	ldrb	r0, [r3, #0]
  3027ee:	3a01      	subs	r2, #1
  3027f0:	4041      	eors	r1, r0
  3027f2:	7019      	strb	r1, [r3, #0]
  3027f4:	3301      	adds	r3, #1
  3027f6:	4293      	cmp	r3, r2
  3027f8:	d3f1      	bcc.n	3027de <_ZN4Data11ActorCombat4readEP11IStreamBase+0x66>
  3027fa:	68e0      	ldr	r0, [r4, #12]
  3027fc:	2800      	cmp	r0, #0
  3027fe:	d001      	beq.n	302804 <_ZN4Data11ActorCombat4readEP11IStreamBase+0x8c>
  302800:	f77e fe0a 	bl	281418 <_ZdaPv>
  302804:	68a0      	ldr	r0, [r4, #8]
  302806:	490c      	ldr	r1, [pc, #48]	(302838 <_ZN4Data11ActorCombat4readEP11IStreamBase+0xc0>)
  302808:	22a9      	movs	r2, #169
  30280a:	2302      	movs	r3, #2
  30280c:	1869      	adds	r1, r5, r1
  30280e:	3001      	adds	r0, #1
  302810:	f77e fe86 	bl	281520 <_Z11CustomAllocjPKcii>
  302814:	68a2      	ldr	r2, [r4, #8]
  302816:	1c01      	adds	r1, r0, #0
  302818:	60e0      	str	r0, [r4, #12]
  30281a:	2300      	movs	r3, #0
  30281c:	1c30      	adds	r0, r6, #0
  30281e:	f77f f833 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  302822:	68e2      	ldr	r2, [r4, #12]
  302824:	68a3      	ldr	r3, [r4, #8]
  302826:	2100      	movs	r1, #0
  302828:	b002      	add	sp, #8
  30282a:	54d1      	strb	r1, [r2, r3]
  30282c:	bc04      	pop	{r2}
  30282e:	4690      	mov	r8, r2
  302830:	bdf0      	pop	{r4, r5, r6, r7, pc}
  302832:	46c0      	nop			(mov r8, r8)
  302834:	003713ea 	.word	0x003713ea
  302838:	fff48c6c 	.word	0xfff48c6c
