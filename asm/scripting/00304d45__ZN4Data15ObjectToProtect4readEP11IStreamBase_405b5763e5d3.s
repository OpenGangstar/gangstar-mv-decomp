/* _ZN4Data15ObjectToProtect4readEP11IStreamBase
 * Data::ObjectToProtect::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56109
 * Address: 0x00304d45  Size: 0x100
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectToProtect
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56109
 * Status: analysis listing
 */

00304d44 <_ZN4Data15ObjectToProtect4readEP11IStreamBase>:
  304d44:	b5f0      	push	{r4, r5, r6, r7, lr}
  304d46:	4647      	mov	r7, r8
  304d48:	b480      	push	{r7}
  304d4a:	1d03      	adds	r3, r0, #4
  304d4c:	b082      	sub	sp, #8
  304d4e:	1c04      	adds	r4, r0, #0
  304d50:	1c0d      	adds	r5, r1, #0
  304d52:	1c08      	adds	r0, r1, #0
  304d54:	1c19      	adds	r1, r3, #0
  304d56:	4698      	mov	r8, r3
  304d58:	f7c4 f982 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  304d5c:	2301      	movs	r3, #1
  304d5e:	9301      	str	r3, [sp, #4]
  304d60:	af01      	add	r7, sp, #4
  304d62:	4e35      	ldr	r6, [pc, #212]	(304e38 <_ZN4Data15ObjectToProtect4readEP11IStreamBase+0xf4>)
  304d64:	783b      	ldrb	r3, [r7, #0]
  304d66:	447e      	add	r6, pc
  304d68:	2b00      	cmp	r3, #0
  304d6a:	d10f      	bne.n	304d8c <_ZN4Data15ObjectToProtect4readEP11IStreamBase+0x48>
  304d6c:	4643      	mov	r3, r8
  304d6e:	1de2      	adds	r2, r4, #7
  304d70:	7810      	ldrb	r0, [r2, #0]
  304d72:	7819      	ldrb	r1, [r3, #0]
  304d74:	4041      	eors	r1, r0
  304d76:	7019      	strb	r1, [r3, #0]
  304d78:	7810      	ldrb	r0, [r2, #0]
  304d7a:	4041      	eors	r1, r0
  304d7c:	7011      	strb	r1, [r2, #0]
  304d7e:	7818      	ldrb	r0, [r3, #0]
  304d80:	3a01      	subs	r2, #1
  304d82:	4041      	eors	r1, r0
  304d84:	7019      	strb	r1, [r3, #0]
  304d86:	3301      	adds	r3, #1
  304d88:	4293      	cmp	r3, r2
  304d8a:	d3f1      	bcc.n	304d70 <_ZN4Data15ObjectToProtect4readEP11IStreamBase+0x2c>
  304d8c:	2308      	movs	r3, #8
  304d8e:	191b      	adds	r3, r3, r4
  304d90:	1c19      	adds	r1, r3, #0
  304d92:	1c28      	adds	r0, r5, #0
  304d94:	4698      	mov	r8, r3
  304d96:	f7c4 f963 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  304d9a:	2301      	movs	r3, #1
  304d9c:	9301      	str	r3, [sp, #4]
  304d9e:	783b      	ldrb	r3, [r7, #0]
  304da0:	2b00      	cmp	r3, #0
  304da2:	d110      	bne.n	304dc6 <_ZN4Data15ObjectToProtect4readEP11IStreamBase+0x82>
  304da4:	1c22      	adds	r2, r4, #0
  304da6:	4643      	mov	r3, r8
  304da8:	320b      	adds	r2, #11
  304daa:	7810      	ldrb	r0, [r2, #0]
  304dac:	7819      	ldrb	r1, [r3, #0]
  304dae:	4041      	eors	r1, r0
  304db0:	7019      	strb	r1, [r3, #0]
  304db2:	7810      	ldrb	r0, [r2, #0]
  304db4:	4041      	eors	r1, r0
  304db6:	7011      	strb	r1, [r2, #0]
  304db8:	7818      	ldrb	r0, [r3, #0]
  304dba:	3a01      	subs	r2, #1
  304dbc:	4041      	eors	r1, r0
  304dbe:	7019      	strb	r1, [r3, #0]
  304dc0:	3301      	adds	r3, #1
  304dc2:	4293      	cmp	r3, r2
  304dc4:	d3f1      	bcc.n	304daa <_ZN4Data15ObjectToProtect4readEP11IStreamBase+0x66>
  304dc6:	230c      	movs	r3, #12
  304dc8:	191b      	adds	r3, r3, r4
  304dca:	1c19      	adds	r1, r3, #0
  304dcc:	1c28      	adds	r0, r5, #0
  304dce:	4698      	mov	r8, r3
  304dd0:	f7c4 f94e 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  304dd4:	2301      	movs	r3, #1
  304dd6:	9301      	str	r3, [sp, #4]
  304dd8:	783b      	ldrb	r3, [r7, #0]
  304dda:	2b00      	cmp	r3, #0
  304ddc:	d110      	bne.n	304e00 <_ZN4Data15ObjectToProtect4readEP11IStreamBase+0xbc>
  304dde:	1c22      	adds	r2, r4, #0
  304de0:	4643      	mov	r3, r8
  304de2:	320f      	adds	r2, #15
  304de4:	7810      	ldrb	r0, [r2, #0]
  304de6:	7819      	ldrb	r1, [r3, #0]
  304de8:	4041      	eors	r1, r0
  304dea:	7019      	strb	r1, [r3, #0]
  304dec:	7810      	ldrb	r0, [r2, #0]
  304dee:	4041      	eors	r1, r0
  304df0:	7011      	strb	r1, [r2, #0]
  304df2:	7818      	ldrb	r0, [r3, #0]
  304df4:	3a01      	subs	r2, #1
  304df6:	4041      	eors	r1, r0
  304df8:	7019      	strb	r1, [r3, #0]
  304dfa:	3301      	adds	r3, #1
  304dfc:	4293      	cmp	r3, r2
  304dfe:	d3f1      	bcc.n	304de4 <_ZN4Data15ObjectToProtect4readEP11IStreamBase+0xa0>
  304e00:	6920      	ldr	r0, [r4, #16]
  304e02:	2800      	cmp	r0, #0
  304e04:	d001      	beq.n	304e0a <_ZN4Data15ObjectToProtect4readEP11IStreamBase+0xc6>
  304e06:	f77c fb07 	bl	281418 <_ZdaPv>
  304e0a:	68e0      	ldr	r0, [r4, #12]
  304e0c:	490b      	ldr	r1, [pc, #44]	(304e3c <_ZN4Data15ObjectToProtect4readEP11IStreamBase+0xf8>)
  304e0e:	4a0c      	ldr	r2, [pc, #48]	(304e40 <_ZN4Data15ObjectToProtect4readEP11IStreamBase+0xfc>)
  304e10:	2302      	movs	r3, #2
  304e12:	1871      	adds	r1, r6, r1
  304e14:	3001      	adds	r0, #1
  304e16:	f77c fb83 	bl	281520 <_Z11CustomAllocjPKcii>
  304e1a:	68e2      	ldr	r2, [r4, #12]
  304e1c:	1c01      	adds	r1, r0, #0
  304e1e:	6120      	str	r0, [r4, #16]
  304e20:	2300      	movs	r3, #0
  304e22:	1c28      	adds	r0, r5, #0
  304e24:	f77c fd30 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  304e28:	6922      	ldr	r2, [r4, #16]
  304e2a:	68e3      	ldr	r3, [r4, #12]
  304e2c:	2100      	movs	r1, #0
  304e2e:	b002      	add	sp, #8
  304e30:	54d1      	strb	r1, [r2, r3]
  304e32:	bc04      	pop	{r2}
  304e34:	4690      	mov	r8, r2
  304e36:	bdf0      	pop	{r4, r5, r6, r7, pc}
  304e38:	0036ee1e 	.word	0x0036ee1e
  304e3c:	fff48c6c 	.word	0xfff48c6c
  304e40:	0000086a 	.word	0x0000086a
