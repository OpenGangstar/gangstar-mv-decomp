/* _ZN6Rocket6launchEN6glitch4core8vector3dIfEE
 * Rocket::launch(glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48477
 * Address: 0x002c5235  Size: 0x2bc
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Rocket
 * Source file candidate: Rocket.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48477
 * Status: analysis listing
 */

002c5234 <_ZN6Rocket6launchEN6glitch4core8vector3dIfEE>:
  2c5234:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c5236:	465f      	mov	r7, fp
  2c5238:	4656      	mov	r6, sl
  2c523a:	464d      	mov	r5, r9
  2c523c:	4644      	mov	r4, r8
  2c523e:	b4f0      	push	{r4, r5, r6, r7}
  2c5240:	680b      	ldr	r3, [r1, #0]
  2c5242:	1c04      	adds	r4, r0, #0
  2c5244:	4aa2      	ldr	r2, [pc, #648]	(2c54d0 <_ZN6Rocket6launchEN6glitch4core8vector3dIfEE+0x29c>)
  2c5246:	65c3      	str	r3, [r0, #92]
  2c5248:	684b      	ldr	r3, [r1, #4]
  2c524a:	b0c3      	sub	sp, #268
  2c524c:	1c0f      	adds	r7, r1, #0
  2c524e:	6603      	str	r3, [r0, #96]
  2c5250:	688b      	ldr	r3, [r1, #8]
  2c5252:	4692      	mov	sl, r2
  2c5254:	2200      	movs	r2, #0
  2c5256:	6643      	str	r3, [r0, #100]
  2c5258:	6b63      	ldr	r3, [r4, #52]
  2c525a:	6980      	ldr	r0, [r0, #24]
  2c525c:	ad3f      	add	r5, sp, #252
  2c525e:	6999      	ldr	r1, [r3, #24]
  2c5260:	2300      	movs	r3, #0
  2c5262:	f7e8 f92d 	bl	2ad4c0 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  2c5266:	6823      	ldr	r3, [r4, #0]
  2c5268:	1c28      	adds	r0, r5, #0
  2c526a:	1c21      	adds	r1, r4, #0
  2c526c:	6ddb      	ldr	r3, [r3, #92]
  2c526e:	4798      	blx	r3
  2c5270:	9b3f      	ldr	r3, [sp, #252]
  2c5272:	6920      	ldr	r0, [r4, #16]
  2c5274:	2201      	movs	r2, #1
  2c5276:	66a3      	str	r3, [r4, #104]
  2c5278:	686b      	ldr	r3, [r5, #4]
  2c527a:	2600      	movs	r6, #0
  2c527c:	44fa      	add	sl, pc
  2c527e:	66e3      	str	r3, [r4, #108]
  2c5280:	68ab      	ldr	r3, [r5, #8]
  2c5282:	6526      	str	r6, [r4, #80]
  2c5284:	ad08      	add	r5, sp, #32
  2c5286:	6723      	str	r3, [r4, #112]
  2c5288:	2359      	movs	r3, #89
  2c528a:	54e2      	strb	r2, [r4, r3]
  2c528c:	6803      	ldr	r3, [r0, #0]
  2c528e:	6b9b      	ldr	r3, [r3, #56]
  2c5290:	4798      	blx	r3
  2c5292:	2340      	movs	r3, #64
  2c5294:	2241      	movs	r2, #65
  2c5296:	54ee      	strb	r6, [r5, r3]
  2c5298:	1c01      	adds	r1, r0, #0
  2c529a:	1c28      	adds	r0, r5, #0
  2c529c:	f7b9 ed06 	blx	27ecac <_stack+0x1fecac>
  2c52a0:	f7bd f8b2 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c52a4:	4b8b      	ldr	r3, [pc, #556]	(2c54d4 <_ZN6Rocket6launchEN6glitch4core8vector3dIfEE+0x2a0>)
  2c52a6:	6921      	ldr	r1, [r4, #16]
  2c52a8:	58c3      	ldr	r3, [r0, r3]
  2c52aa:	69db      	ldr	r3, [r3, #28]
  2c52ac:	6858      	ldr	r0, [r3, #4]
  2c52ae:	6803      	ldr	r3, [r0, #0]
  2c52b0:	6ddb      	ldr	r3, [r3, #92]
  2c52b2:	4798      	blx	r3
  2c52b4:	6920      	ldr	r0, [r4, #16]
  2c52b6:	1c29      	adds	r1, r5, #0
  2c52b8:	6803      	ldr	r3, [r0, #0]
  2c52ba:	6c5b      	ldr	r3, [r3, #68]
  2c52bc:	4798      	blx	r3
  2c52be:	6839      	ldr	r1, [r7, #0]
  2c52c0:	68bb      	ldr	r3, [r7, #8]
  2c52c2:	687d      	ldr	r5, [r7, #4]
  2c52c4:	1c08      	adds	r0, r1, #0
  2c52c6:	4698      	mov	r8, r3
  2c52c8:	f7b9 ef60 	blx	27f18c <_stack+0x1ff18c>
  2c52cc:	1c29      	adds	r1, r5, #0
  2c52ce:	1c06      	adds	r6, r0, #0
  2c52d0:	1c28      	adds	r0, r5, #0
  2c52d2:	f7b9 ef5c 	blx	27f18c <_stack+0x1ff18c>
  2c52d6:	1c01      	adds	r1, r0, #0
  2c52d8:	1c30      	adds	r0, r6, #0
  2c52da:	f7b9 ee80 	blx	27efdc <_stack+0x1fefdc>
  2c52de:	4641      	mov	r1, r8
  2c52e0:	1c05      	adds	r5, r0, #0
  2c52e2:	4640      	mov	r0, r8
  2c52e4:	f7b9 ef52 	blx	27f18c <_stack+0x1ff18c>
  2c52e8:	1c01      	adds	r1, r0, #0
  2c52ea:	1c28      	adds	r0, r5, #0
  2c52ec:	2500      	movs	r5, #0
  2c52ee:	f7b9 ee76 	blx	27efdc <_stack+0x1fefdc>
  2c52f2:	1c29      	adds	r1, r5, #0
  2c52f4:	f7b9 e944 	blx	27e580 <_stack+0x1fe580>
  2c52f8:	2800      	cmp	r0, #0
  2c52fa:	d000      	beq.n	2c52fe <_ZN6Rocket6launchEN6glitch4core8vector3dIfEE+0xca>
  2c52fc:	e0d5      	b.n	2c54aa <_ZN6Rocket6launchEN6glitch4core8vector3dIfEE+0x276>
  2c52fe:	23fe      	movs	r3, #254
  2c5300:	ae2f      	add	r6, sp, #188
  2c5302:	059b      	lsls	r3, r3, #22
  2c5304:	aa39      	add	r2, sp, #228
  2c5306:	60f3      	str	r3, [r6, #12]
  2c5308:	6075      	str	r5, [r6, #4]
  2c530a:	60b5      	str	r5, [r6, #8]
  2c530c:	952f      	str	r5, [sp, #188]
  2c530e:	1c39      	adds	r1, r7, #0
  2c5310:	6055      	str	r5, [r2, #4]
  2c5312:	6095      	str	r5, [r2, #8]
  2c5314:	1c30      	adds	r0, r6, #0
  2c5316:	9339      	str	r3, [sp, #228]
  2c5318:	f7e3 fb2e 	bl	2a8978 <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  2c531c:	6920      	ldr	r0, [r4, #16]
  2c531e:	239c      	movs	r3, #156
  2c5320:	1c31      	adds	r1, r6, #0
  2c5322:	6802      	ldr	r2, [r0, #0]
  2c5324:	58d3      	ldr	r3, [r2, r3]
  2c5326:	4798      	blx	r3
  2c5328:	6920      	ldr	r0, [r4, #16]
  2c532a:	23b8      	movs	r3, #184
  2c532c:	2100      	movs	r1, #0
  2c532e:	6802      	ldr	r2, [r0, #0]
  2c5330:	ae24      	add	r6, sp, #144
  2c5332:	2500      	movs	r5, #0
  2c5334:	58d3      	ldr	r3, [r2, r3]
  2c5336:	4798      	blx	r3
  2c5338:	6920      	ldr	r0, [r4, #16]
  2c533a:	2101      	movs	r1, #1
  2c533c:	6803      	ldr	r3, [r0, #0]
  2c533e:	6c9b      	ldr	r3, [r3, #72]
  2c5340:	4798      	blx	r3
  2c5342:	6075      	str	r5, [r6, #4]
  2c5344:	60b5      	str	r5, [r6, #8]
  2c5346:	60f5      	str	r5, [r6, #12]
  2c5348:	9524      	str	r5, [sp, #144]
  2c534a:	2329      	movs	r3, #41
  2c534c:	2500      	movs	r5, #0
  2c534e:	54f5      	strb	r5, [r6, r3]
  2c5350:	232a      	movs	r3, #42
  2c5352:	54f5      	strb	r5, [r6, r3]
  2c5354:	2228      	movs	r2, #40
  2c5356:	2101      	movs	r1, #1
  2c5358:	232b      	movs	r3, #43
  2c535a:	54b1      	strb	r1, [r6, r2]
  2c535c:	6135      	str	r5, [r6, #16]
  2c535e:	6175      	str	r5, [r6, #20]
  2c5360:	61b5      	str	r5, [r6, #24]
  2c5362:	61f5      	str	r5, [r6, #28]
  2c5364:	6235      	str	r5, [r6, #32]
  2c5366:	6275      	str	r5, [r6, #36]
  2c5368:	54f5      	strb	r5, [r6, r3]
  2c536a:	6823      	ldr	r3, [r4, #0]
  2c536c:	468b      	mov	fp, r1
  2c536e:	a836      	add	r0, sp, #216
  2c5370:	6ddb      	ldr	r3, [r3, #92]
  2c5372:	1c21      	adds	r1, r4, #0
  2c5374:	4798      	blx	r3
  2c5376:	9836      	ldr	r0, [sp, #216]
  2c5378:	4957      	ldr	r1, [pc, #348]	(2c54d8 <_ZN6Rocket6launchEN6glitch4core8vector3dIfEE+0x2a4>)
  2c537a:	f7b9 ee9c 	blx	27f0b4 <_stack+0x1ff0b4>
  2c537e:	6823      	ldr	r3, [r4, #0]
  2c5380:	9007      	str	r0, [sp, #28]
  2c5382:	a933      	add	r1, sp, #204
  2c5384:	4689      	mov	r9, r1
  2c5386:	6ddb      	ldr	r3, [r3, #92]
  2c5388:	1c08      	adds	r0, r1, #0
  2c538a:	1c21      	adds	r1, r4, #0
  2c538c:	4798      	blx	r3
  2c538e:	464a      	mov	r2, r9
  2c5390:	6850      	ldr	r0, [r2, #4]
  2c5392:	4951      	ldr	r1, [pc, #324]	(2c54d8 <_ZN6Rocket6launchEN6glitch4core8vector3dIfEE+0x2a4>)
  2c5394:	f7b9 ee8e 	blx	27f0b4 <_stack+0x1ff0b4>
  2c5398:	9b07      	ldr	r3, [sp, #28]
  2c539a:	4652      	mov	r2, sl
  2c539c:	61b0      	str	r0, [r6, #24]
  2c539e:	6173      	str	r3, [r6, #20]
  2c53a0:	4b4e      	ldr	r3, [pc, #312]	(2c54dc <_ZN6Rocket6launchEN6glitch4core8vector3dIfEE+0x2a8>)
  2c53a2:	4659      	mov	r1, fp
  2c53a4:	2028      	movs	r0, #40
  2c53a6:	58d3      	ldr	r3, [r2, r3]
  2c53a8:	5431      	strb	r1, [r6, r0]
  2c53aa:	1c31      	adds	r1, r6, #0
  2c53ac:	6818      	ldr	r0, [r3, #0]
  2c53ae:	f2a7 fc3d 	bl	56cc2c <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  2c53b2:	4b4b      	ldr	r3, [pc, #300]	(2c54e0 <_ZN6Rocket6launchEN6glitch4core8vector3dIfEE+0x2ac>)
  2c53b4:	62e0      	str	r0, [r4, #44]
  2c53b6:	4683      	mov	fp, r0
  2c53b8:	2001      	movs	r0, #1
  2c53ba:	4241      	negs	r1, r0
  2c53bc:	4650      	mov	r0, sl
  2c53be:	58c3      	ldr	r3, [r0, r3]
  2c53c0:	ae19      	add	r6, sp, #100
  2c53c2:	60b5      	str	r5, [r6, #8]
  2c53c4:	6135      	str	r5, [r6, #16]
  2c53c6:	83f5      	strh	r5, [r6, #30]
  2c53c8:	7635      	strb	r5, [r6, #24]
  2c53ca:	6075      	str	r5, [r6, #4]
  2c53cc:	6235      	str	r5, [r6, #32]
  2c53ce:	6275      	str	r5, [r6, #36]
  2c53d0:	83b1      	strh	r1, [r6, #28]
  2c53d2:	6c60      	ldr	r0, [r4, #68]
  2c53d4:	3308      	adds	r3, #8
  2c53d6:	4689      	mov	r9, r1
  2c53d8:	9319      	str	r3, [sp, #100]
  2c53da:	f7b9 ecda 	blx	27ed90 <_stack+0x1fed90>
  2c53de:	493e      	ldr	r1, [pc, #248]	(2c54d8 <_ZN6Rocket6launchEN6glitch4core8vector3dIfEE+0x2a4>)
  2c53e0:	f7b9 ee68 	blx	27f0b4 <_stack+0x1ff0b4>
  2c53e4:	23fe      	movs	r3, #254
  2c53e6:	059b      	lsls	r3, r3, #22
  2c53e8:	6173      	str	r3, [r6, #20]
  2c53ea:	4b3e      	ldr	r3, [pc, #248]	(2c54e4 <_ZN6Rocket6launchEN6glitch4core8vector3dIfEE+0x2b0>)
  2c53ec:	62b0      	str	r0, [r6, #40]
  2c53ee:	1c31      	adds	r1, r6, #0
  2c53f0:	60f3      	str	r3, [r6, #12]
  2c53f2:	2302      	movs	r3, #2
  2c53f4:	8373      	strh	r3, [r6, #26]
  2c53f6:	69a3      	ldr	r3, [r4, #24]
  2c53f8:	4658      	mov	r0, fp
  2c53fa:	681b      	ldr	r3, [r3, #0]
  2c53fc:	3301      	adds	r3, #1
  2c53fe:	83f3      	strh	r3, [r6, #30]
  2c5400:	f2a2 fb12 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  2c5404:	6ae2      	ldr	r2, [r4, #44]
  2c5406:	4938      	ldr	r1, [pc, #224]	(2c54e8 <_ZN6Rocket6launchEN6glitch4core8vector3dIfEE+0x2b4>)
  2c5408:	2300      	movs	r3, #0
  2c540a:	4693      	mov	fp, r2
  2c540c:	4451      	add	r1, sl
  2c540e:	22a7      	movs	r2, #167
  2c5410:	2024      	movs	r0, #36
  2c5412:	f7bc f885 	bl	281520 <_Z11CustomAllocjPKcii>
  2c5416:	1c06      	adds	r6, r0, #0
  2c5418:	4648      	mov	r0, r9
  2c541a:	1c2a      	adds	r2, r5, #0
  2c541c:	1c2b      	adds	r3, r5, #0
  2c541e:	9003      	str	r0, [sp, #12]
  2c5420:	1c21      	adds	r1, r4, #0
  2c5422:	1c30      	adds	r0, r6, #0
  2c5424:	9500      	str	r5, [sp, #0]
  2c5426:	9501      	str	r5, [sp, #4]
  2c5428:	9502      	str	r5, [sp, #8]
  2c542a:	9504      	str	r5, [sp, #16]
  2c542c:	9505      	str	r5, [sp, #20]
  2c542e:	f7c9 f9c5 	bl	28e7bc <_ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff>
  2c5432:	4659      	mov	r1, fp
  2c5434:	2390      	movs	r3, #144
  2c5436:	50ce      	str	r6, [r1, r3]
  2c5438:	6ae0      	ldr	r0, [r4, #44]
  2c543a:	f2a2 f929 	bl	567690 <_ZN6b2Body17SetMassFromShapesEv>
  2c543e:	4b2b      	ldr	r3, [pc, #172]	(2c54ec <_ZN6Rocket6launchEN6glitch4core8vector3dIfEE+0x2b8>)
  2c5440:	4652      	mov	r2, sl
  2c5442:	1c21      	adds	r1, r4, #0
  2c5444:	58d3      	ldr	r3, [r2, r3]
  2c5446:	2200      	movs	r2, #0
  2c5448:	6818      	ldr	r0, [r3, #0]
  2c544a:	f7d8 fb21 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  2c544e:	6ae3      	ldr	r3, [r4, #44]
  2c5450:	6c20      	ldr	r0, [r4, #64]
  2c5452:	4698      	mov	r8, r3
  2c5454:	f7b9 ec9c 	blx	27ed90 <_stack+0x1fed90>
  2c5458:	6839      	ldr	r1, [r7, #0]
  2c545a:	1c06      	adds	r6, r0, #0
  2c545c:	f7b9 ee96 	blx	27f18c <_stack+0x1ff18c>
  2c5460:	6879      	ldr	r1, [r7, #4]
  2c5462:	4682      	mov	sl, r0
  2c5464:	1c30      	adds	r0, r6, #0
  2c5466:	f7b9 ee92 	blx	27f18c <_stack+0x1ff18c>
  2c546a:	4641      	mov	r1, r8
  2c546c:	4652      	mov	r2, sl
  2c546e:	6448      	str	r0, [r1, #68]
  2c5470:	640a      	str	r2, [r1, #64]
  2c5472:	6ae3      	ldr	r3, [r4, #44]
  2c5474:	2108      	movs	r1, #8
  2c5476:	881a      	ldrh	r2, [r3, #0]
  2c5478:	438a      	bics	r2, r1
  2c547a:	801a      	strh	r2, [r3, #0]
  2c547c:	228c      	movs	r2, #140
  2c547e:	509d      	str	r5, [r3, r2]
  2c5480:	2100      	movs	r1, #0
  2c5482:	2200      	movs	r2, #0
  2c5484:	69a0      	ldr	r0, [r4, #24]
  2c5486:	f7de f9db 	bl	2a3840 <_ZN16PhysicAttributes13SetIsOnGroundEib>
  2c548a:	f7bc ffbd 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c548e:	4b11      	ldr	r3, [pc, #68]	(2c54d4 <_ZN6Rocket6launchEN6glitch4core8vector3dIfEE+0x2a0>)
  2c5490:	58c3      	ldr	r3, [r0, r3]
  2c5492:	6a18      	ldr	r0, [r3, #32]
  2c5494:	6803      	ldr	r3, [r0, #0]
  2c5496:	691b      	ldr	r3, [r3, #16]
  2c5498:	4798      	blx	r3
  2c549a:	b043      	add	sp, #268
  2c549c:	6560      	str	r0, [r4, #84]
  2c549e:	bc3c      	pop	{r2, r3, r4, r5}
  2c54a0:	4690      	mov	r8, r2
  2c54a2:	4699      	mov	r9, r3
  2c54a4:	46a2      	mov	sl, r4
  2c54a6:	46ab      	mov	fp, r5
  2c54a8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c54aa:	6823      	ldr	r3, [r4, #0]
  2c54ac:	ad3c      	add	r5, sp, #240
  2c54ae:	1c28      	adds	r0, r5, #0
  2c54b0:	6e5b      	ldr	r3, [r3, #100]
  2c54b2:	1c21      	adds	r1, r4, #0
  2c54b4:	4798      	blx	r3
  2c54b6:	686a      	ldr	r2, [r5, #4]
  2c54b8:	68ab      	ldr	r3, [r5, #8]
  2c54ba:	993c      	ldr	r1, [sp, #240]
  2c54bc:	2080      	movs	r0, #128
  2c54be:	0600      	lsls	r0, r0, #24
  2c54c0:	1812      	adds	r2, r2, r0
  2c54c2:	181b      	adds	r3, r3, r0
  2c54c4:	1809      	adds	r1, r1, r0
  2c54c6:	6039      	str	r1, [r7, #0]
  2c54c8:	607a      	str	r2, [r7, #4]
  2c54ca:	60bb      	str	r3, [r7, #8]
  2c54cc:	e72c      	b.n	2c5328 <_ZN6Rocket6launchEN6glitch4core8vector3dIfEE+0xf4>
  2c54ce:	46c0      	nop			(mov r8, r8)
  2c54d0:	003ae908 	.word	0x003ae908
  2c54d4:	000179bc 	.word	0x000179bc
  2c54d8:	42c80000 	.word	0x42c80000
  2c54dc:	000012ac 	.word	0x000012ac
  2c54e0:	00002cec 	.word	0x00002cec
  2c54e4:	3e99999a 	.word	0x3e99999a
  2c54e8:	fff4687c 	.word	0xfff4687c
  2c54ec:	000021ac 	.word	0x000021ac
