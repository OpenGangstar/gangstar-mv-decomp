/* _ZN11MenuManager7setTextENS_5eTextEPKcPi
 * MenuManager::setText(MenuManager::eText, char const*, int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66646
 * Address: 0x00354e09  Size: 0x46c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66646
 * Status: analysis listing
 */

00354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>:
  354e08:	b5f0      	push	{r4, r5, r6, r7, lr}
  354e0a:	465f      	mov	r7, fp
  354e0c:	4656      	mov	r6, sl
  354e0e:	464d      	mov	r5, r9
  354e10:	4644      	mov	r4, r8
  354e12:	b4f0      	push	{r4, r5, r6, r7}
  354e14:	4cc8      	ldr	r4, [pc, #800]	(355138 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x330>)
  354e16:	1c0f      	adds	r7, r1, #0
  354e18:	49c8      	ldr	r1, [pc, #800]	(35513c <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x334>)
  354e1a:	447c      	add	r4, pc
  354e1c:	4699      	mov	r9, r3
  354e1e:	5863      	ldr	r3, [r4, r1]
  354e20:	b09d      	sub	sp, #116
  354e22:	1c05      	adds	r5, r0, #0
  354e24:	681b      	ldr	r3, [r3, #0]
  354e26:	1c16      	adds	r6, r2, #0
  354e28:	4688      	mov	r8, r1
  354e2a:	931b      	str	r3, [sp, #108]
  354e2c:	2f16      	cmp	r7, #22
  354e2e:	d900      	bls.n	354e32 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x2a>
  354e30:	e0af      	b.n	354f92 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x18a>
  354e32:	225e      	movs	r2, #94
  354e34:	19d2      	adds	r2, r2, r7
  354e36:	0093      	lsls	r3, r2, #2
  354e38:	581b      	ldr	r3, [r3, r0]
  354e3a:	4692      	mov	sl, r2
  354e3c:	2b00      	cmp	r3, #0
  354e3e:	d100      	bne.n	354e42 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x3a>
  354e40:	e0c0      	b.n	354fc4 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x1bc>
  354e42:	22ab      	movs	r2, #171
  354e44:	5c9b      	ldrb	r3, [r3, r2]
  354e46:	2b00      	cmp	r3, #0
  354e48:	d000      	beq.n	354e4c <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x44>
  354e4a:	e0a4      	b.n	354f96 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x18e>
  354e4c:	2e00      	cmp	r6, #0
  354e4e:	d100      	bne.n	354e52 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x4a>
  354e50:	e0a9      	b.n	354fa6 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x19e>
  354e52:	23ea      	movs	r3, #234
  354e54:	005b      	lsls	r3, r3, #1
  354e56:	58ea      	ldr	r2, [r5, r3]
  354e58:	3201      	adds	r2, #1
  354e5a:	50ea      	str	r2, [r5, r3]
  354e5c:	4652      	mov	r2, sl
  354e5e:	0093      	lsls	r3, r2, #2
  354e60:	5959      	ldr	r1, [r3, r5]
  354e62:	1c30      	adds	r0, r6, #0
  354e64:	1e42      	subs	r2, r0, #1
  354e66:	4190      	sbcs	r0, r2
  354e68:	22ab      	movs	r2, #171
  354e6a:	5488      	strb	r0, [r1, r2]
  354e6c:	1c3a      	adds	r2, r7, #0
  354e6e:	3246      	adds	r2, #70
  354e70:	0092      	lsls	r2, r2, #2
  354e72:	5959      	ldr	r1, [r3, r5]
  354e74:	18aa      	adds	r2, r5, r2
  354e76:	2300      	movs	r3, #0
  354e78:	6056      	str	r6, [r2, #4]
  354e7a:	469b      	mov	fp, r3
  354e7c:	1c32      	adds	r2, r6, #0
  354e7e:	9300      	str	r3, [sp, #0]
  354e80:	1c28      	adds	r0, r5, #0
  354e82:	2301      	movs	r3, #1
  354e84:	f7ff fecc 	bl	354c20 <_ZN11MenuManager13setMenuFXTextEPN7gameswf9characterEPKcbb>
  354e88:	3f02      	subs	r7, #2
  354e8a:	464a      	mov	r2, r9
  354e8c:	4659      	mov	r1, fp
  354e8e:	ae06      	add	r6, sp, #24
  354e90:	1e53      	subs	r3, r2, #1
  354e92:	419a      	sbcs	r2, r3
  354e94:	427b      	negs	r3, r7
  354e96:	417b      	adcs	r3, r7
  354e98:	7031      	strb	r1, [r6, #0]
  354e9a:	7071      	strb	r1, [r6, #1]
  354e9c:	4693      	mov	fp, r2
  354e9e:	9303      	str	r3, [sp, #12]
  354ea0:	2a00      	cmp	r2, #0
  354ea2:	d063      	beq.n	354f6c <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x164>
  354ea4:	4651      	mov	r1, sl
  354ea6:	008b      	lsls	r3, r1, #2
  354ea8:	595f      	ldr	r7, [r3, r5]
  354eaa:	49a5      	ldr	r1, [pc, #660]	(355140 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x338>)
  354eac:	466a      	mov	r2, sp
  354eae:	683b      	ldr	r3, [r7, #0]
  354eb0:	3244      	adds	r2, #68
  354eb2:	1861      	adds	r1, r4, r1
  354eb4:	6a1b      	ldr	r3, [r3, #32]
  354eb6:	1c10      	adds	r0, r2, #0
  354eb8:	9204      	str	r2, [sp, #16]
  354eba:	9305      	str	r3, [sp, #20]
  354ebc:	f7ff fef2 	bl	354ca4 <_ZN7gameswf9tu_stringC1EPKc>
  354ec0:	9904      	ldr	r1, [sp, #16]
  354ec2:	9b05      	ldr	r3, [sp, #20]
  354ec4:	1c38      	adds	r0, r7, #0
  354ec6:	1c32      	adds	r2, r6, #0
  354ec8:	4798      	blx	r3
  354eca:	9904      	ldr	r1, [sp, #16]
  354ecc:	2300      	movs	r3, #0
  354ece:	56cb      	ldrsb	r3, [r1, r3]
  354ed0:	3301      	adds	r3, #1
  354ed2:	d100      	bne.n	354ed6 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0xce>
  354ed4:	e1b8      	b.n	355248 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x440>
  354ed6:	1c30      	adds	r0, r6, #0
  354ed8:	f050 fe86 	bl	3a5be8 <_ZNK7gameswf8as_value9to_numberEv>
  354edc:	f729 efb2 	blx	27ee44 <_stack+0x1fee44>
  354ee0:	465a      	mov	r2, fp
  354ee2:	2a00      	cmp	r2, #0
  354ee4:	d001      	beq.n	354eea <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0xe2>
  354ee6:	464b      	mov	r3, r9
  354ee8:	6018      	str	r0, [r3, #0]
  354eea:	9903      	ldr	r1, [sp, #12]
  354eec:	2900      	cmp	r1, #0
  354eee:	d02b      	beq.n	354f48 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x140>
  354ef0:	465b      	mov	r3, fp
  354ef2:	1d02      	adds	r2, r0, #4
  354ef4:	2b00      	cmp	r3, #0
  354ef6:	d001      	beq.n	354efc <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0xf4>
  354ef8:	4649      	mov	r1, r9
  354efa:	600a      	str	r2, [r1, #0]
  354efc:	23f2      	movs	r3, #242
  354efe:	005b      	lsls	r3, r3, #1
  354f00:	58e8      	ldr	r0, [r5, r3]
  354f02:	23a0      	movs	r3, #160
  354f04:	005b      	lsls	r3, r3, #1
  354f06:	1a1b      	subs	r3, r3, r0
  354f08:	429a      	cmp	r2, r3
  354f0a:	dd02      	ble.n	354f12 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x10a>
  354f0c:	209d      	movs	r0, #157
  354f0e:	0040      	lsls	r0, r0, #1
  354f10:	1a80      	subs	r0, r0, r2
  354f12:	f72a e91e 	blx	27f150 <_stack+0x1ff150>
  354f16:	1c02      	adds	r2, r0, #0
  354f18:	1c0b      	adds	r3, r1, #0
  354f1a:	1c30      	adds	r0, r6, #0
  354f1c:	f050 fc78 	bl	3a5810 <_ZN7gameswf8as_value10set_doubleEd>
  354f20:	4652      	mov	r2, sl
  354f22:	0093      	lsls	r3, r2, #2
  354f24:	595d      	ldr	r5, [r3, r5]
  354f26:	4987      	ldr	r1, [pc, #540]	(355144 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x33c>)
  354f28:	af0c      	add	r7, sp, #48
  354f2a:	682b      	ldr	r3, [r5, #0]
  354f2c:	1861      	adds	r1, r4, r1
  354f2e:	1c38      	adds	r0, r7, #0
  354f30:	69db      	ldr	r3, [r3, #28]
  354f32:	469a      	mov	sl, r3
  354f34:	f7ff feb6 	bl	354ca4 <_ZN7gameswf9tu_stringC1EPKc>
  354f38:	1c28      	adds	r0, r5, #0
  354f3a:	1c39      	adds	r1, r7, #0
  354f3c:	1c32      	adds	r2, r6, #0
  354f3e:	47d0      	blx	sl
  354f40:	2300      	movs	r3, #0
  354f42:	56fb      	ldrsb	r3, [r7, r3]
  354f44:	3301      	adds	r3, #1
  354f46:	d038      	beq.n	354fba <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x1b2>
  354f48:	1c30      	adds	r0, r6, #0
  354f4a:	f050 fb4d 	bl	3a55e8 <_ZN7gameswf8as_value9drop_refsEv>
  354f4e:	2001      	movs	r0, #1
  354f50:	4641      	mov	r1, r8
  354f52:	5863      	ldr	r3, [r4, r1]
  354f54:	9a1b      	ldr	r2, [sp, #108]
  354f56:	681b      	ldr	r3, [r3, #0]
  354f58:	429a      	cmp	r2, r3
  354f5a:	d000      	beq.n	354f5e <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x156>
  354f5c:	e179      	b.n	355252 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x44a>
  354f5e:	b01d      	add	sp, #116
  354f60:	bc3c      	pop	{r2, r3, r4, r5}
  354f62:	4690      	mov	r8, r2
  354f64:	4699      	mov	r9, r3
  354f66:	46a2      	mov	sl, r4
  354f68:	46ab      	mov	fp, r5
  354f6a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  354f6c:	9a03      	ldr	r2, [sp, #12]
  354f6e:	2a00      	cmp	r2, #0
  354f70:	d0ea      	beq.n	354f48 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x140>
  354f72:	e797      	b.n	354ea4 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x9c>
  354f74:	4974      	ldr	r1, [pc, #464]	(355148 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x340>)
  354f76:	23b4      	movs	r3, #180
  354f78:	58c0      	ldr	r0, [r0, r3]
  354f7a:	1861      	adds	r1, r4, r1
  354f7c:	f05c fc78 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  354f80:	23e6      	movs	r3, #230
  354f82:	005b      	lsls	r3, r3, #1
  354f84:	50e8      	str	r0, [r5, r3]
  354f86:	4652      	mov	r2, sl
  354f88:	0093      	lsls	r3, r2, #2
  354f8a:	595b      	ldr	r3, [r3, r5]
  354f8c:	2b00      	cmp	r3, #0
  354f8e:	d000      	beq.n	354f92 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x18a>
  354f90:	e757      	b.n	354e42 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x3a>
  354f92:	2000      	movs	r0, #0
  354f94:	e7dc      	b.n	354f50 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x148>
  354f96:	2e00      	cmp	r6, #0
  354f98:	d000      	beq.n	354f9c <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x194>
  354f9a:	e75f      	b.n	354e5c <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x54>
  354f9c:	23ea      	movs	r3, #234
  354f9e:	005b      	lsls	r3, r3, #1
  354fa0:	58e9      	ldr	r1, [r5, r3]
  354fa2:	3901      	subs	r1, #1
  354fa4:	50e9      	str	r1, [r5, r3]
  354fa6:	4651      	mov	r1, sl
  354fa8:	008b      	lsls	r3, r1, #2
  354faa:	595b      	ldr	r3, [r3, r5]
  354fac:	3746      	adds	r7, #70
  354fae:	00bf      	lsls	r7, r7, #2
  354fb0:	19ed      	adds	r5, r5, r7
  354fb2:	549e      	strb	r6, [r3, r2]
  354fb4:	2001      	movs	r0, #1
  354fb6:	606e      	str	r6, [r5, #4]
  354fb8:	e7ca      	b.n	354f50 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x148>
  354fba:	68f8      	ldr	r0, [r7, #12]
  354fbc:	68b9      	ldr	r1, [r7, #8]
  354fbe:	f022 fc51 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  354fc2:	e7c1      	b.n	354f48 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x140>
  354fc4:	4b61      	ldr	r3, [pc, #388]	(35514c <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x344>)
  354fc6:	00ba      	lsls	r2, r7, #2
  354fc8:	18e3      	adds	r3, r4, r3
  354fca:	589a      	ldr	r2, [r3, r2]
  354fcc:	18d3      	adds	r3, r2, r3
  354fce:	469f      	mov	pc, r3
  354fd0:	495f      	ldr	r1, [pc, #380]	(355150 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x348>)
  354fd2:	23b4      	movs	r3, #180
  354fd4:	58c0      	ldr	r0, [r0, r3]
  354fd6:	1861      	adds	r1, r4, r1
  354fd8:	f05c fc4a 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  354fdc:	23e4      	movs	r3, #228
  354fde:	005b      	lsls	r3, r3, #1
  354fe0:	50e8      	str	r0, [r5, r3]
  354fe2:	e7d0      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  354fe4:	495b      	ldr	r1, [pc, #364]	(355154 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x34c>)
  354fe6:	23b4      	movs	r3, #180
  354fe8:	58c0      	ldr	r0, [r0, r3]
  354fea:	1861      	adds	r1, r4, r1
  354fec:	f05c fc40 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  354ff0:	23e2      	movs	r3, #226
  354ff2:	005b      	lsls	r3, r3, #1
  354ff4:	50e8      	str	r0, [r5, r3]
  354ff6:	e7c6      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  354ff8:	4957      	ldr	r1, [pc, #348]	(355158 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x350>)
  354ffa:	23b4      	movs	r3, #180
  354ffc:	58c0      	ldr	r0, [r0, r3]
  354ffe:	1861      	adds	r1, r4, r1
  355000:	f05c fc36 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  355004:	23e0      	movs	r3, #224
  355006:	005b      	lsls	r3, r3, #1
  355008:	50e8      	str	r0, [r5, r3]
  35500a:	e7bc      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  35500c:	4953      	ldr	r1, [pc, #332]	(35515c <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x354>)
  35500e:	23b4      	movs	r3, #180
  355010:	58c0      	ldr	r0, [r0, r3]
  355012:	1861      	adds	r1, r4, r1
  355014:	f05c fc2c 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  355018:	23de      	movs	r3, #222
  35501a:	005b      	lsls	r3, r3, #1
  35501c:	50e8      	str	r0, [r5, r3]
  35501e:	e7b2      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  355020:	494f      	ldr	r1, [pc, #316]	(355160 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x358>)
  355022:	23b4      	movs	r3, #180
  355024:	58c0      	ldr	r0, [r0, r3]
  355026:	1861      	adds	r1, r4, r1
  355028:	f05c fc22 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  35502c:	23dc      	movs	r3, #220
  35502e:	005b      	lsls	r3, r3, #1
  355030:	50e8      	str	r0, [r5, r3]
  355032:	e7a8      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  355034:	494b      	ldr	r1, [pc, #300]	(355164 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x35c>)
  355036:	23b4      	movs	r3, #180
  355038:	58c0      	ldr	r0, [r0, r3]
  35503a:	1861      	adds	r1, r4, r1
  35503c:	f05c fc18 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  355040:	23da      	movs	r3, #218
  355042:	005b      	lsls	r3, r3, #1
  355044:	50e8      	str	r0, [r5, r3]
  355046:	e79e      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  355048:	4947      	ldr	r1, [pc, #284]	(355168 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x360>)
  35504a:	23b4      	movs	r3, #180
  35504c:	58c0      	ldr	r0, [r0, r3]
  35504e:	1861      	adds	r1, r4, r1
  355050:	f05c fc0e 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  355054:	23d8      	movs	r3, #216
  355056:	005b      	lsls	r3, r3, #1
  355058:	50e8      	str	r0, [r5, r3]
  35505a:	e794      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  35505c:	4943      	ldr	r1, [pc, #268]	(35516c <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x364>)
  35505e:	23b4      	movs	r3, #180
  355060:	58c0      	ldr	r0, [r0, r3]
  355062:	1861      	adds	r1, r4, r1
  355064:	f05c fc04 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  355068:	23d6      	movs	r3, #214
  35506a:	005b      	lsls	r3, r3, #1
  35506c:	50e8      	str	r0, [r5, r3]
  35506e:	e78a      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  355070:	493f      	ldr	r1, [pc, #252]	(355170 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x368>)
  355072:	23b4      	movs	r3, #180
  355074:	58c0      	ldr	r0, [r0, r3]
  355076:	1861      	adds	r1, r4, r1
  355078:	f05c fbfa 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  35507c:	23d4      	movs	r3, #212
  35507e:	005b      	lsls	r3, r3, #1
  355080:	50e8      	str	r0, [r5, r3]
  355082:	e780      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  355084:	493b      	ldr	r1, [pc, #236]	(355174 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x36c>)
  355086:	23b4      	movs	r3, #180
  355088:	58c0      	ldr	r0, [r0, r3]
  35508a:	1861      	adds	r1, r4, r1
  35508c:	f05c fbf0 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  355090:	23d2      	movs	r3, #210
  355092:	005b      	lsls	r3, r3, #1
  355094:	50e8      	str	r0, [r5, r3]
  355096:	e776      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  355098:	4937      	ldr	r1, [pc, #220]	(355178 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x370>)
  35509a:	23b4      	movs	r3, #180
  35509c:	58c0      	ldr	r0, [r0, r3]
  35509e:	1861      	adds	r1, r4, r1
  3550a0:	f05c fbe6 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3550a4:	23d0      	movs	r3, #208
  3550a6:	005b      	lsls	r3, r3, #1
  3550a8:	50e8      	str	r0, [r5, r3]
  3550aa:	e76c      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  3550ac:	4933      	ldr	r1, [pc, #204]	(35517c <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x374>)
  3550ae:	23b4      	movs	r3, #180
  3550b0:	58c0      	ldr	r0, [r0, r3]
  3550b2:	1861      	adds	r1, r4, r1
  3550b4:	f05c fbdc 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3550b8:	23ce      	movs	r3, #206
  3550ba:	005b      	lsls	r3, r3, #1
  3550bc:	50e8      	str	r0, [r5, r3]
  3550be:	e762      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  3550c0:	492f      	ldr	r1, [pc, #188]	(355180 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x378>)
  3550c2:	23b4      	movs	r3, #180
  3550c4:	58c0      	ldr	r0, [r0, r3]
  3550c6:	1861      	adds	r1, r4, r1
  3550c8:	f05c fbd2 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3550cc:	23cc      	movs	r3, #204
  3550ce:	005b      	lsls	r3, r3, #1
  3550d0:	50e8      	str	r0, [r5, r3]
  3550d2:	e758      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  3550d4:	492b      	ldr	r1, [pc, #172]	(355184 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x37c>)
  3550d6:	23b4      	movs	r3, #180
  3550d8:	58c0      	ldr	r0, [r0, r3]
  3550da:	1861      	adds	r1, r4, r1
  3550dc:	f05c fbc8 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3550e0:	23ca      	movs	r3, #202
  3550e2:	005b      	lsls	r3, r3, #1
  3550e4:	50e8      	str	r0, [r5, r3]
  3550e6:	e74e      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  3550e8:	4927      	ldr	r1, [pc, #156]	(355188 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x380>)
  3550ea:	23b4      	movs	r3, #180
  3550ec:	58c0      	ldr	r0, [r0, r3]
  3550ee:	1861      	adds	r1, r4, r1
  3550f0:	f05c fbbe 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3550f4:	23c8      	movs	r3, #200
  3550f6:	005b      	lsls	r3, r3, #1
  3550f8:	50e8      	str	r0, [r5, r3]
  3550fa:	e744      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  3550fc:	4923      	ldr	r1, [pc, #140]	(35518c <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x384>)
  3550fe:	23b4      	movs	r3, #180
  355100:	58c0      	ldr	r0, [r0, r3]
  355102:	1861      	adds	r1, r4, r1
  355104:	f05c fbb4 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  355108:	23c6      	movs	r3, #198
  35510a:	005b      	lsls	r3, r3, #1
  35510c:	50e8      	str	r0, [r5, r3]
  35510e:	e73a      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  355110:	491f      	ldr	r1, [pc, #124]	(355190 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x388>)
  355112:	23b4      	movs	r3, #180
  355114:	58c0      	ldr	r0, [r0, r3]
  355116:	1861      	adds	r1, r4, r1
  355118:	f05c fbaa 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  35511c:	23c4      	movs	r3, #196
  35511e:	005b      	lsls	r3, r3, #1
  355120:	50e8      	str	r0, [r5, r3]
  355122:	e730      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  355124:	491b      	ldr	r1, [pc, #108]	(355194 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x38c>)
  355126:	23b4      	movs	r3, #180
  355128:	58c0      	ldr	r0, [r0, r3]
  35512a:	1861      	adds	r1, r4, r1
  35512c:	f05c fba0 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  355130:	23c2      	movs	r3, #194
  355132:	005b      	lsls	r3, r3, #1
  355134:	50e8      	str	r0, [r5, r3]
  355136:	e726      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  355138:	0031ed6a 	.word	0x0031ed6a
  35513c:	00002ec8 	.word	0x00002ec8
  355140:	fff4f73c 	.word	0xfff4f73c
  355144:	fff4f554 	.word	0xfff4f554
  355148:	fff4f710 	.word	0xfff4f710
  35514c:	fff4f334 	.word	0xfff4f334
  355150:	fff4f6fc 	.word	0xfff4f6fc
  355154:	fff4f6e4 	.word	0xfff4f6e4
  355158:	fff4f6d0 	.word	0xfff4f6d0
  35515c:	fff4f6bc 	.word	0xfff4f6bc
  355160:	fff4f6ac 	.word	0xfff4f6ac
  355164:	fff4f690 	.word	0xfff4f690
  355168:	fff4f674 	.word	0xfff4f674
  35516c:	fff4f660 	.word	0xfff4f660
  355170:	fff4f648 	.word	0xfff4f648
  355174:	fff4f62c 	.word	0xfff4f62c
  355178:	fff4f60c 	.word	0xfff4f60c
  35517c:	fff4f5f0 	.word	0xfff4f5f0
  355180:	fff4f5d8 	.word	0xfff4f5d8
  355184:	fff4f5c0 	.word	0xfff4f5c0
  355188:	fff4f5a4 	.word	0xfff4f5a4
  35518c:	fff4f58c 	.word	0xfff4f58c
  355190:	fff4f574 	.word	0xfff4f574
  355194:	fff4f558 	.word	0xfff4f558
  355198:	4931      	ldr	r1, [pc, #196]	(355260 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x458>)
  35519a:	23b4      	movs	r3, #180
  35519c:	58c0      	ldr	r0, [r0, r3]
  35519e:	1861      	adds	r1, r4, r1
  3551a0:	f05c fb66 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3551a4:	23c0      	movs	r3, #192
  3551a6:	005b      	lsls	r3, r3, #1
  3551a8:	50e8      	str	r0, [r5, r3]
  3551aa:	23f2      	movs	r3, #242
  3551ac:	005b      	lsls	r3, r3, #1
  3551ae:	58eb      	ldr	r3, [r5, r3]
  3551b0:	4683      	mov	fp, r0
  3551b2:	3301      	adds	r3, #1
  3551b4:	d000      	beq.n	3551b8 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x3b0>
  3551b6:	e6e6      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  3551b8:	466b      	mov	r3, sp
  3551ba:	3324      	adds	r3, #36
  3551bc:	9304      	str	r3, [sp, #16]
  3551be:	9904      	ldr	r1, [sp, #16]
  3551c0:	2300      	movs	r3, #0
  3551c2:	466a      	mov	r2, sp
  3551c4:	700b      	strb	r3, [r1, #0]
  3551c6:	704b      	strb	r3, [r1, #1]
  3551c8:	6803      	ldr	r3, [r0, #0]
  3551ca:	4926      	ldr	r1, [pc, #152]	(355264 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x45c>)
  3551cc:	3258      	adds	r2, #88
  3551ce:	6a1b      	ldr	r3, [r3, #32]
  3551d0:	1861      	adds	r1, r4, r1
  3551d2:	1c10      	adds	r0, r2, #0
  3551d4:	9305      	str	r3, [sp, #20]
  3551d6:	9203      	str	r2, [sp, #12]
  3551d8:	f7ff fd64 	bl	354ca4 <_ZN7gameswf9tu_stringC1EPKc>
  3551dc:	9903      	ldr	r1, [sp, #12]
  3551de:	9b05      	ldr	r3, [sp, #20]
  3551e0:	4658      	mov	r0, fp
  3551e2:	9a04      	ldr	r2, [sp, #16]
  3551e4:	4798      	blx	r3
  3551e6:	9903      	ldr	r1, [sp, #12]
  3551e8:	2300      	movs	r3, #0
  3551ea:	56cb      	ldrsb	r3, [r1, r3]
  3551ec:	3301      	adds	r3, #1
  3551ee:	d032      	beq.n	355256 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x44e>
  3551f0:	9804      	ldr	r0, [sp, #16]
  3551f2:	f050 fcf9 	bl	3a5be8 <_ZNK7gameswf8as_value9to_numberEv>
  3551f6:	22f2      	movs	r2, #242
  3551f8:	0053      	lsls	r3, r2, #1
  3551fa:	469b      	mov	fp, r3
  3551fc:	f729 ee22 	blx	27ee44 <_stack+0x1fee44>
  355200:	4659      	mov	r1, fp
  355202:	5068      	str	r0, [r5, r1]
  355204:	9804      	ldr	r0, [sp, #16]
  355206:	f050 f9ef 	bl	3a55e8 <_ZN7gameswf8as_value9drop_refsEv>
  35520a:	e6bc      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  35520c:	4916      	ldr	r1, [pc, #88]	(355268 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x460>)
  35520e:	23b4      	movs	r3, #180
  355210:	58c0      	ldr	r0, [r0, r3]
  355212:	1861      	adds	r1, r4, r1
  355214:	f05c fb2c 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  355218:	23be      	movs	r3, #190
  35521a:	005b      	lsls	r3, r3, #1
  35521c:	50e8      	str	r0, [r5, r3]
  35521e:	e6b2      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  355220:	4912      	ldr	r1, [pc, #72]	(35526c <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x464>)
  355222:	23b4      	movs	r3, #180
  355224:	58c0      	ldr	r0, [r0, r3]
  355226:	1861      	adds	r1, r4, r1
  355228:	f05c fb22 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  35522c:	23bc      	movs	r3, #188
  35522e:	005b      	lsls	r3, r3, #1
  355230:	50e8      	str	r0, [r5, r3]
  355232:	e6a8      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  355234:	490e      	ldr	r1, [pc, #56]	(355270 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x468>)
  355236:	23b4      	movs	r3, #180
  355238:	58c0      	ldr	r0, [r0, r3]
  35523a:	1861      	adds	r1, r4, r1
  35523c:	f05c fb18 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  355240:	23e8      	movs	r3, #232
  355242:	005b      	lsls	r3, r3, #1
  355244:	50e8      	str	r0, [r5, r3]
  355246:	e69e      	b.n	354f86 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x17e>
  355248:	68c8      	ldr	r0, [r1, #12]
  35524a:	6889      	ldr	r1, [r1, #8]
  35524c:	f022 fb0a 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  355250:	e641      	b.n	354ed6 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0xce>
  355252:	f729 eafe 	blx	27e850 <_stack+0x1fe850>
  355256:	68c8      	ldr	r0, [r1, #12]
  355258:	6889      	ldr	r1, [r1, #8]
  35525a:	f022 fb03 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  35525e:	e7c7      	b.n	3551f0 <_ZN11MenuManager7setTextENS_5eTextEPKcPi+0x3e8>
  355260:	fff4f53c 	.word	0xfff4f53c
  355264:	fff4f554 	.word	0xfff4f554
  355268:	fff4f528 	.word	0xfff4f528
  35526c:	fff4f514 	.word	0xfff4f514
  355270:	fff4f724 	.word	0xfff4f724
