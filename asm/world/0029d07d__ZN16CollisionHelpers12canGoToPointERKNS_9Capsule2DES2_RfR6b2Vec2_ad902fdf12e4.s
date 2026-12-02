/* _ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2
 * CollisionHelpers::canGoToPoint(CollisionHelpers::Capsule2D const&, CollisionHelpers::Capsule2D const&, float&, b2Vec2&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60747
 * Address: 0x0029d07d  Size: 0x378
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: CollisionHelpers.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60747
 * Status: analysis listing
 */

0029d07c <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2>:
  29d07c:	b5f0      	push	{r4, r5, r6, r7, lr}
  29d07e:	465f      	mov	r7, fp
  29d080:	4656      	mov	r6, sl
  29d082:	464d      	mov	r5, r9
  29d084:	4644      	mov	r4, r8
  29d086:	b4f0      	push	{r4, r5, r6, r7}
  29d088:	1c06      	adds	r6, r0, #0
  29d08a:	6880      	ldr	r0, [r0, #8]
  29d08c:	b0bf      	sub	sp, #252
  29d08e:	4cd6      	ldr	r4, [pc, #856]	(29d3e8 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x36c>)
  29d090:	9003      	str	r0, [sp, #12]
  29d092:	469a      	mov	sl, r3
  29d094:	6973      	ldr	r3, [r6, #20]
  29d096:	6937      	ldr	r7, [r6, #16]
  29d098:	68f5      	ldr	r5, [r6, #12]
  29d09a:	46a0      	mov	r8, r4
  29d09c:	1c14      	adds	r4, r2, #0
  29d09e:	6872      	ldr	r2, [r6, #4]
  29d0a0:	9304      	str	r3, [sp, #16]
  29d0a2:	6888      	ldr	r0, [r1, #8]
  29d0a4:	4693      	mov	fp, r2
  29d0a6:	44f8      	add	r8, pc
  29d0a8:	9007      	str	r0, [sp, #28]
  29d0aa:	684a      	ldr	r2, [r1, #4]
  29d0ac:	9206      	str	r2, [sp, #24]
  29d0ae:	690b      	ldr	r3, [r1, #16]
  29d0b0:	9309      	str	r3, [sp, #36]
  29d0b2:	68c8      	ldr	r0, [r1, #12]
  29d0b4:	9008      	str	r0, [sp, #32]
  29d0b6:	694a      	ldr	r2, [r1, #20]
  29d0b8:	4650      	mov	r0, sl
  29d0ba:	920a      	str	r2, [sp, #40]
  29d0bc:	6043      	str	r3, [r0, #4]
  29d0be:	9a08      	ldr	r2, [sp, #32]
  29d0c0:	ab39      	add	r3, sp, #228
  29d0c2:	6002      	str	r2, [r0, #0]
  29d0c4:	9300      	str	r3, [sp, #0]
  29d0c6:	1c30      	adds	r0, r6, #0
  29d0c8:	1c23      	adds	r3, r4, #0
  29d0ca:	aa3d      	add	r2, sp, #244
  29d0cc:	f7ff fdf0 	bl	29ccb0 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2>
  29d0d0:	2301      	movs	r3, #1
  29d0d2:	2800      	cmp	r0, #0
  29d0d4:	d107      	bne.n	29d0e6 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x6a>
  29d0d6:	b03f      	add	sp, #252
  29d0d8:	1c18      	adds	r0, r3, #0
  29d0da:	bc3c      	pop	{r2, r3, r4, r5}
  29d0dc:	4690      	mov	r8, r2
  29d0de:	4699      	mov	r9, r3
  29d0e0:	46a2      	mov	sl, r4
  29d0e2:	46ab      	mov	fp, r5
  29d0e4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29d0e6:	9906      	ldr	r1, [sp, #24]
  29d0e8:	4658      	mov	r0, fp
  29d0ea:	f7e1 ebdc 	blx	27e8a4 <_stack+0x1fe8a4>
  29d0ee:	9907      	ldr	r1, [sp, #28]
  29d0f0:	1c04      	adds	r4, r0, #0
  29d0f2:	9803      	ldr	r0, [sp, #12]
  29d0f4:	f7e1 ebd6 	blx	27e8a4 <_stack+0x1fe8a4>
  29d0f8:	1c21      	adds	r1, r4, #0
  29d0fa:	4681      	mov	r9, r0
  29d0fc:	1c20      	adds	r0, r4, #0
  29d0fe:	f7e2 e846 	blx	27f18c <_stack+0x1ff18c>
  29d102:	4649      	mov	r1, r9
  29d104:	1c04      	adds	r4, r0, #0
  29d106:	4648      	mov	r0, r9
  29d108:	f7e2 e840 	blx	27f18c <_stack+0x1ff18c>
  29d10c:	1c01      	adds	r1, r0, #0
  29d10e:	1c20      	adds	r0, r4, #0
  29d110:	f7e1 ef64 	blx	27efdc <_stack+0x1fefdc>
  29d114:	f7e1 ead0 	blx	27e6b8 <_stack+0x1fe6b8>
  29d118:	9906      	ldr	r1, [sp, #24]
  29d11a:	900c      	str	r0, [sp, #48]
  29d11c:	1c28      	adds	r0, r5, #0
  29d11e:	f7e1 ebc2 	blx	27e8a4 <_stack+0x1fe8a4>
  29d122:	9907      	ldr	r1, [sp, #28]
  29d124:	1c04      	adds	r4, r0, #0
  29d126:	1c38      	adds	r0, r7, #0
  29d128:	f7e1 ebbc 	blx	27e8a4 <_stack+0x1fe8a4>
  29d12c:	1c21      	adds	r1, r4, #0
  29d12e:	4681      	mov	r9, r0
  29d130:	1c20      	adds	r0, r4, #0
  29d132:	f7e2 e82c 	blx	27f18c <_stack+0x1ff18c>
  29d136:	4649      	mov	r1, r9
  29d138:	1c04      	adds	r4, r0, #0
  29d13a:	4648      	mov	r0, r9
  29d13c:	f7e2 e826 	blx	27f18c <_stack+0x1ff18c>
  29d140:	1c01      	adds	r1, r0, #0
  29d142:	1c20      	adds	r0, r4, #0
  29d144:	f7e1 ef4a 	blx	27efdc <_stack+0x1fefdc>
  29d148:	f7e1 eab6 	blx	27e6b8 <_stack+0x1fe6b8>
  29d14c:	ab0f      	add	r3, sp, #60
  29d14e:	4699      	mov	r9, r3
  29d150:	464c      	mov	r4, r9
  29d152:	2200      	movs	r2, #0
  29d154:	900b      	str	r0, [sp, #44]
  29d156:	212c      	movs	r1, #44
  29d158:	609a      	str	r2, [r3, #8]
  29d15a:	2300      	movs	r3, #0
  29d15c:	61a2      	str	r2, [r4, #24]
  29d15e:	62a2      	str	r2, [r4, #40]
  29d160:	63a2      	str	r2, [r4, #56]
  29d162:	223c      	movs	r2, #60
  29d164:	7323      	strb	r3, [r4, #12]
  29d166:	7723      	strb	r3, [r4, #28]
  29d168:	5463      	strb	r3, [r4, r1]
  29d16a:	54a3      	strb	r3, [r4, r2]
  29d16c:	9804      	ldr	r0, [sp, #16]
  29d16e:	990a      	ldr	r1, [sp, #40]
  29d170:	f7e1 ef34 	blx	27efdc <_stack+0x1fefdc>
  29d174:	4659      	mov	r1, fp
  29d176:	9004      	str	r0, [sp, #16]
  29d178:	1c28      	adds	r0, r5, #0
  29d17a:	f7e1 eb94 	blx	27e8a4 <_stack+0x1fe8a4>
  29d17e:	9903      	ldr	r1, [sp, #12]
  29d180:	9037      	str	r0, [sp, #220]
  29d182:	1c38      	adds	r0, r7, #0
  29d184:	f7e1 eb8e 	blx	27e8a4 <_stack+0x1fe8a4>
  29d188:	ac37      	add	r4, sp, #220
  29d18a:	6060      	str	r0, [r4, #4]
  29d18c:	1c20      	adds	r0, r4, #0
  29d18e:	f7ff feb9 	bl	29cf04 <_ZN6b2Vec29NormalizeEv>
  29d192:	9837      	ldr	r0, [sp, #220]
  29d194:	900d      	str	r0, [sp, #52]
  29d196:	990d      	ldr	r1, [sp, #52]
  29d198:	9804      	ldr	r0, [sp, #16]
  29d19a:	f7e1 eff8 	blx	27f18c <_stack+0x1ff18c>
  29d19e:	6861      	ldr	r1, [r4, #4]
  29d1a0:	9005      	str	r0, [sp, #20]
  29d1a2:	9804      	ldr	r0, [sp, #16]
  29d1a4:	f7e1 eff2 	blx	27f18c <_stack+0x1ff18c>
  29d1a8:	990b      	ldr	r1, [sp, #44]
  29d1aa:	1c04      	adds	r4, r0, #0
  29d1ac:	980c      	ldr	r0, [sp, #48]
  29d1ae:	f7e1 ed18 	blx	27ebe0 <_stack+0x1febe0>
  29d1b2:	2800      	cmp	r0, #0
  29d1b4:	d000      	beq.n	29d1b8 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x13c>
  29d1b6:	e0d3      	b.n	29d360 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x2e4>
  29d1b8:	9905      	ldr	r1, [sp, #20]
  29d1ba:	1c28      	adds	r0, r5, #0
  29d1bc:	f7e1 ef0e 	blx	27efdc <_stack+0x1fefdc>
  29d1c0:	1c21      	adds	r1, r4, #0
  29d1c2:	900b      	str	r0, [sp, #44]
  29d1c4:	1c38      	adds	r0, r7, #0
  29d1c6:	f7e1 ef0a 	blx	27efdc <_stack+0x1fefdc>
  29d1ca:	9905      	ldr	r1, [sp, #20]
  29d1cc:	900c      	str	r0, [sp, #48]
  29d1ce:	4658      	mov	r0, fp
  29d1d0:	f7e1 eb68 	blx	27e8a4 <_stack+0x1fe8a4>
  29d1d4:	1c21      	adds	r1, r4, #0
  29d1d6:	9005      	str	r0, [sp, #20]
  29d1d8:	9803      	ldr	r0, [sp, #12]
  29d1da:	f7e1 eb64 	blx	27e8a4 <_stack+0x1fe8a4>
  29d1de:	9003      	str	r0, [sp, #12]
  29d1e0:	9a0d      	ldr	r2, [sp, #52]
  29d1e2:	2380      	movs	r3, #128
  29d1e4:	061b      	lsls	r3, r3, #24
  29d1e6:	9804      	ldr	r0, [sp, #16]
  29d1e8:	18d1      	adds	r1, r2, r3
  29d1ea:	f7e1 efd0 	blx	27f18c <_stack+0x1ff18c>
  29d1ee:	1c07      	adds	r7, r0, #0
  29d1f0:	1c39      	adds	r1, r7, #0
  29d1f2:	980c      	ldr	r0, [sp, #48]
  29d1f4:	f7e1 eef2 	blx	27efdc <_stack+0x1fefdc>
  29d1f8:	ad31      	add	r5, sp, #196
  29d1fa:	6068      	str	r0, [r5, #4]
  29d1fc:	980b      	ldr	r0, [sp, #44]
  29d1fe:	1c21      	adds	r1, r4, #0
  29d200:	f7e1 eeec 	blx	27efdc <_stack+0x1fefdc>
  29d204:	9031      	str	r0, [sp, #196]
  29d206:	2000      	movs	r0, #0
  29d208:	60a8      	str	r0, [r5, #8]
  29d20a:	2100      	movs	r1, #0
  29d20c:	464b      	mov	r3, r9
  29d20e:	4683      	mov	fp, r0
  29d210:	7329      	strb	r1, [r5, #12]
  29d212:	cd07      	ldmia	r5!, {r0, r1, r2}
  29d214:	c307      	stmia	r3!, {r0, r1, r2}
  29d216:	782a      	ldrb	r2, [r5, #0]
  29d218:	1c39      	adds	r1, r7, #0
  29d21a:	ad2d      	add	r5, sp, #180
  29d21c:	701a      	strb	r2, [r3, #0]
  29d21e:	980c      	ldr	r0, [sp, #48]
  29d220:	f7e1 eb40 	blx	27e8a4 <_stack+0x1fe8a4>
  29d224:	6068      	str	r0, [r5, #4]
  29d226:	980b      	ldr	r0, [sp, #44]
  29d228:	1c21      	adds	r1, r4, #0
  29d22a:	f7e1 eb3c 	blx	27e8a4 <_stack+0x1fe8a4>
  29d22e:	465a      	mov	r2, fp
  29d230:	902d      	str	r0, [sp, #180]
  29d232:	a813      	add	r0, sp, #76
  29d234:	60aa      	str	r2, [r5, #8]
  29d236:	2300      	movs	r3, #0
  29d238:	1c02      	adds	r2, r0, #0
  29d23a:	732b      	strb	r3, [r5, #12]
  29d23c:	cd0b      	ldmia	r5!, {r0, r1, r3}
  29d23e:	c20b      	stmia	r2!, {r0, r1, r3}
  29d240:	782b      	ldrb	r3, [r5, #0]
  29d242:	1c39      	adds	r1, r7, #0
  29d244:	ad29      	add	r5, sp, #164
  29d246:	7013      	strb	r3, [r2, #0]
  29d248:	9803      	ldr	r0, [sp, #12]
  29d24a:	f7e1 eec8 	blx	27efdc <_stack+0x1fefdc>
  29d24e:	6068      	str	r0, [r5, #4]
  29d250:	9805      	ldr	r0, [sp, #20]
  29d252:	1c21      	adds	r1, r4, #0
  29d254:	f7e1 eec2 	blx	27efdc <_stack+0x1fefdc>
  29d258:	4659      	mov	r1, fp
  29d25a:	ab17      	add	r3, sp, #92
  29d25c:	2200      	movs	r2, #0
  29d25e:	9029      	str	r0, [sp, #164]
  29d260:	60a9      	str	r1, [r5, #8]
  29d262:	732a      	strb	r2, [r5, #12]
  29d264:	1c1a      	adds	r2, r3, #0
  29d266:	cd0b      	ldmia	r5!, {r0, r1, r3}
  29d268:	c20b      	stmia	r2!, {r0, r1, r3}
  29d26a:	782b      	ldrb	r3, [r5, #0]
  29d26c:	1c39      	adds	r1, r7, #0
  29d26e:	ad25      	add	r5, sp, #148
  29d270:	7013      	strb	r3, [r2, #0]
  29d272:	9803      	ldr	r0, [sp, #12]
  29d274:	f7e1 eb16 	blx	27e8a4 <_stack+0x1fe8a4>
  29d278:	6068      	str	r0, [r5, #4]
  29d27a:	9805      	ldr	r0, [sp, #20]
  29d27c:	1c21      	adds	r1, r4, #0
  29d27e:	f7e1 eb12 	blx	27e8a4 <_stack+0x1fe8a4>
  29d282:	465c      	mov	r4, fp
  29d284:	ab1b      	add	r3, sp, #108
  29d286:	60ac      	str	r4, [r5, #8]
  29d288:	9025      	str	r0, [sp, #148]
  29d28a:	1c1a      	adds	r2, r3, #0
  29d28c:	2000      	movs	r0, #0
  29d28e:	7328      	strb	r0, [r5, #12]
  29d290:	cd13      	ldmia	r5!, {r0, r1, r4}
  29d292:	c213      	stmia	r2!, {r0, r1, r4}
  29d294:	782b      	ldrb	r3, [r5, #0]
  29d296:	2100      	movs	r1, #0
  29d298:	468b      	mov	fp, r1
  29d29a:	7013      	strb	r3, [r2, #0]
  29d29c:	466b      	mov	r3, sp
  29d29e:	33ec      	adds	r3, #236
  29d2a0:	9303      	str	r3, [sp, #12]
  29d2a2:	4b52      	ldr	r3, [pc, #328]	(29d3ec <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x370>)
  29d2a4:	4641      	mov	r1, r8
  29d2a6:	4668      	mov	r0, sp
  29d2a8:	58cb      	ldr	r3, [r1, r3]
  29d2aa:	3278      	adds	r2, #120
  29d2ac:	30d4      	adds	r0, #212
  29d2ae:	3308      	adds	r3, #8
  29d2b0:	1c37      	adds	r7, r6, #0
  29d2b2:	ac1f      	add	r4, sp, #124
  29d2b4:	465e      	mov	r6, fp
  29d2b6:	464d      	mov	r5, r9
  29d2b8:	9204      	str	r2, [sp, #16]
  29d2ba:	9005      	str	r0, [sp, #20]
  29d2bc:	46c8      	mov	r8, r9
  29d2be:	469b      	mov	fp, r3
  29d2c0:	9b07      	ldr	r3, [sp, #28]
  29d2c2:	9806      	ldr	r0, [sp, #24]
  29d2c4:	465a      	mov	r2, fp
  29d2c6:	6022      	str	r2, [r4, #0]
  29d2c8:	6060      	str	r0, [r4, #4]
  29d2ca:	60a3      	str	r3, [r4, #8]
  29d2cc:	682b      	ldr	r3, [r5, #0]
  29d2ce:	990a      	ldr	r1, [sp, #40]
  29d2d0:	9a05      	ldr	r2, [sp, #20]
  29d2d2:	60e3      	str	r3, [r4, #12]
  29d2d4:	686b      	ldr	r3, [r5, #4]
  29d2d6:	1c38      	adds	r0, r7, #0
  29d2d8:	6161      	str	r1, [r4, #20]
  29d2da:	6123      	str	r3, [r4, #16]
  29d2dc:	1c21      	adds	r1, r4, #0
  29d2de:	9200      	str	r2, [sp, #0]
  29d2e0:	9b03      	ldr	r3, [sp, #12]
  29d2e2:	9a04      	ldr	r2, [sp, #16]
  29d2e4:	f7ff fce4 	bl	29ccb0 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2>
  29d2e8:	7328      	strb	r0, [r5, #12]
  29d2ea:	2e00      	cmp	r6, #0
  29d2ec:	d103      	bne.n	29d2f6 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x27a>
  29d2ee:	2301      	movs	r3, #1
  29d2f0:	4058      	eors	r0, r3
  29d2f2:	0606      	lsls	r6, r0, #24
  29d2f4:	0e36      	lsrs	r6, r6, #24
  29d2f6:	3510      	adds	r5, #16
  29d2f8:	42ac      	cmp	r4, r5
  29d2fa:	d1e1      	bne.n	29d2c0 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x244>
  29d2fc:	4647      	mov	r7, r8
  29d2fe:	2e00      	cmp	r6, #0
  29d300:	d043      	beq.n	29d38a <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x30e>
  29d302:	483b      	ldr	r0, [pc, #236]	(29d3f0 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x374>)
  29d304:	4655      	mov	r5, sl
  29d306:	4682      	mov	sl, r0
  29d308:	7b3b      	ldrb	r3, [r7, #12]
  29d30a:	2b00      	cmp	r3, #0
  29d30c:	d123      	bne.n	29d356 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x2da>
  29d30e:	9808      	ldr	r0, [sp, #32]
  29d310:	6839      	ldr	r1, [r7, #0]
  29d312:	f7e1 eac8 	blx	27e8a4 <_stack+0x1fe8a4>
  29d316:	6879      	ldr	r1, [r7, #4]
  29d318:	1c06      	adds	r6, r0, #0
  29d31a:	9809      	ldr	r0, [sp, #36]
  29d31c:	f7e1 eac2 	blx	27e8a4 <_stack+0x1fe8a4>
  29d320:	1c31      	adds	r1, r6, #0
  29d322:	4680      	mov	r8, r0
  29d324:	1c30      	adds	r0, r6, #0
  29d326:	f7e1 ef32 	blx	27f18c <_stack+0x1ff18c>
  29d32a:	4641      	mov	r1, r8
  29d32c:	1c06      	adds	r6, r0, #0
  29d32e:	4640      	mov	r0, r8
  29d330:	f7e1 ef2c 	blx	27f18c <_stack+0x1ff18c>
  29d334:	1c01      	adds	r1, r0, #0
  29d336:	1c30      	adds	r0, r6, #0
  29d338:	f7e1 ee50 	blx	27efdc <_stack+0x1fefdc>
  29d33c:	1c06      	adds	r6, r0, #0
  29d33e:	60b8      	str	r0, [r7, #8]
  29d340:	1c31      	adds	r1, r6, #0
  29d342:	4650      	mov	r0, sl
  29d344:	f7e1 ea78 	blx	27e838 <_stack+0x1fe838>
  29d348:	2800      	cmp	r0, #0
  29d34a:	d004      	beq.n	29d356 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x2da>
  29d34c:	683b      	ldr	r3, [r7, #0]
  29d34e:	46b2      	mov	sl, r6
  29d350:	602b      	str	r3, [r5, #0]
  29d352:	687b      	ldr	r3, [r7, #4]
  29d354:	606b      	str	r3, [r5, #4]
  29d356:	3710      	adds	r7, #16
  29d358:	42bc      	cmp	r4, r7
  29d35a:	d1d5      	bne.n	29d308 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x28c>
  29d35c:	2300      	movs	r3, #0
  29d35e:	e6ba      	b.n	29d0d6 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x5a>
  29d360:	9905      	ldr	r1, [sp, #20]
  29d362:	4658      	mov	r0, fp
  29d364:	f7e1 ea9e 	blx	27e8a4 <_stack+0x1fe8a4>
  29d368:	1c21      	adds	r1, r4, #0
  29d36a:	900b      	str	r0, [sp, #44]
  29d36c:	9803      	ldr	r0, [sp, #12]
  29d36e:	f7e1 ea9a 	blx	27e8a4 <_stack+0x1fe8a4>
  29d372:	9905      	ldr	r1, [sp, #20]
  29d374:	900c      	str	r0, [sp, #48]
  29d376:	1c28      	adds	r0, r5, #0
  29d378:	f7e1 ee30 	blx	27efdc <_stack+0x1fefdc>
  29d37c:	1c21      	adds	r1, r4, #0
  29d37e:	9005      	str	r0, [sp, #20]
  29d380:	1c38      	adds	r0, r7, #0
  29d382:	f7e1 ee2c 	blx	27efdc <_stack+0x1fefdc>
  29d386:	9003      	str	r0, [sp, #12]
  29d388:	e72a      	b.n	29d1e0 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x164>
  29d38a:	4919      	ldr	r1, [pc, #100]	(29d3f0 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x374>)
  29d38c:	4657      	mov	r7, sl
  29d38e:	464d      	mov	r5, r9
  29d390:	4688      	mov	r8, r1
  29d392:	46a2      	mov	sl, r4
  29d394:	9808      	ldr	r0, [sp, #32]
  29d396:	6829      	ldr	r1, [r5, #0]
  29d398:	f7e1 ea84 	blx	27e8a4 <_stack+0x1fe8a4>
  29d39c:	6869      	ldr	r1, [r5, #4]
  29d39e:	1c06      	adds	r6, r0, #0
  29d3a0:	9809      	ldr	r0, [sp, #36]
  29d3a2:	f7e1 ea80 	blx	27e8a4 <_stack+0x1fe8a4>
  29d3a6:	1c31      	adds	r1, r6, #0
  29d3a8:	1c04      	adds	r4, r0, #0
  29d3aa:	1c30      	adds	r0, r6, #0
  29d3ac:	f7e1 eeee 	blx	27f18c <_stack+0x1ff18c>
  29d3b0:	1c21      	adds	r1, r4, #0
  29d3b2:	1c06      	adds	r6, r0, #0
  29d3b4:	1c20      	adds	r0, r4, #0
  29d3b6:	f7e1 eeea 	blx	27f18c <_stack+0x1ff18c>
  29d3ba:	1c01      	adds	r1, r0, #0
  29d3bc:	1c30      	adds	r0, r6, #0
  29d3be:	f7e1 ee0e 	blx	27efdc <_stack+0x1fefdc>
  29d3c2:	1c04      	adds	r4, r0, #0
  29d3c4:	60a8      	str	r0, [r5, #8]
  29d3c6:	1c21      	adds	r1, r4, #0
  29d3c8:	4640      	mov	r0, r8
  29d3ca:	f7e1 ea36 	blx	27e838 <_stack+0x1fe838>
  29d3ce:	2800      	cmp	r0, #0
  29d3d0:	d004      	beq.n	29d3dc <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x360>
  29d3d2:	682b      	ldr	r3, [r5, #0]
  29d3d4:	46a0      	mov	r8, r4
  29d3d6:	603b      	str	r3, [r7, #0]
  29d3d8:	686b      	ldr	r3, [r5, #4]
  29d3da:	607b      	str	r3, [r7, #4]
  29d3dc:	3510      	adds	r5, #16
  29d3de:	45aa      	cmp	sl, r5
  29d3e0:	d1d8      	bne.n	29d394 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x318>
  29d3e2:	2300      	movs	r3, #0
  29d3e4:	e677      	b.n	29d0d6 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x5a>
  29d3e6:	46c0      	nop			(mov r8, r8)
  29d3e8:	003d6ade 	.word	0x003d6ade
  29d3ec:	00002124 	.word	0x00002124
  29d3f0:	497423f0 	.word	0x497423f0
