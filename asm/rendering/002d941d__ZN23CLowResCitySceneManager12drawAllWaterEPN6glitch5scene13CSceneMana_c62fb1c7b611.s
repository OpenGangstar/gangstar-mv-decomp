/* _ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi
 * CLowResCitySceneManager::drawAllWater(glitch::scene::CSceneManager*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70586
 * Address: 0x002d941d  Size: 0x4ec
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLowResCitySceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70586
 * Status: analysis listing
 */

002d941c <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi>:
  2d941c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d941e:	465f      	mov	r7, fp
  2d9420:	4656      	mov	r6, sl
  2d9422:	464d      	mov	r5, r9
  2d9424:	4644      	mov	r4, r8
  2d9426:	b4f0      	push	{r4, r5, r6, r7}
  2d9428:	4abe      	ldr	r2, [pc, #760]	(2d9724 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x308>)
  2d942a:	4bbf      	ldr	r3, [pc, #764]	(2d9728 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x30c>)
  2d942c:	b0b3      	sub	sp, #204
  2d942e:	447a      	add	r2, pc
  2d9430:	18d5      	adds	r5, r2, r3
  2d9432:	6a6f      	ldr	r7, [r5, #36]
  2d9434:	9303      	str	r3, [sp, #12]
  2d9436:	2301      	movs	r3, #1
  2d9438:	9202      	str	r2, [sp, #8]
  2d943a:	1c04      	adds	r4, r0, #0
  2d943c:	1c0e      	adds	r6, r1, #0
  2d943e:	401f      	ands	r7, r3
  2d9440:	d100      	bne.n	2d9444 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x28>
  2d9442:	e217      	b.n	2d9874 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x458>
  2d9444:	9d02      	ldr	r5, [sp, #8]
  2d9446:	9803      	ldr	r0, [sp, #12]
  2d9448:	182b      	adds	r3, r5, r0
  2d944a:	6b5d      	ldr	r5, [r3, #52]
  2d944c:	6b18      	ldr	r0, [r3, #48]
  2d944e:	6ada      	ldr	r2, [r3, #44]
  2d9450:	6a9b      	ldr	r3, [r3, #40]
  2d9452:	1ac1      	subs	r1, r0, r3
  2d9454:	00c9      	lsls	r1, r1, #3
  2d9456:	1949      	adds	r1, r1, r5
  2d9458:	428a      	cmp	r2, r1
  2d945a:	d000      	beq.n	2d945e <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x42>
  2d945c:	e1e5      	b.n	2d982a <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x40e>
  2d945e:	f7fd fbbf 	bl	2d6be0 <_Z17GetLowResFarPlanev>
  2d9462:	1c01      	adds	r1, r0, #0
  2d9464:	1c20      	adds	r0, r4, #0
  2d9466:	f7fd fc1b 	bl	2d6ca0 <_ZN23CLowResCitySceneManager12setNearPlaneEf>
  2d946a:	4ab0      	ldr	r2, [pc, #704]	(2d972c <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x310>)
  2d946c:	9d02      	ldr	r5, [sp, #8]
  2d946e:	9205      	str	r2, [sp, #20]
  2d9470:	58ab      	ldr	r3, [r5, r2]
  2d9472:	681b      	ldr	r3, [r3, #0]
  2d9474:	2b00      	cmp	r3, #0
  2d9476:	d073      	beq.n	2d9560 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x144>
  2d9478:	23e4      	movs	r3, #228
  2d947a:	58f5      	ldr	r5, [r6, r3]
  2d947c:	2d00      	cmp	r5, #0
  2d947e:	d06c      	beq.n	2d955a <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x13e>
  2d9480:	682b      	ldr	r3, [r5, #0]
  2d9482:	268e      	movs	r6, #142
  2d9484:	0076      	lsls	r6, r6, #1
  2d9486:	599b      	ldr	r3, [r3, r6]
  2d9488:	1c28      	adds	r0, r5, #0
  2d948a:	4798      	blx	r3
  2d948c:	682a      	ldr	r2, [r5, #0]
  2d948e:	2390      	movs	r3, #144
  2d9490:	005b      	lsls	r3, r3, #1
  2d9492:	58d3      	ldr	r3, [r2, r3]
  2d9494:	1c28      	adds	r0, r5, #0
  2d9496:	4798      	blx	r3
  2d9498:	6863      	ldr	r3, [r4, #4]
  2d949a:	22f4      	movs	r2, #244
  2d949c:	9902      	ldr	r1, [sp, #8]
  2d949e:	589d      	ldr	r5, [r3, r2]
  2d94a0:	9a03      	ldr	r2, [sp, #12]
  2d94a2:	2001      	movs	r0, #1
  2d94a4:	46b1      	mov	r9, r6
  2d94a6:	188e      	adds	r6, r1, r2
  2d94a8:	4680      	mov	r8, r0
  2d94aa:	1c30      	adds	r0, r6, #0
  2d94ac:	3038      	adds	r0, #56
  2d94ae:	4669      	mov	r1, sp
  2d94b0:	3180      	adds	r1, #128
  2d94b2:	9009      	str	r0, [sp, #36]
  2d94b4:	466a      	mov	r2, sp
  2d94b6:	4668      	mov	r0, sp
  2d94b8:	9106      	str	r1, [sp, #24]
  2d94ba:	3278      	adds	r2, #120
  2d94bc:	3070      	adds	r0, #112
  2d94be:	a924      	add	r1, sp, #144
  2d94c0:	9207      	str	r2, [sp, #28]
  2d94c2:	9008      	str	r0, [sp, #32]
  2d94c4:	468b      	mov	fp, r1
  2d94c6:	1c27      	adds	r7, r4, #0
  2d94c8:	e013      	b.n	2d94f2 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0xd6>
  2d94ca:	6822      	ldr	r2, [r4, #0]
  2d94cc:	4313      	orrs	r3, r2
  2d94ce:	6023      	str	r3, [r4, #0]
  2d94d0:	6b73      	ldr	r3, [r6, #52]
  2d94d2:	1c5a      	adds	r2, r3, #1
  2d94d4:	6372      	str	r2, [r6, #52]
  2d94d6:	2b1f      	cmp	r3, #31
  2d94d8:	d02c      	beq.n	2d9534 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x118>
  2d94da:	1c2b      	adds	r3, r5, #0
  2d94dc:	1e5a      	subs	r2, r3, #1
  2d94de:	4193      	sbcs	r3, r2
  2d94e0:	1f28      	subs	r0, r5, #4
  2d94e2:	425b      	negs	r3, r3
  2d94e4:	4018      	ands	r0, r3
  2d94e6:	6803      	ldr	r3, [r0, #0]
  2d94e8:	2100      	movs	r1, #0
  2d94ea:	6c9b      	ldr	r3, [r3, #72]
  2d94ec:	4798      	blx	r3
  2d94ee:	682d      	ldr	r5, [r5, #0]
  2d94f0:	687b      	ldr	r3, [r7, #4]
  2d94f2:	33f4      	adds	r3, #244
  2d94f4:	429d      	cmp	r5, r3
  2d94f6:	d03a      	beq.n	2d956e <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x152>
  2d94f8:	1c2a      	adds	r2, r5, #0
  2d94fa:	1e51      	subs	r1, r2, #1
  2d94fc:	418a      	sbcs	r2, r1
  2d94fe:	4252      	negs	r2, r2
  2d9500:	1f2b      	subs	r3, r5, #4
  2d9502:	4013      	ands	r3, r2
  2d9504:	464a      	mov	r2, r9
  2d9506:	589b      	ldr	r3, [r3, r2]
  2d9508:	4640      	mov	r0, r8
  2d950a:	6b34      	ldr	r4, [r6, #48]
  2d950c:	4018      	ands	r0, r3
  2d950e:	6bb3      	ldr	r3, [r6, #56]
  2d9510:	4682      	mov	sl, r0
  2d9512:	429c      	cmp	r4, r3
  2d9514:	d100      	bne.n	2d9518 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0xfc>
  2d9516:	e10f      	b.n	2d9738 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x31c>
  2d9518:	6b73      	ldr	r3, [r6, #52]
  2d951a:	4641      	mov	r1, r8
  2d951c:	4099      	lsls	r1, r3
  2d951e:	1c0b      	adds	r3, r1, #0
  2d9520:	2800      	cmp	r0, #0
  2d9522:	d1d2      	bne.n	2d94ca <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0xae>
  2d9524:	6822      	ldr	r2, [r4, #0]
  2d9526:	438a      	bics	r2, r1
  2d9528:	6022      	str	r2, [r4, #0]
  2d952a:	6b73      	ldr	r3, [r6, #52]
  2d952c:	1c5a      	adds	r2, r3, #1
  2d952e:	6372      	str	r2, [r6, #52]
  2d9530:	2b1f      	cmp	r3, #31
  2d9532:	d1d2      	bne.n	2d94da <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0xbe>
  2d9534:	2300      	movs	r3, #0
  2d9536:	6373      	str	r3, [r6, #52]
  2d9538:	6b33      	ldr	r3, [r6, #48]
  2d953a:	3304      	adds	r3, #4
  2d953c:	6333      	str	r3, [r6, #48]
  2d953e:	e7cc      	b.n	2d94da <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0xbe>
  2d9540:	4b7b      	ldr	r3, [pc, #492]	(2d9730 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x314>)
  2d9542:	9d02      	ldr	r5, [sp, #8]
  2d9544:	58eb      	ldr	r3, [r5, r3]
  2d9546:	785b      	ldrb	r3, [r3, #1]
  2d9548:	2b00      	cmp	r3, #0
  2d954a:	d106      	bne.n	2d955a <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x13e>
  2d954c:	9805      	ldr	r0, [sp, #20]
  2d954e:	2100      	movs	r1, #0
  2d9550:	582b      	ldr	r3, [r5, r0]
  2d9552:	6818      	ldr	r0, [r3, #0]
  2d9554:	6803      	ldr	r3, [r0, #0]
  2d9556:	6c9b      	ldr	r3, [r3, #72]
  2d9558:	4798      	blx	r3
  2d955a:	1c20      	adds	r0, r4, #0
  2d955c:	f102 fc80 	bl	3dbe60 <_ZN6glitch5scene13CSceneManager17clearDeletionListEv>
  2d9560:	b033      	add	sp, #204
  2d9562:	bc3c      	pop	{r2, r3, r4, r5}
  2d9564:	4690      	mov	r8, r2
  2d9566:	4699      	mov	r9, r3
  2d9568:	46a2      	mov	sl, r4
  2d956a:	46ab      	mov	fp, r5
  2d956c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d956e:	9805      	ldr	r0, [sp, #20]
  2d9570:	9d02      	ldr	r5, [sp, #8]
  2d9572:	2101      	movs	r1, #1
  2d9574:	1c3c      	adds	r4, r7, #0
  2d9576:	582b      	ldr	r3, [r5, r0]
  2d9578:	6818      	ldr	r0, [r3, #0]
  2d957a:	6803      	ldr	r3, [r0, #0]
  2d957c:	6c9b      	ldr	r3, [r3, #72]
  2d957e:	4798      	blx	r3
  2d9580:	23a4      	movs	r3, #164
  2d9582:	009b      	lsls	r3, r3, #2
  2d9584:	5cfb      	ldrb	r3, [r7, r3]
  2d9586:	2b00      	cmp	r3, #0
  2d9588:	d000      	beq.n	2d958c <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x170>
  2d958a:	e19b      	b.n	2d98c4 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x4a8>
  2d958c:	6fa0      	ldr	r0, [r4, #120]
  2d958e:	6fe1      	ldr	r1, [r4, #124]
  2d9590:	1a09      	subs	r1, r1, r0
  2d9592:	1109      	asrs	r1, r1, #4
  2d9594:	2901      	cmp	r1, #1
  2d9596:	d901      	bls.n	2d959c <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x180>
  2d9598:	f7fe ff4e 	bl	2d8438 <_ZN6glitch4core8heapsortINS_5scene13CSceneManager17SDefaultNodeEntryEEEvPT_i>
  2d959c:	1c21      	adds	r1, r4, #0
  2d959e:	3178      	adds	r1, #120
  2d95a0:	1c20      	adds	r0, r4, #0
  2d95a2:	2201      	movs	r2, #1
  2d95a4:	f7ff fa16 	bl	2d89d4 <_ZN6glitch5scene13CSceneManager22renderListAutoBatchingINS1_17SDefaultNodeEntryEEEvNS0_24E_SCENE_NODE_RENDER_PASSERSt6vectorIT_NS_4core10SAllocatorIS6_LNS_6memory13E_MEMORY_HINTE0EEEEbb.clone.1>
  2d95a8:	2384      	movs	r3, #132
  2d95aa:	58e0      	ldr	r0, [r4, r3]
  2d95ac:	2388      	movs	r3, #136
  2d95ae:	58e1      	ldr	r1, [r4, r3]
  2d95b0:	4b60      	ldr	r3, [pc, #384]	(2d9734 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x318>)
  2d95b2:	1a09      	subs	r1, r1, r0
  2d95b4:	1089      	asrs	r1, r1, #2
  2d95b6:	4359      	muls	r1, r3
  2d95b8:	2901      	cmp	r1, #1
  2d95ba:	d901      	bls.n	2d95c0 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x1a4>
  2d95bc:	f7ff f854 	bl	2d8668 <_ZN6glitch4core8heapsortINS_5scene13CSceneManager21STransparentNodeEntryEEEvPT_i>
  2d95c0:	21aa      	movs	r1, #170
  2d95c2:	0089      	lsls	r1, r1, #2
  2d95c4:	ad11      	add	r5, sp, #68
  2d95c6:	2300      	movs	r3, #0
  2d95c8:	1861      	adds	r1, r4, r1
  2d95ca:	9104      	str	r1, [sp, #16]
  2d95cc:	9311      	str	r3, [sp, #68]
  2d95ce:	606b      	str	r3, [r5, #4]
  2d95d0:	60ab      	str	r3, [r5, #8]
  2d95d2:	60eb      	str	r3, [r5, #12]
  2d95d4:	2300      	movs	r3, #0
  2d95d6:	612b      	str	r3, [r5, #16]
  2d95d8:	1c29      	adds	r1, r5, #0
  2d95da:	9804      	ldr	r0, [sp, #16]
  2d95dc:	f7ff fd86 	bl	2d90ec <_ZNSt6vectorIN6glitch5scene13CSceneManager21STransparentNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE6resizeEjRKS3_.clone.3>
  2d95e0:	68ad      	ldr	r5, [r5, #8]
  2d95e2:	2d00      	cmp	r5, #0
  2d95e4:	d005      	beq.n	2d95f2 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x1d6>
  2d95e6:	682b      	ldr	r3, [r5, #0]
  2d95e8:	3b01      	subs	r3, #1
  2d95ea:	602b      	str	r3, [r5, #0]
  2d95ec:	2b00      	cmp	r3, #0
  2d95ee:	d100      	bne.n	2d95f2 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x1d6>
  2d95f0:	e15a      	b.n	2d98a8 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x48c>
  2d95f2:	2384      	movs	r3, #132
  2d95f4:	58e2      	ldr	r2, [r4, r3]
  2d95f6:	2388      	movs	r3, #136
  2d95f8:	58e1      	ldr	r1, [r4, r3]
  2d95fa:	4b4e      	ldr	r3, [pc, #312]	(2d9734 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x318>)
  2d95fc:	1a89      	subs	r1, r1, r2
  2d95fe:	1089      	asrs	r1, r1, #2
  2d9600:	4359      	muls	r1, r3
  2d9602:	2900      	cmp	r1, #0
  2d9604:	d039      	beq.n	2d967a <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x25e>
  2d9606:	20ac      	movs	r0, #172
  2d9608:	0080      	lsls	r0, r0, #2
  2d960a:	4682      	mov	sl, r0
  2d960c:	4668      	mov	r0, sp
  2d960e:	30b8      	adds	r0, #184
  2d9610:	9006      	str	r0, [sp, #24]
  2d9612:	2084      	movs	r0, #132
  2d9614:	27ab      	movs	r7, #171
  2d9616:	4681      	mov	r9, r0
  2d9618:	2088      	movs	r0, #136
  2d961a:	2500      	movs	r5, #0
  2d961c:	2600      	movs	r6, #0
  2d961e:	2100      	movs	r1, #0
  2d9620:	00bf      	lsls	r7, r7, #2
  2d9622:	4680      	mov	r8, r0
  2d9624:	469b      	mov	fp, r3
  2d9626:	1952      	adds	r2, r2, r5
  2d9628:	6813      	ldr	r3, [r2, #0]
  2d962a:	4299      	cmp	r1, r3
  2d962c:	d017      	beq.n	2d965e <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x242>
  2d962e:	4650      	mov	r0, sl
  2d9630:	5820      	ldr	r0, [r4, r0]
  2d9632:	59e1      	ldr	r1, [r4, r7]
  2d9634:	4684      	mov	ip, r0
  2d9636:	4561      	cmp	r1, ip
  2d9638:	d100      	bne.n	2d963c <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x220>
  2d963a:	e0ee      	b.n	2d981a <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x3fe>
  2d963c:	600b      	str	r3, [r1, #0]
  2d963e:	6853      	ldr	r3, [r2, #4]
  2d9640:	604b      	str	r3, [r1, #4]
  2d9642:	6893      	ldr	r3, [r2, #8]
  2d9644:	608b      	str	r3, [r1, #8]
  2d9646:	2b00      	cmp	r3, #0
  2d9648:	d002      	beq.n	2d9650 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x234>
  2d964a:	6818      	ldr	r0, [r3, #0]
  2d964c:	3001      	adds	r0, #1
  2d964e:	6018      	str	r0, [r3, #0]
  2d9650:	68d3      	ldr	r3, [r2, #12]
  2d9652:	60cb      	str	r3, [r1, #12]
  2d9654:	6913      	ldr	r3, [r2, #16]
  2d9656:	610b      	str	r3, [r1, #16]
  2d9658:	59e3      	ldr	r3, [r4, r7]
  2d965a:	3314      	adds	r3, #20
  2d965c:	51e3      	str	r3, [r4, r7]
  2d965e:	4648      	mov	r0, r9
  2d9660:	5822      	ldr	r2, [r4, r0]
  2d9662:	4640      	mov	r0, r8
  2d9664:	5823      	ldr	r3, [r4, r0]
  2d9666:	3601      	adds	r6, #1
  2d9668:	5951      	ldr	r1, [r2, r5]
  2d966a:	1a9b      	subs	r3, r3, r2
  2d966c:	109b      	asrs	r3, r3, #2
  2d966e:	1c18      	adds	r0, r3, #0
  2d9670:	465b      	mov	r3, fp
  2d9672:	4343      	muls	r3, r0
  2d9674:	3514      	adds	r5, #20
  2d9676:	429e      	cmp	r6, r3
  2d9678:	d3d5      	bcc.n	2d9626 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x20a>
  2d967a:	1c20      	adds	r0, r4, #0
  2d967c:	9904      	ldr	r1, [sp, #16]
  2d967e:	2201      	movs	r2, #1
  2d9680:	f7ff fd4e 	bl	2d9120 <_ZN6glitch5scene13CSceneManager22renderListAutoBatchingINS1_21STransparentNodeEntryEEEvNS0_24E_SCENE_NODE_RENDER_PASSERSt6vectorIT_NS_4core10SAllocatorIS6_LNS_6memory13E_MEMORY_HINTE0EEEEbb.clone.6>
  2d9684:	ad0c      	add	r5, sp, #48
  2d9686:	2300      	movs	r3, #0
  2d9688:	606b      	str	r3, [r5, #4]
  2d968a:	60ab      	str	r3, [r5, #8]
  2d968c:	60eb      	str	r3, [r5, #12]
  2d968e:	930c      	str	r3, [sp, #48]
  2d9690:	1c20      	adds	r0, r4, #0
  2d9692:	2300      	movs	r3, #0
  2d9694:	612b      	str	r3, [r5, #16]
  2d9696:	1c29      	adds	r1, r5, #0
  2d9698:	3084      	adds	r0, #132
  2d969a:	f7ff fd27 	bl	2d90ec <_ZNSt6vectorIN6glitch5scene13CSceneManager21STransparentNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE6resizeEjRKS3_.clone.3>
  2d969e:	68ad      	ldr	r5, [r5, #8]
  2d96a0:	2d00      	cmp	r5, #0
  2d96a2:	d005      	beq.n	2d96b0 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x294>
  2d96a4:	682b      	ldr	r3, [r5, #0]
  2d96a6:	3b01      	subs	r3, #1
  2d96a8:	602b      	str	r3, [r5, #0]
  2d96aa:	2b00      	cmp	r3, #0
  2d96ac:	d100      	bne.n	2d96b0 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x294>
  2d96ae:	e102      	b.n	2d98b6 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x49a>
  2d96b0:	9902      	ldr	r1, [sp, #8]
  2d96b2:	9803      	ldr	r0, [sp, #12]
  2d96b4:	6863      	ldr	r3, [r4, #4]
  2d96b6:	22f4      	movs	r2, #244
  2d96b8:	180e      	adds	r6, r1, r0
  2d96ba:	211f      	movs	r1, #31
  2d96bc:	2001      	movs	r0, #1
  2d96be:	589d      	ldr	r5, [r3, r2]
  2d96c0:	4688      	mov	r8, r1
  2d96c2:	2200      	movs	r2, #0
  2d96c4:	4682      	mov	sl, r0
  2d96c6:	e00b      	b.n	2d96e0 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x2c4>
  2d96c8:	4653      	mov	r3, sl
  2d96ca:	408b      	lsls	r3, r1
  2d96cc:	1c19      	adds	r1, r3, #0
  2d96ce:	4663      	mov	r3, ip
  2d96d0:	681a      	ldr	r2, [r3, #0]
  2d96d2:	4011      	ands	r1, r2
  2d96d4:	1e4a      	subs	r2, r1, #1
  2d96d6:	4191      	sbcs	r1, r2
  2d96d8:	47d8      	blx	fp
  2d96da:	682d      	ldr	r5, [r5, #0]
  2d96dc:	6863      	ldr	r3, [r4, #4]
  2d96de:	1c3a      	adds	r2, r7, #0
  2d96e0:	33f4      	adds	r3, #244
  2d96e2:	42ab      	cmp	r3, r5
  2d96e4:	d100      	bne.n	2d96e8 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x2cc>
  2d96e6:	e72b      	b.n	2d9540 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x124>
  2d96e8:	1c2b      	adds	r3, r5, #0
  2d96ea:	1e59      	subs	r1, r3, #1
  2d96ec:	418b      	sbcs	r3, r1
  2d96ee:	425b      	negs	r3, r3
  2d96f0:	1f28      	subs	r0, r5, #4
  2d96f2:	4018      	ands	r0, r3
  2d96f4:	6803      	ldr	r3, [r0, #0]
  2d96f6:	6ab1      	ldr	r1, [r6, #40]
  2d96f8:	1c57      	adds	r7, r2, #1
  2d96fa:	6c9b      	ldr	r3, [r3, #72]
  2d96fc:	4689      	mov	r9, r1
  2d96fe:	469b      	mov	fp, r3
  2d9700:	6af3      	ldr	r3, [r6, #44]
  2d9702:	18d2      	adds	r2, r2, r3
  2d9704:	17d1      	asrs	r1, r2, #31
  2d9706:	0ec9      	lsrs	r1, r1, #27
  2d9708:	188a      	adds	r2, r1, r2
  2d970a:	1153      	asrs	r3, r2, #5
  2d970c:	009b      	lsls	r3, r3, #2
  2d970e:	469c      	mov	ip, r3
  2d9710:	4643      	mov	r3, r8
  2d9712:	401a      	ands	r2, r3
  2d9714:	44cc      	add	ip, r9
  2d9716:	1a51      	subs	r1, r2, r1
  2d9718:	d5d6      	bpl.n	2d96c8 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x2ac>
  2d971a:	2204      	movs	r2, #4
  2d971c:	4252      	negs	r2, r2
  2d971e:	3120      	adds	r1, #32
  2d9720:	4494      	add	ip, r2
  2d9722:	e7d1      	b.n	2d96c8 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x2ac>
  2d9724:	0039a756 	.word	0x0039a756
  2d9728:	00431b04 	.word	0x00431b04
  2d972c:	00003414 	.word	0x00003414
  2d9730:	00001354 	.word	0x00001354
  2d9734:	cccccccd 	.word	0xcccccccd
  2d9738:	6b72      	ldr	r2, [r6, #52]
  2d973a:	6af3      	ldr	r3, [r6, #44]
  2d973c:	9204      	str	r2, [sp, #16]
  2d973e:	6ab2      	ldr	r2, [r6, #40]
  2d9740:	9804      	ldr	r0, [sp, #16]
  2d9742:	1aa2      	subs	r2, r4, r2
  2d9744:	00d2      	lsls	r2, r2, #3
  2d9746:	1812      	adds	r2, r2, r0
  2d9748:	4293      	cmp	r3, r2
  2d974a:	d100      	bne.n	2d974e <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x332>
  2d974c:	e0c7      	b.n	2d98de <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x4c2>
  2d974e:	1ad1      	subs	r1, r2, r3
  2d9750:	0049      	lsls	r1, r1, #1
  2d9752:	311f      	adds	r1, #31
  2d9754:	0949      	lsrs	r1, r1, #5
  2d9756:	008a      	lsls	r2, r1, #2
  2d9758:	920b      	str	r2, [sp, #44]
  2d975a:	2200      	movs	r2, #0
  2d975c:	9809      	ldr	r0, [sp, #36]
  2d975e:	f7f9 ff2f 	bl	2d35c0 <_ZNSaIjE8allocateEjPKv>
  2d9762:	6ab3      	ldr	r3, [r6, #40]
  2d9764:	900a      	str	r0, [sp, #40]
  2d9766:	6af2      	ldr	r2, [r6, #44]
  2d9768:	9806      	ldr	r0, [sp, #24]
  2d976a:	6003      	str	r3, [r0, #0]
  2d976c:	6042      	str	r2, [r0, #4]
  2d976e:	9904      	ldr	r1, [sp, #16]
  2d9770:	9a07      	ldr	r2, [sp, #28]
  2d9772:	2300      	movs	r3, #0
  2d9774:	6051      	str	r1, [r2, #4]
  2d9776:	6014      	str	r4, [r2, #0]
  2d9778:	9808      	ldr	r0, [sp, #32]
  2d977a:	2200      	movs	r2, #0
  2d977c:	6043      	str	r3, [r0, #4]
  2d977e:	990a      	ldr	r1, [sp, #40]
  2d9780:	ab30      	add	r3, sp, #192
  2d9782:	6001      	str	r1, [r0, #0]
  2d9784:	9906      	ldr	r1, [sp, #24]
  2d9786:	9300      	str	r3, [sp, #0]
  2d9788:	9201      	str	r2, [sp, #4]
  2d978a:	4658      	mov	r0, fp
  2d978c:	9a07      	ldr	r2, [sp, #28]
  2d978e:	9b08      	ldr	r3, [sp, #32]
  2d9790:	f7f1 fe36 	bl	2cb400 <_ZN9stlp_priv6__copyINS_9_Bit_iterINS_14_Bit_referenceEPS2_EES4_iEET0_T_S6_S5_RKSt26random_access_iterator_tagPT1_>
  2d9794:	4658      	mov	r0, fp
  2d9796:	6843      	ldr	r3, [r0, #4]
  2d9798:	6802      	ldr	r2, [r0, #0]
  2d979a:	1c59      	adds	r1, r3, #1
  2d979c:	6041      	str	r1, [r0, #4]
  2d979e:	2b1f      	cmp	r3, #31
  2d97a0:	d100      	bne.n	2d97a4 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x388>
  2d97a2:	e0a8      	b.n	2d98f6 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x4da>
  2d97a4:	4640      	mov	r0, r8
  2d97a6:	4098      	lsls	r0, r3
  2d97a8:	4651      	mov	r1, sl
  2d97aa:	1c03      	adds	r3, r0, #0
  2d97ac:	2900      	cmp	r1, #0
  2d97ae:	d000      	beq.n	2d97b2 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x396>
  2d97b0:	e09d      	b.n	2d98ee <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x4d2>
  2d97b2:	6811      	ldr	r1, [r2, #0]
  2d97b4:	4381      	bics	r1, r0
  2d97b6:	6011      	str	r1, [r2, #0]
  2d97b8:	465a      	mov	r2, fp
  2d97ba:	6812      	ldr	r2, [r2, #0]
  2d97bc:	4659      	mov	r1, fp
  2d97be:	6849      	ldr	r1, [r1, #4]
  2d97c0:	4692      	mov	sl, r2
  2d97c2:	9a04      	ldr	r2, [sp, #16]
  2d97c4:	6b30      	ldr	r0, [r6, #48]
  2d97c6:	6b73      	ldr	r3, [r6, #52]
  2d97c8:	468c      	mov	ip, r1
  2d97ca:	a91a      	add	r1, sp, #104
  2d97cc:	604a      	str	r2, [r1, #4]
  2d97ce:	aa18      	add	r2, sp, #96
  2d97d0:	6053      	str	r3, [r2, #4]
  2d97d2:	9018      	str	r0, [sp, #96]
  2d97d4:	ab16      	add	r3, sp, #88
  2d97d6:	4660      	mov	r0, ip
  2d97d8:	6058      	str	r0, [r3, #4]
  2d97da:	4650      	mov	r0, sl
  2d97dc:	9016      	str	r0, [sp, #88]
  2d97de:	a82f      	add	r0, sp, #188
  2d97e0:	941a      	str	r4, [sp, #104]
  2d97e2:	9000      	str	r0, [sp, #0]
  2d97e4:	ac22      	add	r4, sp, #136
  2d97e6:	2000      	movs	r0, #0
  2d97e8:	9001      	str	r0, [sp, #4]
  2d97ea:	1c20      	adds	r0, r4, #0
  2d97ec:	f7f1 fe08 	bl	2cb400 <_ZN9stlp_priv6__copyINS_9_Bit_iterINS_14_Bit_referenceEPS2_EES4_iEET0_T_S6_S5_RKSt26random_access_iterator_tagPT1_>
  2d97f0:	9b22      	ldr	r3, [sp, #136]
  2d97f2:	6ab1      	ldr	r1, [r6, #40]
  2d97f4:	6333      	str	r3, [r6, #48]
  2d97f6:	6863      	ldr	r3, [r4, #4]
  2d97f8:	6373      	str	r3, [r6, #52]
  2d97fa:	2900      	cmp	r1, #0
  2d97fc:	d005      	beq.n	2d980a <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x3ee>
  2d97fe:	6bb2      	ldr	r2, [r6, #56]
  2d9800:	9809      	ldr	r0, [sp, #36]
  2d9802:	1a52      	subs	r2, r2, r1
  2d9804:	1092      	asrs	r2, r2, #2
  2d9806:	f7fe f8e5 	bl	2d79d4 <_ZNSaIjE10deallocateEPjj>
  2d980a:	990a      	ldr	r1, [sp, #40]
  2d980c:	9a0b      	ldr	r2, [sp, #44]
  2d980e:	62b1      	str	r1, [r6, #40]
  2d9810:	188b      	adds	r3, r1, r2
  2d9812:	63b3      	str	r3, [r6, #56]
  2d9814:	2300      	movs	r3, #0
  2d9816:	62f3      	str	r3, [r6, #44]
  2d9818:	e65f      	b.n	2d94da <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0xbe>
  2d981a:	2301      	movs	r3, #1
  2d981c:	9300      	str	r3, [sp, #0]
  2d981e:	9301      	str	r3, [sp, #4]
  2d9820:	9804      	ldr	r0, [sp, #16]
  2d9822:	9b06      	ldr	r3, [sp, #24]
  2d9824:	f7fe fb4a 	bl	2d7ebc <_ZNSt6vectorIN6glitch5scene13CSceneManager21STransparentNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE22_M_insert_overflow_auxEPS3_RKS3_RKSt12__false_typejb>
  2d9828:	e719      	b.n	2d965e <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x242>
  2d982a:	17d1      	asrs	r1, r2, #31
  2d982c:	0ec9      	lsrs	r1, r1, #27
  2d982e:	188a      	adds	r2, r1, r2
  2d9830:	1157      	asrs	r7, r2, #5
  2d9832:	00bf      	lsls	r7, r7, #2
  2d9834:	19df      	adds	r7, r3, r7
  2d9836:	231f      	movs	r3, #31
  2d9838:	401a      	ands	r2, r3
  2d983a:	1a53      	subs	r3, r2, r1
  2d983c:	469c      	mov	ip, r3
  2d983e:	d452      	bmi.n	2d98e6 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x4ca>
  2d9840:	a92a      	add	r1, sp, #168
  2d9842:	aa28      	add	r2, sp, #160
  2d9844:	604d      	str	r5, [r1, #4]
  2d9846:	6055      	str	r5, [r2, #4]
  2d9848:	ab26      	add	r3, sp, #152
  2d984a:	4665      	mov	r5, ip
  2d984c:	902a      	str	r0, [sp, #168]
  2d984e:	9028      	str	r0, [sp, #160]
  2d9850:	a831      	add	r0, sp, #196
  2d9852:	605d      	str	r5, [r3, #4]
  2d9854:	ad2c      	add	r5, sp, #176
  2d9856:	9000      	str	r0, [sp, #0]
  2d9858:	2000      	movs	r0, #0
  2d985a:	9001      	str	r0, [sp, #4]
  2d985c:	1c28      	adds	r0, r5, #0
  2d985e:	9726      	str	r7, [sp, #152]
  2d9860:	f7f1 fdce 	bl	2cb400 <_ZN9stlp_priv6__copyINS_9_Bit_iterINS_14_Bit_referenceEPS2_EES4_iEET0_T_S6_S5_RKSt26random_access_iterator_tagPT1_>
  2d9864:	9802      	ldr	r0, [sp, #8]
  2d9866:	9903      	ldr	r1, [sp, #12]
  2d9868:	9a2c      	ldr	r2, [sp, #176]
  2d986a:	1843      	adds	r3, r0, r1
  2d986c:	631a      	str	r2, [r3, #48]
  2d986e:	686a      	ldr	r2, [r5, #4]
  2d9870:	635a      	str	r2, [r3, #52]
  2d9872:	e5f4      	b.n	2d945e <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x42>
  2d9874:	2024      	movs	r0, #36
  2d9876:	1940      	adds	r0, r0, r5
  2d9878:	4680      	mov	r8, r0
  2d987a:	f7a5 e9ca 	blx	27ec10 <_stack+0x1fec10>
  2d987e:	2800      	cmp	r0, #0
  2d9880:	d100      	bne.n	2d9884 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x468>
  2d9882:	e5df      	b.n	2d9444 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x28>
  2d9884:	4640      	mov	r0, r8
  2d9886:	62af      	str	r7, [r5, #40]
  2d9888:	62ef      	str	r7, [r5, #44]
  2d988a:	632f      	str	r7, [r5, #48]
  2d988c:	636f      	str	r7, [r5, #52]
  2d988e:	63af      	str	r7, [r5, #56]
  2d9890:	f7a5 eade 	blx	27ee50 <_stack+0x1fee50>
  2d9894:	9a02      	ldr	r2, [sp, #8]
  2d9896:	4b1a      	ldr	r3, [pc, #104]	(2d9900 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x4e4>)
  2d9898:	1c28      	adds	r0, r5, #0
  2d989a:	3028      	adds	r0, #40
  2d989c:	58d1      	ldr	r1, [r2, r3]
  2d989e:	4b19      	ldr	r3, [pc, #100]	(2d9904 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x4e8>)
  2d98a0:	58d2      	ldr	r2, [r2, r3]
  2d98a2:	f7a4 efd0 	blx	27e844 <_stack+0x1fe844>
  2d98a6:	e5cd      	b.n	2d9444 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x28>
  2d98a8:	1c28      	adds	r0, r5, #0
  2d98aa:	f15d fcbf 	bl	43722c <_ZN6glitch5video9CMaterialD1Ev>
  2d98ae:	1c28      	adds	r0, r5, #0
  2d98b0:	f7a7 fdb8 	bl	281424 <_ZdlPv>
  2d98b4:	e69d      	b.n	2d95f2 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x1d6>
  2d98b6:	1c28      	adds	r0, r5, #0
  2d98b8:	f15d fcb8 	bl	43722c <_ZN6glitch5video9CMaterialD1Ev>
  2d98bc:	1c28      	adds	r0, r5, #0
  2d98be:	f7a7 fdb1 	bl	281424 <_ZdlPv>
  2d98c2:	e6f5      	b.n	2d96b0 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x294>
  2d98c4:	683b      	ldr	r3, [r7, #0]
  2d98c6:	1c38      	adds	r0, r7, #0
  2d98c8:	2100      	movs	r1, #0
  2d98ca:	6a9b      	ldr	r3, [r3, #40]
  2d98cc:	4798      	blx	r3
  2d98ce:	6fa0      	ldr	r0, [r4, #120]
  2d98d0:	6fe1      	ldr	r1, [r4, #124]
  2d98d2:	1a09      	subs	r1, r1, r0
  2d98d4:	1109      	asrs	r1, r1, #4
  2d98d6:	2901      	cmp	r1, #1
  2d98d8:	d900      	bls.n	2d98dc <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x4c0>
  2d98da:	e65d      	b.n	2d9598 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x17c>
  2d98dc:	e65e      	b.n	2d959c <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x180>
  2d98de:	2104      	movs	r1, #4
  2d98e0:	910b      	str	r1, [sp, #44]
  2d98e2:	2101      	movs	r1, #1
  2d98e4:	e739      	b.n	2d975a <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x33e>
  2d98e6:	2120      	movs	r1, #32
  2d98e8:	448c      	add	ip, r1
  2d98ea:	3f04      	subs	r7, #4
  2d98ec:	e7a8      	b.n	2d9840 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x424>
  2d98ee:	6811      	ldr	r1, [r2, #0]
  2d98f0:	430b      	orrs	r3, r1
  2d98f2:	6013      	str	r3, [r2, #0]
  2d98f4:	e760      	b.n	2d97b8 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x39c>
  2d98f6:	2100      	movs	r1, #0
  2d98f8:	6041      	str	r1, [r0, #4]
  2d98fa:	1d11      	adds	r1, r2, #4
  2d98fc:	6001      	str	r1, [r0, #0]
  2d98fe:	e751      	b.n	2d97a4 <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi+0x388>
  2d9900:	000032c8 	.word	0x000032c8
  2d9904:	00001220 	.word	0x00001220
