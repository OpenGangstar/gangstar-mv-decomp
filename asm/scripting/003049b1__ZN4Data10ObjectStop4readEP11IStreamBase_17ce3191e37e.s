/* _ZN4Data10ObjectStop4readEP11IStreamBase
 * Data::ObjectStop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61137
 * Address: 0x003049b1  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61137
 * Status: analysis listing
 */

003049b0 <_ZN4Data10ObjectStop4readEP11IStreamBase>:
  3049b0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3049b2:	4647      	mov	r7, r8
  3049b4:	b480      	push	{r7}
  3049b6:	1d03      	adds	r3, r0, #4
  3049b8:	b082      	sub	sp, #8
  3049ba:	1c04      	adds	r4, r0, #0
  3049bc:	1c0e      	adds	r6, r1, #0
  3049be:	1c08      	adds	r0, r1, #0
  3049c0:	1c19      	adds	r1, r3, #0
  3049c2:	4698      	mov	r8, r3
  3049c4:	f7c4 fb4c 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3049c8:	2301      	movs	r3, #1
  3049ca:	9301      	str	r3, [sp, #4]
  3049cc:	af01      	add	r7, sp, #4
  3049ce:	4d27      	ldr	r5, [pc, #156]	(304a6c <_ZN4Data10ObjectStop4readEP11IStreamBase+0xbc>)
  3049d0:	783b      	ldrb	r3, [r7, #0]
  3049d2:	447d      	add	r5, pc
  3049d4:	2b00      	cmp	r3, #0
  3049d6:	d10f      	bne.n	3049f8 <_ZN4Data10ObjectStop4readEP11IStreamBase+0x48>
  3049d8:	4643      	mov	r3, r8
  3049da:	1de2      	adds	r2, r4, #7
  3049dc:	7810      	ldrb	r0, [r2, #0]
  3049de:	7819      	ldrb	r1, [r3, #0]
  3049e0:	4041      	eors	r1, r0
  3049e2:	7019      	strb	r1, [r3, #0]
  3049e4:	7810      	ldrb	r0, [r2, #0]
  3049e6:	4041      	eors	r1, r0
  3049e8:	7011      	strb	r1, [r2, #0]
  3049ea:	7818      	ldrb	r0, [r3, #0]
  3049ec:	3a01      	subs	r2, #1
  3049ee:	4041      	eors	r1, r0
  3049f0:	7019      	strb	r1, [r3, #0]
  3049f2:	3301      	adds	r3, #1
  3049f4:	4293      	cmp	r3, r2
  3049f6:	d3f1      	bcc.n	3049dc <_ZN4Data10ObjectStop4readEP11IStreamBase+0x2c>
  3049f8:	2308      	movs	r3, #8
  3049fa:	191b      	adds	r3, r3, r4
  3049fc:	1c19      	adds	r1, r3, #0
  3049fe:	1c30      	adds	r0, r6, #0
  304a00:	4698      	mov	r8, r3
  304a02:	f7c4 fb35 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  304a06:	2301      	movs	r3, #1
  304a08:	9301      	str	r3, [sp, #4]
  304a0a:	783b      	ldrb	r3, [r7, #0]
  304a0c:	2b00      	cmp	r3, #0
  304a0e:	d110      	bne.n	304a32 <_ZN4Data10ObjectStop4readEP11IStreamBase+0x82>
  304a10:	1c22      	adds	r2, r4, #0
  304a12:	4643      	mov	r3, r8
  304a14:	320b      	adds	r2, #11
  304a16:	7810      	ldrb	r0, [r2, #0]
  304a18:	7819      	ldrb	r1, [r3, #0]
  304a1a:	4041      	eors	r1, r0
  304a1c:	7019      	strb	r1, [r3, #0]
  304a1e:	7810      	ldrb	r0, [r2, #0]
  304a20:	4041      	eors	r1, r0
  304a22:	7011      	strb	r1, [r2, #0]
  304a24:	7818      	ldrb	r0, [r3, #0]
  304a26:	3a01      	subs	r2, #1
  304a28:	4041      	eors	r1, r0
  304a2a:	7019      	strb	r1, [r3, #0]
  304a2c:	3301      	adds	r3, #1
  304a2e:	4293      	cmp	r3, r2
  304a30:	d3f1      	bcc.n	304a16 <_ZN4Data10ObjectStop4readEP11IStreamBase+0x66>
  304a32:	68e0      	ldr	r0, [r4, #12]
  304a34:	2800      	cmp	r0, #0
  304a36:	d001      	beq.n	304a3c <_ZN4Data10ObjectStop4readEP11IStreamBase+0x8c>
  304a38:	f77c fcee 	bl	281418 <_ZdaPv>
  304a3c:	68a0      	ldr	r0, [r4, #8]
  304a3e:	490c      	ldr	r1, [pc, #48]	(304a70 <_ZN4Data10ObjectStop4readEP11IStreamBase+0xc0>)
  304a40:	4a0c      	ldr	r2, [pc, #48]	(304a74 <_ZN4Data10ObjectStop4readEP11IStreamBase+0xc4>)
  304a42:	2302      	movs	r3, #2
  304a44:	1869      	adds	r1, r5, r1
  304a46:	3001      	adds	r0, #1
  304a48:	f77c fd6a 	bl	281520 <_Z11CustomAllocjPKcii>
  304a4c:	68a2      	ldr	r2, [r4, #8]
  304a4e:	1c01      	adds	r1, r0, #0
  304a50:	60e0      	str	r0, [r4, #12]
  304a52:	2300      	movs	r3, #0
  304a54:	1c30      	adds	r0, r6, #0
  304a56:	f77c ff17 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  304a5a:	68e2      	ldr	r2, [r4, #12]
  304a5c:	68a3      	ldr	r3, [r4, #8]
  304a5e:	2100      	movs	r1, #0
  304a60:	b002      	add	sp, #8
  304a62:	54d1      	strb	r1, [r2, r3]
  304a64:	bc04      	pop	{r2}
  304a66:	4690      	mov	r8, r2
  304a68:	bdf0      	pop	{r4, r5, r6, r7, pc}
  304a6a:	46c0      	nop			(mov r8, r8)
  304a6c:	0036f1b2 	.word	0x0036f1b2
  304a70:	fff48c6c 	.word	0xfff48c6c
  304a74:	0000083c 	.word	0x0000083c
