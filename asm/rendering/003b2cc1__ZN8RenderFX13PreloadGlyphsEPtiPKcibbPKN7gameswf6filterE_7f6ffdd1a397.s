/* _ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE
 * RenderFX::PreloadGlyphs(unsigned short*, int, char const*, int, bool, bool, gameswf::filter const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57486
 * Address: 0x003b2cc1  Size: 0x1e0
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57486
 * Status: analysis listing
 */

003b2cc0 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE>:
  3b2cc0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b2cc2:	465f      	mov	r7, fp
  3b2cc4:	4656      	mov	r6, sl
  3b2cc6:	464d      	mov	r5, r9
  3b2cc8:	4644      	mov	r4, r8
  3b2cca:	b4f0      	push	{r4, r5, r6, r7}
  3b2ccc:	4c72      	ldr	r4, [pc, #456]	(3b2e98 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x1d8>)
  3b2cce:	b09f      	sub	sp, #124
  3b2cd0:	4698      	mov	r8, r3
  3b2cd2:	447c      	add	r4, pc
  3b2cd4:	9403      	str	r4, [sp, #12]
  3b2cd6:	ab28      	add	r3, sp, #160
  3b2cd8:	468b      	mov	fp, r1
  3b2cda:	cb02      	ldmia	r3!, {r1}
  3b2cdc:	4691      	mov	r9, r2
  3b2cde:	9a2b      	ldr	r2, [sp, #172]
  3b2ce0:	781e      	ldrb	r6, [r3, #0]
  3b2ce2:	ab2a      	add	r3, sp, #168
  3b2ce4:	9128      	str	r1, [sp, #160]
  3b2ce6:	781f      	ldrb	r7, [r3, #0]
  3b2ce8:	9903      	ldr	r1, [sp, #12]
  3b2cea:	4b6c      	ldr	r3, [pc, #432]	(3b2e9c <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x1dc>)
  3b2cec:	9206      	str	r2, [sp, #24]
  3b2cee:	1c04      	adds	r4, r0, #0
  3b2cf0:	9307      	str	r3, [sp, #28]
  3b2cf2:	58cb      	ldr	r3, [r1, r3]
  3b2cf4:	2100      	movs	r1, #0
  3b2cf6:	681b      	ldr	r3, [r3, #0]
  3b2cf8:	931d      	str	r3, [sp, #116]
  3b2cfa:	6b85      	ldr	r5, [r0, #56]
  3b2cfc:	2088      	movs	r0, #136
  3b2cfe:	f7c4 fde7 	bl	3778d0 <_ZnwjN3swf7MemHintE>
  3b2d02:	1c29      	adds	r1, r5, #0
  3b2d04:	4682      	mov	sl, r0
  3b2d06:	f01a f9a9 	bl	3cd05c <_ZN7gameswf4fontC1EPNS_6playerE>
  3b2d0a:	4652      	mov	r2, sl
  3b2d0c:	2a00      	cmp	r2, #0
  3b2d0e:	d002      	beq.n	3b2d16 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x56>
  3b2d10:	4650      	mov	r0, sl
  3b2d12:	f7c8 fa89 	bl	37b228 <_ZNK7gameswf11ref_counted7add_refEv>
  3b2d16:	4651      	mov	r1, sl
  3b2d18:	234d      	movs	r3, #77
  3b2d1a:	54ce      	strb	r6, [r1, r3]
  3b2d1c:	ad18      	add	r5, sp, #96
  3b2d1e:	234c      	movs	r3, #76
  3b2d20:	54cf      	strb	r7, [r1, r3]
  3b2d22:	1c28      	adds	r0, r5, #0
  3b2d24:	4641      	mov	r1, r8
  3b2d26:	f7a1 ffbd 	bl	354ca4 <_ZN7gameswf9tu_stringC1EPKc>
  3b2d2a:	4650      	mov	r0, sl
  3b2d2c:	3030      	adds	r0, #48
  3b2d2e:	1c29      	adds	r1, r5, #0
  3b2d30:	f7c4 ffda 	bl	377ce8 <_ZN7gameswf9tu_stringaSERKS0_>
  3b2d34:	2300      	movs	r3, #0
  3b2d36:	56eb      	ldrsb	r3, [r5, r3]
  3b2d38:	3301      	adds	r3, #1
  3b2d3a:	d100      	bne.n	3b2d3e <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x7e>
  3b2d3c:	e09e      	b.n	3b2e7c <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x1bc>
  3b2d3e:	6ba2      	ldr	r2, [r4, #56]
  3b2d40:	23ac      	movs	r3, #172
  3b2d42:	2400      	movs	r4, #0
  3b2d44:	58d6      	ldr	r6, [r2, r3]
  3b2d46:	464a      	mov	r2, r9
  3b2d48:	2a00      	cmp	r2, #0
  3b2d4a:	dd61      	ble.n	3b2e10 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x150>
  3b2d4c:	9c28      	ldr	r4, [sp, #160]
  3b2d4e:	2101      	movs	r1, #1
  3b2d50:	424a      	negs	r2, r1
  3b2d52:	0423      	lsls	r3, r4, #16
  3b2d54:	0c1b      	lsrs	r3, r3, #16
  3b2d56:	9302      	str	r3, [sp, #8]
  3b2d58:	4669      	mov	r1, sp
  3b2d5a:	466b      	mov	r3, sp
  3b2d5c:	2700      	movs	r7, #0
  3b2d5e:	334c      	adds	r3, #76
  3b2d60:	315c      	adds	r1, #92
  3b2d62:	465d      	mov	r5, fp
  3b2d64:	ac0a      	add	r4, sp, #40
  3b2d66:	46b8      	mov	r8, r7
  3b2d68:	4693      	mov	fp, r2
  3b2d6a:	9305      	str	r3, [sp, #20]
  3b2d6c:	9104      	str	r1, [sp, #16]
  3b2d6e:	e013      	b.n	3b2d98 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0xd8>
  3b2d70:	6933      	ldr	r3, [r6, #16]
  3b2d72:	9a05      	ldr	r2, [sp, #20]
  3b2d74:	8c21      	ldrh	r1, [r4, #32]
  3b2d76:	68d8      	ldr	r0, [r3, #12]
  3b2d78:	69a3      	ldr	r3, [r4, #24]
  3b2d7a:	469c      	mov	ip, r3
  3b2d7c:	8ba3      	ldrh	r3, [r4, #28]
  3b2d7e:	9200      	str	r2, [sp, #0]
  3b2d80:	4662      	mov	r2, ip
  3b2d82:	f011 ffe7 	bl	3c4d54 <_ZN7gameswf26bitmap_glyph_texture_cache16get_glyph_regionEtPviRNS_4rectE>
  3b2d86:	6860      	ldr	r0, [r4, #4]
  3b2d88:	2800      	cmp	r0, #0
  3b2d8a:	d001      	beq.n	3b2d90 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0xd0>
  3b2d8c:	f7c8 fc38 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b2d90:	3701      	adds	r7, #1
  3b2d92:	3502      	adds	r5, #2
  3b2d94:	45b9      	cmp	r9, r7
  3b2d96:	dd3a      	ble.n	3b2e0e <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x14e>
  3b2d98:	2288      	movs	r2, #136
  3b2d9a:	4643      	mov	r3, r8
  3b2d9c:	05d2      	lsls	r2, r2, #23
  3b2d9e:	6022      	str	r2, [r4, #0]
  3b2da0:	6063      	str	r3, [r4, #4]
  3b2da2:	61a3      	str	r3, [r4, #24]
  3b2da4:	4659      	mov	r1, fp
  3b2da6:	2300      	movs	r3, #0
  3b2da8:	2222      	movs	r2, #34
  3b2daa:	83e1      	strh	r1, [r4, #30]
  3b2dac:	54a3      	strb	r3, [r4, r2]
  3b2dae:	4669      	mov	r1, sp
  3b2db0:	2208      	movs	r2, #8
  3b2db2:	5a51      	ldrh	r1, [r2, r1]
  3b2db4:	4650      	mov	r0, sl
  3b2db6:	83a1      	strh	r1, [r4, #28]
  3b2db8:	882a      	ldrh	r2, [r5, #0]
  3b2dba:	1c21      	adds	r1, r4, #0
  3b2dbc:	8422      	strh	r2, [r4, #32]
  3b2dbe:	9b28      	ldr	r3, [sp, #160]
  3b2dc0:	f01a fc52 	bl	3cd668 <_ZNK7gameswf4font9get_glyphEPNS_5glyphEti>
  3b2dc4:	2800      	cmp	r0, #0
  3b2dc6:	d0de      	beq.n	3b2d86 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0xc6>
  3b2dc8:	68f3      	ldr	r3, [r6, #12]
  3b2dca:	695b      	ldr	r3, [r3, #20]
  3b2dcc:	2b00      	cmp	r3, #0
  3b2dce:	d031      	beq.n	3b2e34 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x174>
  3b2dd0:	6862      	ldr	r2, [r4, #4]
  3b2dd2:	6b5b      	ldr	r3, [r3, #52]
  3b2dd4:	429a      	cmp	r2, r3
  3b2dd6:	d1cb      	bne.n	3b2d70 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0xb0>
  3b2dd8:	9a04      	ldr	r2, [sp, #16]
  3b2dda:	9906      	ldr	r1, [sp, #24]
  3b2ddc:	4643      	mov	r3, r8
  3b2dde:	7013      	strb	r3, [r2, #0]
  3b2de0:	7053      	strb	r3, [r2, #1]
  3b2de2:	7093      	strb	r3, [r2, #2]
  3b2de4:	2900      	cmp	r1, #0
  3b2de6:	d004      	beq.n	3b2df2 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x132>
  3b2de8:	680b      	ldr	r3, [r1, #0]
  3b2dea:	2b02      	cmp	r3, #2
  3b2dec:	d027      	beq.n	3b2e3e <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x17e>
  3b2dee:	2b01      	cmp	r3, #1
  3b2df0:	d937      	bls.n	3b2e62 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x1a2>
  3b2df2:	68f3      	ldr	r3, [r6, #12]
  3b2df4:	9a04      	ldr	r2, [sp, #16]
  3b2df6:	8c21      	ldrh	r1, [r4, #32]
  3b2df8:	6958      	ldr	r0, [r3, #20]
  3b2dfa:	69a3      	ldr	r3, [r4, #24]
  3b2dfc:	469c      	mov	ip, r3
  3b2dfe:	8ba3      	ldrh	r3, [r4, #28]
  3b2e00:	9200      	str	r2, [sp, #0]
  3b2e02:	9a05      	ldr	r2, [sp, #20]
  3b2e04:	9201      	str	r2, [sp, #4]
  3b2e06:	4662      	mov	r2, ip
  3b2e08:	f01c f81a 	bl	3cee40 <_ZN7gameswf19glyph_texture_cache16get_glyph_regionEtPviRNS0_11filter_infoERNS_4rectE>
  3b2e0c:	e7bb      	b.n	3b2d86 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0xc6>
  3b2e0e:	464c      	mov	r4, r9
  3b2e10:	4650      	mov	r0, sl
  3b2e12:	f7c8 fbf5 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b2e16:	1c20      	adds	r0, r4, #0
  3b2e18:	9907      	ldr	r1, [sp, #28]
  3b2e1a:	9c03      	ldr	r4, [sp, #12]
  3b2e1c:	9a1d      	ldr	r2, [sp, #116]
  3b2e1e:	5863      	ldr	r3, [r4, r1]
  3b2e20:	681b      	ldr	r3, [r3, #0]
  3b2e22:	429a      	cmp	r2, r3
  3b2e24:	d135      	bne.n	3b2e92 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x1d2>
  3b2e26:	b01f      	add	sp, #124
  3b2e28:	bc3c      	pop	{r2, r3, r4, r5}
  3b2e2a:	4690      	mov	r8, r2
  3b2e2c:	4699      	mov	r9, r3
  3b2e2e:	46a2      	mov	sl, r4
  3b2e30:	46ab      	mov	fp, r5
  3b2e32:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b2e34:	6932      	ldr	r2, [r6, #16]
  3b2e36:	68d2      	ldr	r2, [r2, #12]
  3b2e38:	2a00      	cmp	r2, #0
  3b2e3a:	d1c9      	bne.n	3b2dd0 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x110>
  3b2e3c:	e7a3      	b.n	3b2d86 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0xc6>
  3b2e3e:	6a0a      	ldr	r2, [r1, #32]
  3b2e40:	9209      	str	r2, [sp, #36]
  3b2e42:	6a4b      	ldr	r3, [r1, #36]
  3b2e44:	1c10      	adds	r0, r2, #0
  3b2e46:	1c19      	adds	r1, r3, #0
  3b2e48:	9308      	str	r3, [sp, #32]
  3b2e4a:	f6cb ecf6 	blx	27e838 <_stack+0x1fe838>
  3b2e4e:	2800      	cmp	r0, #0
  3b2e50:	d019      	beq.n	3b2e86 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x1c6>
  3b2e52:	9809      	ldr	r0, [sp, #36]
  3b2e54:	f7c3 efea 	blx	376e2c <__aeabi_f2uiz>
  3b2e58:	0603      	lsls	r3, r0, #24
  3b2e5a:	0e1b      	lsrs	r3, r3, #24
  3b2e5c:	9904      	ldr	r1, [sp, #16]
  3b2e5e:	700b      	strb	r3, [r1, #0]
  3b2e60:	e7c7      	b.n	3b2df2 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x132>
  3b2e62:	9a06      	ldr	r2, [sp, #24]
  3b2e64:	6a10      	ldr	r0, [r2, #32]
  3b2e66:	f7c3 efe2 	blx	376e2c <__aeabi_f2uiz>
  3b2e6a:	9b04      	ldr	r3, [sp, #16]
  3b2e6c:	9906      	ldr	r1, [sp, #24]
  3b2e6e:	7058      	strb	r0, [r3, #1]
  3b2e70:	6a48      	ldr	r0, [r1, #36]
  3b2e72:	f7c3 efdc 	blx	376e2c <__aeabi_f2uiz>
  3b2e76:	9a04      	ldr	r2, [sp, #16]
  3b2e78:	7090      	strb	r0, [r2, #2]
  3b2e7a:	e7ba      	b.n	3b2df2 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x132>
  3b2e7c:	68e8      	ldr	r0, [r5, #12]
  3b2e7e:	68a9      	ldr	r1, [r5, #8]
  3b2e80:	f7c4 fcf0 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b2e84:	e75b      	b.n	3b2d3e <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x7e>
  3b2e86:	9808      	ldr	r0, [sp, #32]
  3b2e88:	f7c3 efd0 	blx	376e2c <__aeabi_f2uiz>
  3b2e8c:	0603      	lsls	r3, r0, #24
  3b2e8e:	0e1b      	lsrs	r3, r3, #24
  3b2e90:	e7e4      	b.n	3b2e5c <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE+0x19c>
  3b2e92:	f6cb ecde 	blx	27e850 <_stack+0x1fe850>
  3b2e96:	46c0      	nop			(mov r8, r8)
  3b2e98:	002c0eb2 	.word	0x002c0eb2
  3b2e9c:	00002ec8 	.word	0x00002ec8
