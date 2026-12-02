/* _ZN4Data22ObjectEnableCollisions4readEP11IStreamBase
 * Data::ObjectEnableCollisions::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56521
 * Address: 0x00304e51  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectEnableCollisions
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56521
 * Status: analysis listing
 */

00304e50 <_ZN4Data22ObjectEnableCollisions4readEP11IStreamBase>:
  304e50:	b5f0      	push	{r4, r5, r6, r7, lr}
  304e52:	4647      	mov	r7, r8
  304e54:	b480      	push	{r7}
  304e56:	1d03      	adds	r3, r0, #4
  304e58:	b082      	sub	sp, #8
  304e5a:	1c04      	adds	r4, r0, #0
  304e5c:	1c0e      	adds	r6, r1, #0
  304e5e:	1c08      	adds	r0, r1, #0
  304e60:	1c19      	adds	r1, r3, #0
  304e62:	4698      	mov	r8, r3
  304e64:	f7c4 f8fc 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  304e68:	2301      	movs	r3, #1
  304e6a:	9301      	str	r3, [sp, #4]
  304e6c:	af01      	add	r7, sp, #4
  304e6e:	4d27      	ldr	r5, [pc, #156]	(304f0c <_ZN4Data22ObjectEnableCollisions4readEP11IStreamBase+0xbc>)
  304e70:	783b      	ldrb	r3, [r7, #0]
  304e72:	447d      	add	r5, pc
  304e74:	2b00      	cmp	r3, #0
  304e76:	d10f      	bne.n	304e98 <_ZN4Data22ObjectEnableCollisions4readEP11IStreamBase+0x48>
  304e78:	4643      	mov	r3, r8
  304e7a:	1de2      	adds	r2, r4, #7
  304e7c:	7810      	ldrb	r0, [r2, #0]
  304e7e:	7819      	ldrb	r1, [r3, #0]
  304e80:	4041      	eors	r1, r0
  304e82:	7019      	strb	r1, [r3, #0]
  304e84:	7810      	ldrb	r0, [r2, #0]
  304e86:	4041      	eors	r1, r0
  304e88:	7011      	strb	r1, [r2, #0]
  304e8a:	7818      	ldrb	r0, [r3, #0]
  304e8c:	3a01      	subs	r2, #1
  304e8e:	4041      	eors	r1, r0
  304e90:	7019      	strb	r1, [r3, #0]
  304e92:	3301      	adds	r3, #1
  304e94:	4293      	cmp	r3, r2
  304e96:	d3f1      	bcc.n	304e7c <_ZN4Data22ObjectEnableCollisions4readEP11IStreamBase+0x2c>
  304e98:	2308      	movs	r3, #8
  304e9a:	191b      	adds	r3, r3, r4
  304e9c:	1c19      	adds	r1, r3, #0
  304e9e:	1c30      	adds	r0, r6, #0
  304ea0:	4698      	mov	r8, r3
  304ea2:	f7c4 f8e5 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  304ea6:	2301      	movs	r3, #1
  304ea8:	9301      	str	r3, [sp, #4]
  304eaa:	783b      	ldrb	r3, [r7, #0]
  304eac:	2b00      	cmp	r3, #0
  304eae:	d110      	bne.n	304ed2 <_ZN4Data22ObjectEnableCollisions4readEP11IStreamBase+0x82>
  304eb0:	1c22      	adds	r2, r4, #0
  304eb2:	4643      	mov	r3, r8
  304eb4:	320b      	adds	r2, #11
  304eb6:	7810      	ldrb	r0, [r2, #0]
  304eb8:	7819      	ldrb	r1, [r3, #0]
  304eba:	4041      	eors	r1, r0
  304ebc:	7019      	strb	r1, [r3, #0]
  304ebe:	7810      	ldrb	r0, [r2, #0]
  304ec0:	4041      	eors	r1, r0
  304ec2:	7011      	strb	r1, [r2, #0]
  304ec4:	7818      	ldrb	r0, [r3, #0]
  304ec6:	3a01      	subs	r2, #1
  304ec8:	4041      	eors	r1, r0
  304eca:	7019      	strb	r1, [r3, #0]
  304ecc:	3301      	adds	r3, #1
  304ece:	4293      	cmp	r3, r2
  304ed0:	d3f1      	bcc.n	304eb6 <_ZN4Data22ObjectEnableCollisions4readEP11IStreamBase+0x66>
  304ed2:	68e0      	ldr	r0, [r4, #12]
  304ed4:	2800      	cmp	r0, #0
  304ed6:	d001      	beq.n	304edc <_ZN4Data22ObjectEnableCollisions4readEP11IStreamBase+0x8c>
  304ed8:	f77c fa9e 	bl	281418 <_ZdaPv>
  304edc:	68a0      	ldr	r0, [r4, #8]
  304ede:	490c      	ldr	r1, [pc, #48]	(304f10 <_ZN4Data22ObjectEnableCollisions4readEP11IStreamBase+0xc0>)
  304ee0:	4a0c      	ldr	r2, [pc, #48]	(304f14 <_ZN4Data22ObjectEnableCollisions4readEP11IStreamBase+0xc4>)
  304ee2:	2302      	movs	r3, #2
  304ee4:	1869      	adds	r1, r5, r1
  304ee6:	3001      	adds	r0, #1
  304ee8:	f77c fb1a 	bl	281520 <_Z11CustomAllocjPKcii>
  304eec:	68a2      	ldr	r2, [r4, #8]
  304eee:	1c01      	adds	r1, r0, #0
  304ef0:	60e0      	str	r0, [r4, #12]
  304ef2:	2300      	movs	r3, #0
  304ef4:	1c30      	adds	r0, r6, #0
  304ef6:	f77c fcc7 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  304efa:	68e2      	ldr	r2, [r4, #12]
  304efc:	68a3      	ldr	r3, [r4, #8]
  304efe:	2100      	movs	r1, #0
  304f00:	b002      	add	sp, #8
  304f02:	54d1      	strb	r1, [r2, r3]
  304f04:	bc04      	pop	{r2}
  304f06:	4690      	mov	r8, r2
  304f08:	bdf0      	pop	{r4, r5, r6, r7, pc}
  304f0a:	46c0      	nop			(mov r8, r8)
  304f0c:	0036ed12 	.word	0x0036ed12
  304f10:	fff48c6c 	.word	0xfff48c6c
  304f14:	00000766 	.word	0x00000766
