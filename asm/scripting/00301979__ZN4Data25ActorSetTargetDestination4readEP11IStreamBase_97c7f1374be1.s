/* _ZN4Data25ActorSetTargetDestination4readEP11IStreamBase
 * Data::ActorSetTargetDestination::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58348
 * Address: 0x00301979  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetTargetDestination
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58348
 * Status: analysis listing
 */

00301978 <_ZN4Data25ActorSetTargetDestination4readEP11IStreamBase>:
  301978:	b5f0      	push	{r4, r5, r6, r7, lr}
  30197a:	4647      	mov	r7, r8
  30197c:	b480      	push	{r7}
  30197e:	1d03      	adds	r3, r0, #4
  301980:	b082      	sub	sp, #8
  301982:	1c04      	adds	r4, r0, #0
  301984:	1c0e      	adds	r6, r1, #0
  301986:	1c08      	adds	r0, r1, #0
  301988:	1c19      	adds	r1, r3, #0
  30198a:	4698      	mov	r8, r3
  30198c:	f7c7 fb68 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  301990:	2301      	movs	r3, #1
  301992:	9301      	str	r3, [sp, #4]
  301994:	af01      	add	r7, sp, #4
  301996:	4d27      	ldr	r5, [pc, #156]	(301a34 <_ZN4Data25ActorSetTargetDestination4readEP11IStreamBase+0xbc>)
  301998:	783b      	ldrb	r3, [r7, #0]
  30199a:	447d      	add	r5, pc
  30199c:	2b00      	cmp	r3, #0
  30199e:	d10f      	bne.n	3019c0 <_ZN4Data25ActorSetTargetDestination4readEP11IStreamBase+0x48>
  3019a0:	4643      	mov	r3, r8
  3019a2:	1de2      	adds	r2, r4, #7
  3019a4:	7810      	ldrb	r0, [r2, #0]
  3019a6:	7819      	ldrb	r1, [r3, #0]
  3019a8:	4041      	eors	r1, r0
  3019aa:	7019      	strb	r1, [r3, #0]
  3019ac:	7810      	ldrb	r0, [r2, #0]
  3019ae:	4041      	eors	r1, r0
  3019b0:	7011      	strb	r1, [r2, #0]
  3019b2:	7818      	ldrb	r0, [r3, #0]
  3019b4:	3a01      	subs	r2, #1
  3019b6:	4041      	eors	r1, r0
  3019b8:	7019      	strb	r1, [r3, #0]
  3019ba:	3301      	adds	r3, #1
  3019bc:	4293      	cmp	r3, r2
  3019be:	d3f1      	bcc.n	3019a4 <_ZN4Data25ActorSetTargetDestination4readEP11IStreamBase+0x2c>
  3019c0:	2308      	movs	r3, #8
  3019c2:	191b      	adds	r3, r3, r4
  3019c4:	1c19      	adds	r1, r3, #0
  3019c6:	1c30      	adds	r0, r6, #0
  3019c8:	4698      	mov	r8, r3
  3019ca:	f7c7 fb51 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3019ce:	2301      	movs	r3, #1
  3019d0:	9301      	str	r3, [sp, #4]
  3019d2:	783b      	ldrb	r3, [r7, #0]
  3019d4:	2b00      	cmp	r3, #0
  3019d6:	d110      	bne.n	3019fa <_ZN4Data25ActorSetTargetDestination4readEP11IStreamBase+0x82>
  3019d8:	1c22      	adds	r2, r4, #0
  3019da:	4643      	mov	r3, r8
  3019dc:	320b      	adds	r2, #11
  3019de:	7810      	ldrb	r0, [r2, #0]
  3019e0:	7819      	ldrb	r1, [r3, #0]
  3019e2:	4041      	eors	r1, r0
  3019e4:	7019      	strb	r1, [r3, #0]
  3019e6:	7810      	ldrb	r0, [r2, #0]
  3019e8:	4041      	eors	r1, r0
  3019ea:	7011      	strb	r1, [r2, #0]
  3019ec:	7818      	ldrb	r0, [r3, #0]
  3019ee:	3a01      	subs	r2, #1
  3019f0:	4041      	eors	r1, r0
  3019f2:	7019      	strb	r1, [r3, #0]
  3019f4:	3301      	adds	r3, #1
  3019f6:	4293      	cmp	r3, r2
  3019f8:	d3f1      	bcc.n	3019de <_ZN4Data25ActorSetTargetDestination4readEP11IStreamBase+0x66>
  3019fa:	68e0      	ldr	r0, [r4, #12]
  3019fc:	2800      	cmp	r0, #0
  3019fe:	d001      	beq.n	301a04 <_ZN4Data25ActorSetTargetDestination4readEP11IStreamBase+0x8c>
  301a00:	f77f fd0a 	bl	281418 <_ZdaPv>
  301a04:	68a0      	ldr	r0, [r4, #8]
  301a06:	490c      	ldr	r1, [pc, #48]	(301a38 <_ZN4Data25ActorSetTargetDestination4readEP11IStreamBase+0xc0>)
  301a08:	4a0c      	ldr	r2, [pc, #48]	(301a3c <_ZN4Data25ActorSetTargetDestination4readEP11IStreamBase+0xc4>)
  301a0a:	2302      	movs	r3, #2
  301a0c:	1869      	adds	r1, r5, r1
  301a0e:	3001      	adds	r0, #1
  301a10:	f77f fd86 	bl	281520 <_Z11CustomAllocjPKcii>
  301a14:	68a2      	ldr	r2, [r4, #8]
  301a16:	1c01      	adds	r1, r0, #0
  301a18:	60e0      	str	r0, [r4, #12]
  301a1a:	2300      	movs	r3, #0
  301a1c:	1c30      	adds	r0, r6, #0
  301a1e:	f77f ff33 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  301a22:	68e2      	ldr	r2, [r4, #12]
  301a24:	68a3      	ldr	r3, [r4, #8]
  301a26:	2100      	movs	r1, #0
  301a28:	b002      	add	sp, #8
  301a2a:	54d1      	strb	r1, [r2, r3]
  301a2c:	bc04      	pop	{r2}
  301a2e:	4690      	mov	r8, r2
  301a30:	bdf0      	pop	{r4, r5, r6, r7, pc}
  301a32:	46c0      	nop			(mov r8, r8)
  301a34:	003721ea 	.word	0x003721ea
  301a38:	fff48c6c 	.word	0xfff48c6c
  301a3c:	000003c7 	.word	0x000003c7
