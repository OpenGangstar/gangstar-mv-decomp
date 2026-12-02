/* _ZN4Data12ActorStunned4readEP11IStreamBase
 * Data::ActorStunned::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56531
 * Address: 0x003018a5  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStunned
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56531
 * Status: analysis listing
 */

003018a4 <_ZN4Data12ActorStunned4readEP11IStreamBase>:
  3018a4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3018a6:	4647      	mov	r7, r8
  3018a8:	b480      	push	{r7}
  3018aa:	1d03      	adds	r3, r0, #4
  3018ac:	b082      	sub	sp, #8
  3018ae:	1c04      	adds	r4, r0, #0
  3018b0:	1c0e      	adds	r6, r1, #0
  3018b2:	1c08      	adds	r0, r1, #0
  3018b4:	1c19      	adds	r1, r3, #0
  3018b6:	4698      	mov	r8, r3
  3018b8:	f7c7 fbd2 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3018bc:	2301      	movs	r3, #1
  3018be:	9301      	str	r3, [sp, #4]
  3018c0:	af01      	add	r7, sp, #4
  3018c2:	4d27      	ldr	r5, [pc, #156]	(301960 <_ZN4Data12ActorStunned4readEP11IStreamBase+0xbc>)
  3018c4:	783b      	ldrb	r3, [r7, #0]
  3018c6:	447d      	add	r5, pc
  3018c8:	2b00      	cmp	r3, #0
  3018ca:	d10f      	bne.n	3018ec <_ZN4Data12ActorStunned4readEP11IStreamBase+0x48>
  3018cc:	4643      	mov	r3, r8
  3018ce:	1de2      	adds	r2, r4, #7
  3018d0:	7810      	ldrb	r0, [r2, #0]
  3018d2:	7819      	ldrb	r1, [r3, #0]
  3018d4:	4041      	eors	r1, r0
  3018d6:	7019      	strb	r1, [r3, #0]
  3018d8:	7810      	ldrb	r0, [r2, #0]
  3018da:	4041      	eors	r1, r0
  3018dc:	7011      	strb	r1, [r2, #0]
  3018de:	7818      	ldrb	r0, [r3, #0]
  3018e0:	3a01      	subs	r2, #1
  3018e2:	4041      	eors	r1, r0
  3018e4:	7019      	strb	r1, [r3, #0]
  3018e6:	3301      	adds	r3, #1
  3018e8:	4293      	cmp	r3, r2
  3018ea:	d3f1      	bcc.n	3018d0 <_ZN4Data12ActorStunned4readEP11IStreamBase+0x2c>
  3018ec:	2308      	movs	r3, #8
  3018ee:	191b      	adds	r3, r3, r4
  3018f0:	1c19      	adds	r1, r3, #0
  3018f2:	1c30      	adds	r0, r6, #0
  3018f4:	4698      	mov	r8, r3
  3018f6:	f7c7 fbbb 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3018fa:	2301      	movs	r3, #1
  3018fc:	9301      	str	r3, [sp, #4]
  3018fe:	783b      	ldrb	r3, [r7, #0]
  301900:	2b00      	cmp	r3, #0
  301902:	d110      	bne.n	301926 <_ZN4Data12ActorStunned4readEP11IStreamBase+0x82>
  301904:	1c22      	adds	r2, r4, #0
  301906:	4643      	mov	r3, r8
  301908:	320b      	adds	r2, #11
  30190a:	7810      	ldrb	r0, [r2, #0]
  30190c:	7819      	ldrb	r1, [r3, #0]
  30190e:	4041      	eors	r1, r0
  301910:	7019      	strb	r1, [r3, #0]
  301912:	7810      	ldrb	r0, [r2, #0]
  301914:	4041      	eors	r1, r0
  301916:	7011      	strb	r1, [r2, #0]
  301918:	7818      	ldrb	r0, [r3, #0]
  30191a:	3a01      	subs	r2, #1
  30191c:	4041      	eors	r1, r0
  30191e:	7019      	strb	r1, [r3, #0]
  301920:	3301      	adds	r3, #1
  301922:	4293      	cmp	r3, r2
  301924:	d3f1      	bcc.n	30190a <_ZN4Data12ActorStunned4readEP11IStreamBase+0x66>
  301926:	68e0      	ldr	r0, [r4, #12]
  301928:	2800      	cmp	r0, #0
  30192a:	d001      	beq.n	301930 <_ZN4Data12ActorStunned4readEP11IStreamBase+0x8c>
  30192c:	f77f fd74 	bl	281418 <_ZdaPv>
  301930:	68a0      	ldr	r0, [r4, #8]
  301932:	490c      	ldr	r1, [pc, #48]	(301964 <_ZN4Data12ActorStunned4readEP11IStreamBase+0xc0>)
  301934:	4a0c      	ldr	r2, [pc, #48]	(301968 <_ZN4Data12ActorStunned4readEP11IStreamBase+0xc4>)
  301936:	2302      	movs	r3, #2
  301938:	1869      	adds	r1, r5, r1
  30193a:	3001      	adds	r0, #1
  30193c:	f77f fdf0 	bl	281520 <_Z11CustomAllocjPKcii>
  301940:	68a2      	ldr	r2, [r4, #8]
  301942:	1c01      	adds	r1, r0, #0
  301944:	60e0      	str	r0, [r4, #12]
  301946:	2300      	movs	r3, #0
  301948:	1c30      	adds	r0, r6, #0
  30194a:	f77f ff9d 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30194e:	68e2      	ldr	r2, [r4, #12]
  301950:	68a3      	ldr	r3, [r4, #8]
  301952:	2100      	movs	r1, #0
  301954:	b002      	add	sp, #8
  301956:	54d1      	strb	r1, [r2, r3]
  301958:	bc04      	pop	{r2}
  30195a:	4690      	mov	r8, r2
  30195c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30195e:	46c0      	nop			(mov r8, r8)
  301960:	003722be 	.word	0x003722be
  301964:	fff48c6c 	.word	0xfff48c6c
  301968:	000004d1 	.word	0x000004d1
