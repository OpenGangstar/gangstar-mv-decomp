/* _ZN4Data13ObjectPlayVFX4readEP11IStreamBase
 * Data::ObjectPlayVFX::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61737
 * Address: 0x00305bd5  Size: 0x100
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectPlayVFX
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61737
 * Status: analysis listing
 */

00305bd4 <_ZN4Data13ObjectPlayVFX4readEP11IStreamBase>:
  305bd4:	b5f0      	push	{r4, r5, r6, r7, lr}
  305bd6:	4647      	mov	r7, r8
  305bd8:	b480      	push	{r7}
  305bda:	1d03      	adds	r3, r0, #4
  305bdc:	b082      	sub	sp, #8
  305bde:	1c04      	adds	r4, r0, #0
  305be0:	1c0d      	adds	r5, r1, #0
  305be2:	1c08      	adds	r0, r1, #0
  305be4:	1c19      	adds	r1, r3, #0
  305be6:	4698      	mov	r8, r3
  305be8:	f7c3 fa3a 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305bec:	2301      	movs	r3, #1
  305bee:	9301      	str	r3, [sp, #4]
  305bf0:	af01      	add	r7, sp, #4
  305bf2:	4e35      	ldr	r6, [pc, #212]	(305cc8 <_ZN4Data13ObjectPlayVFX4readEP11IStreamBase+0xf4>)
  305bf4:	783b      	ldrb	r3, [r7, #0]
  305bf6:	447e      	add	r6, pc
  305bf8:	2b00      	cmp	r3, #0
  305bfa:	d10f      	bne.n	305c1c <_ZN4Data13ObjectPlayVFX4readEP11IStreamBase+0x48>
  305bfc:	4643      	mov	r3, r8
  305bfe:	1de2      	adds	r2, r4, #7
  305c00:	7810      	ldrb	r0, [r2, #0]
  305c02:	7819      	ldrb	r1, [r3, #0]
  305c04:	4041      	eors	r1, r0
  305c06:	7019      	strb	r1, [r3, #0]
  305c08:	7810      	ldrb	r0, [r2, #0]
  305c0a:	4041      	eors	r1, r0
  305c0c:	7011      	strb	r1, [r2, #0]
  305c0e:	7818      	ldrb	r0, [r3, #0]
  305c10:	3a01      	subs	r2, #1
  305c12:	4041      	eors	r1, r0
  305c14:	7019      	strb	r1, [r3, #0]
  305c16:	3301      	adds	r3, #1
  305c18:	4293      	cmp	r3, r2
  305c1a:	d3f1      	bcc.n	305c00 <_ZN4Data13ObjectPlayVFX4readEP11IStreamBase+0x2c>
  305c1c:	2308      	movs	r3, #8
  305c1e:	191b      	adds	r3, r3, r4
  305c20:	1c19      	adds	r1, r3, #0
  305c22:	1c28      	adds	r0, r5, #0
  305c24:	4698      	mov	r8, r3
  305c26:	f7c3 fa1b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305c2a:	2301      	movs	r3, #1
  305c2c:	9301      	str	r3, [sp, #4]
  305c2e:	783b      	ldrb	r3, [r7, #0]
  305c30:	2b00      	cmp	r3, #0
  305c32:	d110      	bne.n	305c56 <_ZN4Data13ObjectPlayVFX4readEP11IStreamBase+0x82>
  305c34:	1c22      	adds	r2, r4, #0
  305c36:	4643      	mov	r3, r8
  305c38:	320b      	adds	r2, #11
  305c3a:	7810      	ldrb	r0, [r2, #0]
  305c3c:	7819      	ldrb	r1, [r3, #0]
  305c3e:	4041      	eors	r1, r0
  305c40:	7019      	strb	r1, [r3, #0]
  305c42:	7810      	ldrb	r0, [r2, #0]
  305c44:	4041      	eors	r1, r0
  305c46:	7011      	strb	r1, [r2, #0]
  305c48:	7818      	ldrb	r0, [r3, #0]
  305c4a:	3a01      	subs	r2, #1
  305c4c:	4041      	eors	r1, r0
  305c4e:	7019      	strb	r1, [r3, #0]
  305c50:	3301      	adds	r3, #1
  305c52:	4293      	cmp	r3, r2
  305c54:	d3f1      	bcc.n	305c3a <_ZN4Data13ObjectPlayVFX4readEP11IStreamBase+0x66>
  305c56:	230c      	movs	r3, #12
  305c58:	191b      	adds	r3, r3, r4
  305c5a:	1c19      	adds	r1, r3, #0
  305c5c:	1c28      	adds	r0, r5, #0
  305c5e:	4698      	mov	r8, r3
  305c60:	f7c3 fa06 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  305c64:	2301      	movs	r3, #1
  305c66:	9301      	str	r3, [sp, #4]
  305c68:	783b      	ldrb	r3, [r7, #0]
  305c6a:	2b00      	cmp	r3, #0
  305c6c:	d110      	bne.n	305c90 <_ZN4Data13ObjectPlayVFX4readEP11IStreamBase+0xbc>
  305c6e:	1c22      	adds	r2, r4, #0
  305c70:	4643      	mov	r3, r8
  305c72:	320f      	adds	r2, #15
  305c74:	7810      	ldrb	r0, [r2, #0]
  305c76:	7819      	ldrb	r1, [r3, #0]
  305c78:	4041      	eors	r1, r0
  305c7a:	7019      	strb	r1, [r3, #0]
  305c7c:	7810      	ldrb	r0, [r2, #0]
  305c7e:	4041      	eors	r1, r0
  305c80:	7011      	strb	r1, [r2, #0]
  305c82:	7818      	ldrb	r0, [r3, #0]
  305c84:	3a01      	subs	r2, #1
  305c86:	4041      	eors	r1, r0
  305c88:	7019      	strb	r1, [r3, #0]
  305c8a:	3301      	adds	r3, #1
  305c8c:	4293      	cmp	r3, r2
  305c8e:	d3f1      	bcc.n	305c74 <_ZN4Data13ObjectPlayVFX4readEP11IStreamBase+0xa0>
  305c90:	6920      	ldr	r0, [r4, #16]
  305c92:	2800      	cmp	r0, #0
  305c94:	d001      	beq.n	305c9a <_ZN4Data13ObjectPlayVFX4readEP11IStreamBase+0xc6>
  305c96:	f77b fbbf 	bl	281418 <_ZdaPv>
  305c9a:	68e0      	ldr	r0, [r4, #12]
  305c9c:	490b      	ldr	r1, [pc, #44]	(305ccc <_ZN4Data13ObjectPlayVFX4readEP11IStreamBase+0xf8>)
  305c9e:	4a0c      	ldr	r2, [pc, #48]	(305cd0 <_ZN4Data13ObjectPlayVFX4readEP11IStreamBase+0xfc>)
  305ca0:	2302      	movs	r3, #2
  305ca2:	1871      	adds	r1, r6, r1
  305ca4:	3001      	adds	r0, #1
  305ca6:	f77b fc3b 	bl	281520 <_Z11CustomAllocjPKcii>
  305caa:	68e2      	ldr	r2, [r4, #12]
  305cac:	1c01      	adds	r1, r0, #0
  305cae:	6120      	str	r0, [r4, #16]
  305cb0:	2300      	movs	r3, #0
  305cb2:	1c28      	adds	r0, r5, #0
  305cb4:	f77b fde8 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  305cb8:	6922      	ldr	r2, [r4, #16]
  305cba:	68e3      	ldr	r3, [r4, #12]
  305cbc:	2100      	movs	r1, #0
  305cbe:	b002      	add	sp, #8
  305cc0:	54d1      	strb	r1, [r2, r3]
  305cc2:	bc04      	pop	{r2}
  305cc4:	4690      	mov	r8, r2
  305cc6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  305cc8:	0036df8e 	.word	0x0036df8e
  305ccc:	fff48c6c 	.word	0xfff48c6c
  305cd0:	000007ab 	.word	0x000007ab
