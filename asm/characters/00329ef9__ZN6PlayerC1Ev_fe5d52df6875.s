/* _ZN6PlayerC1Ev
 * Player::Player()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65008
 * Address: 0x00329ef9  Size: 0x37c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65008
 * Status: analysis listing
 */

00329ef8 <_ZN6PlayerC1Ev>:
  329ef8:	b5f0      	push	{r4, r5, r6, r7, lr}
  329efa:	465f      	mov	r7, fp
  329efc:	4656      	mov	r6, sl
  329efe:	464d      	mov	r5, r9
  329f00:	4644      	mov	r4, r8
  329f02:	b4f0      	push	{r4, r5, r6, r7}
  329f04:	4fae      	ldr	r7, [pc, #696]	(32a1c0 <_ZN6PlayerC1Ev+0x2c8>)
  329f06:	4baf      	ldr	r3, [pc, #700]	(32a1c4 <_ZN6PlayerC1Ev+0x2cc>)
  329f08:	1c04      	adds	r4, r0, #0
  329f0a:	447f      	add	r7, pc
  329f0c:	58fb      	ldr	r3, [r7, r3]
  329f0e:	b09d      	sub	sp, #116
  329f10:	2600      	movs	r6, #0
  329f12:	3308      	adds	r3, #8
  329f14:	c008      	stmia	r0!, {r3}
  329f16:	f7e8 fe07 	bl	312b28 <_ZN9CharacterC2Ev>
  329f1a:	4bab      	ldr	r3, [pc, #684]	(32a1c8 <_ZN6PlayerC1Ev+0x2d0>)
  329f1c:	2196      	movs	r1, #150
  329f1e:	0089      	lsls	r1, r1, #2
  329f20:	58fb      	ldr	r3, [r7, r3]
  329f22:	2500      	movs	r5, #0
  329f24:	1c1a      	adds	r2, r3, #0
  329f26:	3208      	adds	r2, #8
  329f28:	6022      	str	r2, [r4, #0]
  329f2a:	32b0      	adds	r2, #176
  329f2c:	6062      	str	r2, [r4, #4]
  329f2e:	22f5      	movs	r2, #245
  329f30:	185b      	adds	r3, r3, r1
  329f32:	0092      	lsls	r2, r2, #2
  329f34:	50a3      	str	r3, [r4, r2]
  329f36:	23e0      	movs	r3, #224
  329f38:	00db      	lsls	r3, r3, #3
  329f3a:	50e6      	str	r6, [r4, r3]
  329f3c:	4ba3      	ldr	r3, [pc, #652]	(32a1cc <_ZN6PlayerC1Ev+0x2d4>)
  329f3e:	2201      	movs	r2, #1
  329f40:	4690      	mov	r8, r2
  329f42:	50e5      	str	r5, [r4, r3]
  329f44:	23e1      	movs	r3, #225
  329f46:	00db      	lsls	r3, r3, #3
  329f48:	50e5      	str	r5, [r4, r3]
  329f4a:	4ba1      	ldr	r3, [pc, #644]	(32a1d0 <_ZN6PlayerC1Ev+0x2d8>)
  329f4c:	50e5      	str	r5, [r4, r3]
  329f4e:	23e2      	movs	r3, #226
  329f50:	00db      	lsls	r3, r3, #3
  329f52:	50e5      	str	r5, [r4, r3]
  329f54:	4b9f      	ldr	r3, [pc, #636]	(32a1d4 <_ZN6PlayerC1Ev+0x2dc>)
  329f56:	54e2      	strb	r2, [r4, r3]
  329f58:	3301      	adds	r3, #1
  329f5a:	54e5      	strb	r5, [r4, r3]
  329f5c:	3301      	adds	r3, #1
  329f5e:	54e5      	strb	r5, [r4, r3]
  329f60:	23e3      	movs	r3, #227
  329f62:	00db      	lsls	r3, r3, #3
  329f64:	50e6      	str	r6, [r4, r3]
  329f66:	4b9c      	ldr	r3, [pc, #624]	(32a1d8 <_ZN6PlayerC1Ev+0x2e0>)
  329f68:	54e5      	strb	r5, [r4, r3]
  329f6a:	23e4      	movs	r3, #228
  329f6c:	00db      	lsls	r3, r3, #3
  329f6e:	50e5      	str	r5, [r4, r3]
  329f70:	4b9a      	ldr	r3, [pc, #616]	(32a1dc <_ZN6PlayerC1Ev+0x2e4>)
  329f72:	50e2      	str	r2, [r4, r3]
  329f74:	23e5      	movs	r3, #229
  329f76:	00db      	lsls	r3, r3, #3
  329f78:	50e5      	str	r5, [r4, r3]
  329f7a:	4b99      	ldr	r3, [pc, #612]	(32a1e0 <_ZN6PlayerC1Ev+0x2e8>)
  329f7c:	4a99      	ldr	r2, [pc, #612]	(32a1e4 <_ZN6PlayerC1Ev+0x2ec>)
  329f7e:	50e6      	str	r6, [r4, r3]
  329f80:	23e9      	movs	r3, #233
  329f82:	00db      	lsls	r3, r3, #3
  329f84:	54e5      	strb	r5, [r4, r3]
  329f86:	4b98      	ldr	r3, [pc, #608]	(32a1e8 <_ZN6PlayerC1Ev+0x2f0>)
  329f88:	54e5      	strb	r5, [r4, r3]
  329f8a:	3303      	adds	r3, #3
  329f8c:	50e2      	str	r2, [r4, r3]
  329f8e:	23ea      	movs	r3, #234
  329f90:	00db      	lsls	r3, r3, #3
  329f92:	54e5      	strb	r5, [r4, r3]
  329f94:	2301      	movs	r3, #1
  329f96:	4259      	negs	r1, r3
  329f98:	4b94      	ldr	r3, [pc, #592]	(32a1ec <_ZN6PlayerC1Ev+0x2f4>)
  329f9a:	4a95      	ldr	r2, [pc, #596]	(32a1f0 <_ZN6PlayerC1Ev+0x2f8>)
  329f9c:	4689      	mov	r9, r1
  329f9e:	50e1      	str	r1, [r4, r3]
  329fa0:	23ec      	movs	r3, #236
  329fa2:	00db      	lsls	r3, r3, #3
  329fa4:	50e5      	str	r5, [r4, r3]
  329fa6:	4b93      	ldr	r3, [pc, #588]	(32a1f4 <_ZN6PlayerC1Ev+0x2fc>)
  329fa8:	4641      	mov	r1, r8
  329faa:	50e5      	str	r5, [r4, r3]
  329fac:	23ed      	movs	r3, #237
  329fae:	00db      	lsls	r3, r3, #3
  329fb0:	50e5      	str	r5, [r4, r3]
  329fb2:	4b91      	ldr	r3, [pc, #580]	(32a1f8 <_ZN6PlayerC1Ev+0x300>)
  329fb4:	50e5      	str	r5, [r4, r3]
  329fb6:	23ef      	movs	r3, #239
  329fb8:	00db      	lsls	r3, r3, #3
  329fba:	50e5      	str	r5, [r4, r3]
  329fbc:	18a3      	adds	r3, r4, r2
  329fbe:	601d      	str	r5, [r3, #0]
  329fc0:	605d      	str	r5, [r3, #4]
  329fc2:	609d      	str	r5, [r3, #8]
  329fc4:	615d      	str	r5, [r3, #20]
  329fc6:	619d      	str	r5, [r3, #24]
  329fc8:	23f3      	movs	r3, #243
  329fca:	00db      	lsls	r3, r3, #3
  329fcc:	50e1      	str	r1, [r4, r3]
  329fce:	4b8b      	ldr	r3, [pc, #556]	(32a1fc <_ZN6PlayerC1Ev+0x304>)
  329fd0:	2204      	movs	r2, #4
  329fd2:	50e2      	str	r2, [r4, r3]
  329fd4:	23f4      	movs	r3, #244
  329fd6:	00db      	lsls	r3, r3, #3
  329fd8:	50e5      	str	r5, [r4, r3]
  329fda:	4b89      	ldr	r3, [pc, #548]	(32a200 <_ZN6PlayerC1Ev+0x308>)
  329fdc:	2200      	movs	r2, #0
  329fde:	4692      	mov	sl, r2
  329fe0:	50e5      	str	r5, [r4, r3]
  329fe2:	23f5      	movs	r3, #245
  329fe4:	00db      	lsls	r3, r3, #3
  329fe6:	50e5      	str	r5, [r4, r3]
  329fe8:	4b86      	ldr	r3, [pc, #536]	(32a204 <_ZN6PlayerC1Ev+0x30c>)
  329fea:	50e5      	str	r5, [r4, r3]
  329fec:	23f6      	movs	r3, #246
  329fee:	00db      	lsls	r3, r3, #3
  329ff0:	50e5      	str	r5, [r4, r3]
  329ff2:	4b85      	ldr	r3, [pc, #532]	(32a208 <_ZN6PlayerC1Ev+0x310>)
  329ff4:	50e5      	str	r5, [r4, r3]
  329ff6:	23f7      	movs	r3, #247
  329ff8:	00db      	lsls	r3, r3, #3
  329ffa:	50e5      	str	r5, [r4, r3]
  329ffc:	4b83      	ldr	r3, [pc, #524]	(32a20c <_ZN6PlayerC1Ev+0x314>)
  329ffe:	50e6      	str	r6, [r4, r3]
  32a000:	23f8      	movs	r3, #248
  32a002:	00db      	lsls	r3, r3, #3
  32a004:	50e6      	str	r6, [r4, r3]
  32a006:	4b82      	ldr	r3, [pc, #520]	(32a210 <_ZN6PlayerC1Ev+0x318>)
  32a008:	50e6      	str	r6, [r4, r3]
  32a00a:	23f9      	movs	r3, #249
  32a00c:	00db      	lsls	r3, r3, #3
  32a00e:	54e5      	strb	r5, [r4, r3]
  32a010:	4b80      	ldr	r3, [pc, #512]	(32a214 <_ZN6PlayerC1Ev+0x31c>)
  32a012:	50e6      	str	r6, [r4, r3]
  32a014:	23fa      	movs	r3, #250
  32a016:	00db      	lsls	r3, r3, #3
  32a018:	50e6      	str	r6, [r4, r3]
  32a01a:	4b7f      	ldr	r3, [pc, #508]	(32a218 <_ZN6PlayerC1Ev+0x320>)
  32a01c:	50e6      	str	r6, [r4, r3]
  32a01e:	23fb      	movs	r3, #251
  32a020:	00db      	lsls	r3, r3, #3
  32a022:	52e5      	strh	r5, [r4, r3]
  32a024:	4b7d      	ldr	r3, [pc, #500]	(32a21c <_ZN6PlayerC1Ev+0x324>)
  32a026:	52e5      	strh	r5, [r4, r3]
  32a028:	3302      	adds	r3, #2
  32a02a:	50e5      	str	r5, [r4, r3]
  32a02c:	23fc      	movs	r3, #252
  32a02e:	00db      	lsls	r3, r3, #3
  32a030:	50e5      	str	r5, [r4, r3]
  32a032:	4b7b      	ldr	r3, [pc, #492]	(32a220 <_ZN6PlayerC1Ev+0x328>)
  32a034:	50e5      	str	r5, [r4, r3]
  32a036:	23fd      	movs	r3, #253
  32a038:	00db      	lsls	r3, r3, #3
  32a03a:	54e2      	strb	r2, [r4, r3]
  32a03c:	4b79      	ldr	r3, [pc, #484]	(32a224 <_ZN6PlayerC1Ev+0x32c>)
  32a03e:	58fb      	ldr	r3, [r7, r3]
  32a040:	6818      	ldr	r0, [r3, #0]
  32a042:	f79d ff45 	bl	2c7ed0 <_ZN13WeaponManager14getWeaponInfosEv>
  32a046:	4b78      	ldr	r3, [pc, #480]	(32a228 <_ZN6PlayerC1Ev+0x330>)
  32a048:	22eb      	movs	r2, #235
  32a04a:	00d2      	lsls	r2, r2, #3
  32a04c:	50e0      	str	r0, [r4, r3]
  32a04e:	18a3      	adds	r3, r4, r2
  32a050:	601d      	str	r5, [r3, #0]
  32a052:	605d      	str	r5, [r3, #4]
  32a054:	4b75      	ldr	r3, [pc, #468]	(32a22c <_ZN6PlayerC1Ev+0x334>)
  32a056:	58fb      	ldr	r3, [r7, r3]
  32a058:	601c      	str	r4, [r3, #0]
  32a05a:	f758 f9d5 	bl	282408 <_ZN11Application11GetInstanceEv>
  32a05e:	4b74      	ldr	r3, [pc, #464]	(32a230 <_ZN6PlayerC1Ev+0x338>)
  32a060:	4641      	mov	r1, r8
  32a062:	58c3      	ldr	r3, [r0, r3]
  32a064:	2058      	movs	r0, #88
  32a066:	9301      	str	r3, [sp, #4]
  32a068:	23b1      	movs	r3, #177
  32a06a:	00db      	lsls	r3, r3, #3
  32a06c:	58e2      	ldr	r2, [r4, r3]
  32a06e:	1212      	asrs	r2, r2, #8
  32a070:	0212      	lsls	r2, r2, #8
  32a072:	430a      	orrs	r2, r1
  32a074:	496f      	ldr	r1, [pc, #444]	(32a234 <_ZN6PlayerC1Ev+0x33c>)
  32a076:	50e2      	str	r2, [r4, r3]
  32a078:	4a6f      	ldr	r2, [pc, #444]	(32a238 <_ZN6PlayerC1Ev+0x340>)
  32a07a:	1879      	adds	r1, r7, r1
  32a07c:	2301      	movs	r3, #1
  32a07e:	f757 fa4f 	bl	281520 <_Z11CustomAllocjPKcii>
  32a082:	2301      	movs	r3, #1
  32a084:	4683      	mov	fp, r0
  32a086:	2101      	movs	r1, #1
  32a088:	2200      	movs	r2, #0
  32a08a:	f77e fab1 	bl	2a85f0 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  32a08e:	465a      	mov	r2, fp
  32a090:	61e2      	str	r2, [r4, #28]
  32a092:	1c20      	adds	r0, r4, #0
  32a094:	2100      	movs	r1, #0
  32a096:	2200      	movs	r2, #0
  32a098:	f7ff fcca 	bl	329a30 <_ZN6Player10_SetTargetEP11LevelObjectb>
  32a09c:	a90d      	add	r1, sp, #52
  32a09e:	4642      	mov	r2, r8
  32a0a0:	2328      	movs	r3, #40
  32a0a2:	54ca      	strb	r2, [r1, r3]
  32a0a4:	4652      	mov	r2, sl
  32a0a6:	2329      	movs	r3, #41
  32a0a8:	54ca      	strb	r2, [r1, r3]
  32a0aa:	232a      	movs	r3, #42
  32a0ac:	54ca      	strb	r2, [r1, r3]
  32a0ae:	232b      	movs	r3, #43
  32a0b0:	54ca      	strb	r2, [r1, r3]
  32a0b2:	4b62      	ldr	r3, [pc, #392]	(32a23c <_ZN6PlayerC1Ev+0x344>)
  32a0b4:	604e      	str	r6, [r1, #4]
  32a0b6:	608e      	str	r6, [r1, #8]
  32a0b8:	58fb      	ldr	r3, [r7, r3]
  32a0ba:	60ce      	str	r6, [r1, #12]
  32a0bc:	610d      	str	r5, [r1, #16]
  32a0be:	614e      	str	r6, [r1, #20]
  32a0c0:	618e      	str	r6, [r1, #24]
  32a0c2:	61ce      	str	r6, [r1, #28]
  32a0c4:	620e      	str	r6, [r1, #32]
  32a0c6:	624e      	str	r6, [r1, #36]
  32a0c8:	6818      	ldr	r0, [r3, #0]
  32a0ca:	960d      	str	r6, [sp, #52]
  32a0cc:	f242 fdae 	bl	56cc2c <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  32a0d0:	4b5b      	ldr	r3, [pc, #364]	(32a240 <_ZN6PlayerC1Ev+0x348>)
  32a0d2:	a902      	add	r1, sp, #8
  32a0d4:	464a      	mov	r2, r9
  32a0d6:	50e0      	str	r0, [r4, r3]
  32a0d8:	469b      	mov	fp, r3
  32a0da:	4653      	mov	r3, sl
  32a0dc:	760b      	strb	r3, [r1, #24]
  32a0de:	4b59      	ldr	r3, [pc, #356]	(32a244 <_ZN6PlayerC1Ev+0x34c>)
  32a0e0:	838a      	strh	r2, [r1, #28]
  32a0e2:	22fe      	movs	r2, #254
  32a0e4:	58fb      	ldr	r3, [r7, r3]
  32a0e6:	0592      	lsls	r2, r2, #22
  32a0e8:	83cd      	strh	r5, [r1, #30]
  32a0ea:	3308      	adds	r3, #8
  32a0ec:	9302      	str	r3, [sp, #8]
  32a0ee:	4b56      	ldr	r3, [pc, #344]	(32a248 <_ZN6PlayerC1Ev+0x350>)
  32a0f0:	608d      	str	r5, [r1, #8]
  32a0f2:	610e      	str	r6, [r1, #16]
  32a0f4:	628b      	str	r3, [r1, #40]
  32a0f6:	60cb      	str	r3, [r1, #12]
  32a0f8:	2302      	movs	r3, #2
  32a0fa:	604d      	str	r5, [r1, #4]
  32a0fc:	620e      	str	r6, [r1, #32]
  32a0fe:	624e      	str	r6, [r1, #36]
  32a100:	614a      	str	r2, [r1, #20]
  32a102:	834b      	strh	r3, [r1, #26]
  32a104:	69e3      	ldr	r3, [r4, #28]
  32a106:	466a      	mov	r2, sp
  32a108:	3222      	adds	r2, #34
  32a10a:	681b      	ldr	r3, [r3, #0]
  32a10c:	8812      	ldrh	r2, [r2, #0]
  32a10e:	269f      	movs	r6, #159
  32a110:	3301      	adds	r3, #1
  32a112:	00f6      	lsls	r6, r6, #3
  32a114:	83cb      	strh	r3, [r1, #30]
  32a116:	19a3      	adds	r3, r4, r6
  32a118:	801a      	strh	r2, [r3, #0]
  32a11a:	4a4c      	ldr	r2, [pc, #304]	(32a24c <_ZN6PlayerC1Ev+0x354>)
  32a11c:	3604      	adds	r6, #4
  32a11e:	18a3      	adds	r3, r4, r2
  32a120:	aa09      	add	r2, sp, #36
  32a122:	8812      	ldrh	r2, [r2, #0]
  32a124:	801a      	strh	r2, [r3, #0]
  32a126:	466a      	mov	r2, sp
  32a128:	3226      	adds	r2, #38
  32a12a:	8812      	ldrh	r2, [r2, #0]
  32a12c:	19a3      	adds	r3, r4, r6
  32a12e:	2628      	movs	r6, #40
  32a130:	801a      	strh	r2, [r3, #0]
  32a132:	f23d fc79 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  32a136:	4659      	mov	r1, fp
  32a138:	5860      	ldr	r0, [r4, r1]
  32a13a:	f23d faa9 	bl	567690 <_ZN6b2Body17SetMassFromShapesEv>
  32a13e:	465a      	mov	r2, fp
  32a140:	58a0      	ldr	r0, [r4, r2]
  32a142:	a918      	add	r1, sp, #96
  32a144:	6fc3      	ldr	r3, [r0, #124]
  32a146:	60cb      	str	r3, [r1, #12]
  32a148:	69c3      	ldr	r3, [r0, #28]
  32a14a:	604b      	str	r3, [r1, #4]
  32a14c:	6a03      	ldr	r3, [r0, #32]
  32a14e:	608b      	str	r3, [r1, #8]
  32a150:	4b3f      	ldr	r3, [pc, #252]	(32a250 <_ZN6PlayerC1Ev+0x358>)
  32a152:	9318      	str	r3, [sp, #96]
  32a154:	f23d fba0 	bl	567898 <_ZN6b2Body7SetMassEPK10b2MassData>
  32a158:	9b01      	ldr	r3, [sp, #4]
  32a15a:	6a18      	ldr	r0, [r3, #32]
  32a15c:	6803      	ldr	r3, [r0, #0]
  32a15e:	68db      	ldr	r3, [r3, #12]
  32a160:	4798      	blx	r3
  32a162:	4b3c      	ldr	r3, [pc, #240]	(32a254 <_ZN6PlayerC1Ev+0x35c>)
  32a164:	22af      	movs	r2, #175
  32a166:	00d2      	lsls	r2, r2, #3
  32a168:	50e0      	str	r0, [r4, r3]
  32a16a:	2396      	movs	r3, #150
  32a16c:	005b      	lsls	r3, r3, #1
  32a16e:	50a3      	str	r3, [r4, r2]
  32a170:	4a39      	ldr	r2, [pc, #228]	(32a258 <_ZN6PlayerC1Ev+0x360>)
  32a172:	210b      	movs	r1, #11
  32a174:	50a3      	str	r3, [r4, r2]
  32a176:	2303      	movs	r3, #3
  32a178:	8123      	strh	r3, [r4, #8]
  32a17a:	2302      	movs	r3, #2
  32a17c:	425b      	negs	r3, r3
  32a17e:	55a3      	strb	r3, [r4, r6]
  32a180:	4b36      	ldr	r3, [pc, #216]	(32a25c <_ZN6PlayerC1Ev+0x364>)
  32a182:	58fa      	ldr	r2, [r7, r3]
  32a184:	23fe      	movs	r3, #254
  32a186:	54d1      	strb	r1, [r2, r3]
  32a188:	4b35      	ldr	r3, [pc, #212]	(32a260 <_ZN6PlayerC1Ev+0x368>)
  32a18a:	4641      	mov	r1, r8
  32a18c:	54e1      	strb	r1, [r4, r3]
  32a18e:	336b      	adds	r3, #107
  32a190:	58e0      	ldr	r0, [r4, r3]
  32a192:	4b34      	ldr	r3, [pc, #208]	(32a264 <_ZN6PlayerC1Ev+0x36c>)
  32a194:	58fb      	ldr	r3, [r7, r3]
  32a196:	6819      	ldr	r1, [r3, #0]
  32a198:	f79d ffe8 	bl	2c816c <_ZN12AIController11setBehaviorEPK8Behavior>
  32a19c:	4b32      	ldr	r3, [pc, #200]	(32a268 <_ZN6PlayerC1Ev+0x370>)
  32a19e:	50e5      	str	r5, [r4, r3]
  32a1a0:	f7e3 fb6a 	bl	30d878 <_ZN19CharacterSFXManager11getInstanceEv>
  32a1a4:	4931      	ldr	r1, [pc, #196]	(32a26c <_ZN6PlayerC1Ev+0x374>)
  32a1a6:	1879      	adds	r1, r7, r1
  32a1a8:	f041 fcce 	bl	36bb48 <_ZNK19CharacterSFXManager11getSoundSetEPKc>
  32a1ac:	4b30      	ldr	r3, [pc, #192]	(32a270 <_ZN6PlayerC1Ev+0x378>)
  32a1ae:	b01d      	add	sp, #116
  32a1b0:	50e0      	str	r0, [r4, r3]
  32a1b2:	1c20      	adds	r0, r4, #0
  32a1b4:	bc3c      	pop	{r2, r3, r4, r5}
  32a1b6:	4690      	mov	r8, r2
  32a1b8:	4699      	mov	r9, r3
  32a1ba:	46a2      	mov	sl, r4
  32a1bc:	46ab      	mov	fp, r5
  32a1be:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32a1c0:	00349c7a 	.word	0x00349c7a
  32a1c4:	00000efc 	.word	0x00000efc
  32a1c8:	00001fcc 	.word	0x00001fcc
  32a1cc:	00000704 	.word	0x00000704
  32a1d0:	0000070c 	.word	0x0000070c
  32a1d4:	00000714 	.word	0x00000714
  32a1d8:	0000071c 	.word	0x0000071c
  32a1dc:	00000724 	.word	0x00000724
  32a1e0:	00000744 	.word	0x00000744
  32a1e4:	00002710 	.word	0x00002710
  32a1e8:	00000749 	.word	0x00000749
  32a1ec:	00000754 	.word	0x00000754
  32a1f0:	0000077c 	.word	0x0000077c
  32a1f4:	00000764 	.word	0x00000764
  32a1f8:	00000774 	.word	0x00000774
  32a1fc:	0000079c 	.word	0x0000079c
  32a200:	000007a4 	.word	0x000007a4
  32a204:	000007ac 	.word	0x000007ac
  32a208:	000007b4 	.word	0x000007b4
  32a20c:	000007bc 	.word	0x000007bc
  32a210:	000007c4 	.word	0x000007c4
  32a214:	000007cc 	.word	0x000007cc
  32a218:	000007d4 	.word	0x000007d4
  32a21c:	000007da 	.word	0x000007da
  32a220:	000007e4 	.word	0x000007e4
  32a224:	00001224 	.word	0x00001224
  32a228:	000007ec 	.word	0x000007ec
  32a22c:	00002844 	.word	0x00002844
  32a230:	000179bc 	.word	0x000179bc
  32a234:	fff4a3f4 	.word	0xfff4a3f4
  32a238:	000004c6 	.word	0x000004c6
  32a23c:	000012ac 	.word	0x000012ac
  32a240:	00000554 	.word	0x00000554
  32a244:	00002cec 	.word	0x00002cec
  32a248:	3e99999a 	.word	0x3e99999a
  32a24c:	000004fa 	.word	0x000004fa
  32a250:	3c23d70a 	.word	0x3c23d70a
  32a254:	0000072c 	.word	0x0000072c
  32a258:	0000057c 	.word	0x0000057c
  32a25c:	000005a4 	.word	0x000005a4
  32a260:	00000481 	.word	0x00000481
  32a264:	000020c8 	.word	0x000020c8
  32a268:	0000059c 	.word	0x0000059c
  32a26c:	fff4a430 	.word	0xfff4a430
  32a270:	000005dc 	.word	0x000005dc
