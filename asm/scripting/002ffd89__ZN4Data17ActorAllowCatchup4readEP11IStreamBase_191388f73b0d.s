/* _ZN4Data17ActorAllowCatchup4readEP11IStreamBase
 * Data::ActorAllowCatchup::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66935
 * Address: 0x002ffd89  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorAllowCatchup
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66935
 * Status: analysis listing
 */

002ffd88 <_ZN4Data17ActorAllowCatchup4readEP11IStreamBase>:
  2ffd88:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ffd8a:	4647      	mov	r7, r8
  2ffd8c:	b480      	push	{r7}
  2ffd8e:	1d03      	adds	r3, r0, #4
  2ffd90:	b082      	sub	sp, #8
  2ffd92:	1c04      	adds	r4, r0, #0
  2ffd94:	1c0e      	adds	r6, r1, #0
  2ffd96:	1c08      	adds	r0, r1, #0
  2ffd98:	1c19      	adds	r1, r3, #0
  2ffd9a:	4698      	mov	r8, r3
  2ffd9c:	f7c9 f960 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ffda0:	2301      	movs	r3, #1
  2ffda2:	9301      	str	r3, [sp, #4]
  2ffda4:	af01      	add	r7, sp, #4
  2ffda6:	4d27      	ldr	r5, [pc, #156]	(2ffe44 <_ZN4Data17ActorAllowCatchup4readEP11IStreamBase+0xbc>)
  2ffda8:	783b      	ldrb	r3, [r7, #0]
  2ffdaa:	447d      	add	r5, pc
  2ffdac:	2b00      	cmp	r3, #0
  2ffdae:	d10f      	bne.n	2ffdd0 <_ZN4Data17ActorAllowCatchup4readEP11IStreamBase+0x48>
  2ffdb0:	4643      	mov	r3, r8
  2ffdb2:	1de2      	adds	r2, r4, #7
  2ffdb4:	7810      	ldrb	r0, [r2, #0]
  2ffdb6:	7819      	ldrb	r1, [r3, #0]
  2ffdb8:	4041      	eors	r1, r0
  2ffdba:	7019      	strb	r1, [r3, #0]
  2ffdbc:	7810      	ldrb	r0, [r2, #0]
  2ffdbe:	4041      	eors	r1, r0
  2ffdc0:	7011      	strb	r1, [r2, #0]
  2ffdc2:	7818      	ldrb	r0, [r3, #0]
  2ffdc4:	3a01      	subs	r2, #1
  2ffdc6:	4041      	eors	r1, r0
  2ffdc8:	7019      	strb	r1, [r3, #0]
  2ffdca:	3301      	adds	r3, #1
  2ffdcc:	4293      	cmp	r3, r2
  2ffdce:	d3f1      	bcc.n	2ffdb4 <_ZN4Data17ActorAllowCatchup4readEP11IStreamBase+0x2c>
  2ffdd0:	2308      	movs	r3, #8
  2ffdd2:	191b      	adds	r3, r3, r4
  2ffdd4:	1c19      	adds	r1, r3, #0
  2ffdd6:	1c30      	adds	r0, r6, #0
  2ffdd8:	4698      	mov	r8, r3
  2ffdda:	f7c9 f949 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ffdde:	2301      	movs	r3, #1
  2ffde0:	9301      	str	r3, [sp, #4]
  2ffde2:	783b      	ldrb	r3, [r7, #0]
  2ffde4:	2b00      	cmp	r3, #0
  2ffde6:	d110      	bne.n	2ffe0a <_ZN4Data17ActorAllowCatchup4readEP11IStreamBase+0x82>
  2ffde8:	1c22      	adds	r2, r4, #0
  2ffdea:	4643      	mov	r3, r8
  2ffdec:	320b      	adds	r2, #11
  2ffdee:	7810      	ldrb	r0, [r2, #0]
  2ffdf0:	7819      	ldrb	r1, [r3, #0]
  2ffdf2:	4041      	eors	r1, r0
  2ffdf4:	7019      	strb	r1, [r3, #0]
  2ffdf6:	7810      	ldrb	r0, [r2, #0]
  2ffdf8:	4041      	eors	r1, r0
  2ffdfa:	7011      	strb	r1, [r2, #0]
  2ffdfc:	7818      	ldrb	r0, [r3, #0]
  2ffdfe:	3a01      	subs	r2, #1
  2ffe00:	4041      	eors	r1, r0
  2ffe02:	7019      	strb	r1, [r3, #0]
  2ffe04:	3301      	adds	r3, #1
  2ffe06:	4293      	cmp	r3, r2
  2ffe08:	d3f1      	bcc.n	2ffdee <_ZN4Data17ActorAllowCatchup4readEP11IStreamBase+0x66>
  2ffe0a:	68e0      	ldr	r0, [r4, #12]
  2ffe0c:	2800      	cmp	r0, #0
  2ffe0e:	d001      	beq.n	2ffe14 <_ZN4Data17ActorAllowCatchup4readEP11IStreamBase+0x8c>
  2ffe10:	f781 fb02 	bl	281418 <_ZdaPv>
  2ffe14:	68a0      	ldr	r0, [r4, #8]
  2ffe16:	490c      	ldr	r1, [pc, #48]	(2ffe48 <_ZN4Data17ActorAllowCatchup4readEP11IStreamBase+0xc0>)
  2ffe18:	222d      	movs	r2, #45
  2ffe1a:	2302      	movs	r3, #2
  2ffe1c:	1869      	adds	r1, r5, r1
  2ffe1e:	3001      	adds	r0, #1
  2ffe20:	f781 fb7e 	bl	281520 <_Z11CustomAllocjPKcii>
  2ffe24:	68a2      	ldr	r2, [r4, #8]
  2ffe26:	1c01      	adds	r1, r0, #0
  2ffe28:	60e0      	str	r0, [r4, #12]
  2ffe2a:	2300      	movs	r3, #0
  2ffe2c:	1c30      	adds	r0, r6, #0
  2ffe2e:	f781 fd2b 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ffe32:	68e2      	ldr	r2, [r4, #12]
  2ffe34:	68a3      	ldr	r3, [r4, #8]
  2ffe36:	2100      	movs	r1, #0
  2ffe38:	b002      	add	sp, #8
  2ffe3a:	54d1      	strb	r1, [r2, r3]
  2ffe3c:	bc04      	pop	{r2}
  2ffe3e:	4690      	mov	r8, r2
  2ffe40:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ffe42:	46c0      	nop			(mov r8, r8)
  2ffe44:	00373dda 	.word	0x00373dda
  2ffe48:	fff48c6c 	.word	0xfff48c6c
