/* _ZN7Vehicle7explodeEbb
 * Vehicle::explode(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52568
 * Address: 0x0034f421  Size: 0x394
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52568
 * Status: analysis listing
 */

0034f420 <_ZN7Vehicle7explodeEbb>:
  34f420:	b5f0      	push	{r4, r5, r6, r7, lr}
  34f422:	4657      	mov	r7, sl
  34f424:	464e      	mov	r6, r9
  34f426:	4645      	mov	r5, r8
  34f428:	b4e0      	push	{r5, r6, r7}
  34f42a:	23e1      	movs	r3, #225
  34f42c:	009b      	lsls	r3, r3, #2
  34f42e:	4dd4      	ldr	r5, [pc, #848]	(34f780 <_ZN7Vehicle7explodeEbb+0x360>)
  34f430:	5cc3      	ldrb	r3, [r0, r3]
  34f432:	b096      	sub	sp, #88
  34f434:	447d      	add	r5, pc
  34f436:	1c04      	adds	r4, r0, #0
  34f438:	4689      	mov	r9, r1
  34f43a:	1c17      	adds	r7, r2, #0
  34f43c:	2b00      	cmp	r3, #0
  34f43e:	d000      	beq.n	34f442 <_ZN7Vehicle7explodeEbb+0x22>
  34f440:	e0eb      	b.n	34f61a <_ZN7Vehicle7explodeEbb+0x1fa>
  34f442:	26a0      	movs	r6, #160
  34f444:	00b6      	lsls	r6, r6, #2
  34f446:	5980      	ldr	r0, [r0, r6]
  34f448:	2800      	cmp	r0, #0
  34f44a:	d006      	beq.n	34f45a <_ZN7Vehicle7explodeEbb+0x3a>
  34f44c:	f7bd f810 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  34f450:	2800      	cmp	r0, #0
  34f452:	d002      	beq.n	34f45a <_ZN7Vehicle7explodeEbb+0x3a>
  34f454:	59a0      	ldr	r0, [r4, r6]
  34f456:	f7c5 fee5 	bl	315224 <_ZN9Character15reparentToWorldEv>
  34f45a:	23e1      	movs	r3, #225
  34f45c:	009b      	lsls	r3, r3, #2
  34f45e:	2201      	movs	r2, #1
  34f460:	54e2      	strb	r2, [r4, r3]
  34f462:	23f2      	movs	r3, #242
  34f464:	009b      	lsls	r3, r3, #2
  34f466:	58e3      	ldr	r3, [r4, r3]
  34f468:	2b00      	cmp	r3, #0
  34f46a:	d100      	bne.n	34f46e <_ZN7Vehicle7explodeEbb+0x4e>
  34f46c:	e15a      	b.n	34f724 <_ZN7Vehicle7explodeEbb+0x304>
  34f46e:	23b2      	movs	r3, #178
  34f470:	005b      	lsls	r3, r3, #1
  34f472:	58e3      	ldr	r3, [r4, r3]
  34f474:	2b00      	cmp	r3, #0
  34f476:	d007      	beq.n	34f488 <_ZN7Vehicle7explodeEbb+0x68>
  34f478:	1c20      	adds	r0, r4, #0
  34f47a:	2101      	movs	r1, #1
  34f47c:	f7f8 ff88 	bl	348390 <_ZN7Vehicle14enableSkinningEb>
  34f480:	1c20      	adds	r0, r4, #0
  34f482:	2101      	movs	r1, #1
  34f484:	f7f6 fe9e 	bl	3461c4 <_ZN7Vehicle14toggleInteriorEb>
  34f488:	6920      	ldr	r0, [r4, #16]
  34f48a:	23f1      	movs	r3, #241
  34f48c:	009b      	lsls	r3, r3, #2
  34f48e:	6802      	ldr	r2, [r0, #0]
  34f490:	26f2      	movs	r6, #242
  34f492:	58e1      	ldr	r1, [r4, r3]
  34f494:	00b6      	lsls	r6, r6, #2
  34f496:	6ed3      	ldr	r3, [r2, #108]
  34f498:	4798      	blx	r3
  34f49a:	59a0      	ldr	r0, [r4, r6]
  34f49c:	2100      	movs	r1, #0
  34f49e:	6803      	ldr	r3, [r0, #0]
  34f4a0:	691b      	ldr	r3, [r3, #16]
  34f4a2:	4798      	blx	r3
  34f4a4:	59a0      	ldr	r0, [r4, r6]
  34f4a6:	2100      	movs	r1, #0
  34f4a8:	6803      	ldr	r3, [r0, #0]
  34f4aa:	6c1b      	ldr	r3, [r3, #64]
  34f4ac:	4798      	blx	r3
  34f4ae:	2f00      	cmp	r7, #0
  34f4b0:	d000      	beq.n	34f4b4 <_ZN7Vehicle7explodeEbb+0x94>
  34f4b2:	e0b8      	b.n	34f626 <_ZN7Vehicle7explodeEbb+0x206>
  34f4b4:	59a0      	ldr	r0, [r4, r6]
  34f4b6:	6803      	ldr	r3, [r0, #0]
  34f4b8:	6941      	ldr	r1, [r0, #20]
  34f4ba:	68db      	ldr	r3, [r3, #12]
  34f4bc:	4798      	blx	r3
  34f4be:	4ab1      	ldr	r2, [pc, #708]	(34f784 <_ZN7Vehicle7explodeEbb+0x364>)
  34f4c0:	23f2      	movs	r3, #242
  34f4c2:	009b      	lsls	r3, r3, #2
  34f4c4:	58e3      	ldr	r3, [r4, r3]
  34f4c6:	58aa      	ldr	r2, [r5, r2]
  34f4c8:	60dc      	str	r4, [r3, #12]
  34f4ca:	609a      	str	r2, [r3, #8]
  34f4cc:	26e3      	movs	r6, #227
  34f4ce:	00b6      	lsls	r6, r6, #2
  34f4d0:	59a0      	ldr	r0, [r4, r6]
  34f4d2:	2800      	cmp	r0, #0
  34f4d4:	d008      	beq.n	34f4e8 <_ZN7Vehicle7explodeEbb+0xc8>
  34f4d6:	21fe      	movs	r1, #254
  34f4d8:	0589      	lsls	r1, r1, #22
  34f4da:	f78a ff3b 	bl	2da354 <_ZN16CCarMorphingMesh14addFrontWeightEf>
  34f4de:	21fe      	movs	r1, #254
  34f4e0:	59a0      	ldr	r0, [r4, r6]
  34f4e2:	0589      	lsls	r1, r1, #22
  34f4e4:	f78a ff44 	bl	2da370 <_ZN16CCarMorphingMesh13addBackWeightEf>
  34f4e8:	23e4      	movs	r3, #228
  34f4ea:	005b      	lsls	r3, r3, #1
  34f4ec:	5ce6      	ldrb	r6, [r4, r3]
  34f4ee:	2e00      	cmp	r6, #0
  34f4f0:	d115      	bne.n	34f51e <_ZN7Vehicle7explodeEbb+0xfe>
  34f4f2:	23e7      	movs	r3, #231
  34f4f4:	009b      	lsls	r3, r3, #2
  34f4f6:	58e0      	ldr	r0, [r4, r3]
  34f4f8:	f72f ec4a 	blx	27ed90 <_stack+0x1fed90>
  34f4fc:	23e6      	movs	r3, #230
  34f4fe:	009b      	lsls	r3, r3, #2
  34f500:	4680      	mov	r8, r0
  34f502:	58e0      	ldr	r0, [r4, r3]
  34f504:	f72f ec44 	blx	27ed90 <_stack+0x1fed90>
  34f508:	1c01      	adds	r1, r0, #0
  34f50a:	4640      	mov	r0, r8
  34f50c:	f72f edd2 	blx	27f0b4 <_stack+0x1ff0b4>
  34f510:	21fc      	movs	r1, #252
  34f512:	0589      	lsls	r1, r1, #22
  34f514:	f72f eb64 	blx	27ebe0 <_stack+0x1febe0>
  34f518:	2800      	cmp	r0, #0
  34f51a:	d000      	beq.n	34f51e <_ZN7Vehicle7explodeEbb+0xfe>
  34f51c:	e089      	b.n	34f632 <_ZN7Vehicle7explodeEbb+0x212>
  34f51e:	4a9a      	ldr	r2, [pc, #616]	(34f788 <_ZN7Vehicle7explodeEbb+0x368>)
  34f520:	23e7      	movs	r3, #231
  34f522:	009b      	lsls	r3, r3, #2
  34f524:	58ae      	ldr	r6, [r5, r2]
  34f526:	2100      	movs	r1, #0
  34f528:	50e1      	str	r1, [r4, r3]
  34f52a:	6830      	ldr	r0, [r6, #0]
  34f52c:	468a      	mov	sl, r1
  34f52e:	4690      	mov	r8, r2
  34f530:	6803      	ldr	r3, [r0, #0]
  34f532:	6c5b      	ldr	r3, [r3, #68]
  34f534:	4798      	blx	r3
  34f536:	4284      	cmp	r4, r0
  34f538:	d100      	bne.n	34f53c <_ZN7Vehicle7explodeEbb+0x11c>
  34f53a:	e0ca      	b.n	34f6d2 <_ZN7Vehicle7explodeEbb+0x2b2>
  34f53c:	464a      	mov	r2, r9
  34f53e:	2a00      	cmp	r2, #0
  34f540:	d000      	beq.n	34f544 <_ZN7Vehicle7explodeEbb+0x124>
  34f542:	e0b6      	b.n	34f6b2 <_ZN7Vehicle7explodeEbb+0x292>
  34f544:	2f00      	cmp	r7, #0
  34f546:	d000      	beq.n	34f54a <_ZN7Vehicle7explodeEbb+0x12a>
  34f548:	e0a3      	b.n	34f692 <_ZN7Vehicle7explodeEbb+0x272>
  34f54a:	6823      	ldr	r3, [r4, #0]
  34f54c:	ae06      	add	r6, sp, #24
  34f54e:	1c30      	adds	r0, r6, #0
  34f550:	6ddb      	ldr	r3, [r3, #92]
  34f552:	1c21      	adds	r1, r4, #0
  34f554:	4798      	blx	r3
  34f556:	23c8      	movs	r3, #200
  34f558:	009b      	lsls	r3, r3, #2
  34f55a:	9300      	str	r3, [sp, #0]
  34f55c:	2300      	movs	r3, #0
  34f55e:	9301      	str	r3, [sp, #4]
  34f560:	1c32      	adds	r2, r6, #0
  34f562:	4b8a      	ldr	r3, [pc, #552]	(34f78c <_ZN7Vehicle7explodeEbb+0x36c>)
  34f564:	1c20      	adds	r0, r4, #0
  34f566:	1c21      	adds	r1, r4, #0
  34f568:	f774 f8e8 	bl	2c373c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib>
  34f56c:	23a0      	movs	r3, #160
  34f56e:	009b      	lsls	r3, r3, #2
  34f570:	58e6      	ldr	r6, [r4, r3]
  34f572:	2e00      	cmp	r6, #0
  34f574:	d01c      	beq.n	34f5b0 <_ZN7Vehicle7explodeEbb+0x190>
  34f576:	4641      	mov	r1, r8
  34f578:	586b      	ldr	r3, [r5, r1]
  34f57a:	681b      	ldr	r3, [r3, #0]
  34f57c:	2b00      	cmp	r3, #0
  34f57e:	d002      	beq.n	34f586 <_ZN7Vehicle7explodeEbb+0x166>
  34f580:	3304      	adds	r3, #4
  34f582:	429e      	cmp	r6, r3
  34f584:	d014      	beq.n	34f5b0 <_ZN7Vehicle7explodeEbb+0x190>
  34f586:	23af      	movs	r3, #175
  34f588:	00db      	lsls	r3, r3, #3
  34f58a:	2200      	movs	r2, #0
  34f58c:	50f2      	str	r2, [r6, r3]
  34f58e:	6832      	ldr	r2, [r6, #0]
  34f590:	23f4      	movs	r3, #244
  34f592:	1c30      	adds	r0, r6, #0
  34f594:	58d3      	ldr	r3, [r2, r3]
  34f596:	2101      	movs	r1, #1
  34f598:	2201      	movs	r2, #1
  34f59a:	4798      	blx	r3
  34f59c:	69f3      	ldr	r3, [r6, #28]
  34f59e:	2b00      	cmp	r3, #0
  34f5a0:	d100      	bne.n	34f5a4 <_ZN7Vehicle7explodeEbb+0x184>
  34f5a2:	e0c3      	b.n	34f72c <_ZN7Vehicle7explodeEbb+0x30c>
  34f5a4:	1c20      	adds	r0, r4, #0
  34f5a6:	f74e ffb9 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  34f5aa:	2800      	cmp	r0, #0
  34f5ac:	d000      	beq.n	34f5b0 <_ZN7Vehicle7explodeEbb+0x190>
  34f5ae:	e0b2      	b.n	34f716 <_ZN7Vehicle7explodeEbb+0x2f6>
  34f5b0:	6822      	ldr	r2, [r4, #0]
  34f5b2:	23f4      	movs	r3, #244
  34f5b4:	1c20      	adds	r0, r4, #0
  34f5b6:	58d3      	ldr	r3, [r2, r3]
  34f5b8:	4798      	blx	r3
  34f5ba:	6822      	ldr	r2, [r4, #0]
  34f5bc:	23a4      	movs	r3, #164
  34f5be:	1c20      	adds	r0, r4, #0
  34f5c0:	58d3      	ldr	r3, [r2, r3]
  34f5c2:	4798      	blx	r3
  34f5c4:	4b72      	ldr	r3, [pc, #456]	(34f790 <_ZN7Vehicle7explodeEbb+0x370>)
  34f5c6:	a903      	add	r1, sp, #12
  34f5c8:	608c      	str	r4, [r1, #8]
  34f5ca:	58eb      	ldr	r3, [r5, r3]
  34f5cc:	6818      	ldr	r0, [r3, #0]
  34f5ce:	2315      	movs	r3, #21
  34f5d0:	604b      	str	r3, [r1, #4]
  34f5d2:	4b70      	ldr	r3, [pc, #448]	(34f794 <_ZN7Vehicle7explodeEbb+0x374>)
  34f5d4:	58eb      	ldr	r3, [r5, r3]
  34f5d6:	3308      	adds	r3, #8
  34f5d8:	9303      	str	r3, [sp, #12]
  34f5da:	f021 fd0f 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  34f5de:	4b6e      	ldr	r3, [pc, #440]	(34f798 <_ZN7Vehicle7explodeEbb+0x378>)
  34f5e0:	1c20      	adds	r0, r4, #0
  34f5e2:	58eb      	ldr	r3, [r5, r3]
  34f5e4:	3308      	adds	r3, #8
  34f5e6:	9303      	str	r3, [sp, #12]
  34f5e8:	f7fc fe46 	bl	34c278 <_ZN7Vehicle9stopSirenEv>
  34f5ec:	4b6b      	ldr	r3, [pc, #428]	(34f79c <_ZN7Vehicle7explodeEbb+0x37c>)
  34f5ee:	2201      	movs	r2, #1
  34f5f0:	2101      	movs	r1, #1
  34f5f2:	54e2      	strb	r2, [r4, r3]
  34f5f4:	1c20      	adds	r0, r4, #0
  34f5f6:	4249      	negs	r1, r1
  34f5f8:	f752 fb6a 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  34f5fc:	2201      	movs	r2, #1
  34f5fe:	1c20      	adds	r0, r4, #0
  34f600:	2100      	movs	r1, #0
  34f602:	f767 f99b 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  34f606:	4b66      	ldr	r3, [pc, #408]	(34f7a0 <_ZN7Vehicle7explodeEbb+0x380>)
  34f608:	1c21      	adds	r1, r4, #0
  34f60a:	58eb      	ldr	r3, [r5, r3]
  34f60c:	6818      	ldr	r0, [r3, #0]
  34f60e:	f77d ff7f 	bl	2cd510 <_ZN18AchievementManager22recordDestroyedVehicleERK7Vehicle>
  34f612:	23a0      	movs	r3, #160
  34f614:	009b      	lsls	r3, r3, #2
  34f616:	2200      	movs	r2, #0
  34f618:	50e2      	str	r2, [r4, r3]
  34f61a:	b016      	add	sp, #88
  34f61c:	bc1c      	pop	{r2, r3, r4}
  34f61e:	4690      	mov	r8, r2
  34f620:	4699      	mov	r9, r3
  34f622:	46a2      	mov	sl, r4
  34f624:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34f626:	59a0      	ldr	r0, [r4, r6]
  34f628:	6803      	ldr	r3, [r0, #0]
  34f62a:	6901      	ldr	r1, [r0, #16]
  34f62c:	68db      	ldr	r3, [r3, #12]
  34f62e:	4798      	blx	r3
  34f630:	e745      	b.n	34f4be <_ZN7Vehicle7explodeEbb+0x9e>
  34f632:	23e2      	movs	r3, #226
  34f634:	a915      	add	r1, sp, #84
  34f636:	005b      	lsls	r3, r3, #1
  34f638:	4688      	mov	r8, r1
  34f63a:	58e1      	ldr	r1, [r4, r3]
  34f63c:	9615      	str	r6, [sp, #84]
  34f63e:	2900      	cmp	r1, #0
  34f640:	d100      	bne.n	34f644 <_ZN7Vehicle7explodeEbb+0x224>
  34f642:	e084      	b.n	34f74e <_ZN7Vehicle7explodeEbb+0x32e>
  34f644:	680a      	ldr	r2, [r1, #0]
  34f646:	ae14      	add	r6, sp, #80
  34f648:	2384      	movs	r3, #132
  34f64a:	58d3      	ldr	r3, [r2, r3]
  34f64c:	1c30      	adds	r0, r6, #0
  34f64e:	2200      	movs	r2, #0
  34f650:	4798      	blx	r3
  34f652:	9b14      	ldr	r3, [sp, #80]
  34f654:	2200      	movs	r2, #0
  34f656:	9312      	str	r3, [sp, #72]
  34f658:	2b00      	cmp	r3, #0
  34f65a:	d003      	beq.n	34f664 <_ZN7Vehicle7explodeEbb+0x244>
  34f65c:	681a      	ldr	r2, [r3, #0]
  34f65e:	3201      	adds	r2, #1
  34f660:	601a      	str	r2, [r3, #0]
  34f662:	9a12      	ldr	r2, [sp, #72]
  34f664:	9b15      	ldr	r3, [sp, #84]
  34f666:	a812      	add	r0, sp, #72
  34f668:	9215      	str	r2, [sp, #84]
  34f66a:	9312      	str	r3, [sp, #72]
  34f66c:	f734 faaa 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34f670:	1c30      	adds	r0, r6, #0
  34f672:	f734 faa7 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34f676:	22e0      	movs	r2, #224
  34f678:	0052      	lsls	r2, r2, #1
  34f67a:	18a1      	adds	r1, r4, r2
  34f67c:	4640      	mov	r0, r8
  34f67e:	f741 f9db 	bl	290a38 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE>
  34f682:	23e4      	movs	r3, #228
  34f684:	005b      	lsls	r3, r3, #1
  34f686:	2201      	movs	r2, #1
  34f688:	54e2      	strb	r2, [r4, r3]
  34f68a:	4640      	mov	r0, r8
  34f68c:	f734 fa9a 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34f690:	e745      	b.n	34f51e <_ZN7Vehicle7explodeEbb+0xfe>
  34f692:	6823      	ldr	r3, [r4, #0]
  34f694:	ae0c      	add	r6, sp, #48
  34f696:	1c30      	adds	r0, r6, #0
  34f698:	1c21      	adds	r1, r4, #0
  34f69a:	6ddb      	ldr	r3, [r3, #92]
  34f69c:	4798      	blx	r3
  34f69e:	4b41      	ldr	r3, [pc, #260]	(34f7a4 <_ZN7Vehicle7explodeEbb+0x384>)
  34f6a0:	aa09      	add	r2, sp, #36
  34f6a2:	2000      	movs	r0, #0
  34f6a4:	6053      	str	r3, [r2, #4]
  34f6a6:	6093      	str	r3, [r2, #8]
  34f6a8:	1c31      	adds	r1, r6, #0
  34f6aa:	9309      	str	r3, [sp, #36]
  34f6ac:	f774 fa68 	bl	2c3b80 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_>
  34f6b0:	e74b      	b.n	34f54a <_ZN7Vehicle7explodeEbb+0x12a>
  34f6b2:	f7b9 fb69 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  34f6b6:	f7b7 fb4f 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  34f6ba:	1e06      	subs	r6, r0, #0
  34f6bc:	d018      	beq.n	34f6f0 <_ZN7Vehicle7explodeEbb+0x2d0>
  34f6be:	f735 fc6d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34f6c2:	218f      	movs	r1, #143
  34f6c4:	2300      	movs	r3, #0
  34f6c6:	0049      	lsls	r1, r1, #1
  34f6c8:	2200      	movs	r2, #0
  34f6ca:	9300      	str	r3, [sp, #0]
  34f6cc:	f01f f92e 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  34f6d0:	e738      	b.n	34f544 <_ZN7Vehicle7explodeEbb+0x124>
  34f6d2:	6832      	ldr	r2, [r6, #0]
  34f6d4:	4b34      	ldr	r3, [pc, #208]	(34f7a8 <_ZN7Vehicle7explodeEbb+0x388>)
  34f6d6:	4651      	mov	r1, sl
  34f6d8:	50d1      	str	r1, [r2, r3]
  34f6da:	6831      	ldr	r1, [r6, #0]
  34f6dc:	23b1      	movs	r3, #177
  34f6de:	00db      	lsls	r3, r3, #3
  34f6e0:	58c8      	ldr	r0, [r1, r3]
  34f6e2:	2280      	movs	r2, #128
  34f6e4:	01d2      	lsls	r2, r2, #7
  34f6e6:	4302      	orrs	r2, r0
  34f6e8:	4830      	ldr	r0, [pc, #192]	(34f7ac <_ZN7Vehicle7explodeEbb+0x38c>)
  34f6ea:	4002      	ands	r2, r0
  34f6ec:	50ca      	str	r2, [r1, r3]
  34f6ee:	e725      	b.n	34f53c <_ZN7Vehicle7explodeEbb+0x11c>
  34f6f0:	f735 fc54 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34f6f4:	ab0f      	add	r3, sp, #60
  34f6f6:	469a      	mov	sl, r3
  34f6f8:	6823      	ldr	r3, [r4, #0]
  34f6fa:	4681      	mov	r9, r0
  34f6fc:	1c21      	adds	r1, r4, #0
  34f6fe:	4650      	mov	r0, sl
  34f700:	6ddb      	ldr	r3, [r3, #92]
  34f702:	4798      	blx	r3
  34f704:	218f      	movs	r1, #143
  34f706:	4648      	mov	r0, r9
  34f708:	0049      	lsls	r1, r1, #1
  34f70a:	4652      	mov	r2, sl
  34f70c:	2300      	movs	r3, #0
  34f70e:	9600      	str	r6, [sp, #0]
  34f710:	f01f f90c 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  34f714:	e716      	b.n	34f544 <_ZN7Vehicle7explodeEbb+0x124>
  34f716:	6832      	ldr	r2, [r6, #0]
  34f718:	23b0      	movs	r3, #176
  34f71a:	005b      	lsls	r3, r3, #1
  34f71c:	58d3      	ldr	r3, [r2, r3]
  34f71e:	1c30      	adds	r0, r6, #0
  34f720:	4798      	blx	r3
  34f722:	e745      	b.n	34f5b0 <_ZN7Vehicle7explodeEbb+0x190>
  34f724:	1c20      	adds	r0, r4, #0
  34f726:	f7f8 fbb7 	bl	347e98 <_ZN7Vehicle13postExplosionEv>
  34f72a:	e6cf      	b.n	34f4cc <_ZN7Vehicle7explodeEbb+0xac>
  34f72c:	1c30      	adds	r0, r6, #0
  34f72e:	f74e ff33 	bl	29e598 <_ZN17GameObjectManager5isCopEPK9Character>
  34f732:	2800      	cmp	r0, #0
  34f734:	d01d      	beq.n	34f772 <_ZN7Vehicle7explodeEbb+0x352>
  34f736:	f738 ff71 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  34f73a:	2109      	movs	r1, #9
  34f73c:	f77a fc30 	bl	2c9fa0 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  34f740:	4b1b      	ldr	r3, [pc, #108]	(34f7b0 <_ZN7Vehicle7explodeEbb+0x390>)
  34f742:	1c31      	adds	r1, r6, #0
  34f744:	58eb      	ldr	r3, [r5, r3]
  34f746:	6818      	ldr	r0, [r3, #0]
  34f748:	f74e f918 	bl	29d97c <_ZN17GameObjectManager7despawnEP11LevelObject>
  34f74c:	e730      	b.n	34f5b0 <_ZN7Vehicle7explodeEbb+0x190>
  34f74e:	239e      	movs	r3, #158
  34f750:	009b      	lsls	r3, r3, #2
  34f752:	58e1      	ldr	r1, [r4, r3]
  34f754:	ae13      	add	r6, sp, #76
  34f756:	2384      	movs	r3, #132
  34f758:	680a      	ldr	r2, [r1, #0]
  34f75a:	1c30      	adds	r0, r6, #0
  34f75c:	58d3      	ldr	r3, [r2, r3]
  34f75e:	2200      	movs	r2, #0
  34f760:	4798      	blx	r3
  34f762:	4640      	mov	r0, r8
  34f764:	1c31      	adds	r1, r6, #0
  34f766:	f7f7 fa21 	bl	346bac <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEEaSERKS4_>
  34f76a:	1c30      	adds	r0, r6, #0
  34f76c:	f734 fa2a 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34f770:	e781      	b.n	34f676 <_ZN7Vehicle7explodeEbb+0x256>
  34f772:	f738 ff53 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  34f776:	2108      	movs	r1, #8
  34f778:	f77a fc12 	bl	2c9fa0 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  34f77c:	e7e0      	b.n	34f740 <_ZN7Vehicle7explodeEbb+0x320>
  34f77e:	46c0      	nop			(mov r8, r8)
  34f780:	00324750 	.word	0x00324750
  34f784:	000019e8 	.word	0x000019e8
  34f788:	00002844 	.word	0x00002844
  34f78c:	442f0000 	.word	0x442f0000
  34f790:	00000504 	.word	0x00000504
  34f794:	000034c0 	.word	0x000034c0
  34f798:	0000092c 	.word	0x0000092c
  34f79c:	000001c9 	.word	0x000001c9
  34f7a0:	00000950 	.word	0x00000950
  34f7a4:	42480000 	.word	0x42480000
  34f7a8:	0000057c 	.word	0x0000057c
  34f7ac:	ffffdfff 	.word	0xffffdfff
  34f7b0:	000021ac 	.word	0x000021ac
