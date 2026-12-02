/* _Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb
 * buildCollisions(CCustomBatchGridSceneNode*, std::queue<void*, std::deque<void*, std::allocator<void*> > >&, glitch::core::aabbox3d<float> const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56368
 * Address: 0x002d5341  Size: 0x2b4
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:buildCollisions; source-marker subsystem differs:rendering
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56368
 * Status: analysis listing
 */

002d5340 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb>:
  2d5340:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d5342:	465f      	mov	r7, fp
  2d5344:	4656      	mov	r6, sl
  2d5346:	464d      	mov	r5, r9
  2d5348:	4644      	mov	r4, r8
  2d534a:	b4f0      	push	{r4, r5, r6, r7}
  2d534c:	4ca6      	ldr	r4, [pc, #664]	(2d55e8 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x2a8>)
  2d534e:	b08d      	sub	sp, #52
  2d5350:	4681      	mov	r9, r0
  2d5352:	447c      	add	r4, pc
  2d5354:	9403      	str	r4, [sp, #12]
  2d5356:	1c0c      	adds	r4, r1, #0
  2d5358:	6927      	ldr	r7, [r4, #16]
  2d535a:	6960      	ldr	r0, [r4, #20]
  2d535c:	4690      	mov	r8, r2
  2d535e:	680a      	ldr	r2, [r1, #0]
  2d5360:	6889      	ldr	r1, [r1, #8]
  2d5362:	1a38      	subs	r0, r7, r0
  2d5364:	1080      	asrs	r0, r0, #2
  2d5366:	1a8d      	subs	r5, r1, r2
  2d5368:	10ad      	asrs	r5, r5, #2
  2d536a:	182d      	adds	r5, r5, r0
  2d536c:	69e0      	ldr	r0, [r4, #28]
  2d536e:	68e6      	ldr	r6, [r4, #12]
  2d5370:	3804      	subs	r0, #4
  2d5372:	1b80      	subs	r0, r0, r6
  2d5374:	00c0      	lsls	r0, r0, #3
  2d5376:	1828      	adds	r0, r5, r0
  2d5378:	9002      	str	r0, [sp, #8]
  2d537a:	2b00      	cmp	r3, #0
  2d537c:	d007      	beq.n	2d538e <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x4e>
  2d537e:	9803      	ldr	r0, [sp, #12]
  2d5380:	4b9a      	ldr	r3, [pc, #616]	(2d55ec <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x2ac>)
  2d5382:	58c3      	ldr	r3, [r0, r3]
  2d5384:	9802      	ldr	r0, [sp, #8]
  2d5386:	681b      	ldr	r3, [r3, #0]
  2d5388:	4283      	cmp	r3, r0
  2d538a:	d200      	bcs.n	2d538e <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x4e>
  2d538c:	e095      	b.n	2d54ba <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x17a>
  2d538e:	9b02      	ldr	r3, [sp, #8]
  2d5390:	2b00      	cmp	r3, #0
  2d5392:	d100      	bne.n	2d5396 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x56>
  2d5394:	e08a      	b.n	2d54ac <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x16c>
  2d5396:	2096      	movs	r0, #150
  2d5398:	0043      	lsls	r3, r0, #1
  2d539a:	469a      	mov	sl, r3
  2d539c:	4b94      	ldr	r3, [pc, #592]	(2d55f0 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x2b0>)
  2d539e:	4668      	mov	r0, sp
  2d53a0:	3028      	adds	r0, #40
  2d53a2:	9304      	str	r3, [sp, #16]
  2d53a4:	466b      	mov	r3, sp
  2d53a6:	9005      	str	r0, [sp, #20]
  2d53a8:	332c      	adds	r3, #44
  2d53aa:	3804      	subs	r0, #4
  2d53ac:	9006      	str	r0, [sp, #24]
  2d53ae:	9307      	str	r3, [sp, #28]
  2d53b0:	6813      	ldr	r3, [r2, #0]
  2d53b2:	3904      	subs	r1, #4
  2d53b4:	2600      	movs	r6, #0
  2d53b6:	930a      	str	r3, [sp, #40]
  2d53b8:	428a      	cmp	r2, r1
  2d53ba:	d052      	beq.n	2d5462 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x122>
  2d53bc:	3204      	adds	r2, #4
  2d53be:	6022      	str	r2, [r4, #0]
  2d53c0:	4648      	mov	r0, r9
  2d53c2:	4450      	add	r0, sl
  2d53c4:	6803      	ldr	r3, [r0, #0]
  2d53c6:	990a      	ldr	r1, [sp, #40]
  2d53c8:	6a18      	ldr	r0, [r3, #32]
  2d53ca:	00ca      	lsls	r2, r1, #3
  2d53cc:	468b      	mov	fp, r1
  2d53ce:	6959      	ldr	r1, [r3, #20]
  2d53d0:	188a      	adds	r2, r1, r2
  2d53d2:	6811      	ldr	r1, [r2, #0]
  2d53d4:	6857      	ldr	r7, [r2, #4]
  2d53d6:	6f1a      	ldr	r2, [r3, #112]
  2d53d8:	008d      	lsls	r5, r1, #2
  2d53da:	1869      	adds	r1, r5, r1
  2d53dc:	0089      	lsls	r1, r1, #2
  2d53de:	1841      	adds	r1, r0, r1
  2d53e0:	8989      	ldrh	r1, [r1, #12]
  2d53e2:	689b      	ldr	r3, [r3, #8]
  2d53e4:	19cf      	adds	r7, r1, r7
  2d53e6:	4357      	muls	r7, r2
  2d53e8:	4642      	mov	r2, r8
  2d53ea:	19df      	adds	r7, r3, r7
  2d53ec:	68fd      	ldr	r5, [r7, #12]
  2d53ee:	68d1      	ldr	r1, [r2, #12]
  2d53f0:	6828      	ldr	r0, [r5, #0]
  2d53f2:	f7a9 ecec 	blx	27edcc <_stack+0x1fedcc>
  2d53f6:	2800      	cmp	r0, #0
  2d53f8:	d028      	beq.n	2d544c <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x10c>
  2d53fa:	4643      	mov	r3, r8
  2d53fc:	6868      	ldr	r0, [r5, #4]
  2d53fe:	6919      	ldr	r1, [r3, #16]
  2d5400:	f7a9 ece4 	blx	27edcc <_stack+0x1fedcc>
  2d5404:	2800      	cmp	r0, #0
  2d5406:	d021      	beq.n	2d544c <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x10c>
  2d5408:	4642      	mov	r2, r8
  2d540a:	68a8      	ldr	r0, [r5, #8]
  2d540c:	6951      	ldr	r1, [r2, #20]
  2d540e:	f7a9 ecde 	blx	27edcc <_stack+0x1fedcc>
  2d5412:	2800      	cmp	r0, #0
  2d5414:	d01a      	beq.n	2d544c <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x10c>
  2d5416:	4643      	mov	r3, r8
  2d5418:	68e8      	ldr	r0, [r5, #12]
  2d541a:	6819      	ldr	r1, [r3, #0]
  2d541c:	f7a9 eaae 	blx	27e97c <_stack+0x1fe97c>
  2d5420:	2800      	cmp	r0, #0
  2d5422:	d013      	beq.n	2d544c <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x10c>
  2d5424:	4642      	mov	r2, r8
  2d5426:	6928      	ldr	r0, [r5, #16]
  2d5428:	6851      	ldr	r1, [r2, #4]
  2d542a:	f7a9 eaa8 	blx	27e97c <_stack+0x1fe97c>
  2d542e:	2800      	cmp	r0, #0
  2d5430:	d00c      	beq.n	2d544c <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x10c>
  2d5432:	4643      	mov	r3, r8
  2d5434:	6968      	ldr	r0, [r5, #20]
  2d5436:	6899      	ldr	r1, [r3, #8]
  2d5438:	f7a9 eaa0 	blx	27e97c <_stack+0x1fe97c>
  2d543c:	2800      	cmp	r0, #0
  2d543e:	d005      	beq.n	2d544c <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x10c>
  2d5440:	4648      	mov	r0, r9
  2d5442:	4659      	mov	r1, fp
  2d5444:	f7f9 faee 	bl	2cea24 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv>
  2d5448:	2800      	cmp	r0, #0
  2d544a:	d11a      	bne.n	2d5482 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x142>
  2d544c:	9902      	ldr	r1, [sp, #8]
  2d544e:	3601      	adds	r6, #1
  2d5450:	42b1      	cmp	r1, r6
  2d5452:	d92b      	bls.n	2d54ac <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x16c>
  2d5454:	6822      	ldr	r2, [r4, #0]
  2d5456:	68a1      	ldr	r1, [r4, #8]
  2d5458:	6813      	ldr	r3, [r2, #0]
  2d545a:	3904      	subs	r1, #4
  2d545c:	930a      	str	r3, [sp, #40]
  2d545e:	428a      	cmp	r2, r1
  2d5460:	d1ac      	bne.n	2d53bc <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x7c>
  2d5462:	6860      	ldr	r0, [r4, #4]
  2d5464:	2800      	cmp	r0, #0
  2d5466:	d002      	beq.n	2d546e <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x12e>
  2d5468:	2180      	movs	r1, #128
  2d546a:	f2d0 ff6b 	bl	5a6344 <_ZNSt12__node_alloc13_M_deallocateEPvj>
  2d546e:	68e3      	ldr	r3, [r4, #12]
  2d5470:	1d1a      	adds	r2, r3, #4
  2d5472:	60e2      	str	r2, [r4, #12]
  2d5474:	685b      	ldr	r3, [r3, #4]
  2d5476:	1c1a      	adds	r2, r3, #0
  2d5478:	3280      	adds	r2, #128
  2d547a:	6063      	str	r3, [r4, #4]
  2d547c:	60a2      	str	r2, [r4, #8]
  2d547e:	6023      	str	r3, [r4, #0]
  2d5480:	e79e      	b.n	2d53c0 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x80>
  2d5482:	4648      	mov	r0, r9
  2d5484:	990a      	ldr	r1, [sp, #40]
  2d5486:	f7f9 fb05 	bl	2cea94 <_Z15isSegmentLoadedP25CCustomBatchGridSceneNodePv>
  2d548a:	2800      	cmp	r0, #0
  2d548c:	d11a      	bne.n	2d54c4 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x184>
  2d548e:	69a2      	ldr	r2, [r4, #24]
  2d5490:	6923      	ldr	r3, [r4, #16]
  2d5492:	3a04      	subs	r2, #4
  2d5494:	4293      	cmp	r3, r2
  2d5496:	d100      	bne.n	2d549a <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x15a>
  2d5498:	e094      	b.n	2d55c4 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x284>
  2d549a:	9a0a      	ldr	r2, [sp, #40]
  2d549c:	3601      	adds	r6, #1
  2d549e:	601a      	str	r2, [r3, #0]
  2d54a0:	6923      	ldr	r3, [r4, #16]
  2d54a2:	3304      	adds	r3, #4
  2d54a4:	6123      	str	r3, [r4, #16]
  2d54a6:	9902      	ldr	r1, [sp, #8]
  2d54a8:	42b1      	cmp	r1, r6
  2d54aa:	d8d3      	bhi.n	2d5454 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x114>
  2d54ac:	b00d      	add	sp, #52
  2d54ae:	bc3c      	pop	{r2, r3, r4, r5}
  2d54b0:	4690      	mov	r8, r2
  2d54b2:	4699      	mov	r9, r3
  2d54b4:	46a2      	mov	sl, r4
  2d54b6:	46ab      	mov	fp, r5
  2d54b8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d54ba:	4298      	cmp	r0, r3
  2d54bc:	d800      	bhi.n	2d54c0 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x180>
  2d54be:	e766      	b.n	2d538e <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x4e>
  2d54c0:	9302      	str	r3, [sp, #8]
  2d54c2:	e764      	b.n	2d538e <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x4e>
  2d54c4:	68fd      	ldr	r5, [r7, #12]
  2d54c6:	4642      	mov	r2, r8
  2d54c8:	68d1      	ldr	r1, [r2, #12]
  2d54ca:	6828      	ldr	r0, [r5, #0]
  2d54cc:	f7a9 ec7e 	blx	27edcc <_stack+0x1fedcc>
  2d54d0:	2800      	cmp	r0, #0
  2d54d2:	d0dc      	beq.n	2d548e <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x14e>
  2d54d4:	4643      	mov	r3, r8
  2d54d6:	6868      	ldr	r0, [r5, #4]
  2d54d8:	6919      	ldr	r1, [r3, #16]
  2d54da:	f7a9 ec78 	blx	27edcc <_stack+0x1fedcc>
  2d54de:	2800      	cmp	r0, #0
  2d54e0:	d0d5      	beq.n	2d548e <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x14e>
  2d54e2:	4642      	mov	r2, r8
  2d54e4:	68a8      	ldr	r0, [r5, #8]
  2d54e6:	6951      	ldr	r1, [r2, #20]
  2d54e8:	f7a9 ec70 	blx	27edcc <_stack+0x1fedcc>
  2d54ec:	2800      	cmp	r0, #0
  2d54ee:	d0ce      	beq.n	2d548e <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x14e>
  2d54f0:	4643      	mov	r3, r8
  2d54f2:	68e8      	ldr	r0, [r5, #12]
  2d54f4:	6819      	ldr	r1, [r3, #0]
  2d54f6:	f7a9 ea42 	blx	27e97c <_stack+0x1fe97c>
  2d54fa:	2800      	cmp	r0, #0
  2d54fc:	d0c7      	beq.n	2d548e <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x14e>
  2d54fe:	4642      	mov	r2, r8
  2d5500:	6928      	ldr	r0, [r5, #16]
  2d5502:	6851      	ldr	r1, [r2, #4]
  2d5504:	f7a9 ea3a 	blx	27e97c <_stack+0x1fe97c>
  2d5508:	2800      	cmp	r0, #0
  2d550a:	d0c0      	beq.n	2d548e <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x14e>
  2d550c:	4643      	mov	r3, r8
  2d550e:	6968      	ldr	r0, [r5, #20]
  2d5510:	6899      	ldr	r1, [r3, #8]
  2d5512:	f7a9 ea34 	blx	27e97c <_stack+0x1fe97c>
  2d5516:	2800      	cmp	r0, #0
  2d5518:	d0b9      	beq.n	2d548e <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x14e>
  2d551a:	464a      	mov	r2, r9
  2d551c:	4452      	add	r2, sl
  2d551e:	6813      	ldr	r3, [r2, #0]
  2d5520:	9a0a      	ldr	r2, [sp, #40]
  2d5522:	6f19      	ldr	r1, [r3, #112]
  2d5524:	689b      	ldr	r3, [r3, #8]
  2d5526:	434a      	muls	r2, r1
  2d5528:	189a      	adds	r2, r3, r2
  2d552a:	6ad5      	ldr	r5, [r2, #44]
  2d552c:	2d00      	cmp	r5, #0
  2d552e:	d100      	bne.n	2d5532 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x1f2>
  2d5530:	e78c      	b.n	2d544c <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x10c>
  2d5532:	6869      	ldr	r1, [r5, #4]
  2d5534:	2900      	cmp	r1, #0
  2d5536:	d100      	bne.n	2d553a <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x1fa>
  2d5538:	e788      	b.n	2d544c <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x10c>
  2d553a:	684a      	ldr	r2, [r1, #4]
  2d553c:	680b      	ldr	r3, [r1, #0]
  2d553e:	1ad3      	subs	r3, r2, r3
  2d5540:	109b      	asrs	r3, r3, #2
  2d5542:	2b00      	cmp	r3, #0
  2d5544:	d000      	beq.n	2d5548 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x208>
  2d5546:	e781      	b.n	2d544c <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x10c>
  2d5548:	882a      	ldrh	r2, [r5, #0]
  2d554a:	0412      	lsls	r2, r2, #16
  2d554c:	1413      	asrs	r3, r2, #16
  2d554e:	2b01      	cmp	r3, #1
  2d5550:	d011      	beq.n	2d5576 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x236>
  2d5552:	2b03      	cmp	r3, #3
  2d5554:	d00c      	beq.n	2d5570 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x230>
  2d5556:	2b02      	cmp	r3, #2
  2d5558:	d00a      	beq.n	2d5570 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x230>
  2d555a:	2b05      	cmp	r3, #5
  2d555c:	d008      	beq.n	2d5570 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x230>
  2d555e:	2b04      	cmp	r3, #4
  2d5560:	d006      	beq.n	2d5570 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x230>
  2d5562:	2b06      	cmp	r3, #6
  2d5564:	d033      	beq.n	2d55ce <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x28e>
  2d5566:	2b09      	cmp	r3, #9
  2d5568:	d031      	beq.n	2d55ce <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x28e>
  2d556a:	2b0a      	cmp	r3, #10
  2d556c:	d000      	beq.n	2d5570 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x230>
  2d556e:	e76d      	b.n	2d544c <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x10c>
  2d5570:	1412      	asrs	r2, r2, #16
  2d5572:	2a0a      	cmp	r2, #10
  2d5574:	d02b      	beq.n	2d55ce <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x28e>
  2d5576:	9803      	ldr	r0, [sp, #12]
  2d5578:	9a04      	ldr	r2, [sp, #16]
  2d557a:	310c      	adds	r1, #12
  2d557c:	5883      	ldr	r3, [r0, r2]
  2d557e:	6818      	ldr	r0, [r3, #0]
  2d5580:	f297 fb54 	bl	56cc2c <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  2d5584:	9009      	str	r0, [sp, #36]
  2d5586:	686b      	ldr	r3, [r5, #4]
  2d5588:	6b99      	ldr	r1, [r3, #56]
  2d558a:	f292 fa4d 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  2d558e:	6868      	ldr	r0, [r5, #4]
  2d5590:	6841      	ldr	r1, [r0, #4]
  2d5592:	6883      	ldr	r3, [r0, #8]
  2d5594:	4299      	cmp	r1, r3
  2d5596:	d01f      	beq.n	2d55d8 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x298>
  2d5598:	9b09      	ldr	r3, [sp, #36]
  2d559a:	600b      	str	r3, [r1, #0]
  2d559c:	6843      	ldr	r3, [r0, #4]
  2d559e:	3304      	adds	r3, #4
  2d55a0:	6043      	str	r3, [r0, #4]
  2d55a2:	882b      	ldrh	r3, [r5, #0]
  2d55a4:	041b      	lsls	r3, r3, #16
  2d55a6:	141b      	asrs	r3, r3, #16
  2d55a8:	2b03      	cmp	r3, #3
  2d55aa:	d004      	beq.n	2d55b6 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x276>
  2d55ac:	2b02      	cmp	r3, #2
  2d55ae:	d002      	beq.n	2d55b6 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x276>
  2d55b0:	2b05      	cmp	r3, #5
  2d55b2:	d000      	beq.n	2d55b6 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x276>
  2d55b4:	e74a      	b.n	2d544c <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x10c>
  2d55b6:	1c28      	adds	r0, r5, #0
  2d55b8:	f7b9 fb2a 	bl	28ec10 <_ZN11SSegmentExt7RestoreEv>
  2d55bc:	2001      	movs	r0, #1
  2d55be:	2320      	movs	r3, #32
  2d55c0:	54f8      	strb	r0, [r7, r3]
  2d55c2:	e743      	b.n	2d544c <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x10c>
  2d55c4:	1c20      	adds	r0, r4, #0
  2d55c6:	9905      	ldr	r1, [sp, #20]
  2d55c8:	f7ff fe3a 	bl	2d5240 <_ZNSt5dequeIPvSaIS0_EE18_M_push_back_aux_vERKS0_>
  2d55cc:	e73e      	b.n	2d544c <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x10c>
  2d55ce:	6879      	ldr	r1, [r7, #4]
  2d55d0:	4648      	mov	r0, r9
  2d55d2:	f7fd f997 	bl	2d2904 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv>
  2d55d6:	e739      	b.n	2d544c <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x10c>
  2d55d8:	2201      	movs	r2, #1
  2d55da:	9200      	str	r2, [sp, #0]
  2d55dc:	9201      	str	r2, [sp, #4]
  2d55de:	9b07      	ldr	r3, [sp, #28]
  2d55e0:	9a06      	ldr	r2, [sp, #24]
  2d55e2:	f7fb f95f 	bl	2d08a4 <_ZNSt6vectorIP6b2Body13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  2d55e6:	e7dc      	b.n	2d55a2 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb+0x262>
  2d55e8:	0039e832 	.word	0x0039e832
  2d55ec:	0000366c 	.word	0x0000366c
  2d55f0:	000012ac 	.word	0x000012ac
