/* _ZN7Widgets4Shop18UpdateLocalizationEv
 * Widgets::Shop::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56742
 * Address: 0x00360e09  Size: 0x150
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56742
 * Status: analysis listing
 */

00360e08 <_ZN7Widgets4Shop18UpdateLocalizationEv>:
  360e08:	b5f0      	push	{r4, r5, r6, r7, lr}
  360e0a:	465f      	mov	r7, fp
  360e0c:	4656      	mov	r6, sl
  360e0e:	464d      	mov	r5, r9
  360e10:	4644      	mov	r4, r8
  360e12:	b4f0      	push	{r4, r5, r6, r7}
  360e14:	4948      	ldr	r1, [pc, #288]	(360f38 <_ZN7Widgets4Shop18UpdateLocalizationEv+0x130>)
  360e16:	4a49      	ldr	r2, [pc, #292]	(360f3c <_ZN7Widgets4Shop18UpdateLocalizationEv+0x134>)
  360e18:	b0a9      	sub	sp, #164
  360e1a:	4688      	mov	r8, r1
  360e1c:	44f8      	add	r8, pc
  360e1e:	4641      	mov	r1, r8
  360e20:	588b      	ldr	r3, [r1, r2]
  360e22:	1c06      	adds	r6, r0, #0
  360e24:	9201      	str	r2, [sp, #4]
  360e26:	681b      	ldr	r3, [r3, #0]
  360e28:	1c35      	adds	r5, r6, #0
  360e2a:	2400      	movs	r4, #0
  360e2c:	9327      	str	r3, [sp, #156]
  360e2e:	f721 faeb 	bl	282408 <_ZN11Application11GetInstanceEv>
  360e32:	4b43      	ldr	r3, [pc, #268]	(360f40 <_ZN7Widgets4Shop18UpdateLocalizationEv+0x138>)
  360e34:	4a43      	ldr	r2, [pc, #268]	(360f44 <_ZN7Widgets4Shop18UpdateLocalizationEv+0x13c>)
  360e36:	af07      	add	r7, sp, #28
  360e38:	58c3      	ldr	r3, [r0, r3]
  360e3a:	4692      	mov	sl, r2
  360e3c:	9302      	str	r3, [sp, #8]
  360e3e:	4b42      	ldr	r3, [pc, #264]	(360f48 <_ZN7Widgets4Shop18UpdateLocalizationEv+0x140>)
  360e40:	4443      	add	r3, r8
  360e42:	9303      	str	r3, [sp, #12]
  360e44:	4b41      	ldr	r3, [pc, #260]	(360f4c <_ZN7Widgets4Shop18UpdateLocalizationEv+0x144>)
  360e46:	4443      	add	r3, r8
  360e48:	9304      	str	r3, [sp, #16]
  360e4a:	4b41      	ldr	r3, [pc, #260]	(360f50 <_ZN7Widgets4Shop18UpdateLocalizationEv+0x148>)
  360e4c:	4443      	add	r3, r8
  360e4e:	9305      	str	r3, [sp, #20]
  360e50:	4b40      	ldr	r3, [pc, #256]	(360f54 <_ZN7Widgets4Shop18UpdateLocalizationEv+0x14c>)
  360e52:	4699      	mov	r9, r3
  360e54:	44c1      	add	r9, r8
  360e56:	4641      	mov	r1, r8
  360e58:	4451      	add	r1, sl
  360e5a:	1c22      	adds	r2, r4, #0
  360e5c:	1c38      	adds	r0, r7, #0
  360e5e:	f71e e840 	blx	27eee0 <_stack+0x1feee0>
  360e62:	69ea      	ldr	r2, [r5, #28]
  360e64:	68b0      	ldr	r0, [r6, #8]
  360e66:	1c39      	adds	r1, r7, #0
  360e68:	0752      	lsls	r2, r2, #29
  360e6a:	0fd2      	lsrs	r2, r2, #31
  360e6c:	f050 fd62 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  360e70:	69eb      	ldr	r3, [r5, #28]
  360e72:	0759      	lsls	r1, r3, #29
  360e74:	d411      	bmi.n	360e9a <_ZN7Widgets4Shop18UpdateLocalizationEv+0x92>
  360e76:	3401      	adds	r4, #1
  360e78:	350c      	adds	r5, #12
  360e7a:	2c04      	cmp	r4, #4
  360e7c:	d1eb      	bne.n	360e56 <_ZN7Widgets4Shop18UpdateLocalizationEv+0x4e>
  360e7e:	9a01      	ldr	r2, [sp, #4]
  360e80:	4641      	mov	r1, r8
  360e82:	588b      	ldr	r3, [r1, r2]
  360e84:	9a27      	ldr	r2, [sp, #156]
  360e86:	681b      	ldr	r3, [r3, #0]
  360e88:	429a      	cmp	r2, r3
  360e8a:	d153      	bne.n	360f34 <_ZN7Widgets4Shop18UpdateLocalizationEv+0x12c>
  360e8c:	b029      	add	sp, #164
  360e8e:	bc3c      	pop	{r2, r3, r4, r5}
  360e90:	4690      	mov	r8, r2
  360e92:	4699      	mov	r9, r3
  360e94:	46a2      	mov	sl, r4
  360e96:	46ab      	mov	fp, r5
  360e98:	bdf0      	pop	{r4, r5, r6, r7, pc}
  360e9a:	9903      	ldr	r1, [sp, #12]
  360e9c:	1c22      	adds	r2, r4, #0
  360e9e:	1c38      	adds	r0, r7, #0
  360ea0:	f71e e81e 	blx	27eee0 <_stack+0x1feee0>
  360ea4:	68b2      	ldr	r2, [r6, #8]
  360ea6:	6969      	ldr	r1, [r5, #20]
  360ea8:	4693      	mov	fp, r2
  360eaa:	464a      	mov	r2, r9
  360eac:	1c4b      	adds	r3, r1, #1
  360eae:	d003      	beq.n	360eb8 <_ZN7Widgets4Shop18UpdateLocalizationEv+0xb0>
  360eb0:	9802      	ldr	r0, [sp, #8]
  360eb2:	f005 fd5d 	bl	366970 <_ZNK13StringManager9getStringEi>
  360eb6:	1c02      	adds	r2, r0, #0
  360eb8:	4658      	mov	r0, fp
  360eba:	2301      	movs	r3, #1
  360ebc:	1c39      	adds	r1, r7, #0
  360ebe:	f050 fd8b 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  360ec2:	9904      	ldr	r1, [sp, #16]
  360ec4:	1c22      	adds	r2, r4, #0
  360ec6:	1c38      	adds	r0, r7, #0
  360ec8:	f71e e80a 	blx	27eee0 <_stack+0x1feee0>
  360ecc:	68b1      	ldr	r1, [r6, #8]
  360ece:	2201      	movs	r2, #1
  360ed0:	2301      	movs	r3, #1
  360ed2:	468b      	mov	fp, r1
  360ed4:	9802      	ldr	r0, [sp, #8]
  360ed6:	69a9      	ldr	r1, [r5, #24]
  360ed8:	f005 f84e 	bl	365f78 <_ZNK13StringManager12formatAmountEibb>
  360edc:	2301      	movs	r3, #1
  360ede:	1c02      	adds	r2, r0, #0
  360ee0:	1c39      	adds	r1, r7, #0
  360ee2:	4658      	mov	r0, fp
  360ee4:	f050 fd78 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  360ee8:	4641      	mov	r1, r8
  360eea:	4451      	add	r1, sl
  360eec:	1c22      	adds	r2, r4, #0
  360eee:	1c38      	adds	r0, r7, #0
  360ef0:	f71d eff6 	blx	27eee0 <_stack+0x1feee0>
  360ef4:	69ea      	ldr	r2, [r5, #28]
  360ef6:	2301      	movs	r3, #1
  360ef8:	68b0      	ldr	r0, [r6, #8]
  360efa:	401a      	ands	r2, r3
  360efc:	1c39      	adds	r1, r7, #0
  360efe:	f052 fc13 	bl	3b3728 <_ZN8RenderFX10SetEnabledEPKcb>
  360f02:	9905      	ldr	r1, [sp, #20]
  360f04:	1c38      	adds	r0, r7, #0
  360f06:	1c22      	adds	r2, r4, #0
  360f08:	f71d efea 	blx	27eee0 <_stack+0x1feee0>
  360f0c:	68b3      	ldr	r3, [r6, #8]
  360f0e:	6cb1      	ldr	r1, [r6, #72]
  360f10:	469b      	mov	fp, r3
  360f12:	1c4a      	adds	r2, r1, #1
  360f14:	d002      	beq.n	360f1c <_ZN7Widgets4Shop18UpdateLocalizationEv+0x114>
  360f16:	69eb      	ldr	r3, [r5, #28]
  360f18:	079a      	lsls	r2, r3, #30
  360f1a:	d506      	bpl.n	360f2a <_ZN7Widgets4Shop18UpdateLocalizationEv+0x122>
  360f1c:	464a      	mov	r2, r9
  360f1e:	4658      	mov	r0, fp
  360f20:	1c39      	adds	r1, r7, #0
  360f22:	2301      	movs	r3, #1
  360f24:	f050 fd58 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  360f28:	e7a5      	b.n	360e76 <_ZN7Widgets4Shop18UpdateLocalizationEv+0x6e>
  360f2a:	9802      	ldr	r0, [sp, #8]
  360f2c:	f005 fd20 	bl	366970 <_ZNK13StringManager9getStringEi>
  360f30:	1c02      	adds	r2, r0, #0
  360f32:	e7f4      	b.n	360f1e <_ZN7Widgets4Shop18UpdateLocalizationEv+0x116>
  360f34:	f71d ec8c 	blx	27e850 <_stack+0x1fe850>
  360f38:	00312d68 	.word	0x00312d68
  360f3c:	00002ec8 	.word	0x00002ec8
  360f40:	000179e0 	.word	0x000179e0
  360f44:	fff50940 	.word	0xfff50940
  360f48:	fff50958 	.word	0xfff50958
  360f4c:	fff50978 	.word	0xfff50978
  360f50:	fff50998 	.word	0xfff50998
  360f54:	fff87614 	.word	0xfff87614
