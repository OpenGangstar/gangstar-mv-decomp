/* _ZN8RenderFX11UpdateInputEii
 * RenderFX::UpdateInput(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49359
 * Address: 0x003b3cf5  Size: 0x348
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49359
 * Status: analysis listing
 */

003b3cf4 <_ZN8RenderFX11UpdateInputEii>:
  3b3cf4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b3cf6:	465f      	mov	r7, fp
  3b3cf8:	4656      	mov	r6, sl
  3b3cfa:	464d      	mov	r5, r9
  3b3cfc:	4644      	mov	r4, r8
  3b3cfe:	b4f0      	push	{r4, r5, r6, r7}
  3b3d00:	4cc8      	ldr	r4, [pc, #800]	(3b4024 <_ZN8RenderFX11UpdateInputEii+0x330>)
  3b3d02:	4682      	mov	sl, r0
  3b3d04:	48c8      	ldr	r0, [pc, #800]	(3b4028 <_ZN8RenderFX11UpdateInputEii+0x334>)
  3b3d06:	447c      	add	r4, pc
  3b3d08:	0096      	lsls	r6, r2, #2
  3b3d0a:	5823      	ldr	r3, [r4, r0]
  3b3d0c:	18b6      	adds	r6, r6, r2
  3b3d0e:	b0ed      	sub	sp, #436
  3b3d10:	681b      	ldr	r3, [r3, #0]
  3b3d12:	00f6      	lsls	r6, r6, #3
  3b3d14:	4456      	add	r6, sl
  3b3d16:	936b      	str	r3, [sp, #428]
  3b3d18:	6eb5      	ldr	r5, [r6, #104]
  3b3d1a:	4689      	mov	r9, r1
  3b3d1c:	1c17      	adds	r7, r2, #0
  3b3d1e:	4680      	mov	r8, r0
  3b3d20:	2d00      	cmp	r5, #0
  3b3d22:	d008      	beq.n	3b3d36 <_ZN8RenderFX11UpdateInputEii+0x42>
  3b3d24:	1c28      	adds	r0, r5, #0
  3b3d26:	f7c7 fa7f 	bl	37b228 <_ZNK7gameswf11ref_counted7add_refEv>
  3b3d2a:	4649      	mov	r1, r9
  3b3d2c:	2900      	cmp	r1, #0
  3b3d2e:	d110      	bne.n	3b3d52 <_ZN8RenderFX11UpdateInputEii+0x5e>
  3b3d30:	1c28      	adds	r0, r5, #0
  3b3d32:	f7c7 fc65 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b3d36:	4646      	mov	r6, r8
  3b3d38:	59a3      	ldr	r3, [r4, r6]
  3b3d3a:	9a6b      	ldr	r2, [sp, #428]
  3b3d3c:	681b      	ldr	r3, [r3, #0]
  3b3d3e:	429a      	cmp	r2, r3
  3b3d40:	d000      	beq.n	3b3d44 <_ZN8RenderFX11UpdateInputEii+0x50>
  3b3d42:	e16c      	b.n	3b401e <_ZN8RenderFX11UpdateInputEii+0x32a>
  3b3d44:	b06d      	add	sp, #436
  3b3d46:	bc3c      	pop	{r2, r3, r4, r5}
  3b3d48:	4690      	mov	r8, r2
  3b3d4a:	4699      	mov	r9, r3
  3b3d4c:	46a2      	mov	sl, r4
  3b3d4e:	46ab      	mov	fp, r5
  3b3d50:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b3d52:	6f73      	ldr	r3, [r6, #116]
  3b3d54:	2b00      	cmp	r3, #0
  3b3d56:	d1eb      	bne.n	3b3d30 <_ZN8RenderFX11UpdateInputEii+0x3c>
  3b3d58:	aa21      	add	r2, sp, #132
  3b3d5a:	4693      	mov	fp, r2
  3b3d5c:	465e      	mov	r6, fp
  3b3d5e:	2200      	movs	r2, #0
  3b3d60:	61b3      	str	r3, [r6, #24]
  3b3d62:	2303      	movs	r3, #3
  3b3d64:	60b3      	str	r3, [r6, #8]
  3b3d66:	6132      	str	r2, [r6, #16]
  3b3d68:	2344      	movs	r3, #68
  3b3d6a:	60f2      	str	r2, [r6, #12]
  3b3d6c:	6172      	str	r2, [r6, #20]
  3b3d6e:	9521      	str	r5, [sp, #132]
  3b3d70:	56ea      	ldrsb	r2, [r5, r3]
  3b3d72:	1c2b      	adds	r3, r5, #0
  3b3d74:	3345      	adds	r3, #69
  3b3d76:	3201      	adds	r2, #1
  3b3d78:	d100      	bne.n	3b3d7c <_ZN8RenderFX11UpdateInputEii+0x88>
  3b3d7a:	e0fe      	b.n	3b3f7a <_ZN8RenderFX11UpdateInputEii+0x286>
  3b3d7c:	4658      	mov	r0, fp
  3b3d7e:	6043      	str	r3, [r0, #4]
  3b3d80:	2225      	movs	r2, #37
  3b3d82:	2300      	movs	r3, #0
  3b3d84:	2624      	movs	r6, #36
  3b3d86:	4649      	mov	r1, r9
  3b3d88:	5483      	strb	r3, [r0, r2]
  3b3d8a:	5583      	strb	r3, [r0, r6]
  3b3d8c:	61c1      	str	r1, [r0, #28]
  3b3d8e:	6207      	str	r7, [r0, #32]
  3b3d90:	4659      	mov	r1, fp
  3b3d92:	4650      	mov	r0, sl
  3b3d94:	f7ff fe6c 	bl	3b3a70 <_ZN8RenderFX9SendEventERNS_5EventE>
  3b3d98:	465a      	mov	r2, fp
  3b3d9a:	5d93      	ldrb	r3, [r2, r6]
  3b3d9c:	2b00      	cmp	r3, #0
  3b3d9e:	d1c7      	bne.n	3b3d30 <_ZN8RenderFX11UpdateInputEii+0x3c>
  3b3da0:	1c28      	adds	r0, r5, #0
  3b3da2:	f7c4 fd13 	bl	3787cc <_ZN7gameswf9character16get_world_matrixEv>
  3b3da6:	ab1b      	add	r3, sp, #108
  3b3da8:	1c06      	adds	r6, r0, #0
  3b3daa:	469b      	mov	fp, r3
  3b3dac:	ce07      	ldmia	r6!, {r0, r1, r2}
  3b3dae:	c307      	stmia	r3!, {r0, r1, r2}
  3b3db0:	9301      	str	r3, [sp, #4]
  3b3db2:	ce07      	ldmia	r6!, {r0, r1, r2}
  3b3db4:	c307      	stmia	r3!, {r0, r1, r2}
  3b3db6:	465b      	mov	r3, fp
  3b3db8:	689b      	ldr	r3, [r3, #8]
  3b3dba:	465e      	mov	r6, fp
  3b3dbc:	4648      	mov	r0, r9
  3b3dbe:	9302      	str	r3, [sp, #8]
  3b3dc0:	6976      	ldr	r6, [r6, #20]
  3b3dc2:	230c      	movs	r3, #12
  3b3dc4:	9601      	str	r6, [sp, #4]
  3b3dc6:	4218      	tst	r0, r3
  3b3dc8:	d000      	beq.n	3b3dcc <_ZN8RenderFX11UpdateInputEii+0xd8>
  3b3dca:	e0e8      	b.n	3b3f9e <_ZN8RenderFX11UpdateInputEii+0x2aa>
  3b3dcc:	4997      	ldr	r1, [pc, #604]	(3b402c <_ZN8RenderFX11UpdateInputEii+0x338>)
  3b3dce:	9104      	str	r1, [sp, #16]
  3b3dd0:	2301      	movs	r3, #1
  3b3dd2:	464e      	mov	r6, r9
  3b3dd4:	401e      	ands	r6, r3
  3b3dd6:	960d      	str	r6, [sp, #52]
  3b3dd8:	d000      	beq.n	3b3ddc <_ZN8RenderFX11UpdateInputEii+0xe8>
  3b3dda:	e0d0      	b.n	3b3f7e <_ZN8RenderFX11UpdateInputEii+0x28a>
  3b3ddc:	4648      	mov	r0, r9
  3b3dde:	0780      	lsls	r0, r0, #30
  3b3de0:	d500      	bpl.n	3b3de4 <_ZN8RenderFX11UpdateInputEii+0xf0>
  3b3de2:	e0cc      	b.n	3b3f7e <_ZN8RenderFX11UpdateInputEii+0x28a>
  3b3de4:	4991      	ldr	r1, [pc, #580]	(3b402c <_ZN8RenderFX11UpdateInputEii+0x338>)
  3b3de6:	9103      	str	r1, [sp, #12]
  3b3de8:	4a91      	ldr	r2, [pc, #580]	(3b4030 <_ZN8RenderFX11UpdateInputEii+0x33c>)
  3b3dea:	4653      	mov	r3, sl
  3b3dec:	6c19      	ldr	r1, [r3, #64]
  3b3dee:	18a2      	adds	r2, r4, r2
  3b3df0:	2303      	movs	r3, #3
  3b3df2:	4650      	mov	r0, sl
  3b3df4:	f7fd fb4e 	bl	3b1494 <_ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci>
  3b3df8:	6843      	ldr	r3, [r0, #4]
  3b3dfa:	1c06      	adds	r6, r0, #0
  3b3dfc:	2b00      	cmp	r3, #0
  3b3dfe:	dc00      	bgt.n	3b3e02 <_ZN8RenderFX11UpdateInputEii+0x10e>
  3b3e00:	e107      	b.n	3b4012 <_ZN8RenderFX11UpdateInputEii+0x31e>
  3b3e02:	209e      	movs	r0, #158
  3b3e04:	05c0      	lsls	r0, r0, #23
  3b3e06:	466a      	mov	r2, sp
  3b3e08:	2100      	movs	r1, #0
  3b3e0a:	9005      	str	r0, [sp, #20]
  3b3e0c:	9008      	str	r0, [sp, #32]
  3b3e0e:	9007      	str	r0, [sp, #28]
  3b3e10:	9006      	str	r0, [sp, #24]
  3b3e12:	3254      	adds	r2, #84
  3b3e14:	4653      	mov	r3, sl
  3b3e16:	4648      	mov	r0, r9
  3b3e18:	9712      	str	r7, [sp, #72]
  3b3e1a:	46c3      	mov	fp, r8
  3b3e1c:	910b      	str	r1, [sp, #44]
  3b3e1e:	9109      	str	r1, [sp, #36]
  3b3e20:	910a      	str	r1, [sp, #40]
  3b3e22:	910c      	str	r1, [sp, #48]
  3b3e24:	950f      	str	r5, [sp, #60]
  3b3e26:	9310      	str	r3, [sp, #64]
  3b3e28:	9011      	str	r0, [sp, #68]
  3b3e2a:	1c0f      	adds	r7, r1, #0
  3b3e2c:	9413      	str	r4, [sp, #76]
  3b3e2e:	4690      	mov	r8, r2
  3b3e30:	6833      	ldr	r3, [r6, #0]
  3b3e32:	00ba      	lsls	r2, r7, #2
  3b3e34:	58d2      	ldr	r2, [r2, r3]
  3b3e36:	1c10      	adds	r0, r2, #0
  3b3e38:	4692      	mov	sl, r2
  3b3e3a:	f7c4 fcc7 	bl	3787cc <_ZN7gameswf9character16get_world_matrixEv>
  3b3e3e:	4643      	mov	r3, r8
  3b3e40:	c816      	ldmia	r0!, {r1, r2, r4}
  3b3e42:	c316      	stmia	r3!, {r1, r2, r4}
  3b3e44:	c816      	ldmia	r0!, {r1, r2, r4}
  3b3e46:	c316      	stmia	r3!, {r1, r2, r4}
  3b3e48:	4641      	mov	r1, r8
  3b3e4a:	6888      	ldr	r0, [r1, #8]
  3b3e4c:	9902      	ldr	r1, [sp, #8]
  3b3e4e:	f6ca ed2a 	blx	27e8a4 <_stack+0x1fe8a4>
  3b3e52:	1c01      	adds	r1, r0, #0
  3b3e54:	9804      	ldr	r0, [sp, #16]
  3b3e56:	f6cb e99a 	blx	27f18c <_stack+0x1ff18c>
  3b3e5a:	4642      	mov	r2, r8
  3b3e5c:	1c04      	adds	r4, r0, #0
  3b3e5e:	9901      	ldr	r1, [sp, #4]
  3b3e60:	6950      	ldr	r0, [r2, #20]
  3b3e62:	f6ca ed20 	blx	27e8a4 <_stack+0x1fe8a4>
  3b3e66:	1c01      	adds	r1, r0, #0
  3b3e68:	9803      	ldr	r0, [sp, #12]
  3b3e6a:	f6cb e990 	blx	27f18c <_stack+0x1ff18c>
  3b3e6e:	1c21      	adds	r1, r4, #0
  3b3e70:	1c05      	adds	r5, r0, #0
  3b3e72:	1c20      	adds	r0, r4, #0
  3b3e74:	f6cb e98a 	blx	27f18c <_stack+0x1ff18c>
  3b3e78:	1c29      	adds	r1, r5, #0
  3b3e7a:	4681      	mov	r9, r0
  3b3e7c:	1c28      	adds	r0, r5, #0
  3b3e7e:	f6cb e986 	blx	27f18c <_stack+0x1ff18c>
  3b3e82:	1c01      	adds	r1, r0, #0
  3b3e84:	4648      	mov	r0, r9
  3b3e86:	f6cb e8aa 	blx	27efdc <_stack+0x1fefdc>
  3b3e8a:	2100      	movs	r1, #0
  3b3e8c:	4681      	mov	r9, r0
  3b3e8e:	1c28      	adds	r0, r5, #0
  3b3e90:	f6ca eea6 	blx	27ebe0 <_stack+0x1febe0>
  3b3e94:	2800      	cmp	r0, #0
  3b3e96:	d011      	beq.n	3b3ebc <_ZN8RenderFX11UpdateInputEii+0x1c8>
  3b3e98:	4b66      	ldr	r3, [pc, #408]	(3b4034 <_ZN8RenderFX11UpdateInputEii+0x340>)
  3b3e9a:	1c28      	adds	r0, r5, #0
  3b3e9c:	2100      	movs	r1, #0
  3b3e9e:	4018      	ands	r0, r3
  3b3ea0:	f6ca ecca 	blx	27e838 <_stack+0x1fe838>
  3b3ea4:	2800      	cmp	r0, #0
  3b3ea6:	d009      	beq.n	3b3ebc <_ZN8RenderFX11UpdateInputEii+0x1c8>
  3b3ea8:	4648      	mov	r0, r9
  3b3eaa:	9908      	ldr	r1, [sp, #32]
  3b3eac:	f6ca ee98 	blx	27ebe0 <_stack+0x1febe0>
  3b3eb0:	2800      	cmp	r0, #0
  3b3eb2:	d003      	beq.n	3b3ebc <_ZN8RenderFX11UpdateInputEii+0x1c8>
  3b3eb4:	4649      	mov	r1, r9
  3b3eb6:	4652      	mov	r2, sl
  3b3eb8:	9108      	str	r1, [sp, #32]
  3b3eba:	9209      	str	r2, [sp, #36]
  3b3ebc:	1c28      	adds	r0, r5, #0
  3b3ebe:	2100      	movs	r1, #0
  3b3ec0:	f6ca ecba 	blx	27e838 <_stack+0x1fe838>
  3b3ec4:	2800      	cmp	r0, #0
  3b3ec6:	d010      	beq.n	3b3eea <_ZN8RenderFX11UpdateInputEii+0x1f6>
  3b3ec8:	485a      	ldr	r0, [pc, #360]	(3b4034 <_ZN8RenderFX11UpdateInputEii+0x340>)
  3b3eca:	2100      	movs	r1, #0
  3b3ecc:	4028      	ands	r0, r5
  3b3ece:	f6ca ecb4 	blx	27e838 <_stack+0x1fe838>
  3b3ed2:	2800      	cmp	r0, #0
  3b3ed4:	d009      	beq.n	3b3eea <_ZN8RenderFX11UpdateInputEii+0x1f6>
  3b3ed6:	9807      	ldr	r0, [sp, #28]
  3b3ed8:	4649      	mov	r1, r9
  3b3eda:	f6ca ecae 	blx	27e838 <_stack+0x1fe838>
  3b3ede:	2800      	cmp	r0, #0
  3b3ee0:	d003      	beq.n	3b3eea <_ZN8RenderFX11UpdateInputEii+0x1f6>
  3b3ee2:	4649      	mov	r1, r9
  3b3ee4:	4652      	mov	r2, sl
  3b3ee6:	9107      	str	r1, [sp, #28]
  3b3ee8:	920a      	str	r2, [sp, #40]
  3b3eea:	1c20      	adds	r0, r4, #0
  3b3eec:	2100      	movs	r1, #0
  3b3eee:	f6ca ee78 	blx	27ebe0 <_stack+0x1febe0>
  3b3ef2:	2800      	cmp	r0, #0
  3b3ef4:	d011      	beq.n	3b3f1a <_ZN8RenderFX11UpdateInputEii+0x226>
  3b3ef6:	494f      	ldr	r1, [pc, #316]	(3b4034 <_ZN8RenderFX11UpdateInputEii+0x340>)
  3b3ef8:	1c20      	adds	r0, r4, #0
  3b3efa:	4008      	ands	r0, r1
  3b3efc:	2100      	movs	r1, #0
  3b3efe:	f6ca ec9c 	blx	27e838 <_stack+0x1fe838>
  3b3f02:	2800      	cmp	r0, #0
  3b3f04:	d009      	beq.n	3b3f1a <_ZN8RenderFX11UpdateInputEii+0x226>
  3b3f06:	9806      	ldr	r0, [sp, #24]
  3b3f08:	4649      	mov	r1, r9
  3b3f0a:	f6ca ec96 	blx	27e838 <_stack+0x1fe838>
  3b3f0e:	2800      	cmp	r0, #0
  3b3f10:	d003      	beq.n	3b3f1a <_ZN8RenderFX11UpdateInputEii+0x226>
  3b3f12:	464b      	mov	r3, r9
  3b3f14:	4650      	mov	r0, sl
  3b3f16:	9306      	str	r3, [sp, #24]
  3b3f18:	900b      	str	r0, [sp, #44]
  3b3f1a:	1c20      	adds	r0, r4, #0
  3b3f1c:	2100      	movs	r1, #0
  3b3f1e:	f6ca ec8c 	blx	27e838 <_stack+0x1fe838>
  3b3f22:	2800      	cmp	r0, #0
  3b3f24:	d010      	beq.n	3b3f48 <_ZN8RenderFX11UpdateInputEii+0x254>
  3b3f26:	4843      	ldr	r0, [pc, #268]	(3b4034 <_ZN8RenderFX11UpdateInputEii+0x340>)
  3b3f28:	2100      	movs	r1, #0
  3b3f2a:	4020      	ands	r0, r4
  3b3f2c:	f6ca ec84 	blx	27e838 <_stack+0x1fe838>
  3b3f30:	2800      	cmp	r0, #0
  3b3f32:	d009      	beq.n	3b3f48 <_ZN8RenderFX11UpdateInputEii+0x254>
  3b3f34:	4648      	mov	r0, r9
  3b3f36:	9905      	ldr	r1, [sp, #20]
  3b3f38:	f6ca ee52 	blx	27ebe0 <_stack+0x1febe0>
  3b3f3c:	2800      	cmp	r0, #0
  3b3f3e:	d003      	beq.n	3b3f48 <_ZN8RenderFX11UpdateInputEii+0x254>
  3b3f40:	4649      	mov	r1, r9
  3b3f42:	4652      	mov	r2, sl
  3b3f44:	9105      	str	r1, [sp, #20]
  3b3f46:	920c      	str	r2, [sp, #48]
  3b3f48:	6873      	ldr	r3, [r6, #4]
  3b3f4a:	3701      	adds	r7, #1
  3b3f4c:	429f      	cmp	r7, r3
  3b3f4e:	da00      	bge.n	3b3f52 <_ZN8RenderFX11UpdateInputEii+0x25e>
  3b3f50:	e76e      	b.n	3b3e30 <_ZN8RenderFX11UpdateInputEii+0x13c>
  3b3f52:	9810      	ldr	r0, [sp, #64]
  3b3f54:	9911      	ldr	r1, [sp, #68]
  3b3f56:	9d0f      	ldr	r5, [sp, #60]
  3b3f58:	9f12      	ldr	r7, [sp, #72]
  3b3f5a:	9c13      	ldr	r4, [sp, #76]
  3b3f5c:	4682      	mov	sl, r0
  3b3f5e:	4689      	mov	r9, r1
  3b3f60:	46d8      	mov	r8, fp
  3b3f62:	9a0d      	ldr	r2, [sp, #52]
  3b3f64:	2a00      	cmp	r2, #0
  3b3f66:	d00e      	beq.n	3b3f86 <_ZN8RenderFX11UpdateInputEii+0x292>
  3b3f68:	9b09      	ldr	r3, [sp, #36]
  3b3f6a:	2b00      	cmp	r3, #0
  3b3f6c:	d00b      	beq.n	3b3f86 <_ZN8RenderFX11UpdateInputEii+0x292>
  3b3f6e:	4650      	mov	r0, sl
  3b3f70:	1c19      	adds	r1, r3, #0
  3b3f72:	1c3a      	adds	r2, r7, #0
  3b3f74:	f7ff fdd2 	bl	3b3b1c <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi>
  3b3f78:	e6da      	b.n	3b3d30 <_ZN8RenderFX11UpdateInputEii+0x3c>
  3b3f7a:	6d2b      	ldr	r3, [r5, #80]
  3b3f7c:	e6fe      	b.n	3b3d7c <_ZN8RenderFX11UpdateInputEii+0x88>
  3b3f7e:	22fe      	movs	r2, #254
  3b3f80:	0592      	lsls	r2, r2, #22
  3b3f82:	9203      	str	r2, [sp, #12]
  3b3f84:	e730      	b.n	3b3de8 <_ZN8RenderFX11UpdateInputEii+0xf4>
  3b3f86:	464e      	mov	r6, r9
  3b3f88:	07b6      	lsls	r6, r6, #30
  3b3f8a:	d50c      	bpl.n	3b3fa6 <_ZN8RenderFX11UpdateInputEii+0x2b2>
  3b3f8c:	980a      	ldr	r0, [sp, #40]
  3b3f8e:	2800      	cmp	r0, #0
  3b3f90:	d009      	beq.n	3b3fa6 <_ZN8RenderFX11UpdateInputEii+0x2b2>
  3b3f92:	4650      	mov	r0, sl
  3b3f94:	990a      	ldr	r1, [sp, #40]
  3b3f96:	1c3a      	adds	r2, r7, #0
  3b3f98:	f7ff fdc0 	bl	3b3b1c <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi>
  3b3f9c:	e6c8      	b.n	3b3d30 <_ZN8RenderFX11UpdateInputEii+0x3c>
  3b3f9e:	22fe      	movs	r2, #254
  3b3fa0:	0592      	lsls	r2, r2, #22
  3b3fa2:	9204      	str	r2, [sp, #16]
  3b3fa4:	e714      	b.n	3b3dd0 <_ZN8RenderFX11UpdateInputEii+0xdc>
  3b3fa6:	4649      	mov	r1, r9
  3b3fa8:	0749      	lsls	r1, r1, #29
  3b3faa:	d508      	bpl.n	3b3fbe <_ZN8RenderFX11UpdateInputEii+0x2ca>
  3b3fac:	9a0b      	ldr	r2, [sp, #44]
  3b3fae:	2a00      	cmp	r2, #0
  3b3fb0:	d005      	beq.n	3b3fbe <_ZN8RenderFX11UpdateInputEii+0x2ca>
  3b3fb2:	1c11      	adds	r1, r2, #0
  3b3fb4:	4650      	mov	r0, sl
  3b3fb6:	1c3a      	adds	r2, r7, #0
  3b3fb8:	f7ff fdb0 	bl	3b3b1c <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi>
  3b3fbc:	e6b8      	b.n	3b3d30 <_ZN8RenderFX11UpdateInputEii+0x3c>
  3b3fbe:	464b      	mov	r3, r9
  3b3fc0:	071b      	lsls	r3, r3, #28
  3b3fc2:	d508      	bpl.n	3b3fd6 <_ZN8RenderFX11UpdateInputEii+0x2e2>
  3b3fc4:	9e0c      	ldr	r6, [sp, #48]
  3b3fc6:	2e00      	cmp	r6, #0
  3b3fc8:	d005      	beq.n	3b3fd6 <_ZN8RenderFX11UpdateInputEii+0x2e2>
  3b3fca:	4650      	mov	r0, sl
  3b3fcc:	1c31      	adds	r1, r6, #0
  3b3fce:	1c3a      	adds	r2, r7, #0
  3b3fd0:	f7ff fda4 	bl	3b3b1c <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi>
  3b3fd4:	e6ac      	b.n	3b3d30 <_ZN8RenderFX11UpdateInputEii+0x3c>
  3b3fd6:	4648      	mov	r0, r9
  3b3fd8:	06c0      	lsls	r0, r0, #27
  3b3fda:	d400      	bmi.n	3b3fde <_ZN8RenderFX11UpdateInputEii+0x2ea>
  3b3fdc:	e6a8      	b.n	3b3d30 <_ZN8RenderFX11UpdateInputEii+0x3c>
  3b3fde:	23fc      	movs	r3, #252
  3b3fe0:	4651      	mov	r1, sl
  3b3fe2:	58cb      	ldr	r3, [r1, r3]
  3b3fe4:	2b00      	cmp	r3, #0
  3b3fe6:	d100      	bne.n	3b3fea <_ZN8RenderFX11UpdateInputEii+0x2f6>
  3b3fe8:	e6a2      	b.n	3b3d30 <_ZN8RenderFX11UpdateInputEii+0x3c>
  3b3fea:	23f8      	movs	r3, #248
  3b3fec:	58cb      	ldr	r3, [r1, r3]
  3b3fee:	065a      	lsls	r2, r3, #25
  3b3ff0:	d500      	bpl.n	3b3ff4 <_ZN8RenderFX11UpdateInputEii+0x300>
  3b3ff2:	e69d      	b.n	3b3d30 <_ZN8RenderFX11UpdateInputEii+0x3c>
  3b3ff4:	4a10      	ldr	r2, [pc, #64]	(3b4038 <_ZN8RenderFX11UpdateInputEii+0x344>)
  3b3ff6:	1c29      	adds	r1, r5, #0
  3b3ff8:	4650      	mov	r0, sl
  3b3ffa:	18a2      	adds	r2, r4, r2
  3b3ffc:	2300      	movs	r3, #0
  3b3ffe:	f7ff fb57 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  3b4002:	2028      	movs	r0, #40
  3b4004:	4378      	muls	r0, r7
  3b4006:	1c29      	adds	r1, r5, #0
  3b4008:	4450      	add	r0, sl
  3b400a:	3074      	adds	r0, #116
  3b400c:	f7d8 ffb0 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b4010:	e68e      	b.n	3b3d30 <_ZN8RenderFX11UpdateInputEii+0x3c>
  3b4012:	2600      	movs	r6, #0
  3b4014:	960b      	str	r6, [sp, #44]
  3b4016:	9609      	str	r6, [sp, #36]
  3b4018:	960a      	str	r6, [sp, #40]
  3b401a:	960c      	str	r6, [sp, #48]
  3b401c:	e7a1      	b.n	3b3f62 <_ZN8RenderFX11UpdateInputEii+0x26e>
  3b401e:	f6ca ec18 	blx	27e850 <_stack+0x1fe850>
  3b4022:	46c0      	nop			(mov r8, r8)
  3b4024:	002bfe7e 	.word	0x002bfe7e
  3b4028:	00002ec8 	.word	0x00002ec8
  3b402c:	41200000 	.word	0x41200000
  3b4030:	fff4feec 	.word	0xfff4feec
  3b4034:	7fffffff 	.word	0x7fffffff
  3b4038:	fff54628 	.word	0xfff54628
