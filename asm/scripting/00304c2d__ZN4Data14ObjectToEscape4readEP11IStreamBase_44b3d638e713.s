/* _ZN4Data14ObjectToEscape4readEP11IStreamBase
 * Data::ObjectToEscape::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54136
 * Address: 0x00304c2d  Size: 0x10c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectToEscape
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54136
 * Status: analysis listing
 */

00304c2c <_ZN4Data14ObjectToEscape4readEP11IStreamBase>:
  304c2c:	b5f0      	push	{r4, r5, r6, r7, lr}
  304c2e:	4647      	mov	r7, r8
  304c30:	b480      	push	{r7}
  304c32:	1d03      	adds	r3, r0, #4
  304c34:	b082      	sub	sp, #8
  304c36:	1c04      	adds	r4, r0, #0
  304c38:	1c0d      	adds	r5, r1, #0
  304c3a:	1c08      	adds	r0, r1, #0
  304c3c:	1c19      	adds	r1, r3, #0
  304c3e:	4698      	mov	r8, r3
  304c40:	f7c4 fa0e 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  304c44:	2301      	movs	r3, #1
  304c46:	9301      	str	r3, [sp, #4]
  304c48:	af01      	add	r7, sp, #4
  304c4a:	4e38      	ldr	r6, [pc, #224]	(304d2c <_ZN4Data14ObjectToEscape4readEP11IStreamBase+0x100>)
  304c4c:	783b      	ldrb	r3, [r7, #0]
  304c4e:	447e      	add	r6, pc
  304c50:	2b00      	cmp	r3, #0
  304c52:	d10f      	bne.n	304c74 <_ZN4Data14ObjectToEscape4readEP11IStreamBase+0x48>
  304c54:	4643      	mov	r3, r8
  304c56:	1de2      	adds	r2, r4, #7
  304c58:	7810      	ldrb	r0, [r2, #0]
  304c5a:	7819      	ldrb	r1, [r3, #0]
  304c5c:	4041      	eors	r1, r0
  304c5e:	7019      	strb	r1, [r3, #0]
  304c60:	7810      	ldrb	r0, [r2, #0]
  304c62:	4041      	eors	r1, r0
  304c64:	7011      	strb	r1, [r2, #0]
  304c66:	7818      	ldrb	r0, [r3, #0]
  304c68:	3a01      	subs	r2, #1
  304c6a:	4041      	eors	r1, r0
  304c6c:	7019      	strb	r1, [r3, #0]
  304c6e:	3301      	adds	r3, #1
  304c70:	4293      	cmp	r3, r2
  304c72:	d3f1      	bcc.n	304c58 <_ZN4Data14ObjectToEscape4readEP11IStreamBase+0x2c>
  304c74:	1c21      	adds	r1, r4, #0
  304c76:	3108      	adds	r1, #8
  304c78:	1c28      	adds	r0, r5, #0
  304c7a:	f7e6 fb01 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  304c7e:	230c      	movs	r3, #12
  304c80:	191b      	adds	r3, r3, r4
  304c82:	1c19      	adds	r1, r3, #0
  304c84:	1c28      	adds	r0, r5, #0
  304c86:	4698      	mov	r8, r3
  304c88:	f7c4 f9ea 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  304c8c:	2301      	movs	r3, #1
  304c8e:	9301      	str	r3, [sp, #4]
  304c90:	783b      	ldrb	r3, [r7, #0]
  304c92:	2b00      	cmp	r3, #0
  304c94:	d110      	bne.n	304cb8 <_ZN4Data14ObjectToEscape4readEP11IStreamBase+0x8c>
  304c96:	1c22      	adds	r2, r4, #0
  304c98:	4643      	mov	r3, r8
  304c9a:	320f      	adds	r2, #15
  304c9c:	7810      	ldrb	r0, [r2, #0]
  304c9e:	7819      	ldrb	r1, [r3, #0]
  304ca0:	4041      	eors	r1, r0
  304ca2:	7019      	strb	r1, [r3, #0]
  304ca4:	7810      	ldrb	r0, [r2, #0]
  304ca6:	4041      	eors	r1, r0
  304ca8:	7011      	strb	r1, [r2, #0]
  304caa:	7818      	ldrb	r0, [r3, #0]
  304cac:	3a01      	subs	r2, #1
  304cae:	4041      	eors	r1, r0
  304cb0:	7019      	strb	r1, [r3, #0]
  304cb2:	3301      	adds	r3, #1
  304cb4:	4293      	cmp	r3, r2
  304cb6:	d3f1      	bcc.n	304c9c <_ZN4Data14ObjectToEscape4readEP11IStreamBase+0x70>
  304cb8:	2310      	movs	r3, #16
  304cba:	191b      	adds	r3, r3, r4
  304cbc:	1c19      	adds	r1, r3, #0
  304cbe:	1c28      	adds	r0, r5, #0
  304cc0:	4698      	mov	r8, r3
  304cc2:	f7c4 f9d5 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  304cc6:	2301      	movs	r3, #1
  304cc8:	9301      	str	r3, [sp, #4]
  304cca:	783b      	ldrb	r3, [r7, #0]
  304ccc:	2b00      	cmp	r3, #0
  304cce:	d110      	bne.n	304cf2 <_ZN4Data14ObjectToEscape4readEP11IStreamBase+0xc6>
  304cd0:	1c22      	adds	r2, r4, #0
  304cd2:	4643      	mov	r3, r8
  304cd4:	3213      	adds	r2, #19
  304cd6:	7810      	ldrb	r0, [r2, #0]
  304cd8:	7819      	ldrb	r1, [r3, #0]
  304cda:	4041      	eors	r1, r0
  304cdc:	7019      	strb	r1, [r3, #0]
  304cde:	7810      	ldrb	r0, [r2, #0]
  304ce0:	4041      	eors	r1, r0
  304ce2:	7011      	strb	r1, [r2, #0]
  304ce4:	7818      	ldrb	r0, [r3, #0]
  304ce6:	3a01      	subs	r2, #1
  304ce8:	4041      	eors	r1, r0
  304cea:	7019      	strb	r1, [r3, #0]
  304cec:	3301      	adds	r3, #1
  304cee:	4293      	cmp	r3, r2
  304cf0:	d3f1      	bcc.n	304cd6 <_ZN4Data14ObjectToEscape4readEP11IStreamBase+0xaa>
  304cf2:	6960      	ldr	r0, [r4, #20]
  304cf4:	2800      	cmp	r0, #0
  304cf6:	d001      	beq.n	304cfc <_ZN4Data14ObjectToEscape4readEP11IStreamBase+0xd0>
  304cf8:	f77c fb8e 	bl	281418 <_ZdaPv>
  304cfc:	6920      	ldr	r0, [r4, #16]
  304cfe:	490c      	ldr	r1, [pc, #48]	(304d30 <_ZN4Data14ObjectToEscape4readEP11IStreamBase+0x104>)
  304d00:	4a0c      	ldr	r2, [pc, #48]	(304d34 <_ZN4Data14ObjectToEscape4readEP11IStreamBase+0x108>)
  304d02:	2302      	movs	r3, #2
  304d04:	1871      	adds	r1, r6, r1
  304d06:	3001      	adds	r0, #1
  304d08:	f77c fc0a 	bl	281520 <_Z11CustomAllocjPKcii>
  304d0c:	6922      	ldr	r2, [r4, #16]
  304d0e:	1c01      	adds	r1, r0, #0
  304d10:	6160      	str	r0, [r4, #20]
  304d12:	2300      	movs	r3, #0
  304d14:	1c28      	adds	r0, r5, #0
  304d16:	f77c fdb7 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  304d1a:	6962      	ldr	r2, [r4, #20]
  304d1c:	6923      	ldr	r3, [r4, #16]
  304d1e:	2100      	movs	r1, #0
  304d20:	b002      	add	sp, #8
  304d22:	54d1      	strb	r1, [r2, r3]
  304d24:	bc04      	pop	{r2}
  304d26:	4690      	mov	r8, r2
  304d28:	bdf0      	pop	{r4, r5, r6, r7, pc}
  304d2a:	46c0      	nop			(mov r8, r8)
  304d2c:	0036ef36 	.word	0x0036ef36
  304d30:	fff48c6c 	.word	0xfff48c6c
  304d34:	00000855 	.word	0x00000855
