/* _ZN11MenuManager8tearDownEv
 * MenuManager::tearDown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56867
 * Address: 0x00356bd9  Size: 0x1f8
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56867
 * Status: analysis listing
 */

00356bd8 <_ZN11MenuManager8tearDownEv>:
  356bd8:	b5f0      	push	{r4, r5, r6, r7, lr}
  356bda:	465f      	mov	r7, fp
  356bdc:	4656      	mov	r6, sl
  356bde:	464d      	mov	r5, r9
  356be0:	4644      	mov	r4, r8
  356be2:	b4f0      	push	{r4, r5, r6, r7}
  356be4:	4976      	ldr	r1, [pc, #472]	(356dc0 <_ZN11MenuManager8tearDownEv+0x1e8>)
  356be6:	4f77      	ldr	r7, [pc, #476]	(356dc4 <_ZN11MenuManager8tearDownEv+0x1ec>)
  356be8:	4682      	mov	sl, r0
  356bea:	4689      	mov	r9, r1
  356bec:	44f9      	add	r9, pc
  356bee:	464a      	mov	r2, r9
  356bf0:	59d3      	ldr	r3, [r2, r7]
  356bf2:	b083      	sub	sp, #12
  356bf4:	6818      	ldr	r0, [r3, #0]
  356bf6:	2800      	cmp	r0, #0
  356bf8:	d01f      	beq.n	356c3a <_ZN11MenuManager8tearDownEv+0x62>
  356bfa:	6803      	ldr	r3, [r0, #0]
  356bfc:	2b00      	cmp	r3, #0
  356bfe:	d016      	beq.n	356c2e <_ZN11MenuManager8tearDownEv+0x56>
  356c00:	2404      	movs	r4, #4
  356c02:	2600      	movs	r6, #0
  356c04:	e001      	b.n	356c0a <_ZN11MenuManager8tearDownEv+0x32>
  356c06:	1c26      	adds	r6, r4, #0
  356c08:	1c14      	adds	r4, r2, #0
  356c0a:	6818      	ldr	r0, [r3, #0]
  356c0c:	2800      	cmp	r0, #0
  356c0e:	d001      	beq.n	356c14 <_ZN11MenuManager8tearDownEv+0x3c>
  356c10:	f72a fc02 	bl	281418 <_ZdaPv>
  356c14:	464b      	mov	r3, r9
  356c16:	59dd      	ldr	r5, [r3, r7]
  356c18:	682b      	ldr	r3, [r5, #0]
  356c1a:	5998      	ldr	r0, [r3, r6]
  356c1c:	f72a fc02 	bl	281424 <_ZdlPv>
  356c20:	6828      	ldr	r0, [r5, #0]
  356c22:	1d22      	adds	r2, r4, #4
  356c24:	5903      	ldr	r3, [r0, r4]
  356c26:	2b00      	cmp	r3, #0
  356c28:	d1ed      	bne.n	356c06 <_ZN11MenuManager8tearDownEv+0x2e>
  356c2a:	2800      	cmp	r0, #0
  356c2c:	d001      	beq.n	356c32 <_ZN11MenuManager8tearDownEv+0x5a>
  356c2e:	f72a fbf3 	bl	281418 <_ZdaPv>
  356c32:	4649      	mov	r1, r9
  356c34:	59cb      	ldr	r3, [r1, r7]
  356c36:	2200      	movs	r2, #0
  356c38:	601a      	str	r2, [r3, #0]
  356c3a:	4a63      	ldr	r2, [pc, #396]	(356dc8 <_ZN11MenuManager8tearDownEv+0x1f0>)
  356c3c:	1c15      	adds	r5, r2, #0
  356c3e:	444d      	add	r5, r9
  356c40:	682b      	ldr	r3, [r5, #0]
  356c42:	9201      	str	r2, [sp, #4]
  356c44:	2b00      	cmp	r3, #0
  356c46:	dc00      	bgt.n	356c4a <_ZN11MenuManager8tearDownEv+0x72>
  356c48:	e0a9      	b.n	356d9e <_ZN11MenuManager8tearDownEv+0x1c6>
  356c4a:	4a60      	ldr	r2, [pc, #384]	(356dcc <_ZN11MenuManager8tearDownEv+0x1f4>)
  356c4c:	2700      	movs	r7, #0
  356c4e:	46bb      	mov	fp, r7
  356c50:	1c16      	adds	r6, r2, #0
  356c52:	9200      	str	r2, [sp, #0]
  356c54:	444e      	add	r6, r9
  356c56:	686c      	ldr	r4, [r5, #4]
  356c58:	00b9      	lsls	r1, r7, #2
  356c5a:	4688      	mov	r8, r1
  356c5c:	4444      	add	r4, r8
  356c5e:	6820      	ldr	r0, [r4, #0]
  356c60:	2800      	cmp	r0, #0
  356c62:	d001      	beq.n	356c68 <_ZN11MenuManager8tearDownEv+0x90>
  356c64:	f72a fbd8 	bl	281418 <_ZdaPv>
  356c68:	465a      	mov	r2, fp
  356c6a:	6022      	str	r2, [r4, #0]
  356c6c:	6e73      	ldr	r3, [r6, #100]
  356c6e:	4641      	mov	r1, r8
  356c70:	585b      	ldr	r3, [r3, r1]
  356c72:	2b00      	cmp	r3, #0
  356c74:	d006      	beq.n	356c84 <_ZN11MenuManager8tearDownEv+0xac>
  356c76:	f72b fbdb 	bl	282430 <_Z17GetTextureManagerv>
  356c7a:	6e73      	ldr	r3, [r6, #100]
  356c7c:	4642      	mov	r2, r8
  356c7e:	5899      	ldr	r1, [r3, r2]
  356c80:	f763 fffa 	bl	2bac78 <_ZN6glitch5video15CTextureManager13removeTextureEPNS0_8ITextureE>
  356c84:	682b      	ldr	r3, [r5, #0]
  356c86:	3701      	adds	r7, #1
  356c88:	42bb      	cmp	r3, r7
  356c8a:	dce4      	bgt.n	356c56 <_ZN11MenuManager8tearDownEv+0x7e>
  356c8c:	9900      	ldr	r1, [sp, #0]
  356c8e:	1c0b      	adds	r3, r1, #0
  356c90:	444b      	add	r3, r9
  356c92:	6e58      	ldr	r0, [r3, #100]
  356c94:	2800      	cmp	r0, #0
  356c96:	d001      	beq.n	356c9c <_ZN11MenuManager8tearDownEv+0xc4>
  356c98:	f72a fbbe 	bl	281418 <_ZdaPv>
  356c9c:	9a00      	ldr	r2, [sp, #0]
  356c9e:	9901      	ldr	r1, [sp, #4]
  356ca0:	1c13      	adds	r3, r2, #0
  356ca2:	444b      	add	r3, r9
  356ca4:	2200      	movs	r2, #0
  356ca6:	665a      	str	r2, [r3, #100]
  356ca8:	1c0b      	adds	r3, r1, #0
  356caa:	444b      	add	r3, r9
  356cac:	6858      	ldr	r0, [r3, #4]
  356cae:	2800      	cmp	r0, #0
  356cb0:	d001      	beq.n	356cb6 <_ZN11MenuManager8tearDownEv+0xde>
  356cb2:	f72a fbb1 	bl	281418 <_ZdaPv>
  356cb6:	9a01      	ldr	r2, [sp, #4]
  356cb8:	4651      	mov	r1, sl
  356cba:	27f6      	movs	r7, #246
  356cbc:	1c13      	adds	r3, r2, #0
  356cbe:	444b      	add	r3, r9
  356cc0:	2200      	movs	r2, #0
  356cc2:	605a      	str	r2, [r3, #4]
  356cc4:	23b4      	movs	r3, #180
  356cc6:	58c8      	ldr	r0, [r1, r3]
  356cc8:	f7fd fddc 	bl	354884 <_ZN8MyMenuFX11ClearStatesEv>
  356ccc:	007f      	lsls	r7, r7, #1
  356cce:	4652      	mov	r2, sl
  356cd0:	59d3      	ldr	r3, [r2, r7]
  356cd2:	2b00      	cmp	r3, #0
  356cd4:	dd66      	ble.n	356da4 <_ZN11MenuManager8tearDownEv+0x1cc>
  356cd6:	26f4      	movs	r6, #244
  356cd8:	2400      	movs	r4, #0
  356cda:	0076      	lsls	r6, r6, #1
  356cdc:	4651      	mov	r1, sl
  356cde:	598b      	ldr	r3, [r1, r6]
  356ce0:	00a2      	lsls	r2, r4, #2
  356ce2:	58d5      	ldr	r5, [r2, r3]
  356ce4:	2d00      	cmp	r5, #0
  356ce6:	d005      	beq.n	356cf4 <_ZN11MenuManager8tearDownEv+0x11c>
  356ce8:	1c28      	adds	r0, r5, #0
  356cea:	f007 f98b 	bl	35e004 <_ZN10MenuWidgetD1Ev>
  356cee:	1c28      	adds	r0, r5, #0
  356cf0:	f72a fb98 	bl	281424 <_ZdlPv>
  356cf4:	4652      	mov	r2, sl
  356cf6:	59d3      	ldr	r3, [r2, r7]
  356cf8:	3401      	adds	r4, #1
  356cfa:	429c      	cmp	r4, r3
  356cfc:	dbee      	blt.n	356cdc <_ZN11MenuManager8tearDownEv+0x104>
  356cfe:	4650      	mov	r0, sl
  356d00:	30e9      	adds	r0, #233
  356d02:	30ff      	adds	r0, #255
  356d04:	2b00      	cmp	r3, #0
  356d06:	dd50      	ble.n	356daa <_ZN11MenuManager8tearDownEv+0x1d2>
  356d08:	23f6      	movs	r3, #246
  356d0a:	005b      	lsls	r3, r3, #1
  356d0c:	4651      	mov	r1, sl
  356d0e:	2200      	movs	r2, #0
  356d10:	50ca      	str	r2, [r1, r3]
  356d12:	23b4      	movs	r3, #180
  356d14:	58c8      	ldr	r0, [r1, r3]
  356d16:	2800      	cmp	r0, #0
  356d18:	d002      	beq.n	356d20 <_ZN11MenuManager8tearDownEv+0x148>
  356d1a:	6803      	ldr	r3, [r0, #0]
  356d1c:	685b      	ldr	r3, [r3, #4]
  356d1e:	4798      	blx	r3
  356d20:	2200      	movs	r2, #0
  356d22:	23b4      	movs	r3, #180
  356d24:	4651      	mov	r1, sl
  356d26:	50ca      	str	r2, [r1, r3]
  356d28:	f05a ff74 	bl	3b1c14 <_ZN8RenderFX8FinalizeEv>
  356d2c:	9a00      	ldr	r2, [sp, #0]
  356d2e:	1c16      	adds	r6, r2, #0
  356d30:	444e      	add	r6, r9
  356d32:	6df3      	ldr	r3, [r6, #92]
  356d34:	6db5      	ldr	r5, [r6, #88]
  356d36:	1b5a      	subs	r2, r3, r5
  356d38:	1092      	asrs	r2, r2, #2
  356d3a:	2a00      	cmp	r2, #0
  356d3c:	d010      	beq.n	356d60 <_ZN11MenuManager8tearDownEv+0x188>
  356d3e:	2700      	movs	r7, #0
  356d40:	2400      	movs	r4, #0
  356d42:	f72b fb75 	bl	282430 <_Z17GetTextureManagerv>
  356d46:	6db1      	ldr	r1, [r6, #88]
  356d48:	00bf      	lsls	r7, r7, #2
  356d4a:	3401      	adds	r4, #1
  356d4c:	19c9      	adds	r1, r1, r7
  356d4e:	f763 ffcd 	bl	2bacec <_ZN6glitch5video15CTextureManager13removeTextureERN5boost13intrusive_ptrINS0_8ITextureEEE>
  356d52:	6df3      	ldr	r3, [r6, #92]
  356d54:	6db5      	ldr	r5, [r6, #88]
  356d56:	1c27      	adds	r7, r4, #0
  356d58:	1b5a      	subs	r2, r3, r5
  356d5a:	1092      	asrs	r2, r2, #2
  356d5c:	42a2      	cmp	r2, r4
  356d5e:	d8f0      	bhi.n	356d42 <_ZN11MenuManager8tearDownEv+0x16a>
  356d60:	42ab      	cmp	r3, r5
  356d62:	d012      	beq.n	356d8a <_ZN11MenuManager8tearDownEv+0x1b2>
  356d64:	9900      	ldr	r1, [sp, #0]
  356d66:	1c0b      	adds	r3, r1, #0
  356d68:	444b      	add	r3, r9
  356d6a:	6dde      	ldr	r6, [r3, #92]
  356d6c:	42b5      	cmp	r5, r6
  356d6e:	d008      	beq.n	356d82 <_ZN11MenuManager8tearDownEv+0x1aa>
  356d70:	1c2c      	adds	r4, r5, #0
  356d72:	6820      	ldr	r0, [r4, #0]
  356d74:	2800      	cmp	r0, #0
  356d76:	d001      	beq.n	356d7c <_ZN11MenuManager8tearDownEv+0x1a4>
  356d78:	f72b f9b8 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  356d7c:	3404      	adds	r4, #4
  356d7e:	42a6      	cmp	r6, r4
  356d80:	d1f7      	bne.n	356d72 <_ZN11MenuManager8tearDownEv+0x19a>
  356d82:	9a00      	ldr	r2, [sp, #0]
  356d84:	1c13      	adds	r3, r2, #0
  356d86:	444b      	add	r3, r9
  356d88:	65dd      	str	r5, [r3, #92]
  356d8a:	4650      	mov	r0, sl
  356d8c:	f001 f94a 	bl	358024 <_ZN11MenuManager10cleanupMapEv>
  356d90:	b003      	add	sp, #12
  356d92:	bc3c      	pop	{r2, r3, r4, r5}
  356d94:	4690      	mov	r8, r2
  356d96:	4699      	mov	r9, r3
  356d98:	46a2      	mov	sl, r4
  356d9a:	46ab      	mov	fp, r5
  356d9c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  356d9e:	490b      	ldr	r1, [pc, #44]	(356dcc <_ZN11MenuManager8tearDownEv+0x1f4>)
  356da0:	9100      	str	r1, [sp, #0]
  356da2:	e773      	b.n	356c8c <_ZN11MenuManager8tearDownEv+0xb4>
  356da4:	4650      	mov	r0, sl
  356da6:	30e9      	adds	r0, #233
  356da8:	30ff      	adds	r0, #255
  356daa:	2b00      	cmp	r3, #0
  356dac:	daac      	bge.n	356d08 <_ZN11MenuManager8tearDownEv+0x130>
  356dae:	009a      	lsls	r2, r3, #2
  356db0:	2400      	movs	r4, #0
  356db2:	6801      	ldr	r1, [r0, #0]
  356db4:	3301      	adds	r3, #1
  356db6:	508c      	str	r4, [r1, r2]
  356db8:	3204      	adds	r2, #4
  356dba:	2b00      	cmp	r3, #0
  356dbc:	d1f9      	bne.n	356db2 <_ZN11MenuManager8tearDownEv+0x1da>
  356dbe:	e7a3      	b.n	356d08 <_ZN11MenuManager8tearDownEv+0x130>
  356dc0:	0031cf98 	.word	0x0031cf98
  356dc4:	000032a0 	.word	0x000032a0
  356dc8:	004343b4 	.word	0x004343b4
  356dcc:	00434db4 	.word	0x00434db4
