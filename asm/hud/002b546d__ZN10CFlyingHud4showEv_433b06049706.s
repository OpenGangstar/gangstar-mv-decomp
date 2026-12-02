/* _ZN10CFlyingHud4showEv
 * CFlyingHud::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48026
 * Address: 0x002b546d  Size: 0x254
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CFlyingHud
 * Source file candidate: CFlyingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48026
 * Status: analysis listing
 */

002b546c <_ZN10CFlyingHud4showEv>:
  2b546c:	b570      	push	{r4, r5, r6, lr}
  2b546e:	4d91      	ldr	r5, [pc, #580]	(2b56b4 <_ZN10CFlyingHud4showEv+0x248>)
  2b5470:	6883      	ldr	r3, [r0, #8]
  2b5472:	2201      	movs	r2, #1
  2b5474:	447d      	add	r5, pc
  2b5476:	1c04      	adds	r4, r0, #0
  2b5478:	7102      	strb	r2, [r0, #4]
  2b547a:	4213      	tst	r3, r2
  2b547c:	d000      	beq.n	2b5480 <_ZN10CFlyingHud4showEv+0x14>
  2b547e:	e10a      	b.n	2b5696 <_ZN10CFlyingHud4showEv+0x22a>
  2b5480:	079a      	lsls	r2, r3, #30
  2b5482:	d500      	bpl.n	2b5486 <_ZN10CFlyingHud4showEv+0x1a>
  2b5484:	e100      	b.n	2b5688 <_ZN10CFlyingHud4showEv+0x21c>
  2b5486:	075a      	lsls	r2, r3, #29
  2b5488:	d500      	bpl.n	2b548c <_ZN10CFlyingHud4showEv+0x20>
  2b548a:	e0f1      	b.n	2b5670 <_ZN10CFlyingHud4showEv+0x204>
  2b548c:	071a      	lsls	r2, r3, #28
  2b548e:	d500      	bpl.n	2b5492 <_ZN10CFlyingHud4showEv+0x26>
  2b5490:	e0e2      	b.n	2b5658 <_ZN10CFlyingHud4showEv+0x1ec>
  2b5492:	045a      	lsls	r2, r3, #17
  2b5494:	d500      	bpl.n	2b5498 <_ZN10CFlyingHud4showEv+0x2c>
  2b5496:	e0d8      	b.n	2b564a <_ZN10CFlyingHud4showEv+0x1de>
  2b5498:	041a      	lsls	r2, r3, #16
  2b549a:	d500      	bpl.n	2b549e <_ZN10CFlyingHud4showEv+0x32>
  2b549c:	e0ce      	b.n	2b563c <_ZN10CFlyingHud4showEv+0x1d0>
  2b549e:	035a      	lsls	r2, r3, #13
  2b54a0:	d500      	bpl.n	2b54a4 <_ZN10CFlyingHud4showEv+0x38>
  2b54a2:	e0c4      	b.n	2b562e <_ZN10CFlyingHud4showEv+0x1c2>
  2b54a4:	031a      	lsls	r2, r3, #12
  2b54a6:	d500      	bpl.n	2b54aa <_ZN10CFlyingHud4showEv+0x3e>
  2b54a8:	e0ba      	b.n	2b5620 <_ZN10CFlyingHud4showEv+0x1b4>
  2b54aa:	03da      	lsls	r2, r3, #15
  2b54ac:	d500      	bpl.n	2b54b0 <_ZN10CFlyingHud4showEv+0x44>
  2b54ae:	e0b0      	b.n	2b5612 <_ZN10CFlyingHud4showEv+0x1a6>
  2b54b0:	039a      	lsls	r2, r3, #14
  2b54b2:	d500      	bpl.n	2b54b6 <_ZN10CFlyingHud4showEv+0x4a>
  2b54b4:	e0a6      	b.n	2b5604 <_ZN10CFlyingHud4showEv+0x198>
  2b54b6:	02da      	lsls	r2, r3, #11
  2b54b8:	d500      	bpl.n	2b54bc <_ZN10CFlyingHud4showEv+0x50>
  2b54ba:	e09c      	b.n	2b55f6 <_ZN10CFlyingHud4showEv+0x18a>
  2b54bc:	029a      	lsls	r2, r3, #10
  2b54be:	d500      	bpl.n	2b54c2 <_ZN10CFlyingHud4showEv+0x56>
  2b54c0:	e092      	b.n	2b55e8 <_ZN10CFlyingHud4showEv+0x17c>
  2b54c2:	061a      	lsls	r2, r3, #24
  2b54c4:	d500      	bpl.n	2b54c8 <_ZN10CFlyingHud4showEv+0x5c>
  2b54c6:	e087      	b.n	2b55d8 <_ZN10CFlyingHud4showEv+0x16c>
  2b54c8:	05da      	lsls	r2, r3, #23
  2b54ca:	d500      	bpl.n	2b54ce <_ZN10CFlyingHud4showEv+0x62>
  2b54cc:	e07c      	b.n	2b55c8 <_ZN10CFlyingHud4showEv+0x15c>
  2b54ce:	04da      	lsls	r2, r3, #19
  2b54d0:	d500      	bpl.n	2b54d4 <_ZN10CFlyingHud4showEv+0x68>
  2b54d2:	e071      	b.n	2b55b8 <_ZN10CFlyingHud4showEv+0x14c>
  2b54d4:	055a      	lsls	r2, r3, #21
  2b54d6:	d467      	bmi.n	2b55a8 <_ZN10CFlyingHud4showEv+0x13c>
  2b54d8:	009a      	lsls	r2, r3, #2
  2b54da:	d45d      	bmi.n	2b5598 <_ZN10CFlyingHud4showEv+0x12c>
  2b54dc:	011a      	lsls	r2, r3, #4
  2b54de:	d453      	bmi.n	2b5588 <_ZN10CFlyingHud4showEv+0x11c>
  2b54e0:	049a      	lsls	r2, r3, #18
  2b54e2:	d449      	bmi.n	2b5578 <_ZN10CFlyingHud4showEv+0x10c>
  2b54e4:	01da      	lsls	r2, r3, #7
  2b54e6:	d43b      	bmi.n	2b5560 <_ZN10CFlyingHud4showEv+0xf4>
  2b54e8:	019a      	lsls	r2, r3, #6
  2b54ea:	d431      	bmi.n	2b5550 <_ZN10CFlyingHud4showEv+0xe4>
  2b54ec:	00da      	lsls	r2, r3, #3
  2b54ee:	d427      	bmi.n	2b5540 <_ZN10CFlyingHud4showEv+0xd4>
  2b54f0:	06da      	lsls	r2, r3, #27
  2b54f2:	d40c      	bmi.n	2b550e <_ZN10CFlyingHud4showEv+0xa2>
  2b54f4:	021a      	lsls	r2, r3, #8
  2b54f6:	d509      	bpl.n	2b550c <_ZN10CFlyingHud4showEv+0xa0>
  2b54f8:	2001      	movs	r0, #1
  2b54fa:	f7ff fd0d 	bl	2b4f18 <_Z21activateAccelerometerb>
  2b54fe:	f7cc ff83 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b5502:	4b6d      	ldr	r3, [pc, #436]	(2b56b8 <_ZN10CFlyingHud4showEv+0x24c>)
  2b5504:	58c3      	ldr	r3, [r0, r3]
  2b5506:	6898      	ldr	r0, [r3, #8]
  2b5508:	f00c f8f2 	bl	2c16f0 <_ZN21DrivingControlHandler19enableAccelerometerEv>
  2b550c:	bd70      	pop	{r4, r5, r6, pc}
  2b550e:	4b6b      	ldr	r3, [pc, #428]	(2b56bc <_ZN10CFlyingHud4showEv+0x250>)
  2b5510:	58ed      	ldr	r5, [r5, r3]
  2b5512:	6828      	ldr	r0, [r5, #0]
  2b5514:	6803      	ldr	r3, [r0, #0]
  2b5516:	6c5b      	ldr	r3, [r3, #68]
  2b5518:	4798      	blx	r3
  2b551a:	2800      	cmp	r0, #0
  2b551c:	d00e      	beq.n	2b553c <_ZN10CFlyingHud4showEv+0xd0>
  2b551e:	6828      	ldr	r0, [r5, #0]
  2b5520:	6803      	ldr	r3, [r0, #0]
  2b5522:	6c5b      	ldr	r3, [r3, #68]
  2b5524:	4798      	blx	r3
  2b5526:	f7ec fbbb 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  2b552a:	284a      	cmp	r0, #74
  2b552c:	d100      	bne.n	2b5530 <_ZN10CFlyingHud4showEv+0xc4>
  2b552e:	e0b9      	b.n	2b56a4 <_ZN10CFlyingHud4showEv+0x238>
  2b5530:	28f2      	cmp	r0, #242
  2b5532:	d100      	bne.n	2b5536 <_ZN10CFlyingHud4showEv+0xca>
  2b5534:	e0b6      	b.n	2b56a4 <_ZN10CFlyingHud4showEv+0x238>
  2b5536:	2805      	cmp	r0, #5
  2b5538:	d100      	bne.n	2b553c <_ZN10CFlyingHud4showEv+0xd0>
  2b553a:	e0b3      	b.n	2b56a4 <_ZN10CFlyingHud4showEv+0x238>
  2b553c:	68a3      	ldr	r3, [r4, #8]
  2b553e:	e7d9      	b.n	2b54f4 <_ZN10CFlyingHud4showEv+0x88>
  2b5540:	6922      	ldr	r2, [r4, #16]
  2b5542:	23c0      	movs	r3, #192
  2b5544:	58d0      	ldr	r0, [r2, r3]
  2b5546:	6803      	ldr	r3, [r0, #0]
  2b5548:	691b      	ldr	r3, [r3, #16]
  2b554a:	4798      	blx	r3
  2b554c:	68a3      	ldr	r3, [r4, #8]
  2b554e:	e7cf      	b.n	2b54f0 <_ZN10CFlyingHud4showEv+0x84>
  2b5550:	6922      	ldr	r2, [r4, #16]
  2b5552:	23b0      	movs	r3, #176
  2b5554:	58d0      	ldr	r0, [r2, r3]
  2b5556:	6803      	ldr	r3, [r0, #0]
  2b5558:	691b      	ldr	r3, [r3, #16]
  2b555a:	4798      	blx	r3
  2b555c:	68a3      	ldr	r3, [r4, #8]
  2b555e:	e7c5      	b.n	2b54ec <_ZN10CFlyingHud4showEv+0x80>
  2b5560:	6923      	ldr	r3, [r4, #16]
  2b5562:	6f58      	ldr	r0, [r3, #116]
  2b5564:	6803      	ldr	r3, [r0, #0]
  2b5566:	691b      	ldr	r3, [r3, #16]
  2b5568:	4798      	blx	r3
  2b556a:	6923      	ldr	r3, [r4, #16]
  2b556c:	6f98      	ldr	r0, [r3, #120]
  2b556e:	6803      	ldr	r3, [r0, #0]
  2b5570:	691b      	ldr	r3, [r3, #16]
  2b5572:	4798      	blx	r3
  2b5574:	68a3      	ldr	r3, [r4, #8]
  2b5576:	e7b7      	b.n	2b54e8 <_ZN10CFlyingHud4showEv+0x7c>
  2b5578:	6922      	ldr	r2, [r4, #16]
  2b557a:	23b4      	movs	r3, #180
  2b557c:	58d0      	ldr	r0, [r2, r3]
  2b557e:	6803      	ldr	r3, [r0, #0]
  2b5580:	691b      	ldr	r3, [r3, #16]
  2b5582:	4798      	blx	r3
  2b5584:	68a3      	ldr	r3, [r4, #8]
  2b5586:	e7ad      	b.n	2b54e4 <_ZN10CFlyingHud4showEv+0x78>
  2b5588:	6922      	ldr	r2, [r4, #16]
  2b558a:	23a8      	movs	r3, #168
  2b558c:	58d0      	ldr	r0, [r2, r3]
  2b558e:	6803      	ldr	r3, [r0, #0]
  2b5590:	691b      	ldr	r3, [r3, #16]
  2b5592:	4798      	blx	r3
  2b5594:	68a3      	ldr	r3, [r4, #8]
  2b5596:	e7a3      	b.n	2b54e0 <_ZN10CFlyingHud4showEv+0x74>
  2b5598:	6922      	ldr	r2, [r4, #16]
  2b559a:	23a4      	movs	r3, #164
  2b559c:	58d0      	ldr	r0, [r2, r3]
  2b559e:	6803      	ldr	r3, [r0, #0]
  2b55a0:	691b      	ldr	r3, [r3, #16]
  2b55a2:	4798      	blx	r3
  2b55a4:	68a3      	ldr	r3, [r4, #8]
  2b55a6:	e799      	b.n	2b54dc <_ZN10CFlyingHud4showEv+0x70>
  2b55a8:	6922      	ldr	r2, [r4, #16]
  2b55aa:	23a0      	movs	r3, #160
  2b55ac:	58d0      	ldr	r0, [r2, r3]
  2b55ae:	6803      	ldr	r3, [r0, #0]
  2b55b0:	691b      	ldr	r3, [r3, #16]
  2b55b2:	4798      	blx	r3
  2b55b4:	68a3      	ldr	r3, [r4, #8]
  2b55b6:	e78f      	b.n	2b54d8 <_ZN10CFlyingHud4showEv+0x6c>
  2b55b8:	6922      	ldr	r2, [r4, #16]
  2b55ba:	23bc      	movs	r3, #188
  2b55bc:	58d0      	ldr	r0, [r2, r3]
  2b55be:	6803      	ldr	r3, [r0, #0]
  2b55c0:	691b      	ldr	r3, [r3, #16]
  2b55c2:	4798      	blx	r3
  2b55c4:	68a3      	ldr	r3, [r4, #8]
  2b55c6:	e785      	b.n	2b54d4 <_ZN10CFlyingHud4showEv+0x68>
  2b55c8:	6922      	ldr	r2, [r4, #16]
  2b55ca:	23d0      	movs	r3, #208
  2b55cc:	58d0      	ldr	r0, [r2, r3]
  2b55ce:	6803      	ldr	r3, [r0, #0]
  2b55d0:	691b      	ldr	r3, [r3, #16]
  2b55d2:	4798      	blx	r3
  2b55d4:	68a3      	ldr	r3, [r4, #8]
  2b55d6:	e77a      	b.n	2b54ce <_ZN10CFlyingHud4showEv+0x62>
  2b55d8:	6922      	ldr	r2, [r4, #16]
  2b55da:	239c      	movs	r3, #156
  2b55dc:	58d0      	ldr	r0, [r2, r3]
  2b55de:	6803      	ldr	r3, [r0, #0]
  2b55e0:	691b      	ldr	r3, [r3, #16]
  2b55e2:	4798      	blx	r3
  2b55e4:	68a3      	ldr	r3, [r4, #8]
  2b55e6:	e76f      	b.n	2b54c8 <_ZN10CFlyingHud4showEv+0x5c>
  2b55e8:	6923      	ldr	r3, [r4, #16]
  2b55ea:	6e58      	ldr	r0, [r3, #100]
  2b55ec:	6803      	ldr	r3, [r0, #0]
  2b55ee:	691b      	ldr	r3, [r3, #16]
  2b55f0:	4798      	blx	r3
  2b55f2:	68a3      	ldr	r3, [r4, #8]
  2b55f4:	e765      	b.n	2b54c2 <_ZN10CFlyingHud4showEv+0x56>
  2b55f6:	6923      	ldr	r3, [r4, #16]
  2b55f8:	6e98      	ldr	r0, [r3, #104]
  2b55fa:	6803      	ldr	r3, [r0, #0]
  2b55fc:	691b      	ldr	r3, [r3, #16]
  2b55fe:	4798      	blx	r3
  2b5600:	68a3      	ldr	r3, [r4, #8]
  2b5602:	e75b      	b.n	2b54bc <_ZN10CFlyingHud4showEv+0x50>
  2b5604:	6923      	ldr	r3, [r4, #16]
  2b5606:	6dd8      	ldr	r0, [r3, #92]
  2b5608:	6803      	ldr	r3, [r0, #0]
  2b560a:	691b      	ldr	r3, [r3, #16]
  2b560c:	4798      	blx	r3
  2b560e:	68a3      	ldr	r3, [r4, #8]
  2b5610:	e751      	b.n	2b54b6 <_ZN10CFlyingHud4showEv+0x4a>
  2b5612:	6923      	ldr	r3, [r4, #16]
  2b5614:	6e18      	ldr	r0, [r3, #96]
  2b5616:	6803      	ldr	r3, [r0, #0]
  2b5618:	691b      	ldr	r3, [r3, #16]
  2b561a:	4798      	blx	r3
  2b561c:	68a3      	ldr	r3, [r4, #8]
  2b561e:	e747      	b.n	2b54b0 <_ZN10CFlyingHud4showEv+0x44>
  2b5620:	6923      	ldr	r3, [r4, #16]
  2b5622:	6d98      	ldr	r0, [r3, #88]
  2b5624:	6803      	ldr	r3, [r0, #0]
  2b5626:	691b      	ldr	r3, [r3, #16]
  2b5628:	4798      	blx	r3
  2b562a:	68a3      	ldr	r3, [r4, #8]
  2b562c:	e73d      	b.n	2b54aa <_ZN10CFlyingHud4showEv+0x3e>
  2b562e:	6923      	ldr	r3, [r4, #16]
  2b5630:	6d58      	ldr	r0, [r3, #84]
  2b5632:	6803      	ldr	r3, [r0, #0]
  2b5634:	691b      	ldr	r3, [r3, #16]
  2b5636:	4798      	blx	r3
  2b5638:	68a3      	ldr	r3, [r4, #8]
  2b563a:	e733      	b.n	2b54a4 <_ZN10CFlyingHud4showEv+0x38>
  2b563c:	6923      	ldr	r3, [r4, #16]
  2b563e:	6b18      	ldr	r0, [r3, #48]
  2b5640:	6803      	ldr	r3, [r0, #0]
  2b5642:	691b      	ldr	r3, [r3, #16]
  2b5644:	4798      	blx	r3
  2b5646:	68a3      	ldr	r3, [r4, #8]
  2b5648:	e729      	b.n	2b549e <_ZN10CFlyingHud4showEv+0x32>
  2b564a:	6923      	ldr	r3, [r4, #16]
  2b564c:	6b58      	ldr	r0, [r3, #52]
  2b564e:	6803      	ldr	r3, [r0, #0]
  2b5650:	691b      	ldr	r3, [r3, #16]
  2b5652:	4798      	blx	r3
  2b5654:	68a3      	ldr	r3, [r4, #8]
  2b5656:	e71f      	b.n	2b5498 <_ZN10CFlyingHud4showEv+0x2c>
  2b5658:	6923      	ldr	r3, [r4, #16]
  2b565a:	6c18      	ldr	r0, [r3, #64]
  2b565c:	6803      	ldr	r3, [r0, #0]
  2b565e:	691b      	ldr	r3, [r3, #16]
  2b5660:	4798      	blx	r3
  2b5662:	6923      	ldr	r3, [r4, #16]
  2b5664:	6c58      	ldr	r0, [r3, #68]
  2b5666:	6803      	ldr	r3, [r0, #0]
  2b5668:	691b      	ldr	r3, [r3, #16]
  2b566a:	4798      	blx	r3
  2b566c:	68a3      	ldr	r3, [r4, #8]
  2b566e:	e710      	b.n	2b5492 <_ZN10CFlyingHud4showEv+0x26>
  2b5670:	6923      	ldr	r3, [r4, #16]
  2b5672:	6b98      	ldr	r0, [r3, #56]
  2b5674:	6803      	ldr	r3, [r0, #0]
  2b5676:	691b      	ldr	r3, [r3, #16]
  2b5678:	4798      	blx	r3
  2b567a:	6923      	ldr	r3, [r4, #16]
  2b567c:	6bd8      	ldr	r0, [r3, #60]
  2b567e:	6803      	ldr	r3, [r0, #0]
  2b5680:	691b      	ldr	r3, [r3, #16]
  2b5682:	4798      	blx	r3
  2b5684:	68a3      	ldr	r3, [r4, #8]
  2b5686:	e701      	b.n	2b548c <_ZN10CFlyingHud4showEv+0x20>
  2b5688:	6923      	ldr	r3, [r4, #16]
  2b568a:	6ad8      	ldr	r0, [r3, #44]
  2b568c:	6803      	ldr	r3, [r0, #0]
  2b568e:	691b      	ldr	r3, [r3, #16]
  2b5690:	4798      	blx	r3
  2b5692:	68a3      	ldr	r3, [r4, #8]
  2b5694:	e6f7      	b.n	2b5486 <_ZN10CFlyingHud4showEv+0x1a>
  2b5696:	6903      	ldr	r3, [r0, #16]
  2b5698:	6a98      	ldr	r0, [r3, #40]
  2b569a:	6803      	ldr	r3, [r0, #0]
  2b569c:	691b      	ldr	r3, [r3, #16]
  2b569e:	4798      	blx	r3
  2b56a0:	68a3      	ldr	r3, [r4, #8]
  2b56a2:	e6ed      	b.n	2b5480 <_ZN10CFlyingHud4showEv+0x14>
  2b56a4:	6922      	ldr	r2, [r4, #16]
  2b56a6:	2394      	movs	r3, #148
  2b56a8:	58d0      	ldr	r0, [r2, r3]
  2b56aa:	6803      	ldr	r3, [r0, #0]
  2b56ac:	691b      	ldr	r3, [r3, #16]
  2b56ae:	4798      	blx	r3
  2b56b0:	68a3      	ldr	r3, [r4, #8]
  2b56b2:	e71f      	b.n	2b54f4 <_ZN10CFlyingHud4showEv+0x88>
  2b56b4:	003be710 	.word	0x003be710
  2b56b8:	000179e4 	.word	0x000179e4
  2b56bc:	00002844 	.word	0x00002844
