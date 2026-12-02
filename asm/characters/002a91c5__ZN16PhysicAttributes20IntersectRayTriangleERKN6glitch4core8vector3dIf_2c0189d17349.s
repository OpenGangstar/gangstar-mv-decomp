/* _ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_
 * PhysicAttributes::IntersectRayTriangle(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, float*, glitch::core::vector3d<float>*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63992
 * Address: 0x002a91c5  Size: 0x40c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63992
 * Status: analysis listing
 */

002a91c4 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_>:
  2a91c4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a91c6:	465f      	mov	r7, fp
  2a91c8:	4656      	mov	r6, sl
  2a91ca:	464d      	mov	r5, r9
  2a91cc:	4644      	mov	r4, r8
  2a91ce:	b4f0      	push	{r4, r5, r6, r7}
  2a91d0:	b08d      	sub	sp, #52
  2a91d2:	9002      	str	r0, [sp, #8]
  2a91d4:	1c15      	adds	r5, r2, #0
  2a91d6:	6812      	ldr	r2, [r2, #0]
  2a91d8:	6818      	ldr	r0, [r3, #0]
  2a91da:	1c0c      	adds	r4, r1, #0
  2a91dc:	1c11      	adds	r1, r2, #0
  2a91de:	4691      	mov	r9, r2
  2a91e0:	1c1e      	adds	r6, r3, #0
  2a91e2:	f7d5 eb60 	blx	27e8a4 <_stack+0x1fe8a4>
  2a91e6:	9008      	str	r0, [sp, #32]
  2a91e8:	686b      	ldr	r3, [r5, #4]
  2a91ea:	6870      	ldr	r0, [r6, #4]
  2a91ec:	9f16      	ldr	r7, [sp, #88]
  2a91ee:	1c19      	adds	r1, r3, #0
  2a91f0:	469b      	mov	fp, r3
  2a91f2:	f7d5 eb58 	blx	27e8a4 <_stack+0x1fe8a4>
  2a91f6:	9009      	str	r0, [sp, #36]
  2a91f8:	68ad      	ldr	r5, [r5, #8]
  2a91fa:	68b0      	ldr	r0, [r6, #8]
  2a91fc:	1c29      	adds	r1, r5, #0
  2a91fe:	f7d5 eb52 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9202:	900a      	str	r0, [sp, #40]
  2a9204:	6838      	ldr	r0, [r7, #0]
  2a9206:	4649      	mov	r1, r9
  2a9208:	f7d5 eb4c 	blx	27e8a4 <_stack+0x1fe8a4>
  2a920c:	9004      	str	r0, [sp, #16]
  2a920e:	6878      	ldr	r0, [r7, #4]
  2a9210:	4659      	mov	r1, fp
  2a9212:	f7d5 eb48 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9216:	9005      	str	r0, [sp, #20]
  2a9218:	68b8      	ldr	r0, [r7, #8]
  2a921a:	1c29      	adds	r1, r5, #0
  2a921c:	f7d5 eb42 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9220:	68a2      	ldr	r2, [r4, #8]
  2a9222:	6867      	ldr	r7, [r4, #4]
  2a9224:	9006      	str	r0, [sp, #24]
  2a9226:	4690      	mov	r8, r2
  2a9228:	2280      	movs	r2, #128
  2a922a:	0612      	lsls	r2, r2, #24
  2a922c:	18b9      	adds	r1, r7, r2
  2a922e:	f7d5 efae 	blx	27f18c <_stack+0x1ff18c>
  2a9232:	4641      	mov	r1, r8
  2a9234:	1c06      	adds	r6, r0, #0
  2a9236:	9805      	ldr	r0, [sp, #20]
  2a9238:	f7d5 efa8 	blx	27f18c <_stack+0x1ff18c>
  2a923c:	1c01      	adds	r1, r0, #0
  2a923e:	1c30      	adds	r0, r6, #0
  2a9240:	f7d5 eecc 	blx	27efdc <_stack+0x1fefdc>
  2a9244:	2380      	movs	r3, #128
  2a9246:	061b      	lsls	r3, r3, #24
  2a9248:	1c19      	adds	r1, r3, #0
  2a924a:	9001      	str	r0, [sp, #4]
  2a924c:	4441      	add	r1, r8
  2a924e:	9804      	ldr	r0, [sp, #16]
  2a9250:	f7d5 ef9c 	blx	27f18c <_stack+0x1ff18c>
  2a9254:	6826      	ldr	r6, [r4, #0]
  2a9256:	4682      	mov	sl, r0
  2a9258:	9806      	ldr	r0, [sp, #24]
  2a925a:	1c31      	adds	r1, r6, #0
  2a925c:	f7d5 ef96 	blx	27f18c <_stack+0x1ff18c>
  2a9260:	1c01      	adds	r1, r0, #0
  2a9262:	4650      	mov	r0, sl
  2a9264:	f7d5 eeba 	blx	27efdc <_stack+0x1fefdc>
  2a9268:	2280      	movs	r2, #128
  2a926a:	0612      	lsls	r2, r2, #24
  2a926c:	18b1      	adds	r1, r6, r2
  2a926e:	9003      	str	r0, [sp, #12]
  2a9270:	9805      	ldr	r0, [sp, #20]
  2a9272:	f7d5 ef8c 	blx	27f18c <_stack+0x1ff18c>
  2a9276:	1c39      	adds	r1, r7, #0
  2a9278:	4682      	mov	sl, r0
  2a927a:	9804      	ldr	r0, [sp, #16]
  2a927c:	f7d5 ef86 	blx	27f18c <_stack+0x1ff18c>
  2a9280:	1c01      	adds	r1, r0, #0
  2a9282:	4650      	mov	r0, sl
  2a9284:	f7d5 eeaa 	blx	27efdc <_stack+0x1fefdc>
  2a9288:	9007      	str	r0, [sp, #28]
  2a928a:	9901      	ldr	r1, [sp, #4]
  2a928c:	9808      	ldr	r0, [sp, #32]
  2a928e:	f7d5 ef7e 	blx	27f18c <_stack+0x1ff18c>
  2a9292:	9903      	ldr	r1, [sp, #12]
  2a9294:	4682      	mov	sl, r0
  2a9296:	9809      	ldr	r0, [sp, #36]
  2a9298:	f7d5 ef78 	blx	27f18c <_stack+0x1ff18c>
  2a929c:	1c01      	adds	r1, r0, #0
  2a929e:	4650      	mov	r0, sl
  2a92a0:	f7d5 ee9c 	blx	27efdc <_stack+0x1fefdc>
  2a92a4:	9907      	ldr	r1, [sp, #28]
  2a92a6:	4682      	mov	sl, r0
  2a92a8:	980a      	ldr	r0, [sp, #40]
  2a92aa:	f7d5 ef70 	blx	27f18c <_stack+0x1ff18c>
  2a92ae:	1c01      	adds	r1, r0, #0
  2a92b0:	4650      	mov	r0, sl
  2a92b2:	f7d5 ee94 	blx	27efdc <_stack+0x1fefdc>
  2a92b6:	49c4      	ldr	r1, [pc, #784]	(2a95c8 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x404>)
  2a92b8:	4682      	mov	sl, r0
  2a92ba:	f7d5 eabe 	blx	27e838 <_stack+0x1fe838>
  2a92be:	2800      	cmp	r0, #0
  2a92c0:	d03c      	beq.n	2a933c <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x178>
  2a92c2:	9b02      	ldr	r3, [sp, #8]
  2a92c4:	4649      	mov	r1, r9
  2a92c6:	6818      	ldr	r0, [r3, #0]
  2a92c8:	f7d5 eaec 	blx	27e8a4 <_stack+0x1fe8a4>
  2a92cc:	9a02      	ldr	r2, [sp, #8]
  2a92ce:	900b      	str	r0, [sp, #44]
  2a92d0:	4659      	mov	r1, fp
  2a92d2:	6850      	ldr	r0, [r2, #4]
  2a92d4:	f7d5 eae6 	blx	27e8a4 <_stack+0x1fe8a4>
  2a92d8:	9b02      	ldr	r3, [sp, #8]
  2a92da:	1c29      	adds	r1, r5, #0
  2a92dc:	4683      	mov	fp, r0
  2a92de:	6898      	ldr	r0, [r3, #8]
  2a92e0:	f7d5 eae0 	blx	27e8a4 <_stack+0x1fe8a4>
  2a92e4:	9901      	ldr	r1, [sp, #4]
  2a92e6:	4681      	mov	r9, r0
  2a92e8:	980b      	ldr	r0, [sp, #44]
  2a92ea:	f7d5 ef50 	blx	27f18c <_stack+0x1ff18c>
  2a92ee:	9903      	ldr	r1, [sp, #12]
  2a92f0:	1c05      	adds	r5, r0, #0
  2a92f2:	4658      	mov	r0, fp
  2a92f4:	f7d5 ef4a 	blx	27f18c <_stack+0x1ff18c>
  2a92f8:	1c01      	adds	r1, r0, #0
  2a92fa:	1c28      	adds	r0, r5, #0
  2a92fc:	f7d5 ee6e 	blx	27efdc <_stack+0x1fefdc>
  2a9300:	9907      	ldr	r1, [sp, #28]
  2a9302:	1c05      	adds	r5, r0, #0
  2a9304:	4648      	mov	r0, r9
  2a9306:	f7d5 ef42 	blx	27f18c <_stack+0x1ff18c>
  2a930a:	1c01      	adds	r1, r0, #0
  2a930c:	1c28      	adds	r0, r5, #0
  2a930e:	f7d5 ee66 	blx	27efdc <_stack+0x1fefdc>
  2a9312:	2100      	movs	r1, #0
  2a9314:	1c05      	adds	r5, r0, #0
  2a9316:	f7d5 ec64 	blx	27ebe0 <_stack+0x1febe0>
  2a931a:	2800      	cmp	r0, #0
  2a931c:	d106      	bne.n	2a932c <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x168>
  2a931e:	4650      	mov	r0, sl
  2a9320:	1c29      	adds	r1, r5, #0
  2a9322:	f7d5 ec5e 	blx	27ebe0 <_stack+0x1febe0>
  2a9326:	2800      	cmp	r0, #0
  2a9328:	d100      	bne.n	2a932c <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x168>
  2a932a:	e0f1      	b.n	2a9510 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x34c>
  2a932c:	2000      	movs	r0, #0
  2a932e:	b00d      	add	sp, #52
  2a9330:	bc3c      	pop	{r2, r3, r4, r5}
  2a9332:	4690      	mov	r8, r2
  2a9334:	4699      	mov	r9, r3
  2a9336:	46a2      	mov	sl, r4
  2a9338:	46ab      	mov	fp, r5
  2a933a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a933c:	4650      	mov	r0, sl
  2a933e:	49a3      	ldr	r1, [pc, #652]	(2a95cc <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x408>)
  2a9340:	f7d5 ec4e 	blx	27ebe0 <_stack+0x1febe0>
  2a9344:	2800      	cmp	r0, #0
  2a9346:	d0f1      	beq.n	2a932c <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x168>
  2a9348:	9a02      	ldr	r2, [sp, #8]
  2a934a:	4649      	mov	r1, r9
  2a934c:	6810      	ldr	r0, [r2, #0]
  2a934e:	f7d5 eaaa 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9352:	9b02      	ldr	r3, [sp, #8]
  2a9354:	900b      	str	r0, [sp, #44]
  2a9356:	4659      	mov	r1, fp
  2a9358:	6858      	ldr	r0, [r3, #4]
  2a935a:	f7d5 eaa4 	blx	27e8a4 <_stack+0x1fe8a4>
  2a935e:	9a02      	ldr	r2, [sp, #8]
  2a9360:	1c29      	adds	r1, r5, #0
  2a9362:	4683      	mov	fp, r0
  2a9364:	6890      	ldr	r0, [r2, #8]
  2a9366:	f7d5 ea9e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a936a:	9901      	ldr	r1, [sp, #4]
  2a936c:	4681      	mov	r9, r0
  2a936e:	980b      	ldr	r0, [sp, #44]
  2a9370:	f7d5 ef0c 	blx	27f18c <_stack+0x1ff18c>
  2a9374:	9903      	ldr	r1, [sp, #12]
  2a9376:	1c05      	adds	r5, r0, #0
  2a9378:	4658      	mov	r0, fp
  2a937a:	f7d5 ef08 	blx	27f18c <_stack+0x1ff18c>
  2a937e:	1c01      	adds	r1, r0, #0
  2a9380:	1c28      	adds	r0, r5, #0
  2a9382:	f7d5 ee2c 	blx	27efdc <_stack+0x1fefdc>
  2a9386:	9907      	ldr	r1, [sp, #28]
  2a9388:	1c05      	adds	r5, r0, #0
  2a938a:	4648      	mov	r0, r9
  2a938c:	f7d5 eefe 	blx	27f18c <_stack+0x1ff18c>
  2a9390:	1c01      	adds	r1, r0, #0
  2a9392:	1c28      	adds	r0, r5, #0
  2a9394:	f7d5 ee22 	blx	27efdc <_stack+0x1fefdc>
  2a9398:	2100      	movs	r1, #0
  2a939a:	1c05      	adds	r5, r0, #0
  2a939c:	f7d5 ea4c 	blx	27e838 <_stack+0x1fe838>
  2a93a0:	2800      	cmp	r0, #0
  2a93a2:	d1c3      	bne.n	2a932c <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x168>
  2a93a4:	4650      	mov	r0, sl
  2a93a6:	1c29      	adds	r1, r5, #0
  2a93a8:	f7d5 ea46 	blx	27e838 <_stack+0x1fe838>
  2a93ac:	2800      	cmp	r0, #0
  2a93ae:	d1bd      	bne.n	2a932c <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x168>
  2a93b0:	2380      	movs	r3, #128
  2a93b2:	061b      	lsls	r3, r3, #24
  2a93b4:	1c19      	adds	r1, r3, #0
  2a93b6:	4459      	add	r1, fp
  2a93b8:	980a      	ldr	r0, [sp, #40]
  2a93ba:	f7d5 eee8 	blx	27f18c <_stack+0x1ff18c>
  2a93be:	4649      	mov	r1, r9
  2a93c0:	9001      	str	r0, [sp, #4]
  2a93c2:	9809      	ldr	r0, [sp, #36]
  2a93c4:	f7d5 eee2 	blx	27f18c <_stack+0x1ff18c>
  2a93c8:	1c01      	adds	r1, r0, #0
  2a93ca:	9801      	ldr	r0, [sp, #4]
  2a93cc:	f7d5 ee06 	blx	27efdc <_stack+0x1fefdc>
  2a93d0:	2280      	movs	r2, #128
  2a93d2:	0612      	lsls	r2, r2, #24
  2a93d4:	1c11      	adds	r1, r2, #0
  2a93d6:	4449      	add	r1, r9
  2a93d8:	9001      	str	r0, [sp, #4]
  2a93da:	9808      	ldr	r0, [sp, #32]
  2a93dc:	f7d5 eed6 	blx	27f18c <_stack+0x1ff18c>
  2a93e0:	990b      	ldr	r1, [sp, #44]
  2a93e2:	4681      	mov	r9, r0
  2a93e4:	980a      	ldr	r0, [sp, #40]
  2a93e6:	f7d5 eed2 	blx	27f18c <_stack+0x1ff18c>
  2a93ea:	1c01      	adds	r1, r0, #0
  2a93ec:	4648      	mov	r0, r9
  2a93ee:	f7d5 edf6 	blx	27efdc <_stack+0x1fefdc>
  2a93f2:	9b0b      	ldr	r3, [sp, #44]
  2a93f4:	2280      	movs	r2, #128
  2a93f6:	0612      	lsls	r2, r2, #24
  2a93f8:	1899      	adds	r1, r3, r2
  2a93fa:	9003      	str	r0, [sp, #12]
  2a93fc:	9809      	ldr	r0, [sp, #36]
  2a93fe:	f7d5 eec6 	blx	27f18c <_stack+0x1ff18c>
  2a9402:	4659      	mov	r1, fp
  2a9404:	4681      	mov	r9, r0
  2a9406:	9808      	ldr	r0, [sp, #32]
  2a9408:	f7d5 eec0 	blx	27f18c <_stack+0x1ff18c>
  2a940c:	1c01      	adds	r1, r0, #0
  2a940e:	4648      	mov	r0, r9
  2a9410:	f7d5 ede4 	blx	27efdc <_stack+0x1fefdc>
  2a9414:	9901      	ldr	r1, [sp, #4]
  2a9416:	4681      	mov	r9, r0
  2a9418:	1c30      	adds	r0, r6, #0
  2a941a:	f7d5 eeb8 	blx	27f18c <_stack+0x1ff18c>
  2a941e:	9903      	ldr	r1, [sp, #12]
  2a9420:	1c06      	adds	r6, r0, #0
  2a9422:	1c38      	adds	r0, r7, #0
  2a9424:	f7d5 eeb2 	blx	27f18c <_stack+0x1ff18c>
  2a9428:	1c01      	adds	r1, r0, #0
  2a942a:	1c30      	adds	r0, r6, #0
  2a942c:	f7d5 edd6 	blx	27efdc <_stack+0x1fefdc>
  2a9430:	4649      	mov	r1, r9
  2a9432:	1c06      	adds	r6, r0, #0
  2a9434:	4640      	mov	r0, r8
  2a9436:	f7d5 eeaa 	blx	27f18c <_stack+0x1ff18c>
  2a943a:	1c01      	adds	r1, r0, #0
  2a943c:	1c30      	adds	r0, r6, #0
  2a943e:	f7d5 edce 	blx	27efdc <_stack+0x1fefdc>
  2a9442:	2100      	movs	r1, #0
  2a9444:	1c06      	adds	r6, r0, #0
  2a9446:	f7d5 e9f8 	blx	27e838 <_stack+0x1fe838>
  2a944a:	2800      	cmp	r0, #0
  2a944c:	d000      	beq.n	2a9450 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x28c>
  2a944e:	e76d      	b.n	2a932c <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x168>
  2a9450:	1c31      	adds	r1, r6, #0
  2a9452:	1c28      	adds	r0, r5, #0
  2a9454:	f7d5 edc2 	blx	27efdc <_stack+0x1fefdc>
  2a9458:	4651      	mov	r1, sl
  2a945a:	f7d5 ebc2 	blx	27ebe0 <_stack+0x1febe0>
  2a945e:	2800      	cmp	r0, #0
  2a9460:	d000      	beq.n	2a9464 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x2a0>
  2a9462:	e763      	b.n	2a932c <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x168>
  2a9464:	20fe      	movs	r0, #254
  2a9466:	4651      	mov	r1, sl
  2a9468:	0580      	lsls	r0, r0, #22
  2a946a:	f7d5 ee24 	blx	27f0b4 <_stack+0x1ff0b4>
  2a946e:	9901      	ldr	r1, [sp, #4]
  2a9470:	1c06      	adds	r6, r0, #0
  2a9472:	9804      	ldr	r0, [sp, #16]
  2a9474:	f7d5 ee8a 	blx	27f18c <_stack+0x1ff18c>
  2a9478:	9903      	ldr	r1, [sp, #12]
  2a947a:	1c05      	adds	r5, r0, #0
  2a947c:	9805      	ldr	r0, [sp, #20]
  2a947e:	f7d5 ee86 	blx	27f18c <_stack+0x1ff18c>
  2a9482:	1c01      	adds	r1, r0, #0
  2a9484:	1c28      	adds	r0, r5, #0
  2a9486:	f7d5 edaa 	blx	27efdc <_stack+0x1fefdc>
  2a948a:	4649      	mov	r1, r9
  2a948c:	1c05      	adds	r5, r0, #0
  2a948e:	9806      	ldr	r0, [sp, #24]
  2a9490:	f7d5 ee7c 	blx	27f18c <_stack+0x1ff18c>
  2a9494:	1c01      	adds	r1, r0, #0
  2a9496:	1c28      	adds	r0, r5, #0
  2a9498:	f7d5 eda0 	blx	27efdc <_stack+0x1fefdc>
  2a949c:	1c01      	adds	r1, r0, #0
  2a949e:	1c30      	adds	r0, r6, #0
  2a94a0:	f7d5 ee74 	blx	27f18c <_stack+0x1ff18c>
  2a94a4:	2100      	movs	r1, #0
  2a94a6:	1c05      	adds	r5, r0, #0
  2a94a8:	f7d5 eb9a 	blx	27ebe0 <_stack+0x1febe0>
  2a94ac:	2800      	cmp	r0, #0
  2a94ae:	d000      	beq.n	2a94b2 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x2ee>
  2a94b0:	e73c      	b.n	2a932c <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x168>
  2a94b2:	21fe      	movs	r1, #254
  2a94b4:	1c28      	adds	r0, r5, #0
  2a94b6:	0589      	lsls	r1, r1, #22
  2a94b8:	f7d5 e9be 	blx	27e838 <_stack+0x1fe838>
  2a94bc:	2800      	cmp	r0, #0
  2a94be:	d000      	beq.n	2a94c2 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x2fe>
  2a94c0:	e734      	b.n	2a932c <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x168>
  2a94c2:	9b17      	ldr	r3, [sp, #92]
  2a94c4:	2001      	movs	r0, #1
  2a94c6:	601d      	str	r5, [r3, #0]
  2a94c8:	9b18      	ldr	r3, [sp, #96]
  2a94ca:	2b00      	cmp	r3, #0
  2a94cc:	d100      	bne.n	2a94d0 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x30c>
  2a94ce:	e72e      	b.n	2a932e <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x16a>
  2a94d0:	6861      	ldr	r1, [r4, #4]
  2a94d2:	1c28      	adds	r0, r5, #0
  2a94d4:	f7d5 ee5a 	blx	27f18c <_stack+0x1ff18c>
  2a94d8:	9a02      	ldr	r2, [sp, #8]
  2a94da:	6851      	ldr	r1, [r2, #4]
  2a94dc:	f7d5 ed7e 	blx	27efdc <_stack+0x1fefdc>
  2a94e0:	68a1      	ldr	r1, [r4, #8]
  2a94e2:	1c06      	adds	r6, r0, #0
  2a94e4:	1c28      	adds	r0, r5, #0
  2a94e6:	f7d5 ee52 	blx	27f18c <_stack+0x1ff18c>
  2a94ea:	9b02      	ldr	r3, [sp, #8]
  2a94ec:	6899      	ldr	r1, [r3, #8]
  2a94ee:	f7d5 ed76 	blx	27efdc <_stack+0x1fefdc>
  2a94f2:	6821      	ldr	r1, [r4, #0]
  2a94f4:	1c07      	adds	r7, r0, #0
  2a94f6:	1c28      	adds	r0, r5, #0
  2a94f8:	f7d5 ee48 	blx	27f18c <_stack+0x1ff18c>
  2a94fc:	9a02      	ldr	r2, [sp, #8]
  2a94fe:	6811      	ldr	r1, [r2, #0]
  2a9500:	f7d5 ed6c 	blx	27efdc <_stack+0x1fefdc>
  2a9504:	9b18      	ldr	r3, [sp, #96]
  2a9506:	6018      	str	r0, [r3, #0]
  2a9508:	605e      	str	r6, [r3, #4]
  2a950a:	609f      	str	r7, [r3, #8]
  2a950c:	2001      	movs	r0, #1
  2a950e:	e70e      	b.n	2a932e <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x16a>
  2a9510:	2280      	movs	r2, #128
  2a9512:	0612      	lsls	r2, r2, #24
  2a9514:	1c11      	adds	r1, r2, #0
  2a9516:	4459      	add	r1, fp
  2a9518:	980a      	ldr	r0, [sp, #40]
  2a951a:	f7d5 ee38 	blx	27f18c <_stack+0x1ff18c>
  2a951e:	4649      	mov	r1, r9
  2a9520:	9001      	str	r0, [sp, #4]
  2a9522:	9809      	ldr	r0, [sp, #36]
  2a9524:	f7d5 ee32 	blx	27f18c <_stack+0x1ff18c>
  2a9528:	1c01      	adds	r1, r0, #0
  2a952a:	9801      	ldr	r0, [sp, #4]
  2a952c:	f7d5 ed56 	blx	27efdc <_stack+0x1fefdc>
  2a9530:	2380      	movs	r3, #128
  2a9532:	061b      	lsls	r3, r3, #24
  2a9534:	1c19      	adds	r1, r3, #0
  2a9536:	4449      	add	r1, r9
  2a9538:	9001      	str	r0, [sp, #4]
  2a953a:	9808      	ldr	r0, [sp, #32]
  2a953c:	f7d5 ee26 	blx	27f18c <_stack+0x1ff18c>
  2a9540:	990b      	ldr	r1, [sp, #44]
  2a9542:	4681      	mov	r9, r0
  2a9544:	980a      	ldr	r0, [sp, #40]
  2a9546:	f7d5 ee22 	blx	27f18c <_stack+0x1ff18c>
  2a954a:	1c01      	adds	r1, r0, #0
  2a954c:	4648      	mov	r0, r9
  2a954e:	f7d5 ed46 	blx	27efdc <_stack+0x1fefdc>
  2a9552:	9a0b      	ldr	r2, [sp, #44]
  2a9554:	2380      	movs	r3, #128
  2a9556:	061b      	lsls	r3, r3, #24
  2a9558:	18d1      	adds	r1, r2, r3
  2a955a:	9003      	str	r0, [sp, #12]
  2a955c:	9809      	ldr	r0, [sp, #36]
  2a955e:	f7d5 ee16 	blx	27f18c <_stack+0x1ff18c>
  2a9562:	4659      	mov	r1, fp
  2a9564:	4681      	mov	r9, r0
  2a9566:	9808      	ldr	r0, [sp, #32]
  2a9568:	f7d5 ee10 	blx	27f18c <_stack+0x1ff18c>
  2a956c:	1c01      	adds	r1, r0, #0
  2a956e:	4648      	mov	r0, r9
  2a9570:	f7d5 ed34 	blx	27efdc <_stack+0x1fefdc>
  2a9574:	9901      	ldr	r1, [sp, #4]
  2a9576:	4681      	mov	r9, r0
  2a9578:	1c30      	adds	r0, r6, #0
  2a957a:	f7d5 ee08 	blx	27f18c <_stack+0x1ff18c>
  2a957e:	9903      	ldr	r1, [sp, #12]
  2a9580:	1c06      	adds	r6, r0, #0
  2a9582:	1c38      	adds	r0, r7, #0
  2a9584:	f7d5 ee02 	blx	27f18c <_stack+0x1ff18c>
  2a9588:	1c01      	adds	r1, r0, #0
  2a958a:	1c30      	adds	r0, r6, #0
  2a958c:	f7d5 ed26 	blx	27efdc <_stack+0x1fefdc>
  2a9590:	4649      	mov	r1, r9
  2a9592:	1c06      	adds	r6, r0, #0
  2a9594:	4640      	mov	r0, r8
  2a9596:	f7d5 edfa 	blx	27f18c <_stack+0x1ff18c>
  2a959a:	1c01      	adds	r1, r0, #0
  2a959c:	1c30      	adds	r0, r6, #0
  2a959e:	f7d5 ed1e 	blx	27efdc <_stack+0x1fefdc>
  2a95a2:	2100      	movs	r1, #0
  2a95a4:	1c06      	adds	r6, r0, #0
  2a95a6:	f7d5 eb1c 	blx	27ebe0 <_stack+0x1febe0>
  2a95aa:	2800      	cmp	r0, #0
  2a95ac:	d000      	beq.n	2a95b0 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x3ec>
  2a95ae:	e6bd      	b.n	2a932c <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x168>
  2a95b0:	1c31      	adds	r1, r6, #0
  2a95b2:	1c28      	adds	r0, r5, #0
  2a95b4:	f7d5 ed12 	blx	27efdc <_stack+0x1fefdc>
  2a95b8:	4651      	mov	r1, sl
  2a95ba:	f7d5 e93e 	blx	27e838 <_stack+0x1fe838>
  2a95be:	2800      	cmp	r0, #0
  2a95c0:	d100      	bne.n	2a95c4 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x400>
  2a95c2:	e74f      	b.n	2a9464 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x2a0>
  2a95c4:	e6b2      	b.n	2a932c <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x168>
  2a95c6:	46c0      	nop			(mov r8, r8)
  2a95c8:	358637bd 	.word	0x358637bd
  2a95cc:	b58637bd 	.word	0xb58637bd
