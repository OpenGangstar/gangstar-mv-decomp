/* _ZN4Data8ActorRun4readEP11IStreamBase
 * Data::ActorRun::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68262
 * Address: 0x00302849  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorRun
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68262
 * Status: analysis listing
 */

00302848 <_ZN4Data8ActorRun4readEP11IStreamBase>:
  302848:	b5f0      	push	{r4, r5, r6, r7, lr}
  30284a:	4647      	mov	r7, r8
  30284c:	b480      	push	{r7}
  30284e:	1d03      	adds	r3, r0, #4
  302850:	b082      	sub	sp, #8
  302852:	1c04      	adds	r4, r0, #0
  302854:	1c0d      	adds	r5, r1, #0
  302856:	1c08      	adds	r0, r1, #0
  302858:	1c19      	adds	r1, r3, #0
  30285a:	4698      	mov	r8, r3
  30285c:	f7c6 fc00 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  302860:	2301      	movs	r3, #1
  302862:	9301      	str	r3, [sp, #4]
  302864:	af01      	add	r7, sp, #4
  302866:	4e29      	ldr	r6, [pc, #164]	(30290c <_ZN4Data8ActorRun4readEP11IStreamBase+0xc4>)
  302868:	783b      	ldrb	r3, [r7, #0]
  30286a:	447e      	add	r6, pc
  30286c:	2b00      	cmp	r3, #0
  30286e:	d10f      	bne.n	302890 <_ZN4Data8ActorRun4readEP11IStreamBase+0x48>
  302870:	4643      	mov	r3, r8
  302872:	1de2      	adds	r2, r4, #7
  302874:	7810      	ldrb	r0, [r2, #0]
  302876:	7819      	ldrb	r1, [r3, #0]
  302878:	4041      	eors	r1, r0
  30287a:	7019      	strb	r1, [r3, #0]
  30287c:	7810      	ldrb	r0, [r2, #0]
  30287e:	4041      	eors	r1, r0
  302880:	7011      	strb	r1, [r2, #0]
  302882:	7818      	ldrb	r0, [r3, #0]
  302884:	3a01      	subs	r2, #1
  302886:	4041      	eors	r1, r0
  302888:	7019      	strb	r1, [r3, #0]
  30288a:	3301      	adds	r3, #1
  30288c:	4293      	cmp	r3, r2
  30288e:	d3f1      	bcc.n	302874 <_ZN4Data8ActorRun4readEP11IStreamBase+0x2c>
  302890:	1c21      	adds	r1, r4, #0
  302892:	3108      	adds	r1, #8
  302894:	1c28      	adds	r0, r5, #0
  302896:	f7e8 fcf3 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  30289a:	230c      	movs	r3, #12
  30289c:	191b      	adds	r3, r3, r4
  30289e:	1c19      	adds	r1, r3, #0
  3028a0:	1c28      	adds	r0, r5, #0
  3028a2:	4698      	mov	r8, r3
  3028a4:	f7c6 fbe4 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3028a8:	2301      	movs	r3, #1
  3028aa:	9301      	str	r3, [sp, #4]
  3028ac:	783b      	ldrb	r3, [r7, #0]
  3028ae:	2b00      	cmp	r3, #0
  3028b0:	d110      	bne.n	3028d4 <_ZN4Data8ActorRun4readEP11IStreamBase+0x8c>
  3028b2:	1c22      	adds	r2, r4, #0
  3028b4:	4643      	mov	r3, r8
  3028b6:	320f      	adds	r2, #15
  3028b8:	7810      	ldrb	r0, [r2, #0]
  3028ba:	7819      	ldrb	r1, [r3, #0]
  3028bc:	4041      	eors	r1, r0
  3028be:	7019      	strb	r1, [r3, #0]
  3028c0:	7810      	ldrb	r0, [r2, #0]
  3028c2:	4041      	eors	r1, r0
  3028c4:	7011      	strb	r1, [r2, #0]
  3028c6:	7818      	ldrb	r0, [r3, #0]
  3028c8:	3a01      	subs	r2, #1
  3028ca:	4041      	eors	r1, r0
  3028cc:	7019      	strb	r1, [r3, #0]
  3028ce:	3301      	adds	r3, #1
  3028d0:	4293      	cmp	r3, r2
  3028d2:	d3f1      	bcc.n	3028b8 <_ZN4Data8ActorRun4readEP11IStreamBase+0x70>
  3028d4:	6920      	ldr	r0, [r4, #16]
  3028d6:	2800      	cmp	r0, #0
  3028d8:	d001      	beq.n	3028de <_ZN4Data8ActorRun4readEP11IStreamBase+0x96>
  3028da:	f77e fd9d 	bl	281418 <_ZdaPv>
  3028de:	68e0      	ldr	r0, [r4, #12]
  3028e0:	490b      	ldr	r1, [pc, #44]	(302910 <_ZN4Data8ActorRun4readEP11IStreamBase+0xc8>)
  3028e2:	4a0c      	ldr	r2, [pc, #48]	(302914 <_ZN4Data8ActorRun4readEP11IStreamBase+0xcc>)
  3028e4:	2302      	movs	r3, #2
  3028e6:	1871      	adds	r1, r6, r1
  3028e8:	3001      	adds	r0, #1
  3028ea:	f77e fe19 	bl	281520 <_Z11CustomAllocjPKcii>
  3028ee:	68e2      	ldr	r2, [r4, #12]
  3028f0:	1c01      	adds	r1, r0, #0
  3028f2:	6120      	str	r0, [r4, #16]
  3028f4:	2300      	movs	r3, #0
  3028f6:	1c28      	adds	r0, r5, #0
  3028f8:	f77e ffc6 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3028fc:	6922      	ldr	r2, [r4, #16]
  3028fe:	68e3      	ldr	r3, [r4, #12]
  302900:	2100      	movs	r1, #0
  302902:	b002      	add	sp, #8
  302904:	54d1      	strb	r1, [r2, r3]
  302906:	bc04      	pop	{r2}
  302908:	4690      	mov	r8, r2
  30290a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30290c:	0037131a 	.word	0x0037131a
  302910:	fff48c6c 	.word	0xfff48c6c
  302914:	0000032e 	.word	0x0000032e
