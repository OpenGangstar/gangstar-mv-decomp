/* _ZN4Data11SystemDebug4readEP11IStreamBase
 * Data::SystemDebug::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52181
 * Address: 0x00306b79  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::SystemDebug
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52181
 * Status: analysis listing
 */

00306b78 <_ZN4Data11SystemDebug4readEP11IStreamBase>:
  306b78:	b5f0      	push	{r4, r5, r6, r7, lr}
  306b7a:	4647      	mov	r7, r8
  306b7c:	b480      	push	{r7}
  306b7e:	1d03      	adds	r3, r0, #4
  306b80:	b082      	sub	sp, #8
  306b82:	1c04      	adds	r4, r0, #0
  306b84:	1c0e      	adds	r6, r1, #0
  306b86:	1c08      	adds	r0, r1, #0
  306b88:	1c19      	adds	r1, r3, #0
  306b8a:	4698      	mov	r8, r3
  306b8c:	f7c2 fa68 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  306b90:	2301      	movs	r3, #1
  306b92:	9301      	str	r3, [sp, #4]
  306b94:	af01      	add	r7, sp, #4
  306b96:	4d27      	ldr	r5, [pc, #156]	(306c34 <_ZN4Data11SystemDebug4readEP11IStreamBase+0xbc>)
  306b98:	783b      	ldrb	r3, [r7, #0]
  306b9a:	447d      	add	r5, pc
  306b9c:	2b00      	cmp	r3, #0
  306b9e:	d10f      	bne.n	306bc0 <_ZN4Data11SystemDebug4readEP11IStreamBase+0x48>
  306ba0:	4643      	mov	r3, r8
  306ba2:	1de2      	adds	r2, r4, #7
  306ba4:	7810      	ldrb	r0, [r2, #0]
  306ba6:	7819      	ldrb	r1, [r3, #0]
  306ba8:	4041      	eors	r1, r0
  306baa:	7019      	strb	r1, [r3, #0]
  306bac:	7810      	ldrb	r0, [r2, #0]
  306bae:	4041      	eors	r1, r0
  306bb0:	7011      	strb	r1, [r2, #0]
  306bb2:	7818      	ldrb	r0, [r3, #0]
  306bb4:	3a01      	subs	r2, #1
  306bb6:	4041      	eors	r1, r0
  306bb8:	7019      	strb	r1, [r3, #0]
  306bba:	3301      	adds	r3, #1
  306bbc:	4293      	cmp	r3, r2
  306bbe:	d3f1      	bcc.n	306ba4 <_ZN4Data11SystemDebug4readEP11IStreamBase+0x2c>
  306bc0:	2308      	movs	r3, #8
  306bc2:	191b      	adds	r3, r3, r4
  306bc4:	1c19      	adds	r1, r3, #0
  306bc6:	1c30      	adds	r0, r6, #0
  306bc8:	4698      	mov	r8, r3
  306bca:	f7c2 fa51 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  306bce:	2301      	movs	r3, #1
  306bd0:	9301      	str	r3, [sp, #4]
  306bd2:	783b      	ldrb	r3, [r7, #0]
  306bd4:	2b00      	cmp	r3, #0
  306bd6:	d110      	bne.n	306bfa <_ZN4Data11SystemDebug4readEP11IStreamBase+0x82>
  306bd8:	1c22      	adds	r2, r4, #0
  306bda:	4643      	mov	r3, r8
  306bdc:	320b      	adds	r2, #11
  306bde:	7810      	ldrb	r0, [r2, #0]
  306be0:	7819      	ldrb	r1, [r3, #0]
  306be2:	4041      	eors	r1, r0
  306be4:	7019      	strb	r1, [r3, #0]
  306be6:	7810      	ldrb	r0, [r2, #0]
  306be8:	4041      	eors	r1, r0
  306bea:	7011      	strb	r1, [r2, #0]
  306bec:	7818      	ldrb	r0, [r3, #0]
  306bee:	3a01      	subs	r2, #1
  306bf0:	4041      	eors	r1, r0
  306bf2:	7019      	strb	r1, [r3, #0]
  306bf4:	3301      	adds	r3, #1
  306bf6:	4293      	cmp	r3, r2
  306bf8:	d3f1      	bcc.n	306bde <_ZN4Data11SystemDebug4readEP11IStreamBase+0x66>
  306bfa:	68e0      	ldr	r0, [r4, #12]
  306bfc:	2800      	cmp	r0, #0
  306bfe:	d001      	beq.n	306c04 <_ZN4Data11SystemDebug4readEP11IStreamBase+0x8c>
  306c00:	f77a fc0a 	bl	281418 <_ZdaPv>
  306c04:	68a0      	ldr	r0, [r4, #8]
  306c06:	490c      	ldr	r1, [pc, #48]	(306c38 <_ZN4Data11SystemDebug4readEP11IStreamBase+0xc0>)
  306c08:	4a0c      	ldr	r2, [pc, #48]	(306c3c <_ZN4Data11SystemDebug4readEP11IStreamBase+0xc4>)
  306c0a:	2302      	movs	r3, #2
  306c0c:	1869      	adds	r1, r5, r1
  306c0e:	3001      	adds	r0, #1
  306c10:	f77a fc86 	bl	281520 <_Z11CustomAllocjPKcii>
  306c14:	68a2      	ldr	r2, [r4, #8]
  306c16:	1c01      	adds	r1, r0, #0
  306c18:	60e0      	str	r0, [r4, #12]
  306c1a:	2300      	movs	r3, #0
  306c1c:	1c30      	adds	r0, r6, #0
  306c1e:	f77a fe33 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  306c22:	68e2      	ldr	r2, [r4, #12]
  306c24:	68a3      	ldr	r3, [r4, #8]
  306c26:	2100      	movs	r1, #0
  306c28:	b002      	add	sp, #8
  306c2a:	54d1      	strb	r1, [r2, r3]
  306c2c:	bc04      	pop	{r2}
  306c2e:	4690      	mov	r8, r2
  306c30:	bdf0      	pop	{r4, r5, r6, r7, pc}
  306c32:	46c0      	nop			(mov r8, r8)
  306c34:	0036cfea 	.word	0x0036cfea
  306c38:	fff48c6c 	.word	0xfff48c6c
  306c3c:	00000a94 	.word	0x00000a94
