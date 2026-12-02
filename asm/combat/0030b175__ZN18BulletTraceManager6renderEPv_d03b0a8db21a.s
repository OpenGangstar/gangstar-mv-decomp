/* _ZN18BulletTraceManager6renderEPv
 * BulletTraceManager::render(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64121
 * Address: 0x0030b175  Size: 0x350
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64121
 * Status: analysis listing
 */

0030b174 <_ZN18BulletTraceManager6renderEPv>:
  30b174:	b5f0      	push	{r4, r5, r6, r7, lr}
  30b176:	465f      	mov	r7, fp
  30b178:	4656      	mov	r6, sl
  30b17a:	464d      	mov	r5, r9
  30b17c:	4644      	mov	r4, r8
  30b17e:	b4f0      	push	{r4, r5, r6, r7}
  30b180:	b0b1      	sub	sp, #196
  30b182:	23bd      	movs	r3, #189
  30b184:	900c      	str	r0, [sp, #48]
  30b186:	009b      	lsls	r3, r3, #2
  30b188:	58c3      	ldr	r3, [r0, r3]
  30b18a:	695b      	ldr	r3, [r3, #20]
  30b18c:	930e      	str	r3, [sp, #56]
  30b18e:	2b00      	cmp	r3, #0
  30b190:	d003      	beq.n	30b19a <_ZN18BulletTraceManager6renderEPv+0x26>
  30b192:	685b      	ldr	r3, [r3, #4]
  30b194:	990e      	ldr	r1, [sp, #56]
  30b196:	3302      	adds	r3, #2
  30b198:	604b      	str	r3, [r1, #4]
  30b19a:	2105      	movs	r1, #5
  30b19c:	980e      	ldr	r0, [sp, #56]
  30b19e:	f120 f9c7 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  30b1a2:	9b0c      	ldr	r3, [sp, #48]
  30b1a4:	466a      	mov	r2, sp
  30b1a6:	32ac      	adds	r2, #172
  30b1a8:	2488      	movs	r4, #136
  30b1aa:	900f      	str	r0, [sp, #60]
  30b1ac:	9208      	str	r2, [sp, #32]
  30b1ae:	0064      	lsls	r4, r4, #1
  30b1b0:	591a      	ldr	r2, [r3, r4]
  30b1b2:	23e4      	movs	r3, #228
  30b1b4:	9808      	ldr	r0, [sp, #32]
  30b1b6:	58d1      	ldr	r1, [r2, r3]
  30b1b8:	f0de f9f2 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  30b1bc:	990c      	ldr	r1, [sp, #48]
  30b1be:	22bc      	movs	r2, #188
  30b1c0:	0092      	lsls	r2, r2, #2
  30b1c2:	590b      	ldr	r3, [r1, r4]
  30b1c4:	188d      	adds	r5, r1, r2
  30b1c6:	22ff      	movs	r2, #255
  30b1c8:	695c      	ldr	r4, [r3, #20]
  30b1ca:	23bc      	movs	r3, #188
  30b1cc:	009b      	lsls	r3, r3, #2
  30b1ce:	58c8      	ldr	r0, [r1, r3]
  30b1d0:	2800      	cmp	r0, #0
  30b1d2:	d002      	beq.n	30b1da <_ZN18BulletTraceManager6renderEPv+0x66>
  30b1d4:	f128 fa64 	bl	4336a0 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  30b1d8:	1c02      	adds	r2, r0, #0
  30b1da:	1c20      	adds	r0, r4, #0
  30b1dc:	1c29      	adds	r1, r5, #0
  30b1de:	2300      	movs	r3, #0
  30b1e0:	f15a fde8 	bl	465db4 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  30b1e4:	990c      	ldr	r1, [sp, #48]
  30b1e6:	2388      	movs	r3, #136
  30b1e8:	005b      	lsls	r3, r3, #1
  30b1ea:	58cb      	ldr	r3, [r1, r3]
  30b1ec:	ac11      	add	r4, sp, #68
  30b1ee:	2100      	movs	r1, #0
  30b1f0:	695d      	ldr	r5, [r3, #20]
  30b1f2:	2240      	movs	r2, #64
  30b1f4:	1c20      	adds	r0, r4, #0
  30b1f6:	682b      	ldr	r3, [r5, #0]
  30b1f8:	6cde      	ldr	r6, [r3, #76]
  30b1fa:	f773 ebae 	blx	27e958 <_stack+0x1fe958>
  30b1fe:	23fe      	movs	r3, #254
  30b200:	059b      	lsls	r3, r3, #22
  30b202:	9311      	str	r3, [sp, #68]
  30b204:	6163      	str	r3, [r4, #20]
  30b206:	62a3      	str	r3, [r4, #40]
  30b208:	63e3      	str	r3, [r4, #60]
  30b20a:	2201      	movs	r2, #1
  30b20c:	2340      	movs	r3, #64
  30b20e:	54e2      	strb	r2, [r4, r3]
  30b210:	2101      	movs	r1, #1
  30b212:	1c22      	adds	r2, r4, #0
  30b214:	1c28      	adds	r0, r5, #0
  30b216:	47b0      	blx	r6
  30b218:	990c      	ldr	r1, [sp, #48]
  30b21a:	23bb      	movs	r3, #187
  30b21c:	009b      	lsls	r3, r3, #2
  30b21e:	58ca      	ldr	r2, [r1, r3]
  30b220:	2a00      	cmp	r2, #0
  30b222:	dc00      	bgt.n	30b226 <_ZN18BulletTraceManager6renderEPv+0xb2>
  30b224:	e0e2      	b.n	30b3ec <_ZN18BulletTraceManager6renderEPv+0x278>
  30b226:	1c0e      	adds	r6, r1, #0
  30b228:	9d0f      	ldr	r5, [sp, #60]
  30b22a:	362d      	adds	r6, #45
  30b22c:	2200      	movs	r2, #0
  30b22e:	36ff      	adds	r6, #255
  30b230:	9209      	str	r2, [sp, #36]
  30b232:	ac28      	add	r4, sp, #160
  30b234:	6ab3      	ldr	r3, [r6, #40]
  30b236:	6831      	ldr	r1, [r6, #0]
  30b238:	68f0      	ldr	r0, [r6, #12]
  30b23a:	4699      	mov	r9, r3
  30b23c:	f773 eb32 	blx	27e8a4 <_stack+0x1fe8a4>
  30b240:	6871      	ldr	r1, [r6, #4]
  30b242:	4683      	mov	fp, r0
  30b244:	6930      	ldr	r0, [r6, #16]
  30b246:	f773 eb2e 	blx	27e8a4 <_stack+0x1fe8a4>
  30b24a:	9006      	str	r0, [sp, #24]
  30b24c:	68b1      	ldr	r1, [r6, #8]
  30b24e:	6970      	ldr	r0, [r6, #20]
  30b250:	f773 eb28 	blx	27e8a4 <_stack+0x1fe8a4>
  30b254:	4659      	mov	r1, fp
  30b256:	9007      	str	r0, [sp, #28]
  30b258:	4648      	mov	r0, r9
  30b25a:	f773 ef98 	blx	27f18c <_stack+0x1ff18c>
  30b25e:	1c01      	adds	r1, r0, #0
  30b260:	6830      	ldr	r0, [r6, #0]
  30b262:	f773 eebc 	blx	27efdc <_stack+0x1fefdc>
  30b266:	9906      	ldr	r1, [sp, #24]
  30b268:	4682      	mov	sl, r0
  30b26a:	4648      	mov	r0, r9
  30b26c:	f773 ef8e 	blx	27f18c <_stack+0x1ff18c>
  30b270:	1c01      	adds	r1, r0, #0
  30b272:	6870      	ldr	r0, [r6, #4]
  30b274:	f773 eeb2 	blx	27efdc <_stack+0x1fefdc>
  30b278:	9907      	ldr	r1, [sp, #28]
  30b27a:	1c07      	adds	r7, r0, #0
  30b27c:	4648      	mov	r0, r9
  30b27e:	f773 ef86 	blx	27f18c <_stack+0x1ff18c>
  30b282:	1c01      	adds	r1, r0, #0
  30b284:	68b0      	ldr	r0, [r6, #8]
  30b286:	f773 eeaa 	blx	27efdc <_stack+0x1fefdc>
  30b28a:	6b31      	ldr	r1, [r6, #48]
  30b28c:	4680      	mov	r8, r0
  30b28e:	4648      	mov	r0, r9
  30b290:	f773 eb08 	blx	27e8a4 <_stack+0x1fe8a4>
  30b294:	4659      	mov	r1, fp
  30b296:	4681      	mov	r9, r0
  30b298:	f773 ef78 	blx	27f18c <_stack+0x1ff18c>
  30b29c:	1c01      	adds	r1, r0, #0
  30b29e:	6830      	ldr	r0, [r6, #0]
  30b2a0:	f773 ee9c 	blx	27efdc <_stack+0x1fefdc>
  30b2a4:	9906      	ldr	r1, [sp, #24]
  30b2a6:	9005      	str	r0, [sp, #20]
  30b2a8:	4648      	mov	r0, r9
  30b2aa:	f773 ef70 	blx	27f18c <_stack+0x1ff18c>
  30b2ae:	1c01      	adds	r1, r0, #0
  30b2b0:	6870      	ldr	r0, [r6, #4]
  30b2b2:	f773 ee94 	blx	27efdc <_stack+0x1fefdc>
  30b2b6:	9907      	ldr	r1, [sp, #28]
  30b2b8:	9004      	str	r0, [sp, #16]
  30b2ba:	4648      	mov	r0, r9
  30b2bc:	f773 ef66 	blx	27f18c <_stack+0x1ff18c>
  30b2c0:	1c01      	adds	r1, r0, #0
  30b2c2:	68b0      	ldr	r0, [r6, #8]
  30b2c4:	f773 ee8a 	blx	27efdc <_stack+0x1fefdc>
  30b2c8:	9003      	str	r0, [sp, #12]
  30b2ca:	9908      	ldr	r1, [sp, #32]
  30b2cc:	6808      	ldr	r0, [r1, #0]
  30b2ce:	4651      	mov	r1, sl
  30b2d0:	f773 eae8 	blx	27e8a4 <_stack+0x1fe8a4>
  30b2d4:	9a08      	ldr	r2, [sp, #32]
  30b2d6:	1c39      	adds	r1, r7, #0
  30b2d8:	9006      	str	r0, [sp, #24]
  30b2da:	6850      	ldr	r0, [r2, #4]
  30b2dc:	f773 eae2 	blx	27e8a4 <_stack+0x1fe8a4>
  30b2e0:	9b08      	ldr	r3, [sp, #32]
  30b2e2:	9007      	str	r0, [sp, #28]
  30b2e4:	4641      	mov	r1, r8
  30b2e6:	6898      	ldr	r0, [r3, #8]
  30b2e8:	f773 eadc 	blx	27e8a4 <_stack+0x1fe8a4>
  30b2ec:	4651      	mov	r1, sl
  30b2ee:	4681      	mov	r9, r0
  30b2f0:	9805      	ldr	r0, [sp, #20]
  30b2f2:	f773 ead8 	blx	27e8a4 <_stack+0x1fe8a4>
  30b2f6:	1c39      	adds	r1, r7, #0
  30b2f8:	900a      	str	r0, [sp, #40]
  30b2fa:	9804      	ldr	r0, [sp, #16]
  30b2fc:	f773 ead2 	blx	27e8a4 <_stack+0x1fe8a4>
  30b300:	4641      	mov	r1, r8
  30b302:	900b      	str	r0, [sp, #44]
  30b304:	9803      	ldr	r0, [sp, #12]
  30b306:	f773 eace 	blx	27e8a4 <_stack+0x1fe8a4>
  30b30a:	9a07      	ldr	r2, [sp, #28]
  30b30c:	2380      	movs	r3, #128
  30b30e:	061b      	lsls	r3, r3, #24
  30b310:	18d1      	adds	r1, r2, r3
  30b312:	4683      	mov	fp, r0
  30b314:	f773 ef3a 	blx	27f18c <_stack+0x1ff18c>
  30b318:	990b      	ldr	r1, [sp, #44]
  30b31a:	900d      	str	r0, [sp, #52]
  30b31c:	4648      	mov	r0, r9
  30b31e:	f773 ef36 	blx	27f18c <_stack+0x1ff18c>
  30b322:	1c01      	adds	r1, r0, #0
  30b324:	980d      	ldr	r0, [sp, #52]
  30b326:	f773 ee5a 	blx	27efdc <_stack+0x1fefdc>
  30b32a:	2280      	movs	r2, #128
  30b32c:	0612      	lsls	r2, r2, #24
  30b32e:	1c11      	adds	r1, r2, #0
  30b330:	4449      	add	r1, r9
  30b332:	6020      	str	r0, [r4, #0]
  30b334:	980a      	ldr	r0, [sp, #40]
  30b336:	f773 ef2a 	blx	27f18c <_stack+0x1ff18c>
  30b33a:	4659      	mov	r1, fp
  30b33c:	4681      	mov	r9, r0
  30b33e:	9806      	ldr	r0, [sp, #24]
  30b340:	f773 ef24 	blx	27f18c <_stack+0x1ff18c>
  30b344:	1c01      	adds	r1, r0, #0
  30b346:	4648      	mov	r0, r9
  30b348:	f773 ee48 	blx	27efdc <_stack+0x1fefdc>
  30b34c:	9b06      	ldr	r3, [sp, #24]
  30b34e:	2280      	movs	r2, #128
  30b350:	0612      	lsls	r2, r2, #24
  30b352:	1899      	adds	r1, r3, r2
  30b354:	6060      	str	r0, [r4, #4]
  30b356:	980b      	ldr	r0, [sp, #44]
  30b358:	f773 ef18 	blx	27f18c <_stack+0x1ff18c>
  30b35c:	990a      	ldr	r1, [sp, #40]
  30b35e:	4681      	mov	r9, r0
  30b360:	9807      	ldr	r0, [sp, #28]
  30b362:	f773 ef14 	blx	27f18c <_stack+0x1ff18c>
  30b366:	1c01      	adds	r1, r0, #0
  30b368:	4648      	mov	r0, r9
  30b36a:	f773 ee38 	blx	27efdc <_stack+0x1fefdc>
  30b36e:	60a0      	str	r0, [r4, #8]
  30b370:	6b73      	ldr	r3, [r6, #52]
  30b372:	1c20      	adds	r0, r4, #0
  30b374:	3638      	adds	r6, #56
  30b376:	4699      	mov	r9, r3
  30b378:	f784 fd7e 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  30b37c:	6821      	ldr	r1, [r4, #0]
  30b37e:	4648      	mov	r0, r9
  30b380:	f773 ef04 	blx	27f18c <_stack+0x1ff18c>
  30b384:	6861      	ldr	r1, [r4, #4]
  30b386:	6020      	str	r0, [r4, #0]
  30b388:	4648      	mov	r0, r9
  30b38a:	f773 ef00 	blx	27f18c <_stack+0x1ff18c>
  30b38e:	68a1      	ldr	r1, [r4, #8]
  30b390:	6060      	str	r0, [r4, #4]
  30b392:	4648      	mov	r0, r9
  30b394:	f773 eefa 	blx	27f18c <_stack+0x1ff18c>
  30b398:	4642      	mov	r2, r8
  30b39a:	606f      	str	r7, [r5, #4]
  30b39c:	4651      	mov	r1, sl
  30b39e:	60a0      	str	r0, [r4, #8]
  30b3a0:	6029      	str	r1, [r5, #0]
  30b3a2:	60aa      	str	r2, [r5, #8]
  30b3a4:	6861      	ldr	r1, [r4, #4]
  30b3a6:	1c38      	adds	r0, r7, #0
  30b3a8:	f773 ee18 	blx	27efdc <_stack+0x1fefdc>
  30b3ac:	68a1      	ldr	r1, [r4, #8]
  30b3ae:	4681      	mov	r9, r0
  30b3b0:	4640      	mov	r0, r8
  30b3b2:	f773 ee14 	blx	27efdc <_stack+0x1fefdc>
  30b3b6:	6821      	ldr	r1, [r4, #0]
  30b3b8:	1c07      	adds	r7, r0, #0
  30b3ba:	4650      	mov	r0, sl
  30b3bc:	f773 ee0e 	blx	27efdc <_stack+0x1fefdc>
  30b3c0:	464b      	mov	r3, r9
  30b3c2:	6128      	str	r0, [r5, #16]
  30b3c4:	616b      	str	r3, [r5, #20]
  30b3c6:	61af      	str	r7, [r5, #24]
  30b3c8:	9905      	ldr	r1, [sp, #20]
  30b3ca:	6229      	str	r1, [r5, #32]
  30b3cc:	9a04      	ldr	r2, [sp, #16]
  30b3ce:	626a      	str	r2, [r5, #36]
  30b3d0:	9b03      	ldr	r3, [sp, #12]
  30b3d2:	62ab      	str	r3, [r5, #40]
  30b3d4:	9909      	ldr	r1, [sp, #36]
  30b3d6:	9a0c      	ldr	r2, [sp, #48]
  30b3d8:	3530      	adds	r5, #48
  30b3da:	3101      	adds	r1, #1
  30b3dc:	9109      	str	r1, [sp, #36]
  30b3de:	21bb      	movs	r1, #187
  30b3e0:	0089      	lsls	r1, r1, #2
  30b3e2:	5853      	ldr	r3, [r2, r1]
  30b3e4:	9a09      	ldr	r2, [sp, #36]
  30b3e6:	4293      	cmp	r3, r2
  30b3e8:	dd00      	ble.n	30b3ec <_ZN18BulletTraceManager6renderEPv+0x278>
  30b3ea:	e723      	b.n	30b234 <_ZN18BulletTraceManager6renderEPv+0xc0>
  30b3ec:	990c      	ldr	r1, [sp, #48]
  30b3ee:	2388      	movs	r3, #136
  30b3f0:	005b      	lsls	r3, r3, #1
  30b3f2:	58cb      	ldr	r3, [r1, r3]
  30b3f4:	6958      	ldr	r0, [r3, #20]
  30b3f6:	23bd      	movs	r3, #189
  30b3f8:	009b      	lsls	r3, r3, #2
  30b3fa:	58cb      	ldr	r3, [r1, r3]
  30b3fc:	932f      	str	r3, [sp, #188]
  30b3fe:	2b00      	cmp	r3, #0
  30b400:	d002      	beq.n	30b408 <_ZN18BulletTraceManager6renderEPv+0x294>
  30b402:	681a      	ldr	r2, [r3, #0]
  30b404:	3201      	adds	r2, #1
  30b406:	601a      	str	r2, [r3, #0]
  30b408:	9a0c      	ldr	r2, [sp, #48]
  30b40a:	23bb      	movs	r3, #187
  30b40c:	009b      	lsls	r3, r3, #2
  30b40e:	58d3      	ldr	r3, [r2, r3]
  30b410:	aa22      	add	r2, sp, #136
  30b412:	0059      	lsls	r1, r3, #1
  30b414:	18c9      	adds	r1, r1, r3
  30b416:	6091      	str	r1, [r2, #8]
  30b418:	6111      	str	r1, [r2, #16]
  30b41a:	21ff      	movs	r1, #255
  30b41c:	2300      	movs	r3, #0
  30b41e:	8291      	strh	r1, [r2, #20]
  30b420:	2106      	movs	r1, #6
  30b422:	6053      	str	r3, [r2, #4]
  30b424:	60d3      	str	r3, [r2, #12]
  30b426:	9322      	str	r3, [sp, #136]
  30b428:	82d1      	strh	r1, [r2, #22]
  30b42a:	6801      	ldr	r1, [r0, #0]
  30b42c:	6b8c      	ldr	r4, [r1, #56]
  30b42e:	932e      	str	r3, [sp, #184]
  30b430:	ab2e      	add	r3, sp, #184
  30b432:	9300      	str	r3, [sp, #0]
  30b434:	a92f      	add	r1, sp, #188
  30b436:	2300      	movs	r3, #0
  30b438:	47a0      	blx	r4
  30b43a:	982e      	ldr	r0, [sp, #184]
  30b43c:	2800      	cmp	r0, #0
  30b43e:	d001      	beq.n	30b444 <_ZN18BulletTraceManager6renderEPv+0x2d0>
  30b440:	f776 fe54 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30b444:	9822      	ldr	r0, [sp, #136]
  30b446:	2800      	cmp	r0, #0
  30b448:	d001      	beq.n	30b44e <_ZN18BulletTraceManager6renderEPv+0x2da>
  30b44a:	f776 fe4f 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30b44e:	9c2f      	ldr	r4, [sp, #188]
  30b450:	2c00      	cmp	r4, #0
  30b452:	d004      	beq.n	30b45e <_ZN18BulletTraceManager6renderEPv+0x2ea>
  30b454:	6823      	ldr	r3, [r4, #0]
  30b456:	3b01      	subs	r3, #1
  30b458:	6023      	str	r3, [r4, #0]
  30b45a:	2b00      	cmp	r3, #0
  30b45c:	d01e      	beq.n	30b49c <_ZN18BulletTraceManager6renderEPv+0x328>
  30b45e:	9b0f      	ldr	r3, [sp, #60]
  30b460:	2b00      	cmp	r3, #0
  30b462:	d00b      	beq.n	30b47c <_ZN18BulletTraceManager6renderEPv+0x308>
  30b464:	990e      	ldr	r1, [sp, #56]
  30b466:	221f      	movs	r2, #31
  30b468:	7dcb      	ldrb	r3, [r1, #23]
  30b46a:	1c19      	adds	r1, r3, #0
  30b46c:	4011      	ands	r1, r2
  30b46e:	2901      	cmp	r1, #1
  30b470:	d91b      	bls.n	30b4aa <_ZN18BulletTraceManager6renderEPv+0x336>
  30b472:	4393      	bics	r3, r2
  30b474:	9a0e      	ldr	r2, [sp, #56]
  30b476:	3901      	subs	r1, #1
  30b478:	430b      	orrs	r3, r1
  30b47a:	75d3      	strb	r3, [r2, #23]
  30b47c:	9a0e      	ldr	r2, [sp, #56]
  30b47e:	2a00      	cmp	r2, #0
  30b480:	d005      	beq.n	30b48e <_ZN18BulletTraceManager6renderEPv+0x31a>
  30b482:	1c10      	adds	r0, r2, #0
  30b484:	f776 fe32 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30b488:	980e      	ldr	r0, [sp, #56]
  30b48a:	f776 fe2f 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30b48e:	b031      	add	sp, #196
  30b490:	bc3c      	pop	{r2, r3, r4, r5}
  30b492:	4690      	mov	r8, r2
  30b494:	4699      	mov	r9, r3
  30b496:	46a2      	mov	sl, r4
  30b498:	46ab      	mov	fp, r5
  30b49a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30b49c:	1c20      	adds	r0, r4, #0
  30b49e:	f11f fb25 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  30b4a2:	1c20      	adds	r0, r4, #0
  30b4a4:	f775 ffbe 	bl	281424 <_ZdlPv>
  30b4a8:	e7d9      	b.n	30b45e <_ZN18BulletTraceManager6renderEPv+0x2ea>
  30b4aa:	990e      	ldr	r1, [sp, #56]
  30b4ac:	7d8b      	ldrb	r3, [r1, #22]
  30b4ae:	069a      	lsls	r2, r3, #26
  30b4b0:	d403      	bmi.n	30b4ba <_ZN18BulletTraceManager6renderEPv+0x346>
  30b4b2:	990e      	ldr	r1, [sp, #56]
  30b4b4:	2300      	movs	r3, #0
  30b4b6:	75cb      	strb	r3, [r1, #23]
  30b4b8:	e7e0      	b.n	30b47c <_ZN18BulletTraceManager6renderEPv+0x308>
  30b4ba:	680b      	ldr	r3, [r1, #0]
  30b4bc:	1c08      	adds	r0, r1, #0
  30b4be:	6a5b      	ldr	r3, [r3, #36]
  30b4c0:	4798      	blx	r3
  30b4c2:	e7f6      	b.n	30b4b2 <_ZN18BulletTraceManager6renderEPv+0x33e>
