/* _ZN4Moto10stepPhysicEv
 * Moto::stepPhysic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47154
 * Address: 0x0034421d  Size: 0x6cc
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47154
 * Status: analysis listing
 */

0034421c <_ZN4Moto10stepPhysicEv>:
  34421c:	b5f0      	push	{r4, r5, r6, r7, lr}
  34421e:	465f      	mov	r7, fp
  344220:	4656      	mov	r6, sl
  344222:	464d      	mov	r5, r9
  344224:	4644      	mov	r4, r8
  344226:	b4f0      	push	{r4, r5, r6, r7}
  344228:	49f7      	ldr	r1, [pc, #988]	(344608 <_ZN4Moto10stepPhysicEv+0x3ec>)
  34422a:	b0b7      	sub	sp, #220
  34422c:	1c04      	adds	r4, r0, #0
  34422e:	4479      	add	r1, pc
  344230:	9102      	str	r1, [sp, #8]
  344232:	6900      	ldr	r0, [r0, #16]
  344234:	268e      	movs	r6, #142
  344236:	00b6      	lsls	r6, r6, #2
  344238:	6803      	ldr	r3, [r0, #0]
  34423a:	278f      	movs	r7, #143
  34423c:	00bf      	lsls	r7, r7, #2
  34423e:	6b9b      	ldr	r3, [r3, #56]
  344240:	4798      	blx	r3
  344242:	2291      	movs	r2, #145
  344244:	1c05      	adds	r5, r0, #0
  344246:	0093      	lsls	r3, r2, #2
  344248:	6829      	ldr	r1, [r5, #0]
  34424a:	59a0      	ldr	r0, [r4, r6]
  34424c:	469a      	mov	sl, r3
  34424e:	f73a ef9e 	blx	27f18c <_stack+0x1ff18c>
  344252:	6929      	ldr	r1, [r5, #16]
  344254:	4680      	mov	r8, r0
  344256:	59e0      	ldr	r0, [r4, r7]
  344258:	f73a ef98 	blx	27f18c <_stack+0x1ff18c>
  34425c:	1c01      	adds	r1, r0, #0
  34425e:	4640      	mov	r0, r8
  344260:	f73a eebc 	blx	27efdc <_stack+0x1fefdc>
  344264:	2190      	movs	r1, #144
  344266:	008a      	lsls	r2, r1, #2
  344268:	4681      	mov	r9, r0
  34426a:	6a29      	ldr	r1, [r5, #32]
  34426c:	58a0      	ldr	r0, [r4, r2]
  34426e:	4690      	mov	r8, r2
  344270:	f73a ef8c 	blx	27f18c <_stack+0x1ff18c>
  344274:	1c01      	adds	r1, r0, #0
  344276:	4648      	mov	r0, r9
  344278:	f73a eeb0 	blx	27efdc <_stack+0x1fefdc>
  34427c:	4653      	mov	r3, sl
  34427e:	50e0      	str	r0, [r4, r3]
  344280:	2192      	movs	r1, #146
  344282:	008a      	lsls	r2, r1, #2
  344284:	59a0      	ldr	r0, [r4, r6]
  344286:	6869      	ldr	r1, [r5, #4]
  344288:	4692      	mov	sl, r2
  34428a:	f73a ef80 	blx	27f18c <_stack+0x1ff18c>
  34428e:	6969      	ldr	r1, [r5, #20]
  344290:	4681      	mov	r9, r0
  344292:	59e0      	ldr	r0, [r4, r7]
  344294:	f73a ef7a 	blx	27f18c <_stack+0x1ff18c>
  344298:	1c01      	adds	r1, r0, #0
  34429a:	4648      	mov	r0, r9
  34429c:	f73a ee9e 	blx	27efdc <_stack+0x1fefdc>
  3442a0:	4643      	mov	r3, r8
  3442a2:	6a69      	ldr	r1, [r5, #36]
  3442a4:	4681      	mov	r9, r0
  3442a6:	58e0      	ldr	r0, [r4, r3]
  3442a8:	f73a ef70 	blx	27f18c <_stack+0x1ff18c>
  3442ac:	1c01      	adds	r1, r0, #0
  3442ae:	4648      	mov	r0, r9
  3442b0:	f73a ee94 	blx	27efdc <_stack+0x1fefdc>
  3442b4:	4651      	mov	r1, sl
  3442b6:	5060      	str	r0, [r4, r1]
  3442b8:	68a9      	ldr	r1, [r5, #8]
  3442ba:	59a0      	ldr	r0, [r4, r6]
  3442bc:	f73a ef66 	blx	27f18c <_stack+0x1ff18c>
  3442c0:	69a9      	ldr	r1, [r5, #24]
  3442c2:	1c06      	adds	r6, r0, #0
  3442c4:	59e0      	ldr	r0, [r4, r7]
  3442c6:	f73a ef62 	blx	27f18c <_stack+0x1ff18c>
  3442ca:	1c01      	adds	r1, r0, #0
  3442cc:	1c30      	adds	r0, r6, #0
  3442ce:	f73a ee86 	blx	27efdc <_stack+0x1fefdc>
  3442d2:	4642      	mov	r2, r8
  3442d4:	6aa9      	ldr	r1, [r5, #40]
  3442d6:	1c06      	adds	r6, r0, #0
  3442d8:	58a0      	ldr	r0, [r4, r2]
  3442da:	f73a ef58 	blx	27f18c <_stack+0x1ff18c>
  3442de:	1c01      	adds	r1, r0, #0
  3442e0:	1c30      	adds	r0, r6, #0
  3442e2:	f73a ee7c 	blx	27efdc <_stack+0x1fefdc>
  3442e6:	2393      	movs	r3, #147
  3442e8:	009b      	lsls	r3, r3, #2
  3442ea:	50e0      	str	r0, [r4, r3]
  3442ec:	2394      	movs	r3, #148
  3442ee:	009b      	lsls	r3, r3, #2
  3442f0:	58e7      	ldr	r7, [r4, r3]
  3442f2:	1c06      	adds	r6, r0, #0
  3442f4:	49c5      	ldr	r1, [pc, #788]	(34460c <_ZN4Moto10stepPhysicEv+0x3f0>)
  3442f6:	68b8      	ldr	r0, [r7, #8]
  3442f8:	f73a ef48 	blx	27f18c <_stack+0x1ff18c>
  3442fc:	2388      	movs	r3, #136
  3442fe:	58e5      	ldr	r5, [r4, r3]
  344300:	4681      	mov	r9, r0
  344302:	4698      	mov	r8, r3
  344304:	6de9      	ldr	r1, [r5, #92]
  344306:	6968      	ldr	r0, [r5, #20]
  344308:	f73a ee68 	blx	27efdc <_stack+0x1fefdc>
  34430c:	2384      	movs	r3, #132
  34430e:	4682      	mov	sl, r0
  344310:	58e0      	ldr	r0, [r4, r3]
  344312:	f73a ed3e 	blx	27ed90 <_stack+0x1fed90>
  344316:	1c01      	adds	r1, r0, #0
  344318:	4650      	mov	r0, sl
  34431a:	f73a eecc 	blx	27f0b4 <_stack+0x1ff0b4>
  34431e:	1c31      	adds	r1, r6, #0
  344320:	f73a eac0 	blx	27e8a4 <_stack+0x1fe8a4>
  344324:	a933      	add	r1, sp, #204
  344326:	1c06      	adds	r6, r0, #0
  344328:	468b      	mov	fp, r1
  34432a:	6878      	ldr	r0, [r7, #4]
  34432c:	49b7      	ldr	r1, [pc, #732]	(34460c <_ZN4Moto10stepPhysicEv+0x3f0>)
  34432e:	f73a ef2e 	blx	27f18c <_stack+0x1ff18c>
  344332:	465a      	mov	r2, fp
  344334:	6096      	str	r6, [r2, #8]
  344336:	1c2e      	adds	r6, r5, #0
  344338:	464b      	mov	r3, r9
  34433a:	3648      	adds	r6, #72
  34433c:	9033      	str	r0, [sp, #204]
  34433e:	6053      	str	r3, [r2, #4]
  344340:	68f1      	ldr	r1, [r6, #12]
  344342:	68e8      	ldr	r0, [r5, #12]
  344344:	f73a eaae 	blx	27e8a4 <_stack+0x1fe8a4>
  344348:	6931      	ldr	r1, [r6, #16]
  34434a:	1c07      	adds	r7, r0, #0
  34434c:	6928      	ldr	r0, [r5, #16]
  34434e:	f73a eaaa 	blx	27e8a4 <_stack+0x1fe8a4>
  344352:	6971      	ldr	r1, [r6, #20]
  344354:	4682      	mov	sl, r0
  344356:	6968      	ldr	r0, [r5, #20]
  344358:	f73a eaa4 	blx	27e8a4 <_stack+0x1fe8a4>
  34435c:	ae2d      	add	r6, sp, #180
  34435e:	ad30      	add	r5, sp, #192
  344360:	4651      	mov	r1, sl
  344362:	2300      	movs	r3, #0
  344364:	6069      	str	r1, [r5, #4]
  344366:	6071      	str	r1, [r6, #4]
  344368:	a92a      	add	r1, sp, #168
  34436a:	604b      	str	r3, [r1, #4]
  34436c:	60a8      	str	r0, [r5, #8]
  34436e:	60b0      	str	r0, [r6, #8]
  344370:	608b      	str	r3, [r1, #8]
  344372:	1c30      	adds	r0, r6, #0
  344374:	932a      	str	r3, [sp, #168]
  344376:	9730      	str	r7, [sp, #192]
  344378:	972d      	str	r7, [sp, #180]
  34437a:	f7ff ff15 	bl	3441a8 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_.clone.3>
  34437e:	1c28      	adds	r0, r5, #0
  344380:	f74b fd7a 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  344384:	1c30      	adds	r0, r6, #0
  344386:	f74b fd77 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  34438a:	686b      	ldr	r3, [r5, #4]
  34438c:	68aa      	ldr	r2, [r5, #8]
  34438e:	2180      	movs	r1, #128
  344390:	0609      	lsls	r1, r1, #24
  344392:	1858      	adds	r0, r3, r1
  344394:	68b1      	ldr	r1, [r6, #8]
  344396:	4691      	mov	r9, r2
  344398:	f73a eef8 	blx	27f18c <_stack+0x1ff18c>
  34439c:	6871      	ldr	r1, [r6, #4]
  34439e:	4682      	mov	sl, r0
  3443a0:	4648      	mov	r0, r9
  3443a2:	f73a eef4 	blx	27f18c <_stack+0x1ff18c>
  3443a6:	1c01      	adds	r1, r0, #0
  3443a8:	4650      	mov	r0, sl
  3443aa:	f73a ee18 	blx	27efdc <_stack+0x1fefdc>
  3443ae:	2280      	movs	r2, #128
  3443b0:	0612      	lsls	r2, r2, #24
  3443b2:	9027      	str	r0, [sp, #156]
  3443b4:	1c10      	adds	r0, r2, #0
  3443b6:	992d      	ldr	r1, [sp, #180]
  3443b8:	4448      	add	r0, r9
  3443ba:	f73a eee8 	blx	27f18c <_stack+0x1ff18c>
  3443be:	9930      	ldr	r1, [sp, #192]
  3443c0:	4682      	mov	sl, r0
  3443c2:	68b0      	ldr	r0, [r6, #8]
  3443c4:	f73a eee2 	blx	27f18c <_stack+0x1ff18c>
  3443c8:	1c01      	adds	r1, r0, #0
  3443ca:	4650      	mov	r0, sl
  3443cc:	f73a ee06 	blx	27efdc <_stack+0x1fefdc>
  3443d0:	9b30      	ldr	r3, [sp, #192]
  3443d2:	2280      	movs	r2, #128
  3443d4:	0612      	lsls	r2, r2, #24
  3443d6:	af27      	add	r7, sp, #156
  3443d8:	1899      	adds	r1, r3, r2
  3443da:	6078      	str	r0, [r7, #4]
  3443dc:	6870      	ldr	r0, [r6, #4]
  3443de:	f73a eed6 	blx	27f18c <_stack+0x1ff18c>
  3443e2:	992d      	ldr	r1, [sp, #180]
  3443e4:	4682      	mov	sl, r0
  3443e6:	6868      	ldr	r0, [r5, #4]
  3443e8:	f73a eed0 	blx	27f18c <_stack+0x1ff18c>
  3443ec:	1c01      	adds	r1, r0, #0
  3443ee:	4650      	mov	r0, sl
  3443f0:	f73a edf4 	blx	27efdc <_stack+0x1fefdc>
  3443f4:	60b8      	str	r0, [r7, #8]
  3443f6:	1c38      	adds	r0, r7, #0
  3443f8:	f74b fd3e 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3443fc:	68ab      	ldr	r3, [r5, #8]
  3443fe:	4884      	ldr	r0, [pc, #528]	(344610 <_ZN4Moto10stepPhysicEv+0x3f4>)
  344400:	4984      	ldr	r1, [pc, #528]	(344614 <_ZN4Moto10stepPhysicEv+0x3f8>)
  344402:	4018      	ands	r0, r3
  344404:	f73a ea18 	blx	27e838 <_stack+0x1fe838>
  344408:	2800      	cmp	r0, #0
  34440a:	d00c      	beq.n	344426 <_ZN4Moto10stepPhysicEv+0x20a>
  34440c:	4643      	mov	r3, r8
  34440e:	58e1      	ldr	r1, [r4, r3]
  344410:	2234      	movs	r2, #52
  344412:	2300      	movs	r3, #0
  344414:	548b      	strb	r3, [r1, r2]
  344416:	4642      	mov	r2, r8
  344418:	58a1      	ldr	r1, [r4, r2]
  34441a:	227c      	movs	r2, #124
  34441c:	548b      	strb	r3, [r1, r2]
  34441e:	4a7e      	ldr	r2, [pc, #504]	(344618 <_ZN4Moto10stepPhysicEv+0x3fc>)
  344420:	23ff      	movs	r3, #255
  344422:	009b      	lsls	r3, r3, #2
  344424:	50e2      	str	r2, [r4, r3]
  344426:	9b30      	ldr	r3, [sp, #192]
  344428:	af24      	add	r7, sp, #144
  34442a:	1c38      	adds	r0, r7, #0
  34442c:	9324      	str	r3, [sp, #144]
  34442e:	686b      	ldr	r3, [r5, #4]
  344430:	607b      	str	r3, [r7, #4]
  344432:	ab21      	add	r3, sp, #132
  344434:	4698      	mov	r8, r3
  344436:	9b2d      	ldr	r3, [sp, #180]
  344438:	4641      	mov	r1, r8
  34443a:	9321      	str	r3, [sp, #132]
  34443c:	6873      	ldr	r3, [r6, #4]
  34443e:	2600      	movs	r6, #0
  344440:	608e      	str	r6, [r1, #8]
  344442:	604b      	str	r3, [r1, #4]
  344444:	60be      	str	r6, [r7, #8]
  344446:	f74b fd17 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  34444a:	4640      	mov	r0, r8
  34444c:	f74b fd14 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  344450:	9930      	ldr	r1, [sp, #192]
  344452:	9824      	ldr	r0, [sp, #144]
  344454:	f73a ee9a 	blx	27f18c <_stack+0x1ff18c>
  344458:	6869      	ldr	r1, [r5, #4]
  34445a:	4682      	mov	sl, r0
  34445c:	6878      	ldr	r0, [r7, #4]
  34445e:	f73a ee96 	blx	27f18c <_stack+0x1ff18c>
  344462:	1c01      	adds	r1, r0, #0
  344464:	4650      	mov	r0, sl
  344466:	f73a edba 	blx	27efdc <_stack+0x1fefdc>
  34446a:	68a9      	ldr	r1, [r5, #8]
  34446c:	4682      	mov	sl, r0
  34446e:	68b8      	ldr	r0, [r7, #8]
  344470:	f73a ee8c 	blx	27f18c <_stack+0x1ff18c>
  344474:	1c01      	adds	r1, r0, #0
  344476:	4650      	mov	r0, sl
  344478:	f73a edb0 	blx	27efdc <_stack+0x1fefdc>
  34447c:	4967      	ldr	r1, [pc, #412]	(34461c <_ZN4Moto10stepPhysicEv+0x400>)
  34447e:	1c07      	adds	r7, r0, #0
  344480:	f73a ebae 	blx	27ebe0 <_stack+0x1febe0>
  344484:	2800      	cmp	r0, #0
  344486:	d100      	bne.n	34448a <_ZN4Moto10stepPhysicEv+0x26e>
  344488:	e0f3      	b.n	344672 <_ZN4Moto10stepPhysicEv+0x456>
  34448a:	4a65      	ldr	r2, [pc, #404]	(344620 <_ZN4Moto10stepPhysicEv+0x404>)
  34448c:	9201      	str	r2, [sp, #4]
  34448e:	9801      	ldr	r0, [sp, #4]
  344490:	4964      	ldr	r1, [pc, #400]	(344624 <_ZN4Moto10stepPhysicEv+0x408>)
  344492:	f73a eba6 	blx	27ebe0 <_stack+0x1febe0>
  344496:	2800      	cmp	r0, #0
  344498:	d101      	bne.n	34449e <_ZN4Moto10stepPhysicEv+0x282>
  34449a:	4962      	ldr	r1, [pc, #392]	(344624 <_ZN4Moto10stepPhysicEv+0x408>)
  34449c:	9101      	str	r1, [sp, #4]
  34449e:	239a      	movs	r3, #154
  3444a0:	005b      	lsls	r3, r3, #1
  3444a2:	58e6      	ldr	r6, [r4, r3]
  3444a4:	239c      	movs	r3, #156
  3444a6:	005b      	lsls	r3, r3, #1
  3444a8:	58e7      	ldr	r7, [r4, r3]
  3444aa:	239e      	movs	r3, #158
  3444ac:	005b      	lsls	r3, r3, #1
  3444ae:	58e3      	ldr	r3, [r4, r3]
  3444b0:	1c31      	adds	r1, r6, #0
  3444b2:	1c30      	adds	r0, r6, #0
  3444b4:	469a      	mov	sl, r3
  3444b6:	f73a ee6a 	blx	27f18c <_stack+0x1ff18c>
  3444ba:	1c39      	adds	r1, r7, #0
  3444bc:	4681      	mov	r9, r0
  3444be:	1c38      	adds	r0, r7, #0
  3444c0:	f73a ee64 	blx	27f18c <_stack+0x1ff18c>
  3444c4:	1c01      	adds	r1, r0, #0
  3444c6:	4648      	mov	r0, r9
  3444c8:	f73a ed88 	blx	27efdc <_stack+0x1fefdc>
  3444cc:	4651      	mov	r1, sl
  3444ce:	4681      	mov	r9, r0
  3444d0:	4650      	mov	r0, sl
  3444d2:	f73a ee5c 	blx	27f18c <_stack+0x1ff18c>
  3444d6:	1c01      	adds	r1, r0, #0
  3444d8:	4648      	mov	r0, r9
  3444da:	f73a ed80 	blx	27efdc <_stack+0x1fefdc>
  3444de:	2100      	movs	r1, #0
  3444e0:	4681      	mov	r9, r0
  3444e2:	f73a e84e 	blx	27e580 <_stack+0x1fe580>
  3444e6:	2800      	cmp	r0, #0
  3444e8:	d10e      	bne.n	344508 <_ZN4Moto10stepPhysicEv+0x2ec>
  3444ea:	23d6      	movs	r3, #214
  3444ec:	005b      	lsls	r3, r3, #1
  3444ee:	58e0      	ldr	r0, [r4, r3]
  3444f0:	2100      	movs	r1, #0
  3444f2:	f73a eb76 	blx	27ebe0 <_stack+0x1febe0>
  3444f6:	2800      	cmp	r0, #0
  3444f8:	d100      	bne.n	3444fc <_ZN4Moto10stepPhysicEv+0x2e0>
  3444fa:	e0e6      	b.n	3446ca <_ZN4Moto10stepPhysicEv+0x4ae>
  3444fc:	238b      	movs	r3, #139
  3444fe:	00db      	lsls	r3, r3, #3
  344500:	5ce3      	ldrb	r3, [r4, r3]
  344502:	2b00      	cmp	r3, #0
  344504:	d000      	beq.n	344508 <_ZN4Moto10stepPhysicEv+0x2ec>
  344506:	e0e0      	b.n	3446ca <_ZN4Moto10stepPhysicEv+0x4ae>
  344508:	2200      	movs	r2, #0
  34450a:	2380      	movs	r3, #128
  34450c:	50e2      	str	r2, [r4, r3]
  34450e:	23a0      	movs	r3, #160
  344510:	009b      	lsls	r3, r3, #2
  344512:	58e6      	ldr	r6, [r4, r3]
  344514:	2e00      	cmp	r6, #0
  344516:	d005      	beq.n	344524 <_ZN4Moto10stepPhysicEv+0x308>
  344518:	238a      	movs	r3, #138
  34451a:	00db      	lsls	r3, r3, #3
  34451c:	5ce3      	ldrb	r3, [r4, r3]
  34451e:	2b00      	cmp	r3, #0
  344520:	d100      	bne.n	344524 <_ZN4Moto10stepPhysicEv+0x308>
  344522:	e0bc      	b.n	34469e <_ZN4Moto10stepPhysicEv+0x482>
  344524:	2100      	movs	r1, #0
  344526:	9830      	ldr	r0, [sp, #192]
  344528:	f73a ee30 	blx	27f18c <_stack+0x1ff18c>
  34452c:	2100      	movs	r1, #0
  34452e:	1c06      	adds	r6, r0, #0
  344530:	6868      	ldr	r0, [r5, #4]
  344532:	f73a ee2c 	blx	27f18c <_stack+0x1ff18c>
  344536:	1c01      	adds	r1, r0, #0
  344538:	1c30      	adds	r0, r6, #0
  34453a:	f73a ed50 	blx	27efdc <_stack+0x1fefdc>
  34453e:	68a9      	ldr	r1, [r5, #8]
  344540:	f73a ed4c 	blx	27efdc <_stack+0x1fefdc>
  344544:	2100      	movs	r1, #0
  344546:	f73a eb4c 	blx	27ebe0 <_stack+0x1febe0>
  34454a:	2800      	cmp	r0, #0
  34454c:	d004      	beq.n	344558 <_ZN4Moto10stepPhysicEv+0x33c>
  34454e:	9901      	ldr	r1, [sp, #4]
  344550:	2280      	movs	r2, #128
  344552:	0612      	lsls	r2, r2, #24
  344554:	188e      	adds	r6, r1, r2
  344556:	9601      	str	r6, [sp, #4]
  344558:	26fe      	movs	r6, #254
  34455a:	2500      	movs	r5, #0
  34455c:	ab10      	add	r3, sp, #64
  34455e:	05b6      	lsls	r6, r6, #22
  344560:	af14      	add	r7, sp, #80
  344562:	a90c      	add	r1, sp, #48
  344564:	60de      	str	r6, [r3, #12]
  344566:	605d      	str	r5, [r3, #4]
  344568:	609d      	str	r5, [r3, #8]
  34456a:	60fe      	str	r6, [r7, #12]
  34456c:	60ce      	str	r6, [r1, #12]
  34456e:	607d      	str	r5, [r7, #4]
  344570:	60bd      	str	r5, [r7, #8]
  344572:	604d      	str	r5, [r1, #4]
  344574:	608d      	str	r5, [r1, #8]
  344576:	6fa0      	ldr	r0, [r4, #120]
  344578:	4689      	mov	r9, r1
  34457a:	492b      	ldr	r1, [pc, #172]	(344628 <_ZN4Moto10stepPhysicEv+0x40c>)
  34457c:	4698      	mov	r8, r3
  34457e:	9514      	str	r5, [sp, #80]
  344580:	9510      	str	r5, [sp, #64]
  344582:	950c      	str	r5, [sp, #48]
  344584:	f73a ee02 	blx	27f18c <_stack+0x1ff18c>
  344588:	aa1e      	add	r2, sp, #120
  34458a:	1c01      	adds	r1, r0, #0
  34458c:	6096      	str	r6, [r2, #8]
  34458e:	6055      	str	r5, [r2, #4]
  344590:	1c38      	adds	r0, r7, #0
  344592:	951e      	str	r5, [sp, #120]
  344594:	f760 fd76 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  344598:	aa1b      	add	r2, sp, #108
  34459a:	6055      	str	r5, [r2, #4]
  34459c:	6095      	str	r5, [r2, #8]
  34459e:	9901      	ldr	r1, [sp, #4]
  3445a0:	4640      	mov	r0, r8
  3445a2:	961b      	str	r6, [sp, #108]
  3445a4:	f760 fd6e 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  3445a8:	aa18      	add	r2, sp, #96
  3445aa:	2380      	movs	r3, #128
  3445ac:	58e1      	ldr	r1, [r4, r3]
  3445ae:	4648      	mov	r0, r9
  3445b0:	6056      	str	r6, [r2, #4]
  3445b2:	6095      	str	r5, [r2, #8]
  3445b4:	9518      	str	r5, [sp, #96]
  3445b6:	f760 fd65 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  3445ba:	6922      	ldr	r2, [r4, #16]
  3445bc:	239c      	movs	r3, #156
  3445be:	1c39      	adds	r1, r7, #0
  3445c0:	4692      	mov	sl, r2
  3445c2:	6812      	ldr	r2, [r2, #0]
  3445c4:	ae04      	add	r6, sp, #16
  3445c6:	4f19      	ldr	r7, [pc, #100]	(34462c <_ZN4Moto10stepPhysicEv+0x410>)
  3445c8:	58d3      	ldr	r3, [r2, r3]
  3445ca:	4642      	mov	r2, r8
  3445cc:	9303      	str	r3, [sp, #12]
  3445ce:	466b      	mov	r3, sp
  3445d0:	3320      	adds	r3, #32
  3445d2:	1c18      	adds	r0, r3, #0
  3445d4:	9301      	str	r3, [sp, #4]
  3445d6:	f7c7 fc23 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  3445da:	1c30      	adds	r0, r6, #0
  3445dc:	9901      	ldr	r1, [sp, #4]
  3445de:	464a      	mov	r2, r9
  3445e0:	f7c7 fc1e 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  3445e4:	1c31      	adds	r1, r6, #0
  3445e6:	4650      	mov	r0, sl
  3445e8:	9a03      	ldr	r2, [sp, #12]
  3445ea:	4790      	blx	r2
  3445ec:	6920      	ldr	r0, [r4, #16]
  3445ee:	23a4      	movs	r3, #164
  3445f0:	4659      	mov	r1, fp
  3445f2:	6802      	ldr	r2, [r0, #0]
  3445f4:	58d3      	ldr	r3, [r2, r3]
  3445f6:	4798      	blx	r3
  3445f8:	6920      	ldr	r0, [r4, #16]
  3445fa:	23b8      	movs	r3, #184
  3445fc:	2100      	movs	r1, #0
  3445fe:	6802      	ldr	r2, [r0, #0]
  344600:	58d3      	ldr	r3, [r2, r3]
  344602:	4798      	blx	r3
  344604:	23a0      	movs	r3, #160
  344606:	e013      	b.n	344630 <_ZN4Moto10stepPhysicEv+0x414>
  344608:	0032f956 	.word	0x0032f956
  34460c:	42c80000 	.word	0x42c80000
  344610:	7fffffff 	.word	0x7fffffff
  344614:	3f733333 	.word	0x3f733333
  344618:	447a0000 	.word	0x447a0000
  34461c:	bf800000 	.word	0xbf800000
  344620:	40490fdb 	.word	0x40490fdb
  344624:	3f666666 	.word	0x3f666666
  344628:	3c8efa35 	.word	0x3c8efa35
  34462c:	00002844 	.word	0x00002844
  344630:	009b      	lsls	r3, r3, #2
  344632:	58e1      	ldr	r1, [r4, r3]
  344634:	9b02      	ldr	r3, [sp, #8]
  344636:	59de      	ldr	r6, [r3, r7]
  344638:	6832      	ldr	r2, [r6, #0]
  34463a:	1d13      	adds	r3, r2, #4
  34463c:	1e50      	subs	r0, r2, #1
  34463e:	4182      	sbcs	r2, r0
  344640:	4252      	negs	r2, r2
  344642:	4013      	ands	r3, r2
  344644:	428b      	cmp	r3, r1
  344646:	d100      	bne.n	34464a <_ZN4Moto10stepPhysicEv+0x42e>
  344648:	e0c9      	b.n	3447de <_ZN4Moto10stepPhysicEv+0x5c2>
  34464a:	9a33      	ldr	r2, [sp, #204]
  34464c:	2384      	movs	r3, #132
  34464e:	4659      	mov	r1, fp
  344650:	009b      	lsls	r3, r3, #2
  344652:	50e2      	str	r2, [r4, r3]
  344654:	684a      	ldr	r2, [r1, #4]
  344656:	2385      	movs	r3, #133
  344658:	009b      	lsls	r3, r3, #2
  34465a:	50e2      	str	r2, [r4, r3]
  34465c:	688a      	ldr	r2, [r1, #8]
  34465e:	2386      	movs	r3, #134
  344660:	009b      	lsls	r3, r3, #2
  344662:	b037      	add	sp, #220
  344664:	50e2      	str	r2, [r4, r3]
  344666:	bc3c      	pop	{r2, r3, r4, r5}
  344668:	4690      	mov	r8, r2
  34466a:	4699      	mov	r9, r3
  34466c:	46a2      	mov	sl, r4
  34466e:	46ab      	mov	fp, r5
  344670:	bdf0      	pop	{r4, r5, r6, r7, pc}
  344672:	21fe      	movs	r1, #254
  344674:	1c38      	adds	r0, r7, #0
  344676:	0589      	lsls	r1, r1, #22
  344678:	f73a eab2 	blx	27ebe0 <_stack+0x1febe0>
  34467c:	9601      	str	r6, [sp, #4]
  34467e:	2800      	cmp	r0, #0
  344680:	d100      	bne.n	344684 <_ZN4Moto10stepPhysicEv+0x468>
  344682:	e70c      	b.n	34449e <_ZN4Moto10stepPhysicEv+0x282>
  344684:	1c38      	adds	r0, r7, #0
  344686:	f73a e926 	blx	27e8d4 <_stack+0x1fe8d4>
  34468a:	498e      	ldr	r1, [pc, #568]	(3448c4 <_ZN4Moto10stepPhysicEv+0x6a8>)
  34468c:	9001      	str	r0, [sp, #4]
  34468e:	f73a eaa8 	blx	27ebe0 <_stack+0x1febe0>
  344692:	2800      	cmp	r0, #0
  344694:	d100      	bne.n	344698 <_ZN4Moto10stepPhysicEv+0x47c>
  344696:	e6fa      	b.n	34448e <_ZN4Moto10stepPhysicEv+0x272>
  344698:	4b8a      	ldr	r3, [pc, #552]	(3448c4 <_ZN4Moto10stepPhysicEv+0x6a8>)
  34469a:	9301      	str	r3, [sp, #4]
  34469c:	e6ff      	b.n	34449e <_ZN4Moto10stepPhysicEv+0x282>
  34469e:	2380      	movs	r3, #128
  3446a0:	2181      	movs	r1, #129
  3446a2:	05c9      	lsls	r1, r1, #23
  3446a4:	58e0      	ldr	r0, [r4, r3]
  3446a6:	f73a ed72 	blx	27f18c <_stack+0x1ff18c>
  3446aa:	4987      	ldr	r1, [pc, #540]	(3448c8 <_ZN4Moto10stepPhysicEv+0x6ac>)
  3446ac:	1c07      	adds	r7, r0, #0
  3446ae:	f73a ea98 	blx	27ebe0 <_stack+0x1febe0>
  3446b2:	2800      	cmp	r0, #0
  3446b4:	d100      	bne.n	3446b8 <_ZN4Moto10stepPhysicEv+0x49c>
  3446b6:	e0df      	b.n	344878 <_ZN4Moto10stepPhysicEv+0x65c>
  3446b8:	4f83      	ldr	r7, [pc, #524]	(3448c8 <_ZN4Moto10stepPhysicEv+0x6ac>)
  3446ba:	238f      	movs	r3, #143
  3446bc:	00db      	lsls	r3, r3, #3
  3446be:	58f2      	ldr	r2, [r6, r3]
  3446c0:	1c30      	adds	r0, r6, #0
  3446c2:	1c39      	adds	r1, r7, #0
  3446c4:	f7ca fdc8 	bl	30f258 <_ZN9Character4leanEff>
  3446c8:	e72c      	b.n	344524 <_ZN4Moto10stepPhysicEv+0x308>
  3446ca:	238a      	movs	r3, #138
  3446cc:	00db      	lsls	r3, r3, #3
  3446ce:	5ce3      	ldrb	r3, [r4, r3]
  3446d0:	2b00      	cmp	r3, #0
  3446d2:	d000      	beq.n	3446d6 <_ZN4Moto10stepPhysicEv+0x4ba>
  3446d4:	e718      	b.n	344508 <_ZN4Moto10stepPhysicEv+0x2ec>
  3446d6:	1c30      	adds	r0, r6, #0
  3446d8:	9921      	ldr	r1, [sp, #132]
  3446da:	f73a ed58 	blx	27f18c <_stack+0x1ff18c>
  3446de:	4642      	mov	r2, r8
  3446e0:	6851      	ldr	r1, [r2, #4]
  3446e2:	1c06      	adds	r6, r0, #0
  3446e4:	1c38      	adds	r0, r7, #0
  3446e6:	f73a ed52 	blx	27f18c <_stack+0x1ff18c>
  3446ea:	1c01      	adds	r1, r0, #0
  3446ec:	1c30      	adds	r0, r6, #0
  3446ee:	f73a ec76 	blx	27efdc <_stack+0x1fefdc>
  3446f2:	4643      	mov	r3, r8
  3446f4:	6899      	ldr	r1, [r3, #8]
  3446f6:	1c06      	adds	r6, r0, #0
  3446f8:	4650      	mov	r0, sl
  3446fa:	f73a ed48 	blx	27f18c <_stack+0x1ff18c>
  3446fe:	1c01      	adds	r1, r0, #0
  344700:	1c30      	adds	r0, r6, #0
  344702:	f73a ec6c 	blx	27efdc <_stack+0x1fefdc>
  344706:	4971      	ldr	r1, [pc, #452]	(3448cc <_ZN4Moto10stepPhysicEv+0x6b0>)
  344708:	1c07      	adds	r7, r0, #0
  34470a:	4648      	mov	r0, r9
  34470c:	f73a e894 	blx	27e838 <_stack+0x1fe838>
  344710:	2600      	movs	r6, #0
  344712:	2800      	cmp	r0, #0
  344714:	d007      	beq.n	344726 <_ZN4Moto10stepPhysicEv+0x50a>
  344716:	1c39      	adds	r1, r7, #0
  344718:	1c38      	adds	r0, r7, #0
  34471a:	f73a ed38 	blx	27f18c <_stack+0x1ff18c>
  34471e:	4649      	mov	r1, r9
  344720:	f73a ecc8 	blx	27f0b4 <_stack+0x1ff0b4>
  344724:	1c06      	adds	r6, r0, #0
  344726:	22f5      	movs	r2, #245
  344728:	23a8      	movs	r3, #168
  34472a:	0092      	lsls	r2, r2, #2
  34472c:	009b      	lsls	r3, r3, #2
  34472e:	58e1      	ldr	r1, [r4, r3]
  344730:	58a0      	ldr	r0, [r4, r2]
  344732:	f73a ecc0 	blx	27f0b4 <_stack+0x1ff0b4>
  344736:	2100      	movs	r1, #0
  344738:	4680      	mov	r8, r0
  34473a:	1c38      	adds	r0, r7, #0
  34473c:	f73a e91e 	blx	27e97c <_stack+0x1fe97c>
  344740:	2800      	cmp	r0, #0
  344742:	d000      	beq.n	344746 <_ZN4Moto10stepPhysicEv+0x52a>
  344744:	e0ab      	b.n	34489e <_ZN4Moto10stepPhysicEv+0x682>
  344746:	20fe      	movs	r0, #254
  344748:	0580      	lsls	r0, r0, #22
  34474a:	1c31      	adds	r1, r6, #0
  34474c:	f73a ed1e 	blx	27f18c <_stack+0x1ff18c>
  344750:	21ff      	movs	r1, #255
  344752:	0589      	lsls	r1, r1, #22
  344754:	f73a ed1a 	blx	27f18c <_stack+0x1ff18c>
  344758:	23ba      	movs	r3, #186
  34475a:	005b      	lsls	r3, r3, #1
  34475c:	5ce3      	ldrb	r3, [r4, r3]
  34475e:	4682      	mov	sl, r0
  344760:	2b00      	cmp	r3, #0
  344762:	d000      	beq.n	344766 <_ZN4Moto10stepPhysicEv+0x54a>
  344764:	e098      	b.n	344898 <_ZN4Moto10stepPhysicEv+0x67c>
  344766:	4f58      	ldr	r7, [pc, #352]	(3448c8 <_ZN4Moto10stepPhysicEv+0x6ac>)
  344768:	20fe      	movs	r0, #254
  34476a:	1c31      	adds	r1, r6, #0
  34476c:	0580      	lsls	r0, r0, #22
  34476e:	f73a e89a 	blx	27e8a4 <_stack+0x1fe8a4>
  344772:	1c01      	adds	r1, r0, #0
  344774:	1c38      	adds	r0, r7, #0
  344776:	f73a ed0a 	blx	27f18c <_stack+0x1ff18c>
  34477a:	1c01      	adds	r1, r0, #0
  34477c:	f73a ec2e 	blx	27efdc <_stack+0x1fefdc>
  344780:	2384      	movs	r3, #132
  344782:	00db      	lsls	r3, r3, #3
  344784:	58e1      	ldr	r1, [r4, r3]
  344786:	f73a ed02 	blx	27f18c <_stack+0x1ff18c>
  34478a:	4641      	mov	r1, r8
  34478c:	f73a ecfe 	blx	27f18c <_stack+0x1ff18c>
  344790:	494f      	ldr	r1, [pc, #316]	(3448d0 <_ZN4Moto10stepPhysicEv+0x6b4>)
  344792:	1c06      	adds	r6, r0, #0
  344794:	f73a ea24 	blx	27ebe0 <_stack+0x1febe0>
  344798:	2800      	cmp	r0, #0
  34479a:	d100      	bne.n	34479e <_ZN4Moto10stepPhysicEv+0x582>
  34479c:	e089      	b.n	3448b2 <_ZN4Moto10stepPhysicEv+0x696>
  34479e:	4e4c      	ldr	r6, [pc, #304]	(3448d0 <_ZN4Moto10stepPhysicEv+0x6b4>)
  3447a0:	2380      	movs	r3, #128
  3447a2:	58e7      	ldr	r7, [r4, r3]
  3447a4:	1c31      	adds	r1, r6, #0
  3447a6:	4650      	mov	r0, sl
  3447a8:	f73a ec18 	blx	27efdc <_stack+0x1fefdc>
  3447ac:	1c39      	adds	r1, r7, #0
  3447ae:	f73a e87a 	blx	27e8a4 <_stack+0x1fe8a4>
  3447b2:	21fd      	movs	r1, #253
  3447b4:	0589      	lsls	r1, r1, #22
  3447b6:	f73a ec7e 	blx	27f0b4 <_stack+0x1ff0b4>
  3447ba:	4b46      	ldr	r3, [pc, #280]	(3448d4 <_ZN4Moto10stepPhysicEv+0x6b8>)
  3447bc:	58e1      	ldr	r1, [r4, r3]
  3447be:	f73a ece6 	blx	27f18c <_stack+0x1ff18c>
  3447c2:	1c01      	adds	r1, r0, #0
  3447c4:	1c38      	adds	r0, r7, #0
  3447c6:	f73a ec0a 	blx	27efdc <_stack+0x1fefdc>
  3447ca:	4943      	ldr	r1, [pc, #268]	(3448d8 <_ZN4Moto10stepPhysicEv+0x6bc>)
  3447cc:	1c06      	adds	r6, r0, #0
  3447ce:	f73a ea08 	blx	27ebe0 <_stack+0x1febe0>
  3447d2:	2800      	cmp	r0, #0
  3447d4:	d065      	beq.n	3448a2 <_ZN4Moto10stepPhysicEv+0x686>
  3447d6:	4e40      	ldr	r6, [pc, #256]	(3448d8 <_ZN4Moto10stepPhysicEv+0x6bc>)
  3447d8:	2380      	movs	r3, #128
  3447da:	50e6      	str	r6, [r4, r3]
  3447dc:	e697      	b.n	34450e <_ZN4Moto10stepPhysicEv+0x2f2>
  3447de:	2384      	movs	r3, #132
  3447e0:	009b      	lsls	r3, r3, #2
  3447e2:	58e1      	ldr	r1, [r4, r3]
  3447e4:	9833      	ldr	r0, [sp, #204]
  3447e6:	f73a e85e 	blx	27e8a4 <_stack+0x1fe8a4>
  3447ea:	2385      	movs	r3, #133
  3447ec:	009b      	lsls	r3, r3, #2
  3447ee:	4659      	mov	r1, fp
  3447f0:	4680      	mov	r8, r0
  3447f2:	6848      	ldr	r0, [r1, #4]
  3447f4:	58e1      	ldr	r1, [r4, r3]
  3447f6:	f73a e856 	blx	27e8a4 <_stack+0x1fe8a4>
  3447fa:	2386      	movs	r3, #134
  3447fc:	009b      	lsls	r3, r3, #2
  3447fe:	465a      	mov	r2, fp
  344800:	58e1      	ldr	r1, [r4, r3]
  344802:	4682      	mov	sl, r0
  344804:	6890      	ldr	r0, [r2, #8]
  344806:	f73a e84e 	blx	27e8a4 <_stack+0x1fe8a4>
  34480a:	4641      	mov	r1, r8
  34480c:	4681      	mov	r9, r0
  34480e:	4640      	mov	r0, r8
  344810:	f73a ecbc 	blx	27f18c <_stack+0x1ff18c>
  344814:	4651      	mov	r1, sl
  344816:	4680      	mov	r8, r0
  344818:	4650      	mov	r0, sl
  34481a:	f73a ecb8 	blx	27f18c <_stack+0x1ff18c>
  34481e:	1c01      	adds	r1, r0, #0
  344820:	4640      	mov	r0, r8
  344822:	f73a ebdc 	blx	27efdc <_stack+0x1fefdc>
  344826:	4649      	mov	r1, r9
  344828:	4680      	mov	r8, r0
  34482a:	4648      	mov	r0, r9
  34482c:	f73a ecae 	blx	27f18c <_stack+0x1ff18c>
  344830:	1c01      	adds	r1, r0, #0
  344832:	4640      	mov	r0, r8
  344834:	f73a ebd2 	blx	27efdc <_stack+0x1fefdc>
  344838:	f73a ea50 	blx	27ecdc <_stack+0x1fecdc>
  34483c:	f739 ef78 	blx	27e730 <_stack+0x1fe730>
  344840:	f73a e9b0 	blx	27eba4 <_stack+0x1feba4>
  344844:	4680      	mov	r8, r0
  344846:	4641      	mov	r1, r8
  344848:	6830      	ldr	r0, [r6, #0]
  34484a:	2201      	movs	r2, #1
  34484c:	f7e3 fca6 	bl	32819c <_ZN6Player20addDistanceTravelledEfi>
  344850:	2399      	movs	r3, #153
  344852:	009b      	lsls	r3, r3, #2
  344854:	58e0      	ldr	r0, [r4, r3]
  344856:	1c29      	adds	r1, r5, #0
  344858:	f739 efee 	blx	27e838 <_stack+0x1fe838>
  34485c:	2800      	cmp	r0, #0
  34485e:	d116      	bne.n	34488e <_ZN4Moto10stepPhysicEv+0x672>
  344860:	4b1e      	ldr	r3, [pc, #120]	(3448dc <_ZN4Moto10stepPhysicEv+0x6c0>)
  344862:	5ce3      	ldrb	r3, [r4, r3]
  344864:	2b00      	cmp	r3, #0
  344866:	d100      	bne.n	34486a <_ZN4Moto10stepPhysicEv+0x64e>
  344868:	e6ef      	b.n	34464a <_ZN4Moto10stepPhysicEv+0x42e>
  34486a:	9902      	ldr	r1, [sp, #8]
  34486c:	59cb      	ldr	r3, [r1, r7]
  34486e:	4641      	mov	r1, r8
  344870:	6818      	ldr	r0, [r3, #0]
  344872:	f7e2 ff23 	bl	3276bc <_ZN6Player22addCurrentJumpDistanceEf>
  344876:	e6e8      	b.n	34464a <_ZN4Moto10stepPhysicEv+0x42e>
  344878:	21fe      	movs	r1, #254
  34487a:	1c38      	adds	r0, r7, #0
  34487c:	0589      	lsls	r1, r1, #22
  34487e:	f73a e9b0 	blx	27ebe0 <_stack+0x1febe0>
  344882:	2800      	cmp	r0, #0
  344884:	d000      	beq.n	344888 <_ZN4Moto10stepPhysicEv+0x66c>
  344886:	e718      	b.n	3446ba <_ZN4Moto10stepPhysicEv+0x49e>
  344888:	27fe      	movs	r7, #254
  34488a:	05bf      	lsls	r7, r7, #22
  34488c:	e715      	b.n	3446ba <_ZN4Moto10stepPhysicEv+0x49e>
  34488e:	6830      	ldr	r0, [r6, #0]
  344890:	4641      	mov	r1, r8
  344892:	f7e2 ff03 	bl	32769c <_ZN6Player23addCurrentDriftDistanceEf>
  344896:	e7e3      	b.n	344860 <_ZN4Moto10stepPhysicEv+0x644>
  344898:	27fe      	movs	r7, #254
  34489a:	05bf      	lsls	r7, r7, #22
  34489c:	e764      	b.n	344768 <_ZN4Moto10stepPhysicEv+0x54c>
  34489e:	480a      	ldr	r0, [pc, #40]	(3448c8 <_ZN4Moto10stepPhysicEv+0x6ac>)
  3448a0:	e753      	b.n	34474a <_ZN4Moto10stepPhysicEv+0x52e>
  3448a2:	1c30      	adds	r0, r6, #0
  3448a4:	490e      	ldr	r1, [pc, #56]	(3448e0 <_ZN4Moto10stepPhysicEv+0x6c4>)
  3448a6:	f73a e99c 	blx	27ebe0 <_stack+0x1febe0>
  3448aa:	2800      	cmp	r0, #0
  3448ac:	d194      	bne.n	3447d8 <_ZN4Moto10stepPhysicEv+0x5bc>
  3448ae:	4e0c      	ldr	r6, [pc, #48]	(3448e0 <_ZN4Moto10stepPhysicEv+0x6c4>)
  3448b0:	e792      	b.n	3447d8 <_ZN4Moto10stepPhysicEv+0x5bc>
  3448b2:	1c30      	adds	r0, r6, #0
  3448b4:	490b      	ldr	r1, [pc, #44]	(3448e4 <_ZN4Moto10stepPhysicEv+0x6c8>)
  3448b6:	f73a e994 	blx	27ebe0 <_stack+0x1febe0>
  3448ba:	2800      	cmp	r0, #0
  3448bc:	d000      	beq.n	3448c0 <_ZN4Moto10stepPhysicEv+0x6a4>
  3448be:	e76f      	b.n	3447a0 <_ZN4Moto10stepPhysicEv+0x584>
  3448c0:	4e08      	ldr	r6, [pc, #32]	(3448e4 <_ZN4Moto10stepPhysicEv+0x6c8>)
  3448c2:	e76d      	b.n	3447a0 <_ZN4Moto10stepPhysicEv+0x584>
  3448c4:	bf666666 	.word	0xbf666666
  3448c8:	bf800000 	.word	0xbf800000
  3448cc:	3c23d70a 	.word	0x3c23d70a
  3448d0:	bfa00000 	.word	0xbfa00000
  3448d4:	0000041c 	.word	0x0000041c
  3448d8:	bf933333 	.word	0xbf933333
  3448dc:	0000021d 	.word	0x0000021d
  3448e0:	3f933333 	.word	0x3f933333
  3448e4:	3fa00000 	.word	0x3fa00000
