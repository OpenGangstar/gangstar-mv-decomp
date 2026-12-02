/* _ZN4Data15VehicleSetSpeed4readEP11IStreamBase
 * Data::VehicleSetSpeed::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69417
 * Address: 0x00303719  Size: 0x100
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleSetSpeed
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69417
 * Status: analysis listing
 */

00303718 <_ZN4Data15VehicleSetSpeed4readEP11IStreamBase>:
  303718:	b5f0      	push	{r4, r5, r6, r7, lr}
  30371a:	4647      	mov	r7, r8
  30371c:	b480      	push	{r7}
  30371e:	1d03      	adds	r3, r0, #4
  303720:	b082      	sub	sp, #8
  303722:	1c04      	adds	r4, r0, #0
  303724:	1c0d      	adds	r5, r1, #0
  303726:	1c08      	adds	r0, r1, #0
  303728:	1c19      	adds	r1, r3, #0
  30372a:	4698      	mov	r8, r3
  30372c:	f7c5 fc98 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  303730:	2301      	movs	r3, #1
  303732:	9301      	str	r3, [sp, #4]
  303734:	af01      	add	r7, sp, #4
  303736:	4e35      	ldr	r6, [pc, #212]	(30380c <_ZN4Data15VehicleSetSpeed4readEP11IStreamBase+0xf4>)
  303738:	783b      	ldrb	r3, [r7, #0]
  30373a:	447e      	add	r6, pc
  30373c:	2b00      	cmp	r3, #0
  30373e:	d10f      	bne.n	303760 <_ZN4Data15VehicleSetSpeed4readEP11IStreamBase+0x48>
  303740:	4643      	mov	r3, r8
  303742:	1de2      	adds	r2, r4, #7
  303744:	7810      	ldrb	r0, [r2, #0]
  303746:	7819      	ldrb	r1, [r3, #0]
  303748:	4041      	eors	r1, r0
  30374a:	7019      	strb	r1, [r3, #0]
  30374c:	7810      	ldrb	r0, [r2, #0]
  30374e:	4041      	eors	r1, r0
  303750:	7011      	strb	r1, [r2, #0]
  303752:	7818      	ldrb	r0, [r3, #0]
  303754:	3a01      	subs	r2, #1
  303756:	4041      	eors	r1, r0
  303758:	7019      	strb	r1, [r3, #0]
  30375a:	3301      	adds	r3, #1
  30375c:	4293      	cmp	r3, r2
  30375e:	d3f1      	bcc.n	303744 <_ZN4Data15VehicleSetSpeed4readEP11IStreamBase+0x2c>
  303760:	2308      	movs	r3, #8
  303762:	191b      	adds	r3, r3, r4
  303764:	1c19      	adds	r1, r3, #0
  303766:	1c28      	adds	r0, r5, #0
  303768:	4698      	mov	r8, r3
  30376a:	f7c5 fc79 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30376e:	2301      	movs	r3, #1
  303770:	9301      	str	r3, [sp, #4]
  303772:	783b      	ldrb	r3, [r7, #0]
  303774:	2b00      	cmp	r3, #0
  303776:	d110      	bne.n	30379a <_ZN4Data15VehicleSetSpeed4readEP11IStreamBase+0x82>
  303778:	1c22      	adds	r2, r4, #0
  30377a:	4643      	mov	r3, r8
  30377c:	320b      	adds	r2, #11
  30377e:	7810      	ldrb	r0, [r2, #0]
  303780:	7819      	ldrb	r1, [r3, #0]
  303782:	4041      	eors	r1, r0
  303784:	7019      	strb	r1, [r3, #0]
  303786:	7810      	ldrb	r0, [r2, #0]
  303788:	4041      	eors	r1, r0
  30378a:	7011      	strb	r1, [r2, #0]
  30378c:	7818      	ldrb	r0, [r3, #0]
  30378e:	3a01      	subs	r2, #1
  303790:	4041      	eors	r1, r0
  303792:	7019      	strb	r1, [r3, #0]
  303794:	3301      	adds	r3, #1
  303796:	4293      	cmp	r3, r2
  303798:	d3f1      	bcc.n	30377e <_ZN4Data15VehicleSetSpeed4readEP11IStreamBase+0x66>
  30379a:	230c      	movs	r3, #12
  30379c:	191b      	adds	r3, r3, r4
  30379e:	1c19      	adds	r1, r3, #0
  3037a0:	1c28      	adds	r0, r5, #0
  3037a2:	4698      	mov	r8, r3
  3037a4:	f7c5 fc64 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3037a8:	2301      	movs	r3, #1
  3037aa:	9301      	str	r3, [sp, #4]
  3037ac:	783b      	ldrb	r3, [r7, #0]
  3037ae:	2b00      	cmp	r3, #0
  3037b0:	d110      	bne.n	3037d4 <_ZN4Data15VehicleSetSpeed4readEP11IStreamBase+0xbc>
  3037b2:	1c22      	adds	r2, r4, #0
  3037b4:	4643      	mov	r3, r8
  3037b6:	320f      	adds	r2, #15
  3037b8:	7810      	ldrb	r0, [r2, #0]
  3037ba:	7819      	ldrb	r1, [r3, #0]
  3037bc:	4041      	eors	r1, r0
  3037be:	7019      	strb	r1, [r3, #0]
  3037c0:	7810      	ldrb	r0, [r2, #0]
  3037c2:	4041      	eors	r1, r0
  3037c4:	7011      	strb	r1, [r2, #0]
  3037c6:	7818      	ldrb	r0, [r3, #0]
  3037c8:	3a01      	subs	r2, #1
  3037ca:	4041      	eors	r1, r0
  3037cc:	7019      	strb	r1, [r3, #0]
  3037ce:	3301      	adds	r3, #1
  3037d0:	4293      	cmp	r3, r2
  3037d2:	d3f1      	bcc.n	3037b8 <_ZN4Data15VehicleSetSpeed4readEP11IStreamBase+0xa0>
  3037d4:	6920      	ldr	r0, [r4, #16]
  3037d6:	2800      	cmp	r0, #0
  3037d8:	d001      	beq.n	3037de <_ZN4Data15VehicleSetSpeed4readEP11IStreamBase+0xc6>
  3037da:	f77d fe1d 	bl	281418 <_ZdaPv>
  3037de:	68e0      	ldr	r0, [r4, #12]
  3037e0:	490b      	ldr	r1, [pc, #44]	(303810 <_ZN4Data15VehicleSetSpeed4readEP11IStreamBase+0xf8>)
  3037e2:	4a0c      	ldr	r2, [pc, #48]	(303814 <_ZN4Data15VehicleSetSpeed4readEP11IStreamBase+0xfc>)
  3037e4:	2302      	movs	r3, #2
  3037e6:	1871      	adds	r1, r6, r1
  3037e8:	3001      	adds	r0, #1
  3037ea:	f77d fe99 	bl	281520 <_Z11CustomAllocjPKcii>
  3037ee:	68e2      	ldr	r2, [r4, #12]
  3037f0:	1c01      	adds	r1, r0, #0
  3037f2:	6120      	str	r0, [r4, #16]
  3037f4:	2300      	movs	r3, #0
  3037f6:	1c28      	adds	r0, r5, #0
  3037f8:	f77e f846 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3037fc:	6922      	ldr	r2, [r4, #16]
  3037fe:	68e3      	ldr	r3, [r4, #12]
  303800:	2100      	movs	r1, #0
  303802:	b002      	add	sp, #8
  303804:	54d1      	strb	r1, [r2, r3]
  303806:	bc04      	pop	{r2}
  303808:	4690      	mov	r8, r2
  30380a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30380c:	0037044a 	.word	0x0037044a
  303810:	fff48c6c 	.word	0xfff48c6c
  303814:	00000bf1 	.word	0x00000bf1
