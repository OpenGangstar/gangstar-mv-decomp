/* _ZN9Character5cleanEv
 * Character::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50339
 * Address: 0x00314ebd  Size: 0x304
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50339
 * Status: analysis listing
 */

00314ebc <_ZN9Character5cleanEv>:
  314ebc:	b5f0      	push	{r4, r5, r6, r7, lr}
  314ebe:	4647      	mov	r7, r8
  314ec0:	b480      	push	{r7}
  314ec2:	4ba9      	ldr	r3, [pc, #676]	(315168 <_ZN9Character5cleanEv+0x2ac>)
  314ec4:	4aa9      	ldr	r2, [pc, #676]	(31516c <_ZN9Character5cleanEv+0x2b0>)
  314ec6:	b084      	sub	sp, #16
  314ec8:	447b      	add	r3, pc
  314eca:	589b      	ldr	r3, [r3, r2]
  314ecc:	22f4      	movs	r2, #244
  314ece:	0092      	lsls	r2, r2, #2
  314ed0:	681e      	ldr	r6, [r3, #0]
  314ed2:	1885      	adds	r5, r0, r2
  314ed4:	1c2a      	adds	r2, r5, #0
  314ed6:	1c04      	adds	r4, r0, #0
  314ed8:	2116      	movs	r1, #22
  314eda:	1c30      	adds	r0, r6, #0
  314edc:	f05b fd34 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  314ee0:	1c2a      	adds	r2, r5, #0
  314ee2:	25ab      	movs	r5, #171
  314ee4:	1c30      	adds	r0, r6, #0
  314ee6:	2115      	movs	r1, #21
  314ee8:	00ed      	lsls	r5, r5, #3
  314eea:	f05b fd2d 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  314eee:	5963      	ldr	r3, [r4, r5]
  314ef0:	2b00      	cmp	r3, #0
  314ef2:	d004      	beq.n	314efe <_ZN9Character5cleanEv+0x42>
  314ef4:	4e9e      	ldr	r6, [pc, #632]	(315170 <_ZN9Character5cleanEv+0x2b4>)
  314ef6:	59a3      	ldr	r3, [r4, r6]
  314ef8:	019a      	lsls	r2, r3, #6
  314efa:	d500      	bpl.n	314efe <_ZN9Character5cleanEv+0x42>
  314efc:	e121      	b.n	315142 <_ZN9Character5cleanEv+0x286>
  314efe:	88a2      	ldrh	r2, [r4, #4]
  314f00:	2380      	movs	r3, #128
  314f02:	005b      	lsls	r3, r3, #1
  314f04:	2100      	movs	r1, #0
  314f06:	2004      	movs	r0, #4
  314f08:	4013      	ands	r3, r2
  314f0a:	80a1      	strh	r1, [r4, #4]
  314f0c:	4202      	tst	r2, r0
  314f0e:	d001      	beq.n	314f14 <_ZN9Character5cleanEv+0x58>
  314f10:	80a0      	strh	r0, [r4, #4]
  314f12:	2104      	movs	r1, #4
  314f14:	2b00      	cmp	r3, #0
  314f16:	d100      	bne.n	314f1a <_ZN9Character5cleanEv+0x5e>
  314f18:	e10b      	b.n	315132 <_ZN9Character5cleanEv+0x276>
  314f1a:	2380      	movs	r3, #128
  314f1c:	005b      	lsls	r3, r3, #1
  314f1e:	4319      	orrs	r1, r3
  314f20:	80a1      	strh	r1, [r4, #4]
  314f22:	4b94      	ldr	r3, [pc, #592]	(315174 <_ZN9Character5cleanEv+0x2b8>)
  314f24:	2500      	movs	r5, #0
  314f26:	2600      	movs	r6, #0
  314f28:	50e5      	str	r5, [r4, r3]
  314f2a:	23cb      	movs	r3, #203
  314f2c:	00db      	lsls	r3, r3, #3
  314f2e:	50e5      	str	r5, [r4, r3]
  314f30:	4b91      	ldr	r3, [pc, #580]	(315178 <_ZN9Character5cleanEv+0x2bc>)
  314f32:	1c20      	adds	r0, r4, #0
  314f34:	50e5      	str	r5, [r4, r3]
  314f36:	3308      	adds	r3, #8
  314f38:	54e6      	strb	r6, [r4, r3]
  314f3a:	f7fb ffc1 	bl	310ec0 <_ZN9Character11cleanPhysicEv>
  314f3e:	23ab      	movs	r3, #171
  314f40:	00db      	lsls	r3, r3, #3
  314f42:	50e6      	str	r6, [r4, r3]
  314f44:	4b8d      	ldr	r3, [pc, #564]	(31517c <_ZN9Character5cleanEv+0x2c0>)
  314f46:	1c20      	adds	r0, r4, #0
  314f48:	50e6      	str	r6, [r4, r3]
  314f4a:	f7f7 fc99 	bl	30c880 <_ZN9Character17removeBloodPuddleEv>
  314f4e:	2399      	movs	r3, #153
  314f50:	00db      	lsls	r3, r3, #3
  314f52:	58e0      	ldr	r0, [r4, r3]
  314f54:	f7f9 fad4 	bl	30e500 <_ZN9Character15stopParticlesFXEPN6glitch5scene10ISceneNodeE>
  314f58:	4b89      	ldr	r3, [pc, #548]	(315180 <_ZN9Character5cleanEv+0x2c4>)
  314f5a:	58e0      	ldr	r0, [r4, r3]
  314f5c:	f7f9 fad0 	bl	30e500 <_ZN9Character15stopParticlesFXEPN6glitch5scene10ISceneNodeE>
  314f60:	238d      	movs	r3, #141
  314f62:	00db      	lsls	r3, r3, #3
  314f64:	50e5      	str	r5, [r4, r3]
  314f66:	4b87      	ldr	r3, [pc, #540]	(315184 <_ZN9Character5cleanEv+0x2c8>)
  314f68:	1c20      	adds	r0, r4, #0
  314f6a:	2100      	movs	r1, #0
  314f6c:	50e5      	str	r5, [r4, r3]
  314f6e:	238e      	movs	r3, #142
  314f70:	00db      	lsls	r3, r3, #3
  314f72:	50e5      	str	r5, [r4, r3]
  314f74:	238f      	movs	r3, #143
  314f76:	00db      	lsls	r3, r3, #3
  314f78:	50e5      	str	r5, [r4, r3]
  314f7a:	6823      	ldr	r3, [r4, #0]
  314f7c:	69db      	ldr	r3, [r3, #28]
  314f7e:	4798      	blx	r3
  314f80:	6823      	ldr	r3, [r4, #0]
  314f82:	2100      	movs	r1, #0
  314f84:	1c20      	adds	r0, r4, #0
  314f86:	6a5b      	ldr	r3, [r3, #36]
  314f88:	4798      	blx	r3
  314f8a:	1c20      	adds	r0, r4, #0
  314f8c:	f7f7 f91a 	bl	30c1c4 <_ZN9Character15clearFollowPathEv>
  314f90:	4a7d      	ldr	r2, [pc, #500]	(315188 <_ZN9Character5cleanEv+0x2cc>)
  314f92:	58a1      	ldr	r1, [r4, r2]
  314f94:	2900      	cmp	r1, #0
  314f96:	d003      	beq.n	314fa0 <_ZN9Character5cleanEv+0xe4>
  314f98:	238a      	movs	r3, #138
  314f9a:	005b      	lsls	r3, r3, #1
  314f9c:	50ce      	str	r6, [r1, r3]
  314f9e:	50a6      	str	r6, [r4, r2]
  314fa0:	23ba      	movs	r3, #186
  314fa2:	00db      	lsls	r3, r3, #3
  314fa4:	58e3      	ldr	r3, [r4, r3]
  314fa6:	2b00      	cmp	r3, #0
  314fa8:	d002      	beq.n	314fb0 <_ZN9Character5cleanEv+0xf4>
  314faa:	1c20      	adds	r0, r4, #0
  314fac:	f7f8 feda 	bl	30dd64 <_ZN9Character10detachPropEv>
  314fb0:	239c      	movs	r3, #156
  314fb2:	00db      	lsls	r3, r3, #3
  314fb4:	2200      	movs	r2, #0
  314fb6:	50e2      	str	r2, [r4, r3]
  314fb8:	4b74      	ldr	r3, [pc, #464]	(31518c <_ZN9Character5cleanEv+0x2d0>)
  314fba:	58e0      	ldr	r0, [r4, r3]
  314fbc:	2800      	cmp	r0, #0
  314fbe:	d006      	beq.n	314fce <_ZN9Character5cleanEv+0x112>
  314fc0:	6803      	ldr	r3, [r0, #0]
  314fc2:	2100      	movs	r1, #0
  314fc4:	6c9b      	ldr	r3, [r3, #72]
  314fc6:	4798      	blx	r3
  314fc8:	1c20      	adds	r0, r4, #0
  314fca:	f7fa ffeb 	bl	30ffa4 <_ZN9Character15freeFireObjectsEv>
  314fce:	2295      	movs	r2, #149
  314fd0:	2300      	movs	r3, #0
  314fd2:	00d2      	lsls	r2, r2, #3
  314fd4:	54a3      	strb	r3, [r4, r2]
  314fd6:	4a6e      	ldr	r2, [pc, #440]	(315190 <_ZN9Character5cleanEv+0x2d4>)
  314fd8:	21cb      	movs	r1, #203
  314fda:	0089      	lsls	r1, r1, #2
  314fdc:	54a3      	strb	r3, [r4, r2]
  314fde:	228c      	movs	r2, #140
  314fe0:	00d2      	lsls	r2, r2, #3
  314fe2:	50a3      	str	r3, [r4, r2]
  314fe4:	2201      	movs	r2, #1
  314fe6:	4252      	negs	r2, r2
  314fe8:	5062      	str	r2, [r4, r1]
  314fea:	21c9      	movs	r1, #201
  314fec:	0089      	lsls	r1, r1, #2
  314fee:	5463      	strb	r3, [r4, r1]
  314ff0:	25fe      	movs	r5, #254
  314ff2:	21cd      	movs	r1, #205
  314ff4:	0089      	lsls	r1, r1, #2
  314ff6:	05ad      	lsls	r5, r5, #22
  314ff8:	5065      	str	r5, [r4, r1]
  314ffa:	4966      	ldr	r1, [pc, #408]	(315194 <_ZN9Character5cleanEv+0x2d8>)
  314ffc:	207d      	movs	r0, #125
  314ffe:	5463      	strb	r3, [r4, r1]
  315000:	3101      	adds	r1, #1
  315002:	5463      	strb	r3, [r4, r1]
  315004:	21ca      	movs	r1, #202
  315006:	0089      	lsls	r1, r1, #2
  315008:	5063      	str	r3, [r4, r1]
  31500a:	21cc      	movs	r1, #204
  31500c:	0089      	lsls	r1, r1, #2
  31500e:	5060      	str	r0, [r4, r1]
  315010:	21ce      	movs	r1, #206
  315012:	0089      	lsls	r1, r1, #2
  315014:	5062      	str	r2, [r4, r1]
  315016:	21cf      	movs	r1, #207
  315018:	0089      	lsls	r1, r1, #2
  31501a:	5062      	str	r2, [r4, r1]
  31501c:	21d0      	movs	r1, #208
  31501e:	0089      	lsls	r1, r1, #2
  315020:	5063      	str	r3, [r4, r1]
  315022:	21d3      	movs	r1, #211
  315024:	0089      	lsls	r1, r1, #2
  315026:	5062      	str	r2, [r4, r1]
  315028:	21d1      	movs	r1, #209
  31502a:	0089      	lsls	r1, r1, #2
  31502c:	5463      	strb	r3, [r4, r1]
  31502e:	21d5      	movs	r1, #213
  315030:	0089      	lsls	r1, r1, #2
  315032:	5065      	str	r5, [r4, r1]
  315034:	4958      	ldr	r1, [pc, #352]	(315198 <_ZN9Character5cleanEv+0x2dc>)
  315036:	5463      	strb	r3, [r4, r1]
  315038:	3101      	adds	r1, #1
  31503a:	5463      	strb	r3, [r4, r1]
  31503c:	21d2      	movs	r1, #210
  31503e:	0089      	lsls	r1, r1, #2
  315040:	5063      	str	r3, [r4, r1]
  315042:	21d4      	movs	r1, #212
  315044:	0089      	lsls	r1, r1, #2
  315046:	5060      	str	r0, [r4, r1]
  315048:	21d6      	movs	r1, #214
  31504a:	0089      	lsls	r1, r1, #2
  31504c:	5062      	str	r2, [r4, r1]
  31504e:	21d7      	movs	r1, #215
  315050:	0089      	lsls	r1, r1, #2
  315052:	5062      	str	r2, [r4, r1]
  315054:	22d8      	movs	r2, #216
  315056:	0092      	lsls	r2, r2, #2
  315058:	50a3      	str	r3, [r4, r2]
  31505a:	1c20      	adds	r0, r4, #0
  31505c:	f789 fa84 	bl	29e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>
  315060:	2800      	cmp	r0, #0
  315062:	d068      	beq.n	315136 <_ZN9Character5cleanEv+0x27a>
  315064:	6823      	ldr	r3, [r4, #0]
  315066:	2500      	movs	r5, #0
  315068:	227d      	movs	r2, #125
  31506a:	2706      	movs	r7, #6
  31506c:	26c4      	movs	r6, #196
  31506e:	9201      	str	r2, [sp, #4]
  315070:	0076      	lsls	r6, r6, #1
  315072:	9700      	str	r7, [sp, #0]
  315074:	9502      	str	r5, [sp, #8]
  315076:	599b      	ldr	r3, [r3, r6]
  315078:	4690      	mov	r8, r2
  31507a:	22fe      	movs	r2, #254
  31507c:	469c      	mov	ip, r3
  31507e:	2153      	movs	r1, #83
  315080:	0592      	lsls	r2, r2, #22
  315082:	2300      	movs	r3, #0
  315084:	1c20      	adds	r0, r4, #0
  315086:	47e0      	blx	ip
  315088:	6823      	ldr	r3, [r4, #0]
  31508a:	4642      	mov	r2, r8
  31508c:	9201      	str	r2, [sp, #4]
  31508e:	9700      	str	r7, [sp, #0]
  315090:	9502      	str	r5, [sp, #8]
  315092:	22fe      	movs	r2, #254
  315094:	599e      	ldr	r6, [r3, r6]
  315096:	1c20      	adds	r0, r4, #0
  315098:	2300      	movs	r3, #0
  31509a:	215b      	movs	r1, #91
  31509c:	0592      	lsls	r2, r2, #22
  31509e:	47b0      	blx	r6
  3150a0:	4b3e      	ldr	r3, [pc, #248]	(31519c <_ZN9Character5cleanEv+0x2e0>)
  3150a2:	54e5      	strb	r5, [r4, r3]
  3150a4:	23ce      	movs	r3, #206
  3150a6:	00db      	lsls	r3, r3, #3
  3150a8:	50e5      	str	r5, [r4, r3]
  3150aa:	23db      	movs	r3, #219
  3150ac:	00db      	lsls	r3, r3, #3
  3150ae:	50e5      	str	r5, [r4, r3]
  3150b0:	4b3b      	ldr	r3, [pc, #236]	(3151a0 <_ZN9Character5cleanEv+0x2e4>)
  3150b2:	54e5      	strb	r5, [r4, r3]
  3150b4:	3b02      	subs	r3, #2
  3150b6:	54e5      	strb	r5, [r4, r3]
  3150b8:	23f5      	movs	r3, #245
  3150ba:	009b      	lsls	r3, r3, #2
  3150bc:	5ce3      	ldrb	r3, [r4, r3]
  3150be:	2b00      	cmp	r3, #0
  3150c0:	d007      	beq.n	3150d2 <_ZN9Character5cleanEv+0x216>
  3150c2:	4b38      	ldr	r3, [pc, #224]	(3151a4 <_ZN9Character5cleanEv+0x2e8>)
  3150c4:	58e3      	ldr	r3, [r4, r3]
  3150c6:	2b00      	cmp	r3, #0
  3150c8:	d003      	beq.n	3150d2 <_ZN9Character5cleanEv+0x216>
  3150ca:	68da      	ldr	r2, [r3, #12]
  3150cc:	2390      	movs	r3, #144
  3150ce:	58d3      	ldr	r3, [r2, r3]
  3150d0:	751d      	strb	r5, [r3, #20]
  3150d2:	22f5      	movs	r2, #245
  3150d4:	2300      	movs	r3, #0
  3150d6:	0092      	lsls	r2, r2, #2
  3150d8:	54a3      	strb	r3, [r4, r2]
  3150da:	4a33      	ldr	r2, [pc, #204]	(3151a8 <_ZN9Character5cleanEv+0x2ec>)
  3150dc:	2101      	movs	r1, #1
  3150de:	2004      	movs	r0, #4
  3150e0:	54a1      	strb	r1, [r4, r2]
  3150e2:	22f6      	movs	r2, #246
  3150e4:	0092      	lsls	r2, r2, #2
  3150e6:	54a3      	strb	r3, [r4, r2]
  3150e8:	4a30      	ldr	r2, [pc, #192]	(3151ac <_ZN9Character5cleanEv+0x2f0>)
  3150ea:	2501      	movs	r5, #1
  3150ec:	426d      	negs	r5, r5
  3150ee:	54a3      	strb	r3, [r4, r2]
  3150f0:	22f7      	movs	r2, #247
  3150f2:	0092      	lsls	r2, r2, #2
  3150f4:	50a0      	str	r0, [r4, r2]
  3150f6:	22f8      	movs	r2, #248
  3150f8:	0092      	lsls	r2, r2, #2
  3150fa:	50a5      	str	r5, [r4, r2]
  3150fc:	22f9      	movs	r2, #249
  3150fe:	0092      	lsls	r2, r2, #2
  315100:	2000      	movs	r0, #0
  315102:	50a0      	str	r0, [r4, r2]
  315104:	4a27      	ldr	r2, [pc, #156]	(3151a4 <_ZN9Character5cleanEv+0x2e8>)
  315106:	4e2a      	ldr	r6, [pc, #168]	(3151b0 <_ZN9Character5cleanEv+0x2f4>)
  315108:	50a3      	str	r3, [r4, r2]
  31510a:	3258      	adds	r2, #88
  31510c:	50a3      	str	r3, [r4, r2]
  31510e:	4b29      	ldr	r3, [pc, #164]	(3151b4 <_ZN9Character5cleanEv+0x2f8>)
  315110:	54e1      	strb	r1, [r4, r3]
  315112:	59a1      	ldr	r1, [r4, r6]
  315114:	2900      	cmp	r1, #0
  315116:	db05      	blt.n	315124 <_ZN9Character5cleanEv+0x268>
  315118:	6822      	ldr	r2, [r4, #0]
  31511a:	23f8      	movs	r3, #248
  31511c:	1c20      	adds	r0, r4, #0
  31511e:	58d3      	ldr	r3, [r2, r3]
  315120:	4798      	blx	r3
  315122:	51a5      	str	r5, [r4, r6]
  315124:	4b24      	ldr	r3, [pc, #144]	(3151b8 <_ZN9Character5cleanEv+0x2fc>)
  315126:	2200      	movs	r2, #0
  315128:	b004      	add	sp, #16
  31512a:	54e2      	strb	r2, [r4, r3]
  31512c:	bc04      	pop	{r2}
  31512e:	4690      	mov	r8, r2
  315130:	bdf0      	pop	{r4, r5, r6, r7, pc}
  315132:	80a1      	strh	r1, [r4, #4]
  315134:	e6f5      	b.n	314f22 <_ZN9Character5cleanEv+0x66>
  315136:	f78a f889 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  31513a:	1c21      	adds	r1, r4, #0
  31513c:	f01a feac 	bl	32fe98 <_ZNK16AnimationManager19resetCombatAnimListER9Character>
  315140:	e790      	b.n	315064 <_ZN9Character5cleanEv+0x1a8>
  315142:	6822      	ldr	r2, [r4, #0]
  315144:	2386      	movs	r3, #134
  315146:	005b      	lsls	r3, r3, #1
  315148:	58d3      	ldr	r3, [r2, r3]
  31514a:	1c20      	adds	r0, r4, #0
  31514c:	4798      	blx	r3
  31514e:	2800      	cmp	r0, #0
  315150:	d100      	bne.n	315154 <_ZN9Character5cleanEv+0x298>
  315152:	e6d4      	b.n	314efe <_ZN9Character5cleanEv+0x42>
  315154:	5960      	ldr	r0, [r4, r5]
  315156:	1c21      	adds	r1, r4, #0
  315158:	f030 fcdc 	bl	345b14 <_ZN7Vehicle15removePassengerEP9Character>
  31515c:	59a2      	ldr	r2, [r4, r6]
  31515e:	4b17      	ldr	r3, [pc, #92]	(3151bc <_ZN9Character5cleanEv+0x300>)
  315160:	4013      	ands	r3, r2
  315162:	51a3      	str	r3, [r4, r6]
  315164:	e6cb      	b.n	314efe <_ZN9Character5cleanEv+0x42>
  315166:	46c0      	nop			(mov r8, r8)
  315168:	0035ecbc 	.word	0x0035ecbc
  31516c:	00000504 	.word	0x00000504
  315170:	00000584 	.word	0x00000584
  315174:	00000654 	.word	0x00000654
  315178:	0000065c 	.word	0x0000065c
  31517c:	0000064c 	.word	0x0000064c
  315180:	000004cc 	.word	0x000004cc
  315184:	0000046c 	.word	0x0000046c
  315188:	000004e4 	.word	0x000004e4
  31518c:	000004c4 	.word	0x000004c4
  315190:	000004a9 	.word	0x000004a9
  315194:	00000325 	.word	0x00000325
  315198:	00000345 	.word	0x00000345
  31519c:	0000047d 	.word	0x0000047d
  3151a0:	00000453 	.word	0x00000453
  3151a4:	0000042c 	.word	0x0000042c
  3151a8:	000003d7 	.word	0x000003d7
  3151ac:	000003d9 	.word	0x000003d9
  3151b0:	000004b4 	.word	0x000004b4
  3151b4:	00000454 	.word	0x00000454
  3151b8:	000006ab 	.word	0x000006ab
  3151bc:	fdffffff 	.word	0xfdffffff
