/* _ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE
 * GS3DStuff::checkVehicleProximity(std::vector<Vehicle*, GameAllocator<Vehicle*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60118
 * Address: 0x0029033d  Size: 0x37c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60118
 * Status: analysis listing
 */

0029033c <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE>:
  29033c:	b5f0      	push	{r4, r5, r6, r7, lr}
  29033e:	465f      	mov	r7, fp
  290340:	4656      	mov	r6, sl
  290342:	464d      	mov	r5, r9
  290344:	4644      	mov	r4, r8
  290346:	b4f0      	push	{r4, r5, r6, r7}
  290348:	48d2      	ldr	r0, [pc, #840]	(290694 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x358>)
  29034a:	1c0e      	adds	r6, r1, #0
  29034c:	49d2      	ldr	r1, [pc, #840]	(290698 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x35c>)
  29034e:	4478      	add	r0, pc
  290350:	b095      	sub	sp, #84
  290352:	5844      	ldr	r4, [r0, r1]
  290354:	9009      	str	r0, [sp, #36]
  290356:	910a      	str	r1, [sp, #40]
  290358:	6820      	ldr	r0, [r4, #0]
  29035a:	238c      	movs	r3, #140
  29035c:	6802      	ldr	r2, [r0, #0]
  29035e:	58d3      	ldr	r3, [r2, r3]
  290360:	4798      	blx	r3
  290362:	2800      	cmp	r0, #0
  290364:	d005      	beq.n	290372 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x36>
  290366:	6823      	ldr	r3, [r4, #0]
  290368:	4acc      	ldr	r2, [pc, #816]	(29069c <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x360>)
  29036a:	5c9a      	ldrb	r2, [r3, r2]
  29036c:	2a00      	cmp	r2, #0
  29036e:	d100      	bne.n	290372 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x36>
  290370:	e16d      	b.n	29064e <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x312>
  290372:	4acb      	ldr	r2, [pc, #812]	(2906a0 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x364>)
  290374:	9809      	ldr	r0, [sp, #36]
  290376:	920d      	str	r2, [sp, #52]
  290378:	5883      	ldr	r3, [r0, r2]
  29037a:	6818      	ldr	r0, [r3, #0]
  29037c:	f026 fa1a 	bl	2b67b4 <_ZN11CHudManager12notNearCoverEv>
  290380:	9909      	ldr	r1, [sp, #36]
  290382:	9a0a      	ldr	r2, [sp, #40]
  290384:	4668      	mov	r0, sp
  290386:	3044      	adds	r0, #68
  290388:	588c      	ldr	r4, [r1, r2]
  29038a:	9001      	str	r0, [sp, #4]
  29038c:	6823      	ldr	r3, [r4, #0]
  29038e:	1d19      	adds	r1, r3, #4
  290390:	685b      	ldr	r3, [r3, #4]
  290392:	6ddb      	ldr	r3, [r3, #92]
  290394:	4798      	blx	r3
  290396:	6835      	ldr	r5, [r6, #0]
  290398:	6873      	ldr	r3, [r6, #4]
  29039a:	1b5b      	subs	r3, r3, r5
  29039c:	109b      	asrs	r3, r3, #2
  29039e:	2b00      	cmp	r3, #0
  2903a0:	d100      	bne.n	2903a4 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x68>
  2903a2:	e0f0      	b.n	290586 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x24a>
  2903a4:	2100      	movs	r1, #0
  2903a6:	9102      	str	r1, [sp, #8]
  2903a8:	9105      	str	r1, [sp, #20]
  2903aa:	9104      	str	r1, [sp, #16]
  2903ac:	20ea      	movs	r0, #234
  2903ae:	2196      	movs	r1, #150
  2903b0:	2700      	movs	r7, #0
  2903b2:	aa0e      	add	r2, sp, #56
  2903b4:	0080      	lsls	r0, r0, #2
  2903b6:	0049      	lsls	r1, r1, #1
  2903b8:	2300      	movs	r3, #0
  2903ba:	970c      	str	r7, [sp, #48]
  2903bc:	4690      	mov	r8, r2
  2903be:	9007      	str	r0, [sp, #28]
  2903c0:	910b      	str	r1, [sp, #44]
  2903c2:	009b      	lsls	r3, r3, #2
  2903c4:	58e9      	ldr	r1, [r5, r3]
  2903c6:	4699      	mov	r9, r3
  2903c8:	4640      	mov	r0, r8
  2903ca:	680b      	ldr	r3, [r1, #0]
  2903cc:	6ddb      	ldr	r3, [r3, #92]
  2903ce:	4798      	blx	r3
  2903d0:	9b01      	ldr	r3, [sp, #4]
  2903d2:	4642      	mov	r2, r8
  2903d4:	6810      	ldr	r0, [r2, #0]
  2903d6:	6819      	ldr	r1, [r3, #0]
  2903d8:	f7ee ea64 	blx	27e8a4 <_stack+0x1fe8a4>
  2903dc:	9b01      	ldr	r3, [sp, #4]
  2903de:	1c04      	adds	r4, r0, #0
  2903e0:	9901      	ldr	r1, [sp, #4]
  2903e2:	4640      	mov	r0, r8
  2903e4:	4642      	mov	r2, r8
  2903e6:	6840      	ldr	r0, [r0, #4]
  2903e8:	6892      	ldr	r2, [r2, #8]
  2903ea:	689b      	ldr	r3, [r3, #8]
  2903ec:	6835      	ldr	r5, [r6, #0]
  2903ee:	6849      	ldr	r1, [r1, #4]
  2903f0:	9203      	str	r2, [sp, #12]
  2903f2:	9308      	str	r3, [sp, #32]
  2903f4:	4682      	mov	sl, r0
  2903f6:	4648      	mov	r0, r9
  2903f8:	5828      	ldr	r0, [r5, r0]
  2903fa:	468b      	mov	fp, r1
  2903fc:	9907      	ldr	r1, [sp, #28]
  2903fe:	9006      	str	r0, [sp, #24]
  290400:	5840      	ldr	r0, [r0, r1]
  290402:	f7ee ecc6 	blx	27ed90 <_stack+0x1fed90>
  290406:	4aa7      	ldr	r2, [pc, #668]	(2906a4 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x368>)
  290408:	1c21      	adds	r1, r4, #0
  29040a:	9000      	str	r0, [sp, #0]
  29040c:	4011      	ands	r1, r2
  29040e:	f7ee ea14 	blx	27e838 <_stack+0x1fe838>
  290412:	2800      	cmp	r0, #0
  290414:	d100      	bne.n	290418 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0xdc>
  290416:	e0d5      	b.n	2905c4 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x288>
  290418:	4650      	mov	r0, sl
  29041a:	4659      	mov	r1, fp
  29041c:	f7ee ea42 	blx	27e8a4 <_stack+0x1fe8a4>
  290420:	4ba0      	ldr	r3, [pc, #640]	(2906a4 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x368>)
  290422:	1c01      	adds	r1, r0, #0
  290424:	4682      	mov	sl, r0
  290426:	4019      	ands	r1, r3
  290428:	9800      	ldr	r0, [sp, #0]
  29042a:	f7ee ea06 	blx	27e838 <_stack+0x1fe838>
  29042e:	2800      	cmp	r0, #0
  290430:	d100      	bne.n	290434 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0xf8>
  290432:	e0c7      	b.n	2905c4 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x288>
  290434:	9908      	ldr	r1, [sp, #32]
  290436:	9803      	ldr	r0, [sp, #12]
  290438:	f7ee ea34 	blx	27e8a4 <_stack+0x1fe8a4>
  29043c:	1c01      	adds	r1, r0, #0
  29043e:	4683      	mov	fp, r0
  290440:	4898      	ldr	r0, [pc, #608]	(2906a4 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x368>)
  290442:	4001      	ands	r1, r0
  290444:	9800      	ldr	r0, [sp, #0]
  290446:	f7ee e9f8 	blx	27e838 <_stack+0x1fe838>
  29044a:	2800      	cmp	r0, #0
  29044c:	d100      	bne.n	290450 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x114>
  29044e:	e0b9      	b.n	2905c4 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x288>
  290450:	990c      	ldr	r1, [sp, #48]
  290452:	2900      	cmp	r1, #0
  290454:	d033      	beq.n	2904be <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x182>
  290456:	1c21      	adds	r1, r4, #0
  290458:	1c20      	adds	r0, r4, #0
  29045a:	f7ee ee98 	blx	27f18c <_stack+0x1ff18c>
  29045e:	4651      	mov	r1, sl
  290460:	9000      	str	r0, [sp, #0]
  290462:	4650      	mov	r0, sl
  290464:	f7ee ee92 	blx	27f18c <_stack+0x1ff18c>
  290468:	1c01      	adds	r1, r0, #0
  29046a:	9800      	ldr	r0, [sp, #0]
  29046c:	f7ee edb6 	blx	27efdc <_stack+0x1fefdc>
  290470:	4659      	mov	r1, fp
  290472:	9000      	str	r0, [sp, #0]
  290474:	4658      	mov	r0, fp
  290476:	f7ee ee8a 	blx	27f18c <_stack+0x1ff18c>
  29047a:	1c01      	adds	r1, r0, #0
  29047c:	9800      	ldr	r0, [sp, #0]
  29047e:	f7ee edae 	blx	27efdc <_stack+0x1fefdc>
  290482:	9000      	str	r0, [sp, #0]
  290484:	9804      	ldr	r0, [sp, #16]
  290486:	1c01      	adds	r1, r0, #0
  290488:	f7ee ee80 	blx	27f18c <_stack+0x1ff18c>
  29048c:	9003      	str	r0, [sp, #12]
  29048e:	9805      	ldr	r0, [sp, #20]
  290490:	1c01      	adds	r1, r0, #0
  290492:	f7ee ee7c 	blx	27f18c <_stack+0x1ff18c>
  290496:	1c01      	adds	r1, r0, #0
  290498:	9803      	ldr	r0, [sp, #12]
  29049a:	f7ee eda0 	blx	27efdc <_stack+0x1fefdc>
  29049e:	9003      	str	r0, [sp, #12]
  2904a0:	9802      	ldr	r0, [sp, #8]
  2904a2:	1c01      	adds	r1, r0, #0
  2904a4:	f7ee ee72 	blx	27f18c <_stack+0x1ff18c>
  2904a8:	1c01      	adds	r1, r0, #0
  2904aa:	9803      	ldr	r0, [sp, #12]
  2904ac:	f7ee ed96 	blx	27efdc <_stack+0x1fefdc>
  2904b0:	1c01      	adds	r1, r0, #0
  2904b2:	9800      	ldr	r0, [sp, #0]
  2904b4:	f7ee eb94 	blx	27ebe0 <_stack+0x1febe0>
  2904b8:	2800      	cmp	r0, #0
  2904ba:	d100      	bne.n	2904be <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x182>
  2904bc:	e082      	b.n	2905c4 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x288>
  2904be:	9a06      	ldr	r2, [sp, #24]
  2904c0:	980b      	ldr	r0, [sp, #44]
  2904c2:	9909      	ldr	r1, [sp, #36]
  2904c4:	6813      	ldr	r3, [r2, #0]
  2904c6:	9a0a      	ldr	r2, [sp, #40]
  2904c8:	581b      	ldr	r3, [r3, r0]
  2904ca:	588d      	ldr	r5, [r1, r2]
  2904cc:	9300      	str	r3, [sp, #0]
  2904ce:	682b      	ldr	r3, [r5, #0]
  2904d0:	1d18      	adds	r0, r3, #4
  2904d2:	685b      	ldr	r3, [r3, #4]
  2904d4:	6fdb      	ldr	r3, [r3, #124]
  2904d6:	4798      	blx	r3
  2904d8:	2101      	movs	r1, #1
  2904da:	1c02      	adds	r2, r0, #0
  2904dc:	9b00      	ldr	r3, [sp, #0]
  2904de:	9806      	ldr	r0, [sp, #24]
  2904e0:	4798      	blx	r3
  2904e2:	2800      	cmp	r0, #0
  2904e4:	d113      	bne.n	29050e <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x1d2>
  2904e6:	6833      	ldr	r3, [r6, #0]
  2904e8:	4648      	mov	r0, r9
  2904ea:	990b      	ldr	r1, [sp, #44]
  2904ec:	581b      	ldr	r3, [r3, r0]
  2904ee:	9300      	str	r3, [sp, #0]
  2904f0:	681b      	ldr	r3, [r3, #0]
  2904f2:	585b      	ldr	r3, [r3, r1]
  2904f4:	9306      	str	r3, [sp, #24]
  2904f6:	682b      	ldr	r3, [r5, #0]
  2904f8:	1d18      	adds	r0, r3, #4
  2904fa:	685b      	ldr	r3, [r3, #4]
  2904fc:	6fdb      	ldr	r3, [r3, #124]
  2904fe:	4798      	blx	r3
  290500:	2100      	movs	r1, #0
  290502:	1c02      	adds	r2, r0, #0
  290504:	9b06      	ldr	r3, [sp, #24]
  290506:	9800      	ldr	r0, [sp, #0]
  290508:	4798      	blx	r3
  29050a:	2800      	cmp	r0, #0
  29050c:	d01c      	beq.n	290548 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x20c>
  29050e:	6833      	ldr	r3, [r6, #0]
  290510:	4649      	mov	r1, r9
  290512:	228c      	movs	r2, #140
  290514:	5858      	ldr	r0, [r3, r1]
  290516:	6803      	ldr	r3, [r0, #0]
  290518:	589b      	ldr	r3, [r3, r2]
  29051a:	4798      	blx	r3
  29051c:	4962      	ldr	r1, [pc, #392]	(2906a8 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x36c>)
  29051e:	f7ee eb60 	blx	27ebe0 <_stack+0x1febe0>
  290522:	2800      	cmp	r0, #0
  290524:	d010      	beq.n	290548 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x20c>
  290526:	6835      	ldr	r5, [r6, #0]
  290528:	464b      	mov	r3, r9
  29052a:	58eb      	ldr	r3, [r5, r3]
  29052c:	930c      	str	r3, [sp, #48]
  29052e:	6872      	ldr	r2, [r6, #4]
  290530:	3701      	adds	r7, #1
  290532:	1c3b      	adds	r3, r7, #0
  290534:	1b52      	subs	r2, r2, r5
  290536:	1092      	asrs	r2, r2, #2
  290538:	42ba      	cmp	r2, r7
  29053a:	d912      	bls.n	290562 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x226>
  29053c:	4658      	mov	r0, fp
  29053e:	4652      	mov	r2, sl
  290540:	9002      	str	r0, [sp, #8]
  290542:	9205      	str	r2, [sp, #20]
  290544:	9404      	str	r4, [sp, #16]
  290546:	e73c      	b.n	2903c2 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x86>
  290548:	9a02      	ldr	r2, [sp, #8]
  29054a:	6835      	ldr	r5, [r6, #0]
  29054c:	9905      	ldr	r1, [sp, #20]
  29054e:	4693      	mov	fp, r2
  290550:	6872      	ldr	r2, [r6, #4]
  290552:	3701      	adds	r7, #1
  290554:	9c04      	ldr	r4, [sp, #16]
  290556:	1b52      	subs	r2, r2, r5
  290558:	1092      	asrs	r2, r2, #2
  29055a:	468a      	mov	sl, r1
  29055c:	1c3b      	adds	r3, r7, #0
  29055e:	42ba      	cmp	r2, r7
  290560:	d8ec      	bhi.n	29053c <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x200>
  290562:	9b0c      	ldr	r3, [sp, #48]
  290564:	2b00      	cmp	r3, #0
  290566:	d100      	bne.n	29056a <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x22e>
  290568:	e08f      	b.n	29068a <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x34e>
  29056a:	9a09      	ldr	r2, [sp, #36]
  29056c:	9b0a      	ldr	r3, [sp, #40]
  29056e:	980c      	ldr	r0, [sp, #48]
  290570:	58d4      	ldr	r4, [r2, r3]
  290572:	6823      	ldr	r3, [r4, #0]
  290574:	1d19      	adds	r1, r3, #4
  290576:	1e5a      	subs	r2, r3, #1
  290578:	4193      	sbcs	r3, r2
  29057a:	425b      	negs	r3, r3
  29057c:	4019      	ands	r1, r3
  29057e:	f0b6 fa93 	bl	346aa8 <_ZN7Vehicle12canBeEnteredEP9Character>
  290582:	2800      	cmp	r0, #0
  290584:	d124      	bne.n	2905d0 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x294>
  290586:	6822      	ldr	r2, [r4, #0]
  290588:	4b48      	ldr	r3, [pc, #288]	(2906ac <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x370>)
  29058a:	2100      	movs	r1, #0
  29058c:	50d1      	str	r1, [r2, r3]
  29058e:	9809      	ldr	r0, [sp, #36]
  290590:	990a      	ldr	r1, [sp, #40]
  290592:	5842      	ldr	r2, [r0, r1]
  290594:	6811      	ldr	r1, [r2, #0]
  290596:	58c8      	ldr	r0, [r1, r3]
  290598:	2800      	cmp	r0, #0
  29059a:	d100      	bne.n	29059e <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x262>
  29059c:	e06e      	b.n	29067c <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x340>
  29059e:	3104      	adds	r1, #4
  2905a0:	f0b6 fa82 	bl	346aa8 <_ZN7Vehicle12canBeEnteredEP9Character>
  2905a4:	2800      	cmp	r0, #0
  2905a6:	d133      	bne.n	290610 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x2d4>
  2905a8:	980d      	ldr	r0, [sp, #52]
  2905aa:	9a09      	ldr	r2, [sp, #36]
  2905ac:	5813      	ldr	r3, [r2, r0]
  2905ae:	6818      	ldr	r0, [r3, #0]
  2905b0:	f026 f918 	bl	2b67e4 <_ZN11CHudManager10notNearCarEv>
  2905b4:	2000      	movs	r0, #0
  2905b6:	b015      	add	sp, #84
  2905b8:	bc3c      	pop	{r2, r3, r4, r5}
  2905ba:	4690      	mov	r8, r2
  2905bc:	4699      	mov	r9, r3
  2905be:	46a2      	mov	sl, r4
  2905c0:	46ab      	mov	fp, r5
  2905c2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2905c4:	9805      	ldr	r0, [sp, #20]
  2905c6:	9902      	ldr	r1, [sp, #8]
  2905c8:	9c04      	ldr	r4, [sp, #16]
  2905ca:	4682      	mov	sl, r0
  2905cc:	468b      	mov	fp, r1
  2905ce:	e7ae      	b.n	29052e <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x1f2>
  2905d0:	6822      	ldr	r2, [r4, #0]
  2905d2:	4937      	ldr	r1, [pc, #220]	(2906b0 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x374>)
  2905d4:	2301      	movs	r3, #1
  2905d6:	5c51      	ldrb	r1, [r2, r1]
  2905d8:	4059      	eors	r1, r3
  2905da:	0609      	lsls	r1, r1, #24
  2905dc:	2900      	cmp	r1, #0
  2905de:	d0d3      	beq.n	290588 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x24c>
  2905e0:	4934      	ldr	r1, [pc, #208]	(2906b4 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x378>)
  2905e2:	5c51      	ldrb	r1, [r2, r1]
  2905e4:	404b      	eors	r3, r1
  2905e6:	061b      	lsls	r3, r3, #24
  2905e8:	2b00      	cmp	r3, #0
  2905ea:	d0cd      	beq.n	290588 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x24c>
  2905ec:	9809      	ldr	r0, [sp, #36]
  2905ee:	990d      	ldr	r1, [sp, #52]
  2905f0:	5843      	ldr	r3, [r0, r1]
  2905f2:	681d      	ldr	r5, [r3, #0]
  2905f4:	1c28      	adds	r0, r5, #0
  2905f6:	f026 f8b7 	bl	2b6768 <_ZNK11CHudManager10isNearShopEv>
  2905fa:	2800      	cmp	r0, #0
  2905fc:	d1c3      	bne.n	290586 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x24a>
  2905fe:	1c28      	adds	r0, r5, #0
  290600:	f026 f8fc 	bl	2b67fc <_ZN11CHudManager7nearCarEv>
  290604:	980c      	ldr	r0, [sp, #48]
  290606:	6822      	ldr	r2, [r4, #0]
  290608:	4b28      	ldr	r3, [pc, #160]	(2906ac <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x370>)
  29060a:	50d0      	str	r0, [r2, r3]
  29060c:	2001      	movs	r0, #1
  29060e:	e7d2      	b.n	2905b6 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x27a>
  290610:	9909      	ldr	r1, [sp, #36]
  290612:	9a0a      	ldr	r2, [sp, #40]
  290614:	588b      	ldr	r3, [r1, r2]
  290616:	4926      	ldr	r1, [pc, #152]	(2906b0 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x374>)
  290618:	681a      	ldr	r2, [r3, #0]
  29061a:	2301      	movs	r3, #1
  29061c:	5c51      	ldrb	r1, [r2, r1]
  29061e:	4059      	eors	r1, r3
  290620:	0609      	lsls	r1, r1, #24
  290622:	2900      	cmp	r1, #0
  290624:	d0c0      	beq.n	2905a8 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x26c>
  290626:	4923      	ldr	r1, [pc, #140]	(2906b4 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x378>)
  290628:	5c52      	ldrb	r2, [r2, r1]
  29062a:	4053      	eors	r3, r2
  29062c:	061b      	lsls	r3, r3, #24
  29062e:	2b00      	cmp	r3, #0
  290630:	d0ba      	beq.n	2905a8 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x26c>
  290632:	f078 fba9 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  290636:	f076 fb8f 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  29063a:	2800      	cmp	r0, #0
  29063c:	d1b4      	bne.n	2905a8 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x26c>
  29063e:	9809      	ldr	r0, [sp, #36]
  290640:	990d      	ldr	r1, [sp, #52]
  290642:	5843      	ldr	r3, [r0, r1]
  290644:	6818      	ldr	r0, [r3, #0]
  290646:	f026 f8d9 	bl	2b67fc <_ZN11CHudManager7nearCarEv>
  29064a:	2000      	movs	r0, #0
  29064c:	e7b3      	b.n	2905b6 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x27a>
  29064e:	4918      	ldr	r1, [pc, #96]	(2906b0 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x374>)
  290650:	2201      	movs	r2, #1
  290652:	5c59      	ldrb	r1, [r3, r1]
  290654:	4051      	eors	r1, r2
  290656:	0609      	lsls	r1, r1, #24
  290658:	2900      	cmp	r1, #0
  29065a:	d100      	bne.n	29065e <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x322>
  29065c:	e689      	b.n	290372 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x36>
  29065e:	4915      	ldr	r1, [pc, #84]	(2906b4 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x378>)
  290660:	5c5b      	ldrb	r3, [r3, r1]
  290662:	405a      	eors	r2, r3
  290664:	0612      	lsls	r2, r2, #24
  290666:	2a00      	cmp	r2, #0
  290668:	d100      	bne.n	29066c <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x330>
  29066a:	e682      	b.n	290372 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x36>
  29066c:	4a0c      	ldr	r2, [pc, #48]	(2906a0 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x364>)
  29066e:	9809      	ldr	r0, [sp, #36]
  290670:	920d      	str	r2, [sp, #52]
  290672:	5883      	ldr	r3, [r0, r2]
  290674:	6818      	ldr	r0, [r3, #0]
  290676:	f026 f8a9 	bl	2b67cc <_ZN11CHudManager9nearCoverEv>
  29067a:	e681      	b.n	290380 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x44>
  29067c:	23e2      	movs	r3, #226
  29067e:	00db      	lsls	r3, r3, #3
  290680:	58c8      	ldr	r0, [r1, r3]
  290682:	2800      	cmp	r0, #0
  290684:	d100      	bne.n	290688 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x34c>
  290686:	e78f      	b.n	2905a8 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x26c>
  290688:	e789      	b.n	29059e <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x262>
  29068a:	9809      	ldr	r0, [sp, #36]
  29068c:	990a      	ldr	r1, [sp, #40]
  29068e:	5843      	ldr	r3, [r0, r1]
  290690:	681a      	ldr	r2, [r3, #0]
  290692:	e779      	b.n	290588 <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE+0x24c>
  290694:	003e3836 	.word	0x003e3836
  290698:	00002844 	.word	0x00002844
  29069c:	00000669 	.word	0x00000669
  2906a0:	000034a4 	.word	0x000034a4
  2906a4:	7fffffff 	.word	0x7fffffff
  2906a8:	41f00000 	.word	0x41f00000
  2906ac:	00000704 	.word	0x00000704
  2906b0:	00000459 	.word	0x00000459
  2906b4:	0000045a 	.word	0x0000045a
