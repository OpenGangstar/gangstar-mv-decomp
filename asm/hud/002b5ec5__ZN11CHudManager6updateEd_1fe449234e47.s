/* _ZN11CHudManager6updateEd
 * CHudManager::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50289
 * Address: 0x002b5ec5  Size: 0x3f8
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50289
 * Status: analysis listing
 */

002b5ec4 <_ZN11CHudManager6updateEd>:
  2b5ec4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b5ec6:	465f      	mov	r7, fp
  2b5ec8:	4656      	mov	r6, sl
  2b5eca:	464d      	mov	r5, r9
  2b5ecc:	4644      	mov	r4, r8
  2b5ece:	b4f0      	push	{r4, r5, r6, r7}
  2b5ed0:	4cc7      	ldr	r4, [pc, #796]	(2b61f0 <_ZN11CHudManager6updateEd+0x32c>)
  2b5ed2:	49c8      	ldr	r1, [pc, #800]	(2b61f4 <_ZN11CHudManager6updateEd+0x330>)
  2b5ed4:	1c07      	adds	r7, r0, #0
  2b5ed6:	44a5      	add	sp, r4
  2b5ed8:	4479      	add	r1, pc
  2b5eda:	9101      	str	r1, [sp, #4]
  2b5edc:	1c10      	adds	r0, r2, #0
  2b5ede:	1c19      	adds	r1, r3, #0
  2b5ee0:	9a01      	ldr	r2, [sp, #4]
  2b5ee2:	4bc5      	ldr	r3, [pc, #788]	(2b61f8 <_ZN11CHudManager6updateEd+0x334>)
  2b5ee4:	58d4      	ldr	r4, [r2, r3]
  2b5ee6:	f7c8 efae 	blx	27ee44 <_stack+0x1fee44>
  2b5eea:	6020      	str	r0, [r4, #0]
  2b5eec:	f7cc fa8c 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b5ef0:	2300      	movs	r3, #0
  2b5ef2:	aa88      	add	r2, sp, #544
  2b5ef4:	a989      	add	r1, sp, #548
  2b5ef6:	9389      	str	r3, [sp, #548]
  2b5ef8:	9388      	str	r3, [sp, #544]
  2b5efa:	f7cd fbf5 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  2b5efe:	6f7a      	ldr	r2, [r7, #116]
  2b5f00:	2360      	movs	r3, #96
  2b5f02:	5cd3      	ldrb	r3, [r2, r3]
  2b5f04:	2b00      	cmp	r3, #0
  2b5f06:	d100      	bne.n	2b5f0a <_ZN11CHudManager6updateEd+0x46>
  2b5f08:	e0a3      	b.n	2b6052 <_ZN11CHudManager6updateEd+0x18e>
  2b5f0a:	6fbb      	ldr	r3, [r7, #120]
  2b5f0c:	2101      	movs	r1, #1
  2b5f0e:	6f5a      	ldr	r2, [r3, #116]
  2b5f10:	438a      	bics	r2, r1
  2b5f12:	675a      	str	r2, [r3, #116]
  2b5f14:	23e8      	movs	r3, #232
  2b5f16:	5cfb      	ldrb	r3, [r7, r3]
  2b5f18:	2b00      	cmp	r3, #0
  2b5f1a:	d179      	bne.n	2b6010 <_ZN11CHudManager6updateEd+0x14c>
  2b5f1c:	4bb7      	ldr	r3, [pc, #732]	(2b61fc <_ZN11CHudManager6updateEd+0x338>)
  2b5f1e:	9901      	ldr	r1, [sp, #4]
  2b5f20:	22d8      	movs	r2, #216
  2b5f22:	58ba      	ldr	r2, [r7, r2]
  2b5f24:	58cb      	ldr	r3, [r1, r3]
  2b5f26:	681e      	ldr	r6, [r3, #0]
  2b5f28:	23d4      	movs	r3, #212
  2b5f2a:	58fb      	ldr	r3, [r7, r3]
  2b5f2c:	1ad2      	subs	r2, r2, r3
  2b5f2e:	1092      	asrs	r2, r2, #2
  2b5f30:	2a00      	cmp	r2, #0
  2b5f32:	d100      	bne.n	2b5f36 <_ZN11CHudManager6updateEd+0x72>
  2b5f34:	e152      	b.n	2b61dc <_ZN11CHudManager6updateEd+0x318>
  2b5f36:	466a      	mov	r2, sp
  2b5f38:	3211      	adds	r2, #17
  2b5f3a:	2100      	movs	r1, #0
  2b5f3c:	32ff      	adds	r2, #255
  2b5f3e:	4688      	mov	r8, r1
  2b5f40:	9102      	str	r1, [sp, #8]
  2b5f42:	9203      	str	r2, [sp, #12]
  2b5f44:	21d8      	movs	r1, #216
  2b5f46:	1c3a      	adds	r2, r7, #0
  2b5f48:	ac84      	add	r4, sp, #528
  2b5f4a:	4647      	mov	r7, r8
  2b5f4c:	468b      	mov	fp, r1
  2b5f4e:	4690      	mov	r8, r2
  2b5f50:	e01c      	b.n	2b5f8c <_ZN11CHudManager6updateEd+0xc8>
  2b5f52:	682b      	ldr	r3, [r5, #0]
  2b5f54:	1c28      	adds	r0, r5, #0
  2b5f56:	695b      	ldr	r3, [r3, #20]
  2b5f58:	4798      	blx	r3
  2b5f5a:	2800      	cmp	r0, #0
  2b5f5c:	d000      	beq.n	2b5f60 <_ZN11CHudManager6updateEd+0x9c>
  2b5f5e:	e07e      	b.n	2b605e <_ZN11CHudManager6updateEd+0x19a>
  2b5f60:	6833      	ldr	r3, [r6, #0]
  2b5f62:	1c21      	adds	r1, r4, #0
  2b5f64:	1c30      	adds	r0, r6, #0
  2b5f66:	6bdb      	ldr	r3, [r3, #60]
  2b5f68:	4798      	blx	r3
  2b5f6a:	1c41      	adds	r1, r0, #1
  2b5f6c:	1e4b      	subs	r3, r1, #1
  2b5f6e:	4199      	sbcs	r1, r3
  2b5f70:	1c28      	adds	r0, r5, #0
  2b5f72:	f004 fcf9 	bl	2ba968 <_ZN10HudElement23setWasInRegionLastFrameEb>
  2b5f76:	4641      	mov	r1, r8
  2b5f78:	22d4      	movs	r2, #212
  2b5f7a:	588b      	ldr	r3, [r1, r2]
  2b5f7c:	4459      	add	r1, fp
  2b5f7e:	680a      	ldr	r2, [r1, #0]
  2b5f80:	3701      	adds	r7, #1
  2b5f82:	1ad2      	subs	r2, r2, r3
  2b5f84:	1092      	asrs	r2, r2, #2
  2b5f86:	4297      	cmp	r7, r2
  2b5f88:	d300      	bcc.n	2b5f8c <_ZN11CHudManager6updateEd+0xc8>
  2b5f8a:	e07b      	b.n	2b6084 <_ZN11CHudManager6updateEd+0x1c0>
  2b5f8c:	00ba      	lsls	r2, r7, #2
  2b5f8e:	58d5      	ldr	r5, [r2, r3]
  2b5f90:	1c20      	adds	r0, r4, #0
  2b5f92:	682b      	ldr	r3, [r5, #0]
  2b5f94:	1c29      	adds	r1, r5, #0
  2b5f96:	69db      	ldr	r3, [r3, #28]
  2b5f98:	4798      	blx	r3
  2b5f9a:	9a89      	ldr	r2, [sp, #548]
  2b5f9c:	6820      	ldr	r0, [r4, #0]
  2b5f9e:	1c11      	adds	r1, r2, #0
  2b5fa0:	4692      	mov	sl, r2
  2b5fa2:	f7c9 e8f4 	blx	27f18c <_stack+0x1ff18c>
  2b5fa6:	9b88      	ldr	r3, [sp, #544]
  2b5fa8:	6020      	str	r0, [r4, #0]
  2b5faa:	6860      	ldr	r0, [r4, #4]
  2b5fac:	1c19      	adds	r1, r3, #0
  2b5fae:	4699      	mov	r9, r3
  2b5fb0:	f7c9 e8ec 	blx	27f18c <_stack+0x1ff18c>
  2b5fb4:	68a1      	ldr	r1, [r4, #8]
  2b5fb6:	6060      	str	r0, [r4, #4]
  2b5fb8:	4650      	mov	r0, sl
  2b5fba:	f7c9 e8e8 	blx	27f18c <_stack+0x1ff18c>
  2b5fbe:	68e1      	ldr	r1, [r4, #12]
  2b5fc0:	60a0      	str	r0, [r4, #8]
  2b5fc2:	4648      	mov	r0, r9
  2b5fc4:	f7c9 e8e2 	blx	27f18c <_stack+0x1ff18c>
  2b5fc8:	60e0      	str	r0, [r4, #12]
  2b5fca:	6833      	ldr	r3, [r6, #0]
  2b5fcc:	1c21      	adds	r1, r4, #0
  2b5fce:	1c30      	adds	r0, r6, #0
  2b5fd0:	6b9b      	ldr	r3, [r3, #56]
  2b5fd2:	4798      	blx	r3
  2b5fd4:	1c01      	adds	r1, r0, #0
  2b5fd6:	4682      	mov	sl, r0
  2b5fd8:	3101      	adds	r1, #1
  2b5fda:	d1ba      	bne.n	2b5f52 <_ZN11CHudManager6updateEd+0x8e>
  2b5fdc:	682b      	ldr	r3, [r5, #0]
  2b5fde:	1c28      	adds	r0, r5, #0
  2b5fe0:	6b1b      	ldr	r3, [r3, #48]
  2b5fe2:	4798      	blx	r3
  2b5fe4:	2800      	cmp	r0, #0
  2b5fe6:	d0bb      	beq.n	2b5f60 <_ZN11CHudManager6updateEd+0x9c>
  2b5fe8:	1c28      	adds	r0, r5, #0
  2b5fea:	2100      	movs	r1, #0
  2b5fec:	2200      	movs	r2, #0
  2b5fee:	f004 fca3 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b5ff2:	682b      	ldr	r3, [r5, #0]
  2b5ff4:	1c28      	adds	r0, r5, #0
  2b5ff6:	6adb      	ldr	r3, [r3, #44]
  2b5ff8:	4798      	blx	r3
  2b5ffa:	e7b1      	b.n	2b5f60 <_ZN11CHudManager6updateEd+0x9c>
  2b5ffc:	6833      	ldr	r3, [r6, #0]
  2b5ffe:	1c30      	adds	r0, r6, #0
  2b6000:	689b      	ldr	r3, [r3, #8]
  2b6002:	4798      	blx	r3
  2b6004:	2800      	cmp	r0, #0
  2b6006:	d003      	beq.n	2b6010 <_ZN11CHudManager6updateEd+0x14c>
  2b6008:	5978      	ldr	r0, [r7, r5]
  2b600a:	6803      	ldr	r3, [r0, #0]
  2b600c:	685b      	ldr	r3, [r3, #4]
  2b600e:	4798      	blx	r3
  2b6010:	6878      	ldr	r0, [r7, #4]
  2b6012:	68fb      	ldr	r3, [r7, #12]
  2b6014:	4298      	cmp	r0, r3
  2b6016:	d100      	bne.n	2b601a <_ZN11CHudManager6updateEd+0x156>
  2b6018:	e075      	b.n	2b6106 <_ZN11CHudManager6updateEd+0x242>
  2b601a:	4d79      	ldr	r5, [pc, #484]	(2b6200 <_ZN11CHudManager6updateEd+0x33c>)
  2b601c:	9901      	ldr	r1, [sp, #4]
  2b601e:	594c      	ldr	r4, [r1, r5]
  2b6020:	6820      	ldr	r0, [r4, #0]
  2b6022:	2800      	cmp	r0, #0
  2b6024:	d00c      	beq.n	2b6040 <_ZN11CHudManager6updateEd+0x17c>
  2b6026:	687a      	ldr	r2, [r7, #4]
  2b6028:	68bb      	ldr	r3, [r7, #8]
  2b602a:	429a      	cmp	r2, r3
  2b602c:	d100      	bne.n	2b6030 <_ZN11CHudManager6updateEd+0x16c>
  2b602e:	e0b3      	b.n	2b6198 <_ZN11CHudManager6updateEd+0x2d4>
  2b6030:	f071 fd20 	bl	327a74 <_ZN6Player18showWeaponSelectorEv>
  2b6034:	2800      	cmp	r0, #0
  2b6036:	d154      	bne.n	2b60e2 <_ZN11CHudManager6updateEd+0x21e>
  2b6038:	2100      	movs	r1, #0
  2b603a:	1c38      	adds	r0, r7, #0
  2b603c:	f7ff fdc8 	bl	2b5bd0 <_ZN11CHudManager18toggleAttackButtonEb>
  2b6040:	238b      	movs	r3, #139
  2b6042:	009b      	lsls	r3, r3, #2
  2b6044:	449d      	add	sp, r3
  2b6046:	bc3c      	pop	{r2, r3, r4, r5}
  2b6048:	4690      	mov	r8, r2
  2b604a:	4699      	mov	r9, r3
  2b604c:	46a2      	mov	sl, r4
  2b604e:	46ab      	mov	fp, r5
  2b6050:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b6052:	6fbb      	ldr	r3, [r7, #120]
  2b6054:	2201      	movs	r2, #1
  2b6056:	6f59      	ldr	r1, [r3, #116]
  2b6058:	430a      	orrs	r2, r1
  2b605a:	675a      	str	r2, [r3, #116]
  2b605c:	e75a      	b.n	2b5f14 <_ZN11CHudManager6updateEd+0x50>
  2b605e:	2200      	movs	r2, #0
  2b6060:	1c28      	adds	r0, r5, #0
  2b6062:	2100      	movs	r1, #0
  2b6064:	f004 fc68 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b6068:	682b      	ldr	r3, [r5, #0]
  2b606a:	4651      	mov	r1, sl
  2b606c:	1c28      	adds	r0, r5, #0
  2b606e:	6a9b      	ldr	r3, [r3, #40]
  2b6070:	4798      	blx	r3
  2b6072:	9a02      	ldr	r2, [sp, #8]
  2b6074:	9903      	ldr	r1, [sp, #12]
  2b6076:	0093      	lsls	r3, r2, #2
  2b6078:	4652      	mov	r2, sl
  2b607a:	505a      	str	r2, [r3, r1]
  2b607c:	9b02      	ldr	r3, [sp, #8]
  2b607e:	3301      	adds	r3, #1
  2b6080:	9302      	str	r3, [sp, #8]
  2b6082:	e76d      	b.n	2b5f60 <_ZN11CHudManager6updateEd+0x9c>
  2b6084:	9a02      	ldr	r2, [sp, #8]
  2b6086:	9b03      	ldr	r3, [sp, #12]
  2b6088:	4647      	mov	r7, r8
  2b608a:	0091      	lsls	r1, r2, #2
  2b608c:	1859      	adds	r1, r3, r1
  2b608e:	9803      	ldr	r0, [sp, #12]
  2b6090:	ac04      	add	r4, sp, #16
  2b6092:	f7ff fef7 	bl	2b5e84 <_ZSt4sortIPlEvT_S1_>
  2b6096:	25e0      	movs	r5, #224
  2b6098:	1c30      	adds	r0, r6, #0
  2b609a:	1c21      	adds	r1, r4, #0
  2b609c:	2240      	movs	r2, #64
  2b609e:	f0b1 fcd3 	bl	367a48 <_ZNK15TouchScreenBase14getTouchIDListEPlj>
  2b60a2:	597e      	ldr	r6, [r7, r5]
  2b60a4:	2e00      	cmp	r6, #0
  2b60a6:	d0b3      	beq.n	2b6010 <_ZN11CHudManager6updateEd+0x14c>
  2b60a8:	9902      	ldr	r1, [sp, #8]
  2b60aa:	4288      	cmp	r0, r1
  2b60ac:	d9a6      	bls.n	2b5ffc <_ZN11CHudManager6updateEd+0x138>
  2b60ae:	2800      	cmp	r0, #0
  2b60b0:	d0ae      	beq.n	2b6010 <_ZN11CHudManager6updateEd+0x14c>
  2b60b2:	2900      	cmp	r1, #0
  2b60b4:	d100      	bne.n	2b60b8 <_ZN11CHudManager6updateEd+0x1f4>
  2b60b6:	e0f8      	b.n	2b62aa <_ZN11CHudManager6updateEd+0x3e6>
  2b60b8:	9b03      	ldr	r3, [sp, #12]
  2b60ba:	6821      	ldr	r1, [r4, #0]
  2b60bc:	681a      	ldr	r2, [r3, #0]
  2b60be:	2300      	movs	r3, #0
  2b60c0:	4291      	cmp	r1, r2
  2b60c2:	d117      	bne.n	2b60f4 <_ZN11CHudManager6updateEd+0x230>
  2b60c4:	46b4      	mov	ip, r6
  2b60c6:	9d02      	ldr	r5, [sp, #8]
  2b60c8:	9e03      	ldr	r6, [sp, #12]
  2b60ca:	e006      	b.n	2b60da <_ZN11CHudManager6updateEd+0x216>
  2b60cc:	42ab      	cmp	r3, r5
  2b60ce:	d216      	bcs.n	2b60fe <_ZN11CHudManager6updateEd+0x23a>
  2b60d0:	009a      	lsls	r2, r3, #2
  2b60d2:	58a1      	ldr	r1, [r4, r2]
  2b60d4:	58b2      	ldr	r2, [r6, r2]
  2b60d6:	4291      	cmp	r1, r2
  2b60d8:	d10b      	bne.n	2b60f2 <_ZN11CHudManager6updateEd+0x22e>
  2b60da:	3301      	adds	r3, #1
  2b60dc:	4298      	cmp	r0, r3
  2b60de:	d8f5      	bhi.n	2b60cc <_ZN11CHudManager6updateEd+0x208>
  2b60e0:	e796      	b.n	2b6010 <_ZN11CHudManager6updateEd+0x14c>
  2b60e2:	f052 fe51 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2b60e6:	f050 fe37 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2b60ea:	2101      	movs	r1, #1
  2b60ec:	2800      	cmp	r0, #0
  2b60ee:	d0a4      	beq.n	2b603a <_ZN11CHudManager6updateEd+0x176>
  2b60f0:	e7a2      	b.n	2b6038 <_ZN11CHudManager6updateEd+0x174>
  2b60f2:	4666      	mov	r6, ip
  2b60f4:	6833      	ldr	r3, [r6, #0]
  2b60f6:	1c30      	adds	r0, r6, #0
  2b60f8:	681b      	ldr	r3, [r3, #0]
  2b60fa:	4798      	blx	r3
  2b60fc:	e788      	b.n	2b6010 <_ZN11CHudManager6updateEd+0x14c>
  2b60fe:	009b      	lsls	r3, r3, #2
  2b6100:	4666      	mov	r6, ip
  2b6102:	5919      	ldr	r1, [r3, r4]
  2b6104:	e7f6      	b.n	2b60f4 <_ZN11CHudManager6updateEd+0x230>
  2b6106:	6803      	ldr	r3, [r0, #0]
  2b6108:	689b      	ldr	r3, [r3, #8]
  2b610a:	4798      	blx	r3
  2b610c:	2800      	cmp	r0, #0
  2b610e:	d100      	bne.n	2b6112 <_ZN11CHudManager6updateEd+0x24e>
  2b6110:	e783      	b.n	2b601a <_ZN11CHudManager6updateEd+0x156>
  2b6112:	68fb      	ldr	r3, [r7, #12]
  2b6114:	2480      	movs	r4, #128
  2b6116:	0464      	lsls	r4, r4, #17
  2b6118:	689d      	ldr	r5, [r3, #8]
  2b611a:	4025      	ands	r5, r4
  2b611c:	f09f fede 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2b6120:	f09e fc2a 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  2b6124:	2800      	cmp	r0, #0
  2b6126:	d000      	beq.n	2b612a <_ZN11CHudManager6updateEd+0x266>
  2b6128:	e098      	b.n	2b625c <_ZN11CHudManager6updateEd+0x398>
  2b612a:	68fb      	ldr	r3, [r7, #12]
  2b612c:	689a      	ldr	r2, [r3, #8]
  2b612e:	4314      	orrs	r4, r2
  2b6130:	609c      	str	r4, [r3, #8]
  2b6132:	68fb      	ldr	r3, [r7, #12]
  2b6134:	2210      	movs	r2, #16
  2b6136:	6899      	ldr	r1, [r3, #8]
  2b6138:	430a      	orrs	r2, r1
  2b613a:	609a      	str	r2, [r3, #8]
  2b613c:	68f8      	ldr	r0, [r7, #12]
  2b613e:	1e6b      	subs	r3, r5, #1
  2b6140:	419d      	sbcs	r5, r3
  2b6142:	2301      	movs	r3, #1
  2b6144:	7ac2      	ldrb	r2, [r0, #11]
  2b6146:	4013      	ands	r3, r2
  2b6148:	429d      	cmp	r5, r3
  2b614a:	d006      	beq.n	2b615a <_ZN11CHudManager6updateEd+0x296>
  2b614c:	6803      	ldr	r3, [r0, #0]
  2b614e:	685b      	ldr	r3, [r3, #4]
  2b6150:	4798      	blx	r3
  2b6152:	68f8      	ldr	r0, [r7, #12]
  2b6154:	6803      	ldr	r3, [r0, #0]
  2b6156:	681b      	ldr	r3, [r3, #0]
  2b6158:	4798      	blx	r3
  2b615a:	4d29      	ldr	r5, [pc, #164]	(2b6200 <_ZN11CHudManager6updateEd+0x33c>)
  2b615c:	9b01      	ldr	r3, [sp, #4]
  2b615e:	595c      	ldr	r4, [r3, r5]
  2b6160:	6820      	ldr	r0, [r4, #0]
  2b6162:	2800      	cmp	r0, #0
  2b6164:	d068      	beq.n	2b6238 <_ZN11CHudManager6updateEd+0x374>
  2b6166:	6803      	ldr	r3, [r0, #0]
  2b6168:	6c5b      	ldr	r3, [r3, #68]
  2b616a:	4798      	blx	r3
  2b616c:	2800      	cmp	r0, #0
  2b616e:	d063      	beq.n	2b6238 <_ZN11CHudManager6updateEd+0x374>
  2b6170:	6820      	ldr	r0, [r4, #0]
  2b6172:	6803      	ldr	r3, [r0, #0]
  2b6174:	6c5b      	ldr	r3, [r3, #68]
  2b6176:	4798      	blx	r3
  2b6178:	2392      	movs	r3, #146
  2b617a:	005b      	lsls	r3, r3, #1
  2b617c:	5cc3      	ldrb	r3, [r0, r3]
  2b617e:	2b00      	cmp	r3, #0
  2b6180:	d05a      	beq.n	2b6238 <_ZN11CHudManager6updateEd+0x374>
  2b6182:	23a8      	movs	r3, #168
  2b6184:	58f8      	ldr	r0, [r7, r3]
  2b6186:	6803      	ldr	r3, [r0, #0]
  2b6188:	68db      	ldr	r3, [r3, #12]
  2b618a:	4798      	blx	r3
  2b618c:	23a0      	movs	r3, #160
  2b618e:	58f8      	ldr	r0, [r7, r3]
  2b6190:	6803      	ldr	r3, [r0, #0]
  2b6192:	691b      	ldr	r3, [r3, #16]
  2b6194:	4798      	blx	r3
  2b6196:	e741      	b.n	2b601c <_ZN11CHudManager6updateEd+0x158>
  2b6198:	6813      	ldr	r3, [r2, #0]
  2b619a:	1c10      	adds	r0, r2, #0
  2b619c:	689b      	ldr	r3, [r3, #8]
  2b619e:	4798      	blx	r3
  2b61a0:	2800      	cmp	r0, #0
  2b61a2:	d023      	beq.n	2b61ec <_ZN11CHudManager6updateEd+0x328>
  2b61a4:	6820      	ldr	r0, [r4, #0]
  2b61a6:	4b17      	ldr	r3, [pc, #92]	(2b6204 <_ZN11CHudManager6updateEd+0x340>)
  2b61a8:	5cc3      	ldrb	r3, [r0, r3]
  2b61aa:	2b00      	cmp	r3, #0
  2b61ac:	d130      	bne.n	2b6210 <_ZN11CHudManager6updateEd+0x34c>
  2b61ae:	4a16      	ldr	r2, [pc, #88]	(2b6208 <_ZN11CHudManager6updateEd+0x344>)
  2b61b0:	2301      	movs	r3, #1
  2b61b2:	5c82      	ldrb	r2, [r0, r2]
  2b61b4:	405a      	eors	r2, r3
  2b61b6:	0612      	lsls	r2, r2, #24
  2b61b8:	2a00      	cmp	r2, #0
  2b61ba:	d029      	beq.n	2b6210 <_ZN11CHudManager6updateEd+0x34c>
  2b61bc:	4a13      	ldr	r2, [pc, #76]	(2b620c <_ZN11CHudManager6updateEd+0x348>)
  2b61be:	5c82      	ldrb	r2, [r0, r2]
  2b61c0:	4053      	eors	r3, r2
  2b61c2:	061b      	lsls	r3, r3, #24
  2b61c4:	2b00      	cmp	r3, #0
  2b61c6:	d023      	beq.n	2b6210 <_ZN11CHudManager6updateEd+0x34c>
  2b61c8:	6803      	ldr	r3, [r0, #0]
  2b61ca:	6c9b      	ldr	r3, [r3, #72]
  2b61cc:	4798      	blx	r3
  2b61ce:	f00f fa1f 	bl	2c5610 <_ZN6Weapon4showEv>
  2b61d2:	6d38      	ldr	r0, [r7, #80]
  2b61d4:	6803      	ldr	r3, [r0, #0]
  2b61d6:	691b      	ldr	r3, [r3, #16]
  2b61d8:	4798      	blx	r3
  2b61da:	e731      	b.n	2b6040 <_ZN11CHudManager6updateEd+0x17c>
  2b61dc:	466a      	mov	r2, sp
  2b61de:	3211      	adds	r2, #17
  2b61e0:	32ff      	adds	r2, #255
  2b61e2:	2300      	movs	r3, #0
  2b61e4:	9203      	str	r2, [sp, #12]
  2b61e6:	1c11      	adds	r1, r2, #0
  2b61e8:	9302      	str	r3, [sp, #8]
  2b61ea:	e750      	b.n	2b608e <_ZN11CHudManager6updateEd+0x1ca>
  2b61ec:	6820      	ldr	r0, [r4, #0]
  2b61ee:	e71f      	b.n	2b6030 <_ZN11CHudManager6updateEd+0x16c>
  2b61f0:	fffffdd4 	.word	0xfffffdd4
  2b61f4:	003bdcac 	.word	0x003bdcac
  2b61f8:	00000778 	.word	0x00000778
  2b61fc:	00000554 	.word	0x00000554
  2b6200:	00002844 	.word	0x00002844
  2b6204:	00000669 	.word	0x00000669
  2b6208:	00000459 	.word	0x00000459
  2b620c:	0000045a 	.word	0x0000045a
  2b6210:	6803      	ldr	r3, [r0, #0]
  2b6212:	6c9b      	ldr	r3, [r3, #72]
  2b6214:	4798      	blx	r3
  2b6216:	f00f f985 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2b621a:	280a      	cmp	r0, #10
  2b621c:	d03a      	beq.n	2b6294 <_ZN11CHudManager6updateEd+0x3d0>
  2b621e:	9901      	ldr	r1, [sp, #4]
  2b6220:	594b      	ldr	r3, [r1, r5]
  2b6222:	6818      	ldr	r0, [r3, #0]
  2b6224:	6803      	ldr	r3, [r0, #0]
  2b6226:	6c9b      	ldr	r3, [r3, #72]
  2b6228:	4798      	blx	r3
  2b622a:	f00f fa17 	bl	2c565c <_ZN6Weapon4hideEv>
  2b622e:	6d38      	ldr	r0, [r7, #80]
  2b6230:	6803      	ldr	r3, [r0, #0]
  2b6232:	68db      	ldr	r3, [r3, #12]
  2b6234:	4798      	blx	r3
  2b6236:	e703      	b.n	2b6040 <_ZN11CHudManager6updateEd+0x17c>
  2b6238:	24a0      	movs	r4, #160
  2b623a:	5938      	ldr	r0, [r7, r4]
  2b623c:	6803      	ldr	r3, [r0, #0]
  2b623e:	695b      	ldr	r3, [r3, #20]
  2b6240:	4798      	blx	r3
  2b6242:	2800      	cmp	r0, #0
  2b6244:	d100      	bne.n	2b6248 <_ZN11CHudManager6updateEd+0x384>
  2b6246:	e6e9      	b.n	2b601c <_ZN11CHudManager6updateEd+0x158>
  2b6248:	5938      	ldr	r0, [r7, r4]
  2b624a:	6803      	ldr	r3, [r0, #0]
  2b624c:	68db      	ldr	r3, [r3, #12]
  2b624e:	4798      	blx	r3
  2b6250:	23a8      	movs	r3, #168
  2b6252:	58f8      	ldr	r0, [r7, r3]
  2b6254:	6803      	ldr	r3, [r0, #0]
  2b6256:	691b      	ldr	r3, [r3, #16]
  2b6258:	4798      	blx	r3
  2b625a:	e6df      	b.n	2b601c <_ZN11CHudManager6updateEd+0x158>
  2b625c:	f09f fe3e 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2b6260:	f09e fb8a 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  2b6264:	2800      	cmp	r0, #0
  2b6266:	d100      	bne.n	2b626a <_ZN11CHudManager6updateEd+0x3a6>
  2b6268:	e768      	b.n	2b613c <_ZN11CHudManager6updateEd+0x278>
  2b626a:	f09f fe37 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2b626e:	4910      	ldr	r1, [pc, #64]	(2b62b0 <_ZN11CHudManager6updateEd+0x3ec>)
  2b6270:	9a01      	ldr	r2, [sp, #4]
  2b6272:	1851      	adds	r1, r2, r1
  2b6274:	f09f f848 	bl	355308 <_ZNK11MenuManager14isCurrentStateEPKc>
  2b6278:	2800      	cmp	r0, #0
  2b627a:	d000      	beq.n	2b627e <_ZN11CHudManager6updateEd+0x3ba>
  2b627c:	e75e      	b.n	2b613c <_ZN11CHudManager6updateEd+0x278>
  2b627e:	68fb      	ldr	r3, [r7, #12]
  2b6280:	4a0c      	ldr	r2, [pc, #48]	(2b62b4 <_ZN11CHudManager6updateEd+0x3f0>)
  2b6282:	6899      	ldr	r1, [r3, #8]
  2b6284:	400a      	ands	r2, r1
  2b6286:	609a      	str	r2, [r3, #8]
  2b6288:	68fb      	ldr	r3, [r7, #12]
  2b628a:	2110      	movs	r1, #16
  2b628c:	689a      	ldr	r2, [r3, #8]
  2b628e:	438a      	bics	r2, r1
  2b6290:	609a      	str	r2, [r3, #8]
  2b6292:	e753      	b.n	2b613c <_ZN11CHudManager6updateEd+0x278>
  2b6294:	9a01      	ldr	r2, [sp, #4]
  2b6296:	5954      	ldr	r4, [r2, r5]
  2b6298:	6820      	ldr	r0, [r4, #0]
  2b629a:	3004      	adds	r0, #4
  2b629c:	f058 ff7c 	bl	30f198 <_ZN9Character12stopShootingEv>
  2b62a0:	6822      	ldr	r2, [r4, #0]
  2b62a2:	4b05      	ldr	r3, [pc, #20]	(2b62b8 <_ZN11CHudManager6updateEd+0x3f4>)
  2b62a4:	2100      	movs	r1, #0
  2b62a6:	54d1      	strb	r1, [r2, r3]
  2b62a8:	e7b9      	b.n	2b621e <_ZN11CHudManager6updateEd+0x35a>
  2b62aa:	6821      	ldr	r1, [r4, #0]
  2b62ac:	e722      	b.n	2b60f4 <_ZN11CHudManager6updateEd+0x230>
  2b62ae:	46c0      	nop			(mov r8, r8)
  2b62b0:	fff44bcc 	.word	0xfff44bcc
  2b62b4:	feffffff 	.word	0xfeffffff
  2b62b8:	00000449 	.word	0x00000449
