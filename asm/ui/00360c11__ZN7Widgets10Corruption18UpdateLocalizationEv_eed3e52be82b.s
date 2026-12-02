/* _ZN7Widgets10Corruption18UpdateLocalizationEv
 * Widgets::Corruption::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62829
 * Address: 0x00360c11  Size: 0x1f8
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62829
 * Status: analysis listing
 */

00360c10 <_ZN7Widgets10Corruption18UpdateLocalizationEv>:
  360c10:	b5f0      	push	{r4, r5, r6, r7, lr}
  360c12:	465f      	mov	r7, fp
  360c14:	4656      	mov	r6, sl
  360c16:	464d      	mov	r5, r9
  360c18:	4644      	mov	r4, r8
  360c1a:	b4f0      	push	{r4, r5, r6, r7}
  360c1c:	b085      	sub	sp, #20
  360c1e:	1c04      	adds	r4, r0, #0
  360c20:	f721 fbf2 	bl	282408 <_ZN11Application11GetInstanceEv>
  360c24:	4d63      	ldr	r5, [pc, #396]	(360db4 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1a4>)
  360c26:	4b64      	ldr	r3, [pc, #400]	(360db8 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1a8>)
  360c28:	4964      	ldr	r1, [pc, #400]	(360dbc <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1ac>)
  360c2a:	447d      	add	r5, pc
  360c2c:	58c6      	ldr	r6, [r0, r3]
  360c2e:	1869      	adds	r1, r5, r1
  360c30:	2300      	movs	r3, #0
  360c32:	68a0      	ldr	r0, [r4, #8]
  360c34:	6962      	ldr	r2, [r4, #20]
  360c36:	f050 fe65 	bl	3b1904 <_ZN8RenderFX9GotoFrameEPKcib>
  360c3a:	6962      	ldr	r2, [r4, #20]
  360c3c:	4f60      	ldr	r7, [pc, #384]	(360dc0 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1b0>)
  360c3e:	68a0      	ldr	r0, [r4, #8]
  360c40:	1e53      	subs	r3, r2, #1
  360c42:	419a      	sbcs	r2, r3
  360c44:	19e9      	adds	r1, r5, r7
  360c46:	f050 fe75 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  360c4a:	4b5e      	ldr	r3, [pc, #376]	(360dc4 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1b4>)
  360c4c:	6962      	ldr	r2, [r4, #20]
  360c4e:	68a0      	ldr	r0, [r4, #8]
  360c50:	18e9      	adds	r1, r5, r3
  360c52:	4698      	mov	r8, r3
  360c54:	1e53      	subs	r3, r2, #1
  360c56:	419a      	sbcs	r2, r3
  360c58:	f050 fe6c 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  360c5c:	4b5a      	ldr	r3, [pc, #360]	(360dc8 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1b8>)
  360c5e:	6962      	ldr	r2, [r4, #20]
  360c60:	68a0      	ldr	r0, [r4, #8]
  360c62:	18e9      	adds	r1, r5, r3
  360c64:	4699      	mov	r9, r3
  360c66:	1e53      	subs	r3, r2, #1
  360c68:	419a      	sbcs	r2, r3
  360c6a:	f050 fe63 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  360c6e:	4b57      	ldr	r3, [pc, #348]	(360dcc <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1bc>)
  360c70:	68a0      	ldr	r0, [r4, #8]
  360c72:	9303      	str	r3, [sp, #12]
  360c74:	6962      	ldr	r2, [r4, #20]
  360c76:	18e9      	adds	r1, r5, r3
  360c78:	1e53      	subs	r3, r2, #1
  360c7a:	419a      	sbcs	r2, r3
  360c7c:	f050 fe5a 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  360c80:	4b53      	ldr	r3, [pc, #332]	(360dd0 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1c0>)
  360c82:	6962      	ldr	r2, [r4, #20]
  360c84:	68a0      	ldr	r0, [r4, #8]
  360c86:	18e9      	adds	r1, r5, r3
  360c88:	469b      	mov	fp, r3
  360c8a:	1e53      	subs	r3, r2, #1
  360c8c:	419a      	sbcs	r2, r3
  360c8e:	f050 fe51 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  360c92:	4b50      	ldr	r3, [pc, #320]	(360dd4 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1c4>)
  360c94:	6962      	ldr	r2, [r4, #20]
  360c96:	68a0      	ldr	r0, [r4, #8]
  360c98:	18e9      	adds	r1, r5, r3
  360c9a:	469a      	mov	sl, r3
  360c9c:	1e53      	subs	r3, r2, #1
  360c9e:	419a      	sbcs	r2, r3
  360ca0:	f052 fd42 	bl	3b3728 <_ZN8RenderFX10SetEnabledEPKcb>
  360ca4:	68a0      	ldr	r0, [r4, #8]
  360ca6:	494c      	ldr	r1, [pc, #304]	(360dd8 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1c8>)
  360ca8:	9001      	str	r0, [sp, #4]
  360caa:	1c30      	adds	r0, r6, #0
  360cac:	f005 fe60 	bl	366970 <_ZNK13StringManager9getStringEi>
  360cb0:	494a      	ldr	r1, [pc, #296]	(360ddc <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1cc>)
  360cb2:	1c02      	adds	r2, r0, #0
  360cb4:	2301      	movs	r3, #1
  360cb6:	1869      	adds	r1, r5, r1
  360cb8:	9801      	ldr	r0, [sp, #4]
  360cba:	f050 fe8d 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  360cbe:	4b48      	ldr	r3, [pc, #288]	(360de0 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1d0>)
  360cc0:	68a0      	ldr	r0, [r4, #8]
  360cc2:	18eb      	adds	r3, r5, r3
  360cc4:	9301      	str	r3, [sp, #4]
  360cc6:	6962      	ldr	r2, [r4, #20]
  360cc8:	9901      	ldr	r1, [sp, #4]
  360cca:	4253      	negs	r3, r2
  360ccc:	415a      	adcs	r2, r3
  360cce:	f050 fe31 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  360cd2:	6963      	ldr	r3, [r4, #20]
  360cd4:	2b00      	cmp	r3, #0
  360cd6:	d05b      	beq.n	360d90 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x180>
  360cd8:	4b42      	ldr	r3, [pc, #264]	(360de4 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1d4>)
  360cda:	58eb      	ldr	r3, [r5, r3]
  360cdc:	681b      	ldr	r3, [r3, #0]
  360cde:	1c18      	adds	r0, r3, #0
  360ce0:	9302      	str	r3, [sp, #8]
  360ce2:	f7c6 fcc9 	bl	327678 <_ZNK6Player15isRichAsCroesusEv>
  360ce6:	2301      	movs	r3, #1
  360ce8:	9301      	str	r3, [sp, #4]
  360cea:	2800      	cmp	r0, #0
  360cec:	d046      	beq.n	360d7c <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x16c>
  360cee:	68a3      	ldr	r3, [r4, #8]
  360cf0:	493d      	ldr	r1, [pc, #244]	(360de8 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1d8>)
  360cf2:	1c30      	adds	r0, r6, #0
  360cf4:	9302      	str	r3, [sp, #8]
  360cf6:	f005 fe3b 	bl	366970 <_ZNK13StringManager9getStringEi>
  360cfa:	19e9      	adds	r1, r5, r7
  360cfc:	1c02      	adds	r2, r0, #0
  360cfe:	2301      	movs	r3, #1
  360d00:	9802      	ldr	r0, [sp, #8]
  360d02:	f050 fe69 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  360d06:	4a39      	ldr	r2, [pc, #228]	(360dec <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1dc>)
  360d08:	4643      	mov	r3, r8
  360d0a:	68a0      	ldr	r0, [r4, #8]
  360d0c:	18e9      	adds	r1, r5, r3
  360d0e:	18aa      	adds	r2, r5, r2
  360d10:	2301      	movs	r3, #1
  360d12:	f050 fe61 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  360d16:	4653      	mov	r3, sl
  360d18:	18e9      	adds	r1, r5, r3
  360d1a:	68a0      	ldr	r0, [r4, #8]
  360d1c:	9a01      	ldr	r2, [sp, #4]
  360d1e:	f052 fd03 	bl	3b3728 <_ZN8RenderFX10SetEnabledEPKcb>
  360d22:	4933      	ldr	r1, [pc, #204]	(360df0 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1e0>)
  360d24:	1c30      	adds	r0, r6, #0
  360d26:	68a7      	ldr	r7, [r4, #8]
  360d28:	f005 fe22 	bl	366970 <_ZNK13StringManager9getStringEi>
  360d2c:	1c02      	adds	r2, r0, #0
  360d2e:	4648      	mov	r0, r9
  360d30:	1829      	adds	r1, r5, r0
  360d32:	2301      	movs	r3, #1
  360d34:	1c38      	adds	r0, r7, #0
  360d36:	f050 fe4f 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  360d3a:	492e      	ldr	r1, [pc, #184]	(360df4 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1e4>)
  360d3c:	1c30      	adds	r0, r6, #0
  360d3e:	68a7      	ldr	r7, [r4, #8]
  360d40:	f005 fe16 	bl	366970 <_ZNK13StringManager9getStringEi>
  360d44:	465b      	mov	r3, fp
  360d46:	1c02      	adds	r2, r0, #0
  360d48:	18e9      	adds	r1, r5, r3
  360d4a:	1c38      	adds	r0, r7, #0
  360d4c:	2301      	movs	r3, #1
  360d4e:	f050 fe43 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  360d52:	4929      	ldr	r1, [pc, #164]	(360df8 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1e8>)
  360d54:	2201      	movs	r2, #1
  360d56:	2301      	movs	r3, #1
  360d58:	1c30      	adds	r0, r6, #0
  360d5a:	68a4      	ldr	r4, [r4, #8]
  360d5c:	f005 f90c 	bl	365f78 <_ZNK13StringManager12formatAmountEibb>
  360d60:	1c02      	adds	r2, r0, #0
  360d62:	9803      	ldr	r0, [sp, #12]
  360d64:	2301      	movs	r3, #1
  360d66:	1829      	adds	r1, r5, r0
  360d68:	1c20      	adds	r0, r4, #0
  360d6a:	f050 fe35 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  360d6e:	b005      	add	sp, #20
  360d70:	bc3c      	pop	{r2, r3, r4, r5}
  360d72:	4690      	mov	r8, r2
  360d74:	4699      	mov	r9, r3
  360d76:	46a2      	mov	sl, r4
  360d78:	46ab      	mov	fp, r5
  360d7a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  360d7c:	4a1f      	ldr	r2, [pc, #124]	(360dfc <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1ec>)
  360d7e:	9802      	ldr	r0, [sp, #8]
  360d80:	5881      	ldr	r1, [r0, r2]
  360d82:	4a1f      	ldr	r2, [pc, #124]	(360e00 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1f0>)
  360d84:	4291      	cmp	r1, r2
  360d86:	dd0f      	ble.n	360da8 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x198>
  360d88:	061b      	lsls	r3, r3, #24
  360d8a:	0e1b      	lsrs	r3, r3, #24
  360d8c:	9301      	str	r3, [sp, #4]
  360d8e:	e7ae      	b.n	360cee <_ZN7Widgets10Corruption18UpdateLocalizationEv+0xde>
  360d90:	1c30      	adds	r0, r6, #0
  360d92:	491c      	ldr	r1, [pc, #112]	(360e04 <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x1f4>)
  360d94:	68a4      	ldr	r4, [r4, #8]
  360d96:	f005 fdeb 	bl	366970 <_ZNK13StringManager9getStringEi>
  360d9a:	9901      	ldr	r1, [sp, #4]
  360d9c:	1c02      	adds	r2, r0, #0
  360d9e:	2301      	movs	r3, #1
  360da0:	1c20      	adds	r0, r4, #0
  360da2:	f050 fe19 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  360da6:	e7e2      	b.n	360d6e <_ZN7Widgets10Corruption18UpdateLocalizationEv+0x15e>
  360da8:	2300      	movs	r3, #0
  360daa:	061b      	lsls	r3, r3, #24
  360dac:	0e1b      	lsrs	r3, r3, #24
  360dae:	9301      	str	r3, [sp, #4]
  360db0:	e79d      	b.n	360cee <_ZN7Widgets10Corruption18UpdateLocalizationEv+0xde>
  360db2:	46c0      	nop			(mov r8, r8)
  360db4:	00312f5a 	.word	0x00312f5a
  360db8:	000179e0 	.word	0x000179e0
  360dbc:	fff50830 	.word	0xfff50830
  360dc0:	fff50848 	.word	0xfff50848
  360dc4:	fff50864 	.word	0xfff50864
  360dc8:	fff50880 	.word	0xfff50880
  360dcc:	fff5089c 	.word	0xfff5089c
  360dd0:	fff508b8 	.word	0xfff508b8
  360dd4:	fff508d8 	.word	0xfff508d8
  360dd8:	0000105a 	.word	0x0000105a
  360ddc:	fff508f4 	.word	0xfff508f4
  360de0:	fff50918 	.word	0xfff50918
  360de4:	00002844 	.word	0x00002844
  360de8:	00001056 	.word	0x00001056
  360dec:	fff6d1f8 	.word	0xfff6d1f8
  360df0:	00001058 	.word	0x00001058
  360df4:	00001059 	.word	0x00001059
  360df8:	00001388 	.word	0x00001388
  360dfc:	0000074c 	.word	0x0000074c
  360e00:	00001387 	.word	0x00001387
  360e04:	00001057 	.word	0x00001057
