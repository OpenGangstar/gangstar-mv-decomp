/* _ZN4Data15StoryWaitStolen4readEP11IStreamBase
 * Data::StoryWaitStolen::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59418
 * Address: 0x003069c9  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitStolen
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59418
 * Status: analysis listing
 */

003069c8 <_ZN4Data15StoryWaitStolen4readEP11IStreamBase>:
  3069c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3069ca:	4647      	mov	r7, r8
  3069cc:	b480      	push	{r7}
  3069ce:	1d03      	adds	r3, r0, #4
  3069d0:	b082      	sub	sp, #8
  3069d2:	1c04      	adds	r4, r0, #0
  3069d4:	1c0e      	adds	r6, r1, #0
  3069d6:	1c08      	adds	r0, r1, #0
  3069d8:	1c19      	adds	r1, r3, #0
  3069da:	4698      	mov	r8, r3
  3069dc:	f7c2 fb40 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3069e0:	2301      	movs	r3, #1
  3069e2:	9301      	str	r3, [sp, #4]
  3069e4:	af01      	add	r7, sp, #4
  3069e6:	4d27      	ldr	r5, [pc, #156]	(306a84 <_ZN4Data15StoryWaitStolen4readEP11IStreamBase+0xbc>)
  3069e8:	783b      	ldrb	r3, [r7, #0]
  3069ea:	447d      	add	r5, pc
  3069ec:	2b00      	cmp	r3, #0
  3069ee:	d10f      	bne.n	306a10 <_ZN4Data15StoryWaitStolen4readEP11IStreamBase+0x48>
  3069f0:	4643      	mov	r3, r8
  3069f2:	1de2      	adds	r2, r4, #7
  3069f4:	7810      	ldrb	r0, [r2, #0]
  3069f6:	7819      	ldrb	r1, [r3, #0]
  3069f8:	4041      	eors	r1, r0
  3069fa:	7019      	strb	r1, [r3, #0]
  3069fc:	7810      	ldrb	r0, [r2, #0]
  3069fe:	4041      	eors	r1, r0
  306a00:	7011      	strb	r1, [r2, #0]
  306a02:	7818      	ldrb	r0, [r3, #0]
  306a04:	3a01      	subs	r2, #1
  306a06:	4041      	eors	r1, r0
  306a08:	7019      	strb	r1, [r3, #0]
  306a0a:	3301      	adds	r3, #1
  306a0c:	4293      	cmp	r3, r2
  306a0e:	d3f1      	bcc.n	3069f4 <_ZN4Data15StoryWaitStolen4readEP11IStreamBase+0x2c>
  306a10:	2308      	movs	r3, #8
  306a12:	191b      	adds	r3, r3, r4
  306a14:	1c19      	adds	r1, r3, #0
  306a16:	1c30      	adds	r0, r6, #0
  306a18:	4698      	mov	r8, r3
  306a1a:	f7c2 fb29 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  306a1e:	2301      	movs	r3, #1
  306a20:	9301      	str	r3, [sp, #4]
  306a22:	783b      	ldrb	r3, [r7, #0]
  306a24:	2b00      	cmp	r3, #0
  306a26:	d110      	bne.n	306a4a <_ZN4Data15StoryWaitStolen4readEP11IStreamBase+0x82>
  306a28:	1c22      	adds	r2, r4, #0
  306a2a:	4643      	mov	r3, r8
  306a2c:	320b      	adds	r2, #11
  306a2e:	7810      	ldrb	r0, [r2, #0]
  306a30:	7819      	ldrb	r1, [r3, #0]
  306a32:	4041      	eors	r1, r0
  306a34:	7019      	strb	r1, [r3, #0]
  306a36:	7810      	ldrb	r0, [r2, #0]
  306a38:	4041      	eors	r1, r0
  306a3a:	7011      	strb	r1, [r2, #0]
  306a3c:	7818      	ldrb	r0, [r3, #0]
  306a3e:	3a01      	subs	r2, #1
  306a40:	4041      	eors	r1, r0
  306a42:	7019      	strb	r1, [r3, #0]
  306a44:	3301      	adds	r3, #1
  306a46:	4293      	cmp	r3, r2
  306a48:	d3f1      	bcc.n	306a2e <_ZN4Data15StoryWaitStolen4readEP11IStreamBase+0x66>
  306a4a:	68e0      	ldr	r0, [r4, #12]
  306a4c:	2800      	cmp	r0, #0
  306a4e:	d001      	beq.n	306a54 <_ZN4Data15StoryWaitStolen4readEP11IStreamBase+0x8c>
  306a50:	f77a fce2 	bl	281418 <_ZdaPv>
  306a54:	68a0      	ldr	r0, [r4, #8]
  306a56:	490c      	ldr	r1, [pc, #48]	(306a88 <_ZN4Data15StoryWaitStolen4readEP11IStreamBase+0xc0>)
  306a58:	4a0c      	ldr	r2, [pc, #48]	(306a8c <_ZN4Data15StoryWaitStolen4readEP11IStreamBase+0xc4>)
  306a5a:	2302      	movs	r3, #2
  306a5c:	1869      	adds	r1, r5, r1
  306a5e:	3001      	adds	r0, #1
  306a60:	f77a fd5e 	bl	281520 <_Z11CustomAllocjPKcii>
  306a64:	68a2      	ldr	r2, [r4, #8]
  306a66:	1c01      	adds	r1, r0, #0
  306a68:	60e0      	str	r0, [r4, #12]
  306a6a:	2300      	movs	r3, #0
  306a6c:	1c30      	adds	r0, r6, #0
  306a6e:	f77a ff0b 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  306a72:	68e2      	ldr	r2, [r4, #12]
  306a74:	68a3      	ldr	r3, [r4, #8]
  306a76:	2100      	movs	r1, #0
  306a78:	b002      	add	sp, #8
  306a7a:	54d1      	strb	r1, [r2, r3]
  306a7c:	bc04      	pop	{r2}
  306a7e:	4690      	mov	r8, r2
  306a80:	bdf0      	pop	{r4, r5, r6, r7, pc}
  306a82:	46c0      	nop			(mov r8, r8)
  306a84:	0036d19a 	.word	0x0036d19a
  306a88:	fff48c6c 	.word	0xfff48c6c
  306a8c:	00000a74 	.word	0x00000a74
