/* _ZN3Car12UpdatePhysicEf
 * Car::UpdatePhysic(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57523
 * Address: 0x0033b541  Size: 0x1b64
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57523
 * Status: analysis listing
 */

0033b540 <_ZN3Car12UpdatePhysicEf>:
  33b540:	b5f0      	push	{r4, r5, r6, r7, lr}
  33b542:	465f      	mov	r7, fp
  33b544:	4656      	mov	r6, sl
  33b546:	464d      	mov	r5, r9
  33b548:	4644      	mov	r4, r8
  33b54a:	b4f0      	push	{r4, r5, r6, r7}
  33b54c:	4aed      	ldr	r2, [pc, #948]	(33b904 <_ZN3Car12UpdatePhysicEf+0x3c4>)
  33b54e:	b0ad      	sub	sp, #180
  33b550:	9103      	str	r1, [sp, #12]
  33b552:	447a      	add	r2, pc
  33b554:	9207      	str	r2, [sp, #28]
  33b556:	2388      	movs	r3, #136
  33b558:	58c5      	ldr	r5, [r0, r3]
  33b55a:	1c04      	adds	r4, r0, #0
  33b55c:	2100      	movs	r1, #0
  33b55e:	6aeb      	ldr	r3, [r5, #44]
  33b560:	2600      	movs	r6, #0
  33b562:	1c18      	adds	r0, r3, #0
  33b564:	469a      	mov	sl, r3
  33b566:	f743 eb3c 	blx	27ebe0 <_stack+0x1febe0>
  33b56a:	2800      	cmp	r0, #0
  33b56c:	d000      	beq.n	33b570 <_ZN3Car12UpdatePhysicEf+0x30>
  33b56e:	2601      	movs	r6, #1
  33b570:	0636      	lsls	r6, r6, #24
  33b572:	0e36      	lsrs	r6, r6, #24
  33b574:	2e00      	cmp	r6, #0
  33b576:	d000      	beq.n	33b57a <_ZN3Car12UpdatePhysicEf+0x3a>
  33b578:	e35b      	b.n	33bc32 <_ZN3Car12UpdatePhysicEf+0x6f2>
  33b57a:	6f68      	ldr	r0, [r5, #116]
  33b57c:	4680      	mov	r8, r0
  33b57e:	4640      	mov	r0, r8
  33b580:	2100      	movs	r1, #0
  33b582:	2700      	movs	r7, #0
  33b584:	f743 eb2c 	blx	27ebe0 <_stack+0x1febe0>
  33b588:	2800      	cmp	r0, #0
  33b58a:	d000      	beq.n	33b58e <_ZN3Car12UpdatePhysicEf+0x4e>
  33b58c:	2701      	movs	r7, #1
  33b58e:	063f      	lsls	r7, r7, #24
  33b590:	0e3f      	lsrs	r7, r7, #24
  33b592:	2f00      	cmp	r7, #0
  33b594:	d016      	beq.n	33b5c4 <_ZN3Car12UpdatePhysicEf+0x84>
  33b596:	1c2b      	adds	r3, r5, #0
  33b598:	3390      	adds	r3, #144
  33b59a:	6ad8      	ldr	r0, [r3, #44]
  33b59c:	2100      	movs	r1, #0
  33b59e:	f743 eb20 	blx	27ebe0 <_stack+0x1febe0>
  33b5a2:	2800      	cmp	r0, #0
  33b5a4:	d00e      	beq.n	33b5c4 <_ZN3Car12UpdatePhysicEf+0x84>
  33b5a6:	4650      	mov	r0, sl
  33b5a8:	2100      	movs	r1, #0
  33b5aa:	f743 e946 	blx	27e838 <_stack+0x1fe838>
  33b5ae:	2800      	cmp	r0, #0
  33b5b0:	d008      	beq.n	33b5c4 <_ZN3Car12UpdatePhysicEf+0x84>
  33b5b2:	1c2b      	adds	r3, r5, #0
  33b5b4:	33d8      	adds	r3, #216
  33b5b6:	6ad8      	ldr	r0, [r3, #44]
  33b5b8:	2100      	movs	r1, #0
  33b5ba:	f743 e93e 	blx	27e838 <_stack+0x1fe838>
  33b5be:	2800      	cmp	r0, #0
  33b5c0:	d000      	beq.n	33b5c4 <_ZN3Car12UpdatePhysicEf+0x84>
  33b5c2:	e352      	b.n	33bc6a <_ZN3Car12UpdatePhysicEf+0x72a>
  33b5c4:	2e00      	cmp	r6, #0
  33b5c6:	d016      	beq.n	33b5f6 <_ZN3Car12UpdatePhysicEf+0xb6>
  33b5c8:	1c2b      	adds	r3, r5, #0
  33b5ca:	3390      	adds	r3, #144
  33b5cc:	6ad8      	ldr	r0, [r3, #44]
  33b5ce:	2100      	movs	r1, #0
  33b5d0:	f743 eb06 	blx	27ebe0 <_stack+0x1febe0>
  33b5d4:	2800      	cmp	r0, #0
  33b5d6:	d00e      	beq.n	33b5f6 <_ZN3Car12UpdatePhysicEf+0xb6>
  33b5d8:	1c2b      	adds	r3, r5, #0
  33b5da:	33d8      	adds	r3, #216
  33b5dc:	6ad8      	ldr	r0, [r3, #44]
  33b5de:	2100      	movs	r1, #0
  33b5e0:	f743 e92a 	blx	27e838 <_stack+0x1fe838>
  33b5e4:	2800      	cmp	r0, #0
  33b5e6:	d006      	beq.n	33b5f6 <_ZN3Car12UpdatePhysicEf+0xb6>
  33b5e8:	4640      	mov	r0, r8
  33b5ea:	2100      	movs	r1, #0
  33b5ec:	f743 e924 	blx	27e838 <_stack+0x1fe838>
  33b5f0:	2800      	cmp	r0, #0
  33b5f2:	d000      	beq.n	33b5f6 <_ZN3Car12UpdatePhysicEf+0xb6>
  33b5f4:	e339      	b.n	33bc6a <_ZN3Car12UpdatePhysicEf+0x72a>
  33b5f6:	2f00      	cmp	r7, #0
  33b5f8:	d015      	beq.n	33b626 <_ZN3Car12UpdatePhysicEf+0xe6>
  33b5fa:	1c2b      	adds	r3, r5, #0
  33b5fc:	33d8      	adds	r3, #216
  33b5fe:	6ad8      	ldr	r0, [r3, #44]
  33b600:	2100      	movs	r1, #0
  33b602:	f743 eaee 	blx	27ebe0 <_stack+0x1febe0>
  33b606:	2800      	cmp	r0, #0
  33b608:	d00d      	beq.n	33b626 <_ZN3Car12UpdatePhysicEf+0xe6>
  33b60a:	3590      	adds	r5, #144
  33b60c:	6ae8      	ldr	r0, [r5, #44]
  33b60e:	2100      	movs	r1, #0
  33b610:	f743 e912 	blx	27e838 <_stack+0x1fe838>
  33b614:	2800      	cmp	r0, #0
  33b616:	d006      	beq.n	33b626 <_ZN3Car12UpdatePhysicEf+0xe6>
  33b618:	4650      	mov	r0, sl
  33b61a:	2100      	movs	r1, #0
  33b61c:	f743 e90c 	blx	27e838 <_stack+0x1fe838>
  33b620:	2800      	cmp	r0, #0
  33b622:	d000      	beq.n	33b626 <_ZN3Car12UpdatePhysicEf+0xe6>
  33b624:	e321      	b.n	33bc6a <_ZN3Car12UpdatePhysicEf+0x72a>
  33b626:	23f5      	movs	r3, #245
  33b628:	009b      	lsls	r3, r3, #2
  33b62a:	58e0      	ldr	r0, [r4, r3]
  33b62c:	49b6      	ldr	r1, [pc, #728]	(33b908 <_ZN3Car12UpdatePhysicEf+0x3c8>)
  33b62e:	f743 e904 	blx	27e838 <_stack+0x1fe838>
  33b632:	2800      	cmp	r0, #0
  33b634:	d100      	bne.n	33b638 <_ZN3Car12UpdatePhysicEf+0xf8>
  33b636:	e318      	b.n	33bc6a <_ZN3Car12UpdatePhysicEf+0x72a>
  33b638:	23ff      	movs	r3, #255
  33b63a:	009b      	lsls	r3, r3, #2
  33b63c:	58e5      	ldr	r5, [r4, r3]
  33b63e:	9803      	ldr	r0, [sp, #12]
  33b640:	49b2      	ldr	r1, [pc, #712]	(33b90c <_ZN3Car12UpdatePhysicEf+0x3cc>)
  33b642:	f743 eda4 	blx	27f18c <_stack+0x1ff18c>
  33b646:	1c29      	adds	r1, r5, #0
  33b648:	f743 ecc8 	blx	27efdc <_stack+0x1fefdc>
  33b64c:	25ff      	movs	r5, #255
  33b64e:	00ad      	lsls	r5, r5, #2
  33b650:	2600      	movs	r6, #0
  33b652:	5160      	str	r0, [r4, r5]
  33b654:	1c31      	adds	r1, r6, #0
  33b656:	f743 eac4 	blx	27ebe0 <_stack+0x1febe0>
  33b65a:	2800      	cmp	r0, #0
  33b65c:	d001      	beq.n	33b662 <_ZN3Car12UpdatePhysicEf+0x122>
  33b65e:	f001 f82c 	bl	33c6ba <_ZN3Car12UpdatePhysicEf+0x117a>
  33b662:	2384      	movs	r3, #132
  33b664:	58e3      	ldr	r3, [r4, r3]
  33b666:	2b00      	cmp	r3, #0
  33b668:	dd64      	ble.n	33b734 <_ZN3Car12UpdatePhysicEf+0x1f4>
  33b66a:	2688      	movs	r6, #136
  33b66c:	2700      	movs	r7, #0
  33b66e:	2084      	movs	r0, #132
  33b670:	46b1      	mov	r9, r6
  33b672:	46b8      	mov	r8, r7
  33b674:	4683      	mov	fp, r0
  33b676:	1c26      	adds	r6, r4, #0
  33b678:	6930      	ldr	r0, [r6, #16]
  33b67a:	6803      	ldr	r3, [r0, #0]
  33b67c:	6b9b      	ldr	r3, [r3, #56]
  33b67e:	4798      	blx	r3
  33b680:	4649      	mov	r1, r9
  33b682:	5875      	ldr	r5, [r6, r1]
  33b684:	1c04      	adds	r4, r0, #0
  33b686:	6821      	ldr	r1, [r4, #0]
  33b688:	19ed      	adds	r5, r5, r7
  33b68a:	69a8      	ldr	r0, [r5, #24]
  33b68c:	f743 ed7e 	blx	27f18c <_stack+0x1ff18c>
  33b690:	6921      	ldr	r1, [r4, #16]
  33b692:	4682      	mov	sl, r0
  33b694:	69e8      	ldr	r0, [r5, #28]
  33b696:	f743 ed7a 	blx	27f18c <_stack+0x1ff18c>
  33b69a:	1c01      	adds	r1, r0, #0
  33b69c:	4650      	mov	r0, sl
  33b69e:	f743 ec9e 	blx	27efdc <_stack+0x1fefdc>
  33b6a2:	6a21      	ldr	r1, [r4, #32]
  33b6a4:	4682      	mov	sl, r0
  33b6a6:	6a28      	ldr	r0, [r5, #32]
  33b6a8:	f743 ed70 	blx	27f18c <_stack+0x1ff18c>
  33b6ac:	1c01      	adds	r1, r0, #0
  33b6ae:	4650      	mov	r0, sl
  33b6b0:	f743 ec94 	blx	27efdc <_stack+0x1fefdc>
  33b6b4:	6b21      	ldr	r1, [r4, #48]
  33b6b6:	f743 ec92 	blx	27efdc <_stack+0x1fefdc>
  33b6ba:	60e8      	str	r0, [r5, #12]
  33b6bc:	6861      	ldr	r1, [r4, #4]
  33b6be:	69a8      	ldr	r0, [r5, #24]
  33b6c0:	f743 ed64 	blx	27f18c <_stack+0x1ff18c>
  33b6c4:	6961      	ldr	r1, [r4, #20]
  33b6c6:	4682      	mov	sl, r0
  33b6c8:	69e8      	ldr	r0, [r5, #28]
  33b6ca:	f743 ed60 	blx	27f18c <_stack+0x1ff18c>
  33b6ce:	1c01      	adds	r1, r0, #0
  33b6d0:	4650      	mov	r0, sl
  33b6d2:	f743 ec84 	blx	27efdc <_stack+0x1fefdc>
  33b6d6:	6a61      	ldr	r1, [r4, #36]
  33b6d8:	4682      	mov	sl, r0
  33b6da:	6a28      	ldr	r0, [r5, #32]
  33b6dc:	f743 ed56 	blx	27f18c <_stack+0x1ff18c>
  33b6e0:	1c01      	adds	r1, r0, #0
  33b6e2:	4650      	mov	r0, sl
  33b6e4:	f743 ec7a 	blx	27efdc <_stack+0x1fefdc>
  33b6e8:	6b61      	ldr	r1, [r4, #52]
  33b6ea:	f743 ec78 	blx	27efdc <_stack+0x1fefdc>
  33b6ee:	6128      	str	r0, [r5, #16]
  33b6f0:	68a1      	ldr	r1, [r4, #8]
  33b6f2:	69a8      	ldr	r0, [r5, #24]
  33b6f4:	f743 ed4a 	blx	27f18c <_stack+0x1ff18c>
  33b6f8:	69a1      	ldr	r1, [r4, #24]
  33b6fa:	4682      	mov	sl, r0
  33b6fc:	69e8      	ldr	r0, [r5, #28]
  33b6fe:	f743 ed46 	blx	27f18c <_stack+0x1ff18c>
  33b702:	1c01      	adds	r1, r0, #0
  33b704:	4650      	mov	r0, sl
  33b706:	f743 ec6a 	blx	27efdc <_stack+0x1fefdc>
  33b70a:	6aa1      	ldr	r1, [r4, #40]
  33b70c:	4682      	mov	sl, r0
  33b70e:	6a28      	ldr	r0, [r5, #32]
  33b710:	f743 ed3c 	blx	27f18c <_stack+0x1ff18c>
  33b714:	1c01      	adds	r1, r0, #0
  33b716:	4650      	mov	r0, sl
  33b718:	f743 ec60 	blx	27efdc <_stack+0x1fefdc>
  33b71c:	6ba1      	ldr	r1, [r4, #56]
  33b71e:	f743 ec5e 	blx	27efdc <_stack+0x1fefdc>
  33b722:	6168      	str	r0, [r5, #20]
  33b724:	4658      	mov	r0, fp
  33b726:	5833      	ldr	r3, [r6, r0]
  33b728:	2201      	movs	r2, #1
  33b72a:	4490      	add	r8, r2
  33b72c:	3748      	adds	r7, #72
  33b72e:	4543      	cmp	r3, r8
  33b730:	dca2      	bgt.n	33b678 <_ZN3Car12UpdatePhysicEf+0x138>
  33b732:	1c34      	adds	r4, r6, #0
  33b734:	23a0      	movs	r3, #160
  33b736:	009b      	lsls	r3, r3, #2
  33b738:	58e6      	ldr	r6, [r4, r3]
  33b73a:	2e00      	cmp	r6, #0
  33b73c:	d101      	bne.n	33b742 <_ZN3Car12UpdatePhysicEf+0x202>
  33b73e:	f001 fa23 	bl	33cb88 <_ZN3Car12UpdatePhysicEf+0x1648>
  33b742:	239a      	movs	r3, #154
  33b744:	009b      	lsls	r3, r3, #2
  33b746:	58e5      	ldr	r5, [r4, r3]
  33b748:	1c28      	adds	r0, r5, #0
  33b74a:	f743 ea56 	blx	27ebf8 <_stack+0x1febf8>
  33b74e:	4680      	mov	r8, r0
  33b750:	1c28      	adds	r0, r5, #0
  33b752:	f743 ebe4 	blx	27ef1c <_stack+0x1fef1c>
  33b756:	2394      	movs	r3, #148
  33b758:	009b      	lsls	r3, r3, #2
  33b75a:	58e5      	ldr	r5, [r4, r3]
  33b75c:	1c07      	adds	r7, r0, #0
  33b75e:	4640      	mov	r0, r8
  33b760:	68e9      	ldr	r1, [r5, #12]
  33b762:	9102      	str	r1, [sp, #8]
  33b764:	f743 ed12 	blx	27f18c <_stack+0x1ff18c>
  33b768:	6969      	ldr	r1, [r5, #20]
  33b76a:	4682      	mov	sl, r0
  33b76c:	1c38      	adds	r0, r7, #0
  33b76e:	f743 ed0e 	blx	27f18c <_stack+0x1ff18c>
  33b772:	1c01      	adds	r1, r0, #0
  33b774:	4650      	mov	r0, sl
  33b776:	f743 ec32 	blx	27efdc <_stack+0x1fefdc>
  33b77a:	9008      	str	r0, [sp, #32]
  33b77c:	692a      	ldr	r2, [r5, #16]
  33b77e:	4640      	mov	r0, r8
  33b780:	1c11      	adds	r1, r2, #0
  33b782:	9204      	str	r2, [sp, #16]
  33b784:	f743 ed02 	blx	27f18c <_stack+0x1ff18c>
  33b788:	69a9      	ldr	r1, [r5, #24]
  33b78a:	4680      	mov	r8, r0
  33b78c:	1c38      	adds	r0, r7, #0
  33b78e:	f743 ecfe 	blx	27f18c <_stack+0x1ff18c>
  33b792:	1c01      	adds	r1, r0, #0
  33b794:	4640      	mov	r0, r8
  33b796:	f743 ec22 	blx	27efdc <_stack+0x1fefdc>
  33b79a:	2388      	movs	r3, #136
  33b79c:	9009      	str	r0, [sp, #36]
  33b79e:	58e7      	ldr	r7, [r4, r3]
  33b7a0:	2348      	movs	r3, #72
  33b7a2:	19db      	adds	r3, r3, r7
  33b7a4:	68d9      	ldr	r1, [r3, #12]
  33b7a6:	68f8      	ldr	r0, [r7, #12]
  33b7a8:	4698      	mov	r8, r3
  33b7aa:	f743 ec18 	blx	27efdc <_stack+0x1fefdc>
  33b7ae:	21fc      	movs	r1, #252
  33b7b0:	0589      	lsls	r1, r1, #22
  33b7b2:	f743 ecec 	blx	27f18c <_stack+0x1ff18c>
  33b7b6:	4956      	ldr	r1, [pc, #344]	(33b910 <_ZN3Car12UpdatePhysicEf+0x3d0>)
  33b7b8:	f743 ec7c 	blx	27f0b4 <_stack+0x1ff0b4>
  33b7bc:	4642      	mov	r2, r8
  33b7be:	6911      	ldr	r1, [r2, #16]
  33b7c0:	4681      	mov	r9, r0
  33b7c2:	6938      	ldr	r0, [r7, #16]
  33b7c4:	f743 ec0a 	blx	27efdc <_stack+0x1fefdc>
  33b7c8:	21fc      	movs	r1, #252
  33b7ca:	0589      	lsls	r1, r1, #22
  33b7cc:	f743 ecde 	blx	27f18c <_stack+0x1ff18c>
  33b7d0:	494f      	ldr	r1, [pc, #316]	(33b910 <_ZN3Car12UpdatePhysicEf+0x3d0>)
  33b7d2:	f743 ec70 	blx	27f0b4 <_stack+0x1ff0b4>
  33b7d6:	4683      	mov	fp, r0
  33b7d8:	6ae8      	ldr	r0, [r5, #44]
  33b7da:	6cab      	ldr	r3, [r5, #72]
  33b7dc:	4682      	mov	sl, r0
  33b7de:	4651      	mov	r1, sl
  33b7e0:	4648      	mov	r0, r9
  33b7e2:	4698      	mov	r8, r3
  33b7e4:	f743 e85e 	blx	27e8a4 <_stack+0x1fe8a4>
  33b7e8:	9005      	str	r0, [sp, #20]
  33b7ea:	6b29      	ldr	r1, [r5, #48]
  33b7ec:	4658      	mov	r0, fp
  33b7ee:	4689      	mov	r9, r1
  33b7f0:	f743 e858 	blx	27e8a4 <_stack+0x1fe8a4>
  33b7f4:	2280      	movs	r2, #128
  33b7f6:	0612      	lsls	r2, r2, #24
  33b7f8:	4693      	mov	fp, r2
  33b7fa:	44c3      	add	fp, r8
  33b7fc:	4659      	mov	r1, fp
  33b7fe:	f743 ecc6 	blx	27f18c <_stack+0x1ff18c>
  33b802:	9905      	ldr	r1, [sp, #20]
  33b804:	900a      	str	r0, [sp, #40]
  33b806:	4640      	mov	r0, r8
  33b808:	f743 ecc0 	blx	27f18c <_stack+0x1ff18c>
  33b80c:	900c      	str	r0, [sp, #48]
  33b80e:	6c2b      	ldr	r3, [r5, #64]
  33b810:	980a      	ldr	r0, [sp, #40]
  33b812:	1c19      	adds	r1, r3, #0
  33b814:	9306      	str	r3, [sp, #24]
  33b816:	f743 ebe2 	blx	27efdc <_stack+0x1fefdc>
  33b81a:	900d      	str	r0, [sp, #52]
  33b81c:	6c6d      	ldr	r5, [r5, #68]
  33b81e:	980c      	ldr	r0, [sp, #48]
  33b820:	1c29      	adds	r1, r5, #0
  33b822:	9505      	str	r5, [sp, #20]
  33b824:	f743 ebda 	blx	27efdc <_stack+0x1fefdc>
  33b828:	1c3d      	adds	r5, r7, #0
  33b82a:	900c      	str	r0, [sp, #48]
  33b82c:	3590      	adds	r5, #144
  33b82e:	37d8      	adds	r7, #216
  33b830:	68f9      	ldr	r1, [r7, #12]
  33b832:	68e8      	ldr	r0, [r5, #12]
  33b834:	f743 ebd2 	blx	27efdc <_stack+0x1fefdc>
  33b838:	21fc      	movs	r1, #252
  33b83a:	0589      	lsls	r1, r1, #22
  33b83c:	f743 eca6 	blx	27f18c <_stack+0x1ff18c>
  33b840:	4933      	ldr	r1, [pc, #204]	(33b910 <_ZN3Car12UpdatePhysicEf+0x3d0>)
  33b842:	f743 ec38 	blx	27f0b4 <_stack+0x1ff0b4>
  33b846:	900a      	str	r0, [sp, #40]
  33b848:	6939      	ldr	r1, [r7, #16]
  33b84a:	6928      	ldr	r0, [r5, #16]
  33b84c:	f743 ebc6 	blx	27efdc <_stack+0x1fefdc>
  33b850:	21fc      	movs	r1, #252
  33b852:	0589      	lsls	r1, r1, #22
  33b854:	f743 ec9a 	blx	27f18c <_stack+0x1ff18c>
  33b858:	492d      	ldr	r1, [pc, #180]	(33b910 <_ZN3Car12UpdatePhysicEf+0x3d0>)
  33b85a:	f743 ec2c 	blx	27f0b4 <_stack+0x1ff0b4>
  33b85e:	4651      	mov	r1, sl
  33b860:	1c05      	adds	r5, r0, #0
  33b862:	980a      	ldr	r0, [sp, #40]
  33b864:	f743 e81e 	blx	27e8a4 <_stack+0x1fe8a4>
  33b868:	4649      	mov	r1, r9
  33b86a:	4682      	mov	sl, r0
  33b86c:	1c28      	adds	r0, r5, #0
  33b86e:	f743 e81a 	blx	27e8a4 <_stack+0x1fe8a4>
  33b872:	1c01      	adds	r1, r0, #0
  33b874:	4658      	mov	r0, fp
  33b876:	f743 ec8a 	blx	27f18c <_stack+0x1ff18c>
  33b87a:	4651      	mov	r1, sl
  33b87c:	1c07      	adds	r7, r0, #0
  33b87e:	4640      	mov	r0, r8
  33b880:	f743 ec84 	blx	27f18c <_stack+0x1ff18c>
  33b884:	1c39      	adds	r1, r7, #0
  33b886:	1c05      	adds	r5, r0, #0
  33b888:	9806      	ldr	r0, [sp, #24]
  33b88a:	f743 eba8 	blx	27efdc <_stack+0x1fefdc>
  33b88e:	1c29      	adds	r1, r5, #0
  33b890:	4682      	mov	sl, r0
  33b892:	9805      	ldr	r0, [sp, #20]
  33b894:	f743 eba2 	blx	27efdc <_stack+0x1fefdc>
  33b898:	1c07      	adds	r7, r0, #0
  33b89a:	2e00      	cmp	r6, #0
  33b89c:	d100      	bne.n	33b8a0 <_ZN3Car12UpdatePhysicEf+0x360>
  33b89e:	e200      	b.n	33bca2 <_ZN3Car12UpdatePhysicEf+0x762>
  33b8a0:	1c30      	adds	r0, r6, #0
  33b8a2:	f7d0 fde5 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  33b8a6:	2800      	cmp	r0, #0
  33b8a8:	d000      	beq.n	33b8ac <_ZN3Car12UpdatePhysicEf+0x36c>
  33b8aa:	e1f7      	b.n	33bc9c <_ZN3Car12UpdatePhysicEf+0x75c>
  33b8ac:	2398      	movs	r3, #152
  33b8ae:	58e0      	ldr	r0, [r4, r3]
  33b8b0:	f742 efb6 	blx	27e820 <_stack+0x1fe820>
  33b8b4:	990d      	ldr	r1, [sp, #52]
  33b8b6:	1c06      	adds	r6, r0, #0
  33b8b8:	9808      	ldr	r0, [sp, #32]
  33b8ba:	f743 ec68 	blx	27f18c <_stack+0x1ff18c>
  33b8be:	990c      	ldr	r1, [sp, #48]
  33b8c0:	1c05      	adds	r5, r0, #0
  33b8c2:	9809      	ldr	r0, [sp, #36]
  33b8c4:	f743 ec62 	blx	27f18c <_stack+0x1ff18c>
  33b8c8:	1c01      	adds	r1, r0, #0
  33b8ca:	1c28      	adds	r0, r5, #0
  33b8cc:	f743 eb86 	blx	27efdc <_stack+0x1fefdc>
  33b8d0:	4910      	ldr	r1, [pc, #64]	(33b914 <_ZN3Car12UpdatePhysicEf+0x3d4>)
  33b8d2:	f743 ec5c 	blx	27f18c <_stack+0x1ff18c>
  33b8d6:	1c31      	adds	r1, r6, #0
  33b8d8:	f743 ec58 	blx	27f18c <_stack+0x1ff18c>
  33b8dc:	490e      	ldr	r1, [pc, #56]	(33b918 <_ZN3Car12UpdatePhysicEf+0x3d8>)
  33b8de:	f743 ec56 	blx	27f18c <_stack+0x1ff18c>
  33b8e2:	9908      	ldr	r1, [sp, #32]
  33b8e4:	1c05      	adds	r5, r0, #0
  33b8e6:	f743 ec52 	blx	27f18c <_stack+0x1ff18c>
  33b8ea:	9909      	ldr	r1, [sp, #36]
  33b8ec:	9008      	str	r0, [sp, #32]
  33b8ee:	1c28      	adds	r0, r5, #0
  33b8f0:	f743 ec4c 	blx	27f18c <_stack+0x1ff18c>
  33b8f4:	4651      	mov	r1, sl
  33b8f6:	9009      	str	r0, [sp, #36]
  33b8f8:	9802      	ldr	r0, [sp, #8]
  33b8fa:	f743 ec48 	blx	27f18c <_stack+0x1ff18c>
  33b8fe:	1c39      	adds	r1, r7, #0
  33b900:	1c05      	adds	r5, r0, #0
  33b902:	e00b      	b.n	33b91c <_ZN3Car12UpdatePhysicEf+0x3dc>
  33b904:	00338632 	.word	0x00338632
  33b908:	3c23d70a 	.word	0x3c23d70a
  33b90c:	c47a0000 	.word	0xc47a0000
  33b910:	42c80000 	.word	0x42c80000
  33b914:	bfc00000 	.word	0xbfc00000
  33b918:	3e19999a 	.word	0x3e19999a
  33b91c:	9804      	ldr	r0, [sp, #16]
  33b91e:	f743 ec36 	blx	27f18c <_stack+0x1ff18c>
  33b922:	1c01      	adds	r1, r0, #0
  33b924:	1c28      	adds	r0, r5, #0
  33b926:	f743 eb5a 	blx	27efdc <_stack+0x1fefdc>
  33b92a:	49d5      	ldr	r1, [pc, #852]	(33bc80 <_ZN3Car12UpdatePhysicEf+0x740>)
  33b92c:	f743 ec2e 	blx	27f18c <_stack+0x1ff18c>
  33b930:	1c01      	adds	r1, r0, #0
  33b932:	1c30      	adds	r0, r6, #0
  33b934:	f743 ec2a 	blx	27f18c <_stack+0x1ff18c>
  33b938:	49d2      	ldr	r1, [pc, #840]	(33bc84 <_ZN3Car12UpdatePhysicEf+0x744>)
  33b93a:	f743 ec28 	blx	27f18c <_stack+0x1ff18c>
  33b93e:	9902      	ldr	r1, [sp, #8]
  33b940:	1c05      	adds	r5, r0, #0
  33b942:	f743 ec24 	blx	27f18c <_stack+0x1ff18c>
  33b946:	9904      	ldr	r1, [sp, #16]
  33b948:	9005      	str	r0, [sp, #20]
  33b94a:	1c28      	adds	r0, r5, #0
  33b94c:	f743 ec1e 	blx	27f18c <_stack+0x1ff18c>
  33b950:	23a0      	movs	r3, #160
  33b952:	9006      	str	r0, [sp, #24]
  33b954:	009b      	lsls	r3, r3, #2
  33b956:	58e6      	ldr	r6, [r4, r3]
  33b958:	2e00      	cmp	r6, #0
  33b95a:	d000      	beq.n	33b95e <_ZN3Car12UpdatePhysicEf+0x41e>
  33b95c:	e1ea      	b.n	33bd34 <_ZN3Car12UpdatePhysicEf+0x7f4>
  33b95e:	4bca      	ldr	r3, [pc, #808]	(33bc88 <_ZN3Car12UpdatePhysicEf+0x748>)
  33b960:	5ce3      	ldrb	r3, [r4, r3]
  33b962:	2b00      	cmp	r3, #0
  33b964:	d00a      	beq.n	33b97c <_ZN3Car12UpdatePhysicEf+0x43c>
  33b966:	23f5      	movs	r3, #245
  33b968:	009b      	lsls	r3, r3, #2
  33b96a:	21fc      	movs	r1, #252
  33b96c:	58e0      	ldr	r0, [r4, r3]
  33b96e:	0589      	lsls	r1, r1, #22
  33b970:	f742 ef62 	blx	27e838 <_stack+0x1fe838>
  33b974:	2800      	cmp	r0, #0
  33b976:	d001      	beq.n	33b97c <_ZN3Car12UpdatePhysicEf+0x43c>
  33b978:	f000 feae 	bl	33c6d8 <_ZN3Car12UpdatePhysicEf+0x1198>
  33b97c:	2600      	movs	r6, #0
  33b97e:	9602      	str	r6, [sp, #8]
  33b980:	9604      	str	r6, [sp, #16]
  33b982:	2394      	movs	r3, #148
  33b984:	009b      	lsls	r3, r3, #2
  33b986:	58e3      	ldr	r3, [r4, r3]
  33b988:	2180      	movs	r1, #128
  33b98a:	0609      	lsls	r1, r1, #24
  33b98c:	695a      	ldr	r2, [r3, #20]
  33b98e:	699b      	ldr	r3, [r3, #24]
  33b990:	25b6      	movs	r5, #182
  33b992:	006d      	lsls	r5, r5, #1
  33b994:	18c9      	adds	r1, r1, r3
  33b996:	23d6      	movs	r3, #214
  33b998:	005b      	lsls	r3, r3, #1
  33b99a:	468a      	mov	sl, r1
  33b99c:	5161      	str	r1, [r4, r5]
  33b99e:	2080      	movs	r0, #128
  33b9a0:	58e1      	ldr	r1, [r4, r3]
  33b9a2:	0600      	lsls	r0, r0, #24
  33b9a4:	26b4      	movs	r6, #180
  33b9a6:	1880      	adds	r0, r0, r2
  33b9a8:	0076      	lsls	r6, r6, #1
  33b9aa:	4680      	mov	r8, r0
  33b9ac:	51a0      	str	r0, [r4, r6]
  33b9ae:	1c08      	adds	r0, r1, #0
  33b9b0:	f743 eb14 	blx	27efdc <_stack+0x1fefdc>
  33b9b4:	4641      	mov	r1, r8
  33b9b6:	1c07      	adds	r7, r0, #0
  33b9b8:	f743 ebe8 	blx	27f18c <_stack+0x1ff18c>
  33b9bc:	4651      	mov	r1, sl
  33b9be:	51a0      	str	r0, [r4, r6]
  33b9c0:	1c38      	adds	r0, r7, #0
  33b9c2:	f743 ebe4 	blx	27f18c <_stack+0x1ff18c>
  33b9c6:	69a3      	ldr	r3, [r4, #24]
  33b9c8:	5160      	str	r0, [r4, r5]
  33b9ca:	219c      	movs	r1, #156
  33b9cc:	6b1b      	ldr	r3, [r3, #48]
  33b9ce:	20d0      	movs	r0, #208
  33b9d0:	0040      	lsls	r0, r0, #1
  33b9d2:	1c1e      	adds	r6, r3, #0
  33b9d4:	0089      	lsls	r1, r1, #2
  33b9d6:	22d0      	movs	r2, #208
  33b9d8:	181f      	adds	r7, r3, r0
  33b9da:	36d0      	adds	r6, #208
  33b9dc:	18c9      	adds	r1, r1, r3
  33b9de:	0092      	lsls	r2, r2, #2
  33b9e0:	4688      	mov	r8, r1
  33b9e2:	18d2      	adds	r2, r2, r3
  33b9e4:	6af9      	ldr	r1, [r7, #44]
  33b9e6:	6af0      	ldr	r0, [r6, #44]
  33b9e8:	4692      	mov	sl, r2
  33b9ea:	f743 eaf8 	blx	27efdc <_stack+0x1fefdc>
  33b9ee:	4643      	mov	r3, r8
  33b9f0:	6ad9      	ldr	r1, [r3, #44]
  33b9f2:	f743 eaf4 	blx	27efdc <_stack+0x1fefdc>
  33b9f6:	4652      	mov	r2, sl
  33b9f8:	6ad1      	ldr	r1, [r2, #44]
  33b9fa:	f743 eaf0 	blx	27efdc <_stack+0x1fefdc>
  33b9fe:	21fa      	movs	r1, #250
  33ba00:	0589      	lsls	r1, r1, #22
  33ba02:	f743 ebc4 	blx	27f18c <_stack+0x1ff18c>
  33ba06:	6b39      	ldr	r1, [r7, #48]
  33ba08:	4681      	mov	r9, r0
  33ba0a:	6b30      	ldr	r0, [r6, #48]
  33ba0c:	f743 eae6 	blx	27efdc <_stack+0x1fefdc>
  33ba10:	4643      	mov	r3, r8
  33ba12:	6b19      	ldr	r1, [r3, #48]
  33ba14:	f743 eae2 	blx	27efdc <_stack+0x1fefdc>
  33ba18:	4652      	mov	r2, sl
  33ba1a:	6b11      	ldr	r1, [r2, #48]
  33ba1c:	f743 eade 	blx	27efdc <_stack+0x1fefdc>
  33ba20:	21fa      	movs	r1, #250
  33ba22:	0589      	lsls	r1, r1, #22
  33ba24:	f743 ebb2 	blx	27f18c <_stack+0x1ff18c>
  33ba28:	6ab9      	ldr	r1, [r7, #40]
  33ba2a:	4683      	mov	fp, r0
  33ba2c:	6ab0      	ldr	r0, [r6, #40]
  33ba2e:	f743 ead6 	blx	27efdc <_stack+0x1fefdc>
  33ba32:	4643      	mov	r3, r8
  33ba34:	6a99      	ldr	r1, [r3, #40]
  33ba36:	4656      	mov	r6, sl
  33ba38:	f743 ead0 	blx	27efdc <_stack+0x1fefdc>
  33ba3c:	6ab1      	ldr	r1, [r6, #40]
  33ba3e:	f743 eace 	blx	27efdc <_stack+0x1fefdc>
  33ba42:	21fa      	movs	r1, #250
  33ba44:	0589      	lsls	r1, r1, #22
  33ba46:	f743 eba2 	blx	27f18c <_stack+0x1ff18c>
  33ba4a:	ad26      	add	r5, sp, #152
  33ba4c:	9026      	str	r0, [sp, #152]
  33ba4e:	4659      	mov	r1, fp
  33ba50:	4648      	mov	r0, r9
  33ba52:	60a9      	str	r1, [r5, #8]
  33ba54:	6068      	str	r0, [r5, #4]
  33ba56:	1c28      	adds	r0, r5, #0
  33ba58:	f754 fa0e 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33ba5c:	2398      	movs	r3, #152
  33ba5e:	58e0      	ldr	r0, [r4, r3]
  33ba60:	f742 eede 	blx	27e820 <_stack+0x1fe820>
  33ba64:	4989      	ldr	r1, [pc, #548]	(33bc8c <_ZN3Car12UpdatePhysicEf+0x74c>)
  33ba66:	f743 eb92 	blx	27f18c <_stack+0x1ff18c>
  33ba6a:	9a26      	ldr	r2, [sp, #152]
  33ba6c:	686b      	ldr	r3, [r5, #4]
  33ba6e:	1c07      	adds	r7, r0, #0
  33ba70:	2100      	movs	r1, #0
  33ba72:	1c10      	adds	r0, r2, #0
  33ba74:	469a      	mov	sl, r3
  33ba76:	4690      	mov	r8, r2
  33ba78:	f743 eb88 	blx	27f18c <_stack+0x1ff18c>
  33ba7c:	68ae      	ldr	r6, [r5, #8]
  33ba7e:	2100      	movs	r1, #0
  33ba80:	46b1      	mov	r9, r6
  33ba82:	1c06      	adds	r6, r0, #0
  33ba84:	4650      	mov	r0, sl
  33ba86:	f743 eb82 	blx	27f18c <_stack+0x1ff18c>
  33ba8a:	1c01      	adds	r1, r0, #0
  33ba8c:	1c30      	adds	r0, r6, #0
  33ba8e:	f743 eaa6 	blx	27efdc <_stack+0x1fefdc>
  33ba92:	4649      	mov	r1, r9
  33ba94:	1c06      	adds	r6, r0, #0
  33ba96:	1c38      	adds	r0, r7, #0
  33ba98:	f743 eb78 	blx	27f18c <_stack+0x1ff18c>
  33ba9c:	1c01      	adds	r1, r0, #0
  33ba9e:	1c30      	adds	r0, r6, #0
  33baa0:	f743 ea9c 	blx	27efdc <_stack+0x1fefdc>
  33baa4:	1c06      	adds	r6, r0, #0
  33baa6:	1c31      	adds	r1, r6, #0
  33baa8:	4640      	mov	r0, r8
  33baaa:	f743 eb70 	blx	27f18c <_stack+0x1ff18c>
  33baae:	1c31      	adds	r1, r6, #0
  33bab0:	9026      	str	r0, [sp, #152]
  33bab2:	4650      	mov	r0, sl
  33bab4:	f743 eb6a 	blx	27f18c <_stack+0x1ff18c>
  33bab8:	1c31      	adds	r1, r6, #0
  33baba:	6068      	str	r0, [r5, #4]
  33babc:	4648      	mov	r0, r9
  33babe:	f743 eb66 	blx	27f18c <_stack+0x1ff18c>
  33bac2:	4b73      	ldr	r3, [pc, #460]	(33bc90 <_ZN3Car12UpdatePhysicEf+0x750>)
  33bac4:	60a8      	str	r0, [r5, #8]
  33bac6:	5ce2      	ldrb	r2, [r4, r3]
  33bac8:	2301      	movs	r3, #1
  33baca:	4013      	ands	r3, r2
  33bacc:	d106      	bne.n	33badc <_ZN3Car12UpdatePhysicEf+0x59c>
  33bace:	22c0      	movs	r2, #192
  33bad0:	0052      	lsls	r2, r2, #1
  33bad2:	58a2      	ldr	r2, [r4, r2]
  33bad4:	0690      	lsls	r0, r2, #26
  33bad6:	d401      	bmi.n	33badc <_ZN3Car12UpdatePhysicEf+0x59c>
  33bad8:	f000 fee4 	bl	33c8a4 <_ZN3Car12UpdatePhysicEf+0x1364>
  33badc:	2b00      	cmp	r3, #0
  33bade:	d06d      	beq.n	33bbbc <_ZN3Car12UpdatePhysicEf+0x67c>
  33bae0:	2384      	movs	r3, #132
  33bae2:	58e3      	ldr	r3, [r4, r3]
  33bae4:	2700      	movs	r7, #0
  33bae6:	4698      	mov	r8, r3
  33bae8:	2b00      	cmp	r3, #0
  33baea:	dd15      	ble.n	33bb18 <_ZN3Car12UpdatePhysicEf+0x5d8>
  33baec:	2388      	movs	r3, #136
  33baee:	58e5      	ldr	r5, [r4, r3]
  33baf0:	1c23      	adds	r3, r4, #0
  33baf2:	2600      	movs	r6, #0
  33baf4:	4644      	mov	r4, r8
  33baf6:	3524      	adds	r5, #36
  33baf8:	4698      	mov	r8, r3
  33bafa:	7c2b      	ldrb	r3, [r5, #16]
  33bafc:	2b00      	cmp	r3, #0
  33bafe:	d105      	bne.n	33bb0c <_ZN3Car12UpdatePhysicEf+0x5cc>
  33bb00:	6828      	ldr	r0, [r5, #0]
  33bb02:	2100      	movs	r1, #0
  33bb04:	f743 e86c 	blx	27ebe0 <_stack+0x1febe0>
  33bb08:	2800      	cmp	r0, #0
  33bb0a:	d000      	beq.n	33bb0e <_ZN3Car12UpdatePhysicEf+0x5ce>
  33bb0c:	3701      	adds	r7, #1
  33bb0e:	3601      	adds	r6, #1
  33bb10:	3548      	adds	r5, #72
  33bb12:	42a6      	cmp	r6, r4
  33bb14:	d1f1      	bne.n	33bafa <_ZN3Car12UpdatePhysicEf+0x5ba>
  33bb16:	4644      	mov	r4, r8
  33bb18:	1c38      	adds	r0, r7, #0
  33bb1a:	f743 e93a 	blx	27ed90 <_stack+0x1fed90>
  33bb1e:	21fa      	movs	r1, #250
  33bb20:	0589      	lsls	r1, r1, #22
  33bb22:	f743 eb34 	blx	27f18c <_stack+0x1ff18c>
  33bb26:	1c01      	adds	r1, r0, #0
  33bb28:	9803      	ldr	r0, [sp, #12]
  33bb2a:	f743 eb30 	blx	27f18c <_stack+0x1ff18c>
  33bb2e:	4954      	ldr	r1, [pc, #336]	(33bc80 <_ZN3Car12UpdatePhysicEf+0x740>)
  33bb30:	f743 eb2c 	blx	27f18c <_stack+0x1ff18c>
  33bb34:	21fe      	movs	r1, #254
  33bb36:	0589      	lsls	r1, r1, #22
  33bb38:	f743 ea50 	blx	27efdc <_stack+0x1fefdc>
  33bb3c:	21fe      	movs	r1, #254
  33bb3e:	0589      	lsls	r1, r1, #22
  33bb40:	1c07      	adds	r7, r0, #0
  33bb42:	f743 e84e 	blx	27ebe0 <_stack+0x1febe0>
  33bb46:	2800      	cmp	r0, #0
  33bb48:	d101      	bne.n	33bb4e <_ZN3Car12UpdatePhysicEf+0x60e>
  33bb4a:	f000 fe2f 	bl	33c7ac <_ZN3Car12UpdatePhysicEf+0x126c>
  33bb4e:	1c38      	adds	r0, r7, #0
  33bb50:	2100      	movs	r1, #0
  33bb52:	f743 e846 	blx	27ebe0 <_stack+0x1febe0>
  33bb56:	46b8      	mov	r8, r7
  33bb58:	2800      	cmp	r0, #0
  33bb5a:	d001      	beq.n	33bb60 <_ZN3Car12UpdatePhysicEf+0x620>
  33bb5c:	2700      	movs	r7, #0
  33bb5e:	46b8      	mov	r8, r7
  33bb60:	2694      	movs	r6, #148
  33bb62:	00b6      	lsls	r6, r6, #2
  33bb64:	59a5      	ldr	r5, [r4, r6]
  33bb66:	1c38      	adds	r0, r7, #0
  33bb68:	6c2b      	ldr	r3, [r5, #64]
  33bb6a:	6c69      	ldr	r1, [r5, #68]
  33bb6c:	469a      	mov	sl, r3
  33bb6e:	f743 eb0e 	blx	27f18c <_stack+0x1ff18c>
  33bb72:	1c39      	adds	r1, r7, #0
  33bb74:	6468      	str	r0, [r5, #68]
  33bb76:	4650      	mov	r0, sl
  33bb78:	f743 eb08 	blx	27f18c <_stack+0x1ff18c>
  33bb7c:	6428      	str	r0, [r5, #64]
  33bb7e:	59a5      	ldr	r5, [r4, r6]
  33bb80:	4641      	mov	r1, r8
  33bb82:	6ca8      	ldr	r0, [r5, #72]
  33bb84:	f743 eb02 	blx	27f18c <_stack+0x1ff18c>
  33bb88:	64a8      	str	r0, [r5, #72]
  33bb8a:	59a5      	ldr	r5, [r4, r6]
  33bb8c:	6c29      	ldr	r1, [r5, #64]
  33bb8e:	6c6e      	ldr	r6, [r5, #68]
  33bb90:	1c08      	adds	r0, r1, #0
  33bb92:	f743 eafc 	blx	27f18c <_stack+0x1ff18c>
  33bb96:	1c31      	adds	r1, r6, #0
  33bb98:	1c07      	adds	r7, r0, #0
  33bb9a:	1c30      	adds	r0, r6, #0
  33bb9c:	f743 eaf6 	blx	27f18c <_stack+0x1ff18c>
  33bba0:	1c01      	adds	r1, r0, #0
  33bba2:	1c38      	adds	r0, r7, #0
  33bba4:	f743 ea1a 	blx	27efdc <_stack+0x1fefdc>
  33bba8:	6ca9      	ldr	r1, [r5, #72]
  33bbaa:	f743 ea18 	blx	27efdc <_stack+0x1fefdc>
  33bbae:	4939      	ldr	r1, [pc, #228]	(33bc94 <_ZN3Car12UpdatePhysicEf+0x754>)
  33bbb0:	f743 e816 	blx	27ebe0 <_stack+0x1febe0>
  33bbb4:	2800      	cmp	r0, #0
  33bbb6:	d001      	beq.n	33bbbc <_ZN3Car12UpdatePhysicEf+0x67c>
  33bbb8:	f000 fe5b 	bl	33c872 <_ZN3Car12UpdatePhysicEf+0x1332>
  33bbbc:	2384      	movs	r3, #132
  33bbbe:	58e3      	ldr	r3, [r4, r3]
  33bbc0:	4835      	ldr	r0, [pc, #212]	(33bc98 <_ZN3Car12UpdatePhysicEf+0x758>)
  33bbc2:	2294      	movs	r2, #148
  33bbc4:	4698      	mov	r8, r3
  33bbc6:	2188      	movs	r1, #136
  33bbc8:	0093      	lsls	r3, r2, #2
  33bbca:	2700      	movs	r7, #0
  33bbcc:	26d0      	movs	r6, #208
  33bbce:	2500      	movs	r5, #0
  33bbd0:	4682      	mov	sl, r0
  33bbd2:	4689      	mov	r9, r1
  33bbd4:	469b      	mov	fp, r3
  33bbd6:	e001      	b.n	33bbdc <_ZN3Car12UpdatePhysicEf+0x69c>
  33bbd8:	36d0      	adds	r6, #208
  33bbda:	3748      	adds	r7, #72
  33bbdc:	4545      	cmp	r5, r8
  33bbde:	db00      	blt.n	33bbe2 <_ZN3Car12UpdatePhysicEf+0x6a2>
  33bbe0:	e1ee      	b.n	33bfc0 <_ZN3Car12UpdatePhysicEf+0xa80>
  33bbe2:	69a3      	ldr	r3, [r4, #24]
  33bbe4:	9907      	ldr	r1, [sp, #28]
  33bbe6:	3501      	adds	r5, #1
  33bbe8:	6b1b      	ldr	r3, [r3, #48]
  33bbea:	199b      	adds	r3, r3, r6
  33bbec:	8818      	ldrh	r0, [r3, #0]
  33bbee:	4684      	mov	ip, r0
  33bbf0:	4650      	mov	r0, sl
  33bbf2:	580a      	ldr	r2, [r1, r0]
  33bbf4:	6812      	ldr	r2, [r2, #0]
  33bbf6:	4594      	cmp	ip, r2
  33bbf8:	d1ee      	bne.n	33bbd8 <_ZN3Car12UpdatePhysicEf+0x698>
  33bbfa:	4649      	mov	r1, r9
  33bbfc:	5862      	ldr	r2, [r4, r1]
  33bbfe:	19d2      	adds	r2, r2, r7
  33bc00:	3234      	adds	r2, #52
  33bc02:	7812      	ldrb	r2, [r2, #0]
  33bc04:	2a00      	cmp	r2, #0
  33bc06:	d0e7      	beq.n	33bbd8 <_ZN3Car12UpdatePhysicEf+0x698>
  33bc08:	6a9a      	ldr	r2, [r3, #40]
  33bc0a:	9204      	str	r2, [sp, #16]
  33bc0c:	6ad9      	ldr	r1, [r3, #44]
  33bc0e:	465b      	mov	r3, fp
  33bc10:	58e3      	ldr	r3, [r4, r3]
  33bc12:	6c58      	ldr	r0, [r3, #68]
  33bc14:	4698      	mov	r8, r3
  33bc16:	f743 e9e2 	blx	27efdc <_stack+0x1fefdc>
  33bc1a:	4641      	mov	r1, r8
  33bc1c:	6448      	str	r0, [r1, #68]
  33bc1e:	6c08      	ldr	r0, [r1, #64]
  33bc20:	9904      	ldr	r1, [sp, #16]
  33bc22:	f743 e9dc 	blx	27efdc <_stack+0x1fefdc>
  33bc26:	4642      	mov	r2, r8
  33bc28:	6410      	str	r0, [r2, #64]
  33bc2a:	2384      	movs	r3, #132
  33bc2c:	58e3      	ldr	r3, [r4, r3]
  33bc2e:	4698      	mov	r8, r3
  33bc30:	e7d2      	b.n	33bbd8 <_ZN3Car12UpdatePhysicEf+0x698>
  33bc32:	1c2b      	adds	r3, r5, #0
  33bc34:	33d8      	adds	r3, #216
  33bc36:	6ad8      	ldr	r0, [r3, #44]
  33bc38:	2100      	movs	r1, #0
  33bc3a:	f742 efd2 	blx	27ebe0 <_stack+0x1febe0>
  33bc3e:	2800      	cmp	r0, #0
  33bc40:	d101      	bne.n	33bc46 <_ZN3Car12UpdatePhysicEf+0x706>
  33bc42:	f000 fdcb 	bl	33c7dc <_ZN3Car12UpdatePhysicEf+0x129c>
  33bc46:	6f6a      	ldr	r2, [r5, #116]
  33bc48:	2100      	movs	r1, #0
  33bc4a:	1c10      	adds	r0, r2, #0
  33bc4c:	4690      	mov	r8, r2
  33bc4e:	f742 edf4 	blx	27e838 <_stack+0x1fe838>
  33bc52:	2800      	cmp	r0, #0
  33bc54:	d100      	bne.n	33bc58 <_ZN3Car12UpdatePhysicEf+0x718>
  33bc56:	e492      	b.n	33b57e <_ZN3Car12UpdatePhysicEf+0x3e>
  33bc58:	1c2b      	adds	r3, r5, #0
  33bc5a:	3390      	adds	r3, #144
  33bc5c:	6ad8      	ldr	r0, [r3, #44]
  33bc5e:	2100      	movs	r1, #0
  33bc60:	f742 edea 	blx	27e838 <_stack+0x1fe838>
  33bc64:	2800      	cmp	r0, #0
  33bc66:	d100      	bne.n	33bc6a <_ZN3Car12UpdatePhysicEf+0x72a>
  33bc68:	e489      	b.n	33b57e <_ZN3Car12UpdatePhysicEf+0x3e>
  33bc6a:	23ff      	movs	r3, #255
  33bc6c:	009b      	lsls	r3, r3, #2
  33bc6e:	58e5      	ldr	r5, [r4, r3]
  33bc70:	2100      	movs	r1, #0
  33bc72:	1c28      	adds	r0, r5, #0
  33bc74:	f742 ede0 	blx	27e838 <_stack+0x1fe838>
  33bc78:	2800      	cmp	r0, #0
  33bc7a:	d100      	bne.n	33bc7e <_ZN3Car12UpdatePhysicEf+0x73e>
  33bc7c:	e55a      	b.n	33b734 <_ZN3Car12UpdatePhysicEf+0x1f4>
  33bc7e:	e4de      	b.n	33b63e <_ZN3Car12UpdatePhysicEf+0xfe>
  33bc80:	bfc00000 	.word	0xbfc00000
  33bc84:	3e19999a 	.word	0x3e19999a
  33bc88:	000001a9 	.word	0x000001a9
  33bc8c:	411ccccd 	.word	0x411ccccd
  33bc90:	00000225 	.word	0x00000225
  33bc94:	3a83126f 	.word	0x3a83126f
  33bc98:	000034bc 	.word	0x000034bc
  33bc9c:	23a0      	movs	r3, #160
  33bc9e:	009b      	lsls	r3, r3, #2
  33bca0:	58e6      	ldr	r6, [r4, r3]
  33bca2:	2398      	movs	r3, #152
  33bca4:	58e0      	ldr	r0, [r4, r3]
  33bca6:	f742 edbc 	blx	27e820 <_stack+0x1fe820>
  33bcaa:	990d      	ldr	r1, [sp, #52]
  33bcac:	4680      	mov	r8, r0
  33bcae:	9808      	ldr	r0, [sp, #32]
  33bcb0:	f743 ea6c 	blx	27f18c <_stack+0x1ff18c>
  33bcb4:	990c      	ldr	r1, [sp, #48]
  33bcb6:	1c05      	adds	r5, r0, #0
  33bcb8:	9809      	ldr	r0, [sp, #36]
  33bcba:	f743 ea68 	blx	27f18c <_stack+0x1ff18c>
  33bcbe:	1c01      	adds	r1, r0, #0
  33bcc0:	1c28      	adds	r0, r5, #0
  33bcc2:	f743 e98c 	blx	27efdc <_stack+0x1fefdc>
  33bcc6:	49b7      	ldr	r1, [pc, #732]	(33bfa4 <_ZN3Car12UpdatePhysicEf+0xa64>)
  33bcc8:	f743 ea60 	blx	27f18c <_stack+0x1ff18c>
  33bccc:	4641      	mov	r1, r8
  33bcce:	f743 ea5e 	blx	27f18c <_stack+0x1ff18c>
  33bcd2:	49b5      	ldr	r1, [pc, #724]	(33bfa8 <_ZN3Car12UpdatePhysicEf+0xa68>)
  33bcd4:	f743 ea5a 	blx	27f18c <_stack+0x1ff18c>
  33bcd8:	9908      	ldr	r1, [sp, #32]
  33bcda:	1c05      	adds	r5, r0, #0
  33bcdc:	f743 ea56 	blx	27f18c <_stack+0x1ff18c>
  33bce0:	9909      	ldr	r1, [sp, #36]
  33bce2:	9008      	str	r0, [sp, #32]
  33bce4:	1c28      	adds	r0, r5, #0
  33bce6:	f743 ea52 	blx	27f18c <_stack+0x1ff18c>
  33bcea:	4651      	mov	r1, sl
  33bcec:	9009      	str	r0, [sp, #36]
  33bcee:	9802      	ldr	r0, [sp, #8]
  33bcf0:	f743 ea4c 	blx	27f18c <_stack+0x1ff18c>
  33bcf4:	1c39      	adds	r1, r7, #0
  33bcf6:	1c05      	adds	r5, r0, #0
  33bcf8:	9804      	ldr	r0, [sp, #16]
  33bcfa:	f743 ea48 	blx	27f18c <_stack+0x1ff18c>
  33bcfe:	1c01      	adds	r1, r0, #0
  33bd00:	1c28      	adds	r0, r5, #0
  33bd02:	f743 e96c 	blx	27efdc <_stack+0x1fefdc>
  33bd06:	49a9      	ldr	r1, [pc, #676]	(33bfac <_ZN3Car12UpdatePhysicEf+0xa6c>)
  33bd08:	f743 ea40 	blx	27f18c <_stack+0x1ff18c>
  33bd0c:	1c01      	adds	r1, r0, #0
  33bd0e:	4640      	mov	r0, r8
  33bd10:	f743 ea3c 	blx	27f18c <_stack+0x1ff18c>
  33bd14:	49a4      	ldr	r1, [pc, #656]	(33bfa8 <_ZN3Car12UpdatePhysicEf+0xa68>)
  33bd16:	f743 ea3a 	blx	27f18c <_stack+0x1ff18c>
  33bd1a:	9902      	ldr	r1, [sp, #8]
  33bd1c:	1c05      	adds	r5, r0, #0
  33bd1e:	f743 ea36 	blx	27f18c <_stack+0x1ff18c>
  33bd22:	9904      	ldr	r1, [sp, #16]
  33bd24:	9005      	str	r0, [sp, #20]
  33bd26:	1c28      	adds	r0, r5, #0
  33bd28:	f743 ea30 	blx	27f18c <_stack+0x1ff18c>
  33bd2c:	9006      	str	r0, [sp, #24]
  33bd2e:	2e00      	cmp	r6, #0
  33bd30:	d100      	bne.n	33bd34 <_ZN3Car12UpdatePhysicEf+0x7f4>
  33bd32:	e614      	b.n	33b95e <_ZN3Car12UpdatePhysicEf+0x41e>
  33bd34:	1c30      	adds	r0, r6, #0
  33bd36:	f7d0 fb9b 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  33bd3a:	2800      	cmp	r0, #0
  33bd3c:	d100      	bne.n	33bd40 <_ZN3Car12UpdatePhysicEf+0x800>
  33bd3e:	e60e      	b.n	33b95e <_ZN3Car12UpdatePhysicEf+0x41e>
  33bd40:	2398      	movs	r3, #152
  33bd42:	58e0      	ldr	r0, [r4, r3]
  33bd44:	f742 ed6c 	blx	27e820 <_stack+0x1fe820>
  33bd48:	23a8      	movs	r3, #168
  33bd4a:	58e3      	ldr	r3, [r4, r3]
  33bd4c:	4680      	mov	r8, r0
  33bd4e:	4641      	mov	r1, r8
  33bd50:	469b      	mov	fp, r3
  33bd52:	239c      	movs	r3, #156
  33bd54:	58e3      	ldr	r3, [r4, r3]
  33bd56:	4896      	ldr	r0, [pc, #600]	(33bfb0 <_ZN3Car12UpdatePhysicEf+0xa70>)
  33bd58:	469a      	mov	sl, r3
  33bd5a:	f743 e9ac 	blx	27f0b4 <_stack+0x1ff0b4>
  33bd5e:	1c05      	adds	r5, r0, #0
  33bd60:	9805      	ldr	r0, [sp, #20]
  33bd62:	1c01      	adds	r1, r0, #0
  33bd64:	f743 ea12 	blx	27f18c <_stack+0x1ff18c>
  33bd68:	1c06      	adds	r6, r0, #0
  33bd6a:	9806      	ldr	r0, [sp, #24]
  33bd6c:	1c01      	adds	r1, r0, #0
  33bd6e:	f743 ea0e 	blx	27f18c <_stack+0x1ff18c>
  33bd72:	1c01      	adds	r1, r0, #0
  33bd74:	1c30      	adds	r0, r6, #0
  33bd76:	f743 e932 	blx	27efdc <_stack+0x1fefdc>
  33bd7a:	1c01      	adds	r1, r0, #0
  33bd7c:	1c28      	adds	r0, r5, #0
  33bd7e:	f743 ea06 	blx	27f18c <_stack+0x1ff18c>
  33bd82:	1c01      	adds	r1, r0, #0
  33bd84:	1c28      	adds	r0, r5, #0
  33bd86:	f743 ea02 	blx	27f18c <_stack+0x1ff18c>
  33bd8a:	2599      	movs	r5, #153
  33bd8c:	00ad      	lsls	r5, r5, #2
  33bd8e:	5966      	ldr	r6, [r4, r5]
  33bd90:	1c07      	adds	r7, r0, #0
  33bd92:	2100      	movs	r1, #0
  33bd94:	1c30      	adds	r0, r6, #0
  33bd96:	9604      	str	r6, [sp, #16]
  33bd98:	f742 ed4e 	blx	27e838 <_stack+0x1fe838>
  33bd9c:	2800      	cmp	r0, #0
  33bd9e:	d101      	bne.n	33bda4 <_ZN3Car12UpdatePhysicEf+0x864>
  33bda0:	f000 fd36 	bl	33c810 <_ZN3Car12UpdatePhysicEf+0x12d0>
  33bda4:	9904      	ldr	r1, [sp, #16]
  33bda6:	9803      	ldr	r0, [sp, #12]
  33bda8:	f743 e918 	blx	27efdc <_stack+0x1fefdc>
  33bdac:	1c06      	adds	r6, r0, #0
  33bdae:	5160      	str	r0, [r4, r5]
  33bdb0:	20fe      	movs	r0, #254
  33bdb2:	0580      	lsls	r0, r0, #22
  33bdb4:	4681      	mov	r9, r0
  33bdb6:	4649      	mov	r1, r9
  33bdb8:	1c30      	adds	r0, r6, #0
  33bdba:	f742 ed3e 	blx	27e838 <_stack+0x1fe838>
  33bdbe:	2800      	cmp	r0, #0
  33bdc0:	d002      	beq.n	33bdc8 <_ZN3Car12UpdatePhysicEf+0x888>
  33bdc2:	4649      	mov	r1, r9
  33bdc4:	5161      	str	r1, [r4, r5]
  33bdc6:	464e      	mov	r6, r9
  33bdc8:	4640      	mov	r0, r8
  33bdca:	497a      	ldr	r1, [pc, #488]	(33bfb4 <_ZN3Car12UpdatePhysicEf+0xa74>)
  33bdcc:	f743 e9de 	blx	27f18c <_stack+0x1ff18c>
  33bdd0:	4977      	ldr	r1, [pc, #476]	(33bfb0 <_ZN3Car12UpdatePhysicEf+0xa70>)
  33bdd2:	f743 e970 	blx	27f0b4 <_stack+0x1ff0b4>
  33bdd6:	4680      	mov	r8, r0
  33bdd8:	20fe      	movs	r0, #254
  33bdda:	1c31      	adds	r1, r6, #0
  33bddc:	0580      	lsls	r0, r0, #22
  33bdde:	f742 ed62 	blx	27e8a4 <_stack+0x1fe8a4>
  33bde2:	1c31      	adds	r1, r6, #0
  33bde4:	4681      	mov	r9, r0
  33bde6:	4640      	mov	r0, r8
  33bde8:	f743 e9d0 	blx	27f18c <_stack+0x1ff18c>
  33bdec:	1c01      	adds	r1, r0, #0
  33bdee:	4648      	mov	r0, r9
  33bdf0:	f743 e8f4 	blx	27efdc <_stack+0x1fefdc>
  33bdf4:	1c05      	adds	r5, r0, #0
  33bdf6:	1c29      	adds	r1, r5, #0
  33bdf8:	9808      	ldr	r0, [sp, #32]
  33bdfa:	f743 e9c8 	blx	27f18c <_stack+0x1ff18c>
  33bdfe:	1c29      	adds	r1, r5, #0
  33be00:	9008      	str	r0, [sp, #32]
  33be02:	9809      	ldr	r0, [sp, #36]
  33be04:	f743 e9c2 	blx	27f18c <_stack+0x1ff18c>
  33be08:	4641      	mov	r1, r8
  33be0a:	9009      	str	r0, [sp, #36]
  33be0c:	4658      	mov	r0, fp
  33be0e:	f743 e9be 	blx	27f18c <_stack+0x1ff18c>
  33be12:	1c31      	adds	r1, r6, #0
  33be14:	f743 e9ba 	blx	27f18c <_stack+0x1ff18c>
  33be18:	1c01      	adds	r1, r0, #0
  33be1a:	4648      	mov	r0, r9
  33be1c:	f743 e8de 	blx	27efdc <_stack+0x1fefdc>
  33be20:	1c05      	adds	r5, r0, #0
  33be22:	1c29      	adds	r1, r5, #0
  33be24:	9805      	ldr	r0, [sp, #20]
  33be26:	f743 e9b2 	blx	27f18c <_stack+0x1ff18c>
  33be2a:	1c29      	adds	r1, r5, #0
  33be2c:	9005      	str	r0, [sp, #20]
  33be2e:	9806      	ldr	r0, [sp, #24]
  33be30:	f743 e9ac 	blx	27f18c <_stack+0x1ff18c>
  33be34:	4960      	ldr	r1, [pc, #384]	(33bfb8 <_ZN3Car12UpdatePhysicEf+0xa78>)
  33be36:	9006      	str	r0, [sp, #24]
  33be38:	4650      	mov	r0, sl
  33be3a:	f743 e9a8 	blx	27f18c <_stack+0x1ff18c>
  33be3e:	1c01      	adds	r1, r0, #0
  33be40:	1c38      	adds	r0, r7, #0
  33be42:	f742 eece 	blx	27ebe0 <_stack+0x1febe0>
  33be46:	2800      	cmp	r0, #0
  33be48:	d014      	beq.n	33be74 <_ZN3Car12UpdatePhysicEf+0x934>
  33be4a:	2399      	movs	r3, #153
  33be4c:	009b      	lsls	r3, r3, #2
  33be4e:	2200      	movs	r2, #0
  33be50:	50e2      	str	r2, [r4, r3]
  33be52:	23a0      	movs	r3, #160
  33be54:	009b      	lsls	r3, r3, #2
  33be56:	58e2      	ldr	r2, [r4, r3]
  33be58:	9e07      	ldr	r6, [sp, #28]
  33be5a:	4b58      	ldr	r3, [pc, #352]	(33bfbc <_ZN3Car12UpdatePhysicEf+0xa7c>)
  33be5c:	58f3      	ldr	r3, [r6, r3]
  33be5e:	6818      	ldr	r0, [r3, #0]
  33be60:	1c01      	adds	r1, r0, #0
  33be62:	1e4d      	subs	r5, r1, #1
  33be64:	41a9      	sbcs	r1, r5
  33be66:	1d03      	adds	r3, r0, #4
  33be68:	4249      	negs	r1, r1
  33be6a:	400b      	ands	r3, r1
  33be6c:	4293      	cmp	r3, r2
  33be6e:	d101      	bne.n	33be74 <_ZN3Car12UpdatePhysicEf+0x934>
  33be70:	f001 f8ee 	bl	33d050 <_ZN3Car12UpdatePhysicEf+0x1b10>
  33be74:	2384      	movs	r3, #132
  33be76:	58e3      	ldr	r3, [r4, r3]
  33be78:	2b00      	cmp	r3, #0
  33be7a:	dc00      	bgt.n	33be7e <_ZN3Car12UpdatePhysicEf+0x93e>
  33be7c:	e56f      	b.n	33b95e <_ZN3Car12UpdatePhysicEf+0x41e>
  33be7e:	23f5      	movs	r3, #245
  33be80:	2700      	movs	r7, #0
  33be82:	2234      	movs	r2, #52
  33be84:	009b      	lsls	r3, r3, #2
  33be86:	46b8      	mov	r8, r7
  33be88:	2688      	movs	r6, #136
  33be8a:	4693      	mov	fp, r2
  33be8c:	9302      	str	r3, [sp, #8]
  33be8e:	1c25      	adds	r5, r4, #0
  33be90:	e049      	b.n	33bf26 <_ZN3Car12UpdatePhysicEf+0x9e6>
  33be92:	4650      	mov	r0, sl
  33be94:	4458      	add	r0, fp
  33be96:	7803      	ldrb	r3, [r0, #0]
  33be98:	2b00      	cmp	r3, #0
  33be9a:	d056      	beq.n	33bf4a <_ZN3Car12UpdatePhysicEf+0xa0a>
  33be9c:	9902      	ldr	r1, [sp, #8]
  33be9e:	22b4      	movs	r2, #180
  33bea0:	5868      	ldr	r0, [r5, r1]
  33bea2:	58a9      	ldr	r1, [r5, r2]
  33bea4:	f742 ed6a 	blx	27e97c <_stack+0x1fe97c>
  33bea8:	2800      	cmp	r0, #0
  33beaa:	d04e      	beq.n	33bf4a <_ZN3Car12UpdatePhysicEf+0xa0a>
  33beac:	2399      	movs	r3, #153
  33beae:	009b      	lsls	r3, r3, #2
  33beb0:	58eb      	ldr	r3, [r5, r3]
  33beb2:	2100      	movs	r1, #0
  33beb4:	1c18      	adds	r0, r3, #0
  33beb6:	4699      	mov	r9, r3
  33beb8:	f742 eb62 	blx	27e580 <_stack+0x1fe580>
  33bebc:	2800      	cmp	r0, #0
  33bebe:	d001      	beq.n	33bec4 <_ZN3Car12UpdatePhysicEf+0x984>
  33bec0:	f000 fe54 	bl	33cb6c <_ZN3Car12UpdatePhysicEf+0x162c>
  33bec4:	9804      	ldr	r0, [sp, #16]
  33bec6:	2100      	movs	r1, #0
  33bec8:	f742 eb5a 	blx	27e580 <_stack+0x1fe580>
  33becc:	2800      	cmp	r0, #0
  33bece:	d101      	bne.n	33bed4 <_ZN3Car12UpdatePhysicEf+0x994>
  33bed0:	f000 fe4c 	bl	33cb6c <_ZN3Car12UpdatePhysicEf+0x162c>
  33bed4:	4651      	mov	r1, sl
  33bed6:	6848      	ldr	r0, [r1, #4]
  33bed8:	2101      	movs	r1, #1
  33beda:	6803      	ldr	r3, [r0, #0]
  33bedc:	6c9b      	ldr	r3, [r3, #72]
  33bede:	4798      	blx	r3
  33bee0:	6923      	ldr	r3, [r4, #16]
  33bee2:	6960      	ldr	r0, [r4, #20]
  33bee4:	6822      	ldr	r2, [r4, #0]
  33bee6:	18c0      	adds	r0, r0, r3
  33bee8:	4692      	mov	sl, r2
  33beea:	f742 ef52 	blx	27ed90 <_stack+0x1fed90>
  33beee:	21fc      	movs	r1, #252
  33bef0:	0589      	lsls	r1, r1, #22
  33bef2:	f743 e94c 	blx	27f18c <_stack+0x1ff18c>
  33bef6:	f742 ed4e 	blx	27e994 <_stack+0x1fe994>
  33befa:	1c01      	adds	r1, r0, #0
  33befc:	4650      	mov	r0, sl
  33befe:	68c3      	ldr	r3, [r0, #12]
  33bf00:	1c20      	adds	r0, r4, #0
  33bf02:	4798      	blx	r3
  33bf04:	6823      	ldr	r3, [r4, #0]
  33bf06:	21fe      	movs	r1, #254
  33bf08:	1c20      	adds	r0, r4, #0
  33bf0a:	6c9b      	ldr	r3, [r3, #72]
  33bf0c:	0589      	lsls	r1, r1, #22
  33bf0e:	4798      	blx	r3
  33bf10:	59ab      	ldr	r3, [r5, r6]
  33bf12:	2201      	movs	r2, #1
  33bf14:	19db      	adds	r3, r3, r7
  33bf16:	721a      	strb	r2, [r3, #8]
  33bf18:	2384      	movs	r3, #132
  33bf1a:	58eb      	ldr	r3, [r5, r3]
  33bf1c:	2101      	movs	r1, #1
  33bf1e:	4488      	add	r8, r1
  33bf20:	3748      	adds	r7, #72
  33bf22:	4543      	cmp	r3, r8
  33bf24:	dd3c      	ble.n	33bfa0 <_ZN3Car12UpdatePhysicEf+0xa60>
  33bf26:	59ab      	ldr	r3, [r5, r6]
  33bf28:	19db      	adds	r3, r3, r7
  33bf2a:	6858      	ldr	r0, [r3, #4]
  33bf2c:	f0ad fae2 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  33bf30:	6803      	ldr	r3, [r0, #0]
  33bf32:	6898      	ldr	r0, [r3, #8]
  33bf34:	6803      	ldr	r3, [r0, #0]
  33bf36:	6c5b      	ldr	r3, [r3, #68]
  33bf38:	4798      	blx	r3
  33bf3a:	1e04      	subs	r4, r0, #0
  33bf3c:	d0ec      	beq.n	33bf18 <_ZN3Car12UpdatePhysicEf+0x9d8>
  33bf3e:	59ab      	ldr	r3, [r5, r6]
  33bf40:	19db      	adds	r3, r3, r7
  33bf42:	469a      	mov	sl, r3
  33bf44:	7a1b      	ldrb	r3, [r3, #8]
  33bf46:	2b00      	cmp	r3, #0
  33bf48:	d0a3      	beq.n	33be92 <_ZN3Car12UpdatePhysicEf+0x952>
  33bf4a:	2399      	movs	r3, #153
  33bf4c:	009b      	lsls	r3, r3, #2
  33bf4e:	58eb      	ldr	r3, [r5, r3]
  33bf50:	4699      	mov	r9, r3
  33bf52:	4648      	mov	r0, r9
  33bf54:	2100      	movs	r1, #0
  33bf56:	f742 eb14 	blx	27e580 <_stack+0x1fe580>
  33bf5a:	2800      	cmp	r0, #0
  33bf5c:	d101      	bne.n	33bf62 <_ZN3Car12UpdatePhysicEf+0xa22>
  33bf5e:	f000 fdf2 	bl	33cb46 <_ZN3Car12UpdatePhysicEf+0x1606>
  33bf62:	23c0      	movs	r3, #192
  33bf64:	005b      	lsls	r3, r3, #1
  33bf66:	58eb      	ldr	r3, [r5, r3]
  33bf68:	0799      	lsls	r1, r3, #30
  33bf6a:	d504      	bpl.n	33bf76 <_ZN3Car12UpdatePhysicEf+0xa36>
  33bf6c:	6e6b      	ldr	r3, [r5, #100]
  33bf6e:	2b01      	cmp	r3, #1
  33bf70:	d101      	bne.n	33bf76 <_ZN3Car12UpdatePhysicEf+0xa36>
  33bf72:	f000 fde8 	bl	33cb46 <_ZN3Car12UpdatePhysicEf+0x1606>
  33bf76:	6823      	ldr	r3, [r4, #0]
  33bf78:	6921      	ldr	r1, [r4, #16]
  33bf7a:	1c20      	adds	r0, r4, #0
  33bf7c:	68db      	ldr	r3, [r3, #12]
  33bf7e:	4798      	blx	r3
  33bf80:	6823      	ldr	r3, [r4, #0]
  33bf82:	1c20      	adds	r0, r4, #0
  33bf84:	2100      	movs	r1, #0
  33bf86:	6c9b      	ldr	r3, [r3, #72]
  33bf88:	4798      	blx	r3
  33bf8a:	59ab      	ldr	r3, [r5, r6]
  33bf8c:	2000      	movs	r0, #0
  33bf8e:	2101      	movs	r1, #1
  33bf90:	19db      	adds	r3, r3, r7
  33bf92:	7218      	strb	r0, [r3, #8]
  33bf94:	2384      	movs	r3, #132
  33bf96:	58eb      	ldr	r3, [r5, r3]
  33bf98:	4488      	add	r8, r1
  33bf9a:	3748      	adds	r7, #72
  33bf9c:	4543      	cmp	r3, r8
  33bf9e:	dcc2      	bgt.n	33bf26 <_ZN3Car12UpdatePhysicEf+0x9e6>
  33bfa0:	1c2c      	adds	r4, r5, #0
  33bfa2:	e4dc      	b.n	33b95e <_ZN3Car12UpdatePhysicEf+0x41e>
  33bfa4:	bec00000 	.word	0xbec00000
  33bfa8:	3e19999a 	.word	0x3e19999a
  33bfac:	bfc00000 	.word	0xbfc00000
  33bfb0:	447a0000 	.word	0x447a0000
  33bfb4:	3e99999a 	.word	0x3e99999a
  33bfb8:	466a6000 	.word	0x466a6000
  33bfbc:	00002844 	.word	0x00002844
  33bfc0:	4be1      	ldr	r3, [pc, #900]	(33c348 <_ZN3Car12UpdatePhysicEf+0xe08>)
  33bfc2:	5ce3      	ldrb	r3, [r4, r3]
  33bfc4:	07de      	lsls	r6, r3, #31
  33bfc6:	d451      	bmi.n	33c06c <_ZN3Car12UpdatePhysicEf+0xb2c>
  33bfc8:	23a0      	movs	r3, #160
  33bfca:	009b      	lsls	r3, r3, #2
  33bfcc:	58e0      	ldr	r0, [r4, r3]
  33bfce:	25bc      	movs	r5, #188
  33bfd0:	006d      	lsls	r5, r5, #1
  33bfd2:	5966      	ldr	r6, [r4, r5]
  33bfd4:	2800      	cmp	r0, #0
  33bfd6:	d101      	bne.n	33bfdc <_ZN3Car12UpdatePhysicEf+0xa9c>
  33bfd8:	f000 fc0a 	bl	33c7f0 <_ZN3Car12UpdatePhysicEf+0x12b0>
  33bfdc:	f7d0 fa48 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  33bfe0:	2800      	cmp	r0, #0
  33bfe2:	d101      	bne.n	33bfe8 <_ZN3Car12UpdatePhysicEf+0xaa8>
  33bfe4:	f000 fc04 	bl	33c7f0 <_ZN3Car12UpdatePhysicEf+0x12b0>
  33bfe8:	5965      	ldr	r5, [r4, r5]
  33bfea:	2100      	movs	r1, #0
  33bfec:	1c28      	adds	r0, r5, #0
  33bfee:	f742 eac8 	blx	27e580 <_stack+0x1fe580>
  33bff2:	2800      	cmp	r0, #0
  33bff4:	d101      	bne.n	33bffa <_ZN3Car12UpdatePhysicEf+0xaba>
  33bff6:	f000 fdda 	bl	33cbae <_ZN3Car12UpdatePhysicEf+0x166e>
  33bffa:	2500      	movs	r5, #0
  33bffc:	23a0      	movs	r3, #160
  33bffe:	58e0      	ldr	r0, [r4, r3]
  33c000:	49d2      	ldr	r1, [pc, #840]	(33c34c <_ZN3Car12UpdatePhysicEf+0xe0c>)
  33c002:	f743 e8c4 	blx	27f18c <_stack+0x1ff18c>
  33c006:	1c01      	adds	r1, r0, #0
  33c008:	1c28      	adds	r0, r5, #0
  33c00a:	f743 e8c0 	blx	27f18c <_stack+0x1ff18c>
  33c00e:	23ba      	movs	r3, #186
  33c010:	005b      	lsls	r3, r3, #1
  33c012:	5ce3      	ldrb	r3, [r4, r3]
  33c014:	2b00      	cmp	r3, #0
  33c016:	d001      	beq.n	33c01c <_ZN3Car12UpdatePhysicEf+0xadc>
  33c018:	f000 fdc5 	bl	33cba6 <_ZN3Car12UpdatePhysicEf+0x1666>
  33c01c:	49cc      	ldr	r1, [pc, #816]	(33c350 <_ZN3Car12UpdatePhysicEf+0xe10>)
  33c01e:	f743 e8b6 	blx	27f18c <_stack+0x1ff18c>
  33c022:	22f5      	movs	r2, #245
  33c024:	23a8      	movs	r3, #168
  33c026:	0092      	lsls	r2, r2, #2
  33c028:	009b      	lsls	r3, r3, #2
  33c02a:	58e1      	ldr	r1, [r4, r3]
  33c02c:	1c05      	adds	r5, r0, #0
  33c02e:	58a0      	ldr	r0, [r4, r2]
  33c030:	f743 e840 	blx	27f0b4 <_stack+0x1ff0b4>
  33c034:	2384      	movs	r3, #132
  33c036:	005b      	lsls	r3, r3, #1
  33c038:	58e1      	ldr	r1, [r4, r3]
  33c03a:	f743 e8a8 	blx	27f18c <_stack+0x1ff18c>
  33c03e:	1c01      	adds	r1, r0, #0
  33c040:	20fe      	movs	r0, #254
  33c042:	0580      	lsls	r0, r0, #22
  33c044:	f742 ec2e 	blx	27e8a4 <_stack+0x1fe8a4>
  33c048:	1c01      	adds	r1, r0, #0
  33c04a:	1c28      	adds	r0, r5, #0
  33c04c:	f743 e89e 	blx	27f18c <_stack+0x1ff18c>
  33c050:	2386      	movs	r3, #134
  33c052:	005b      	lsls	r3, r3, #1
  33c054:	58e1      	ldr	r1, [r4, r3]
  33c056:	f743 e89a 	blx	27f18c <_stack+0x1ff18c>
  33c05a:	2180      	movs	r1, #128
  33c05c:	239a      	movs	r3, #154
  33c05e:	0609      	lsls	r1, r1, #24
  33c060:	009b      	lsls	r3, r3, #2
  33c062:	1840      	adds	r0, r0, r1
  33c064:	50e0      	str	r0, [r4, r3]
  33c066:	2384      	movs	r3, #132
  33c068:	58e3      	ldr	r3, [r4, r3]
  33c06a:	4698      	mov	r8, r3
  33c06c:	229a      	movs	r2, #154
  33c06e:	2394      	movs	r3, #148
  33c070:	0052      	lsls	r2, r2, #1
  33c072:	005b      	lsls	r3, r3, #1
  33c074:	58e1      	ldr	r1, [r4, r3]
  33c076:	58a0      	ldr	r0, [r4, r2]
  33c078:	f742 ec14 	blx	27e8a4 <_stack+0x1fe8a4>
  33c07c:	229c      	movs	r2, #156
  33c07e:	2396      	movs	r3, #150
  33c080:	9008      	str	r0, [sp, #32]
  33c082:	0052      	lsls	r2, r2, #1
  33c084:	005b      	lsls	r3, r3, #1
  33c086:	58e1      	ldr	r1, [r4, r3]
  33c088:	58a0      	ldr	r0, [r4, r2]
  33c08a:	f742 ec0c 	blx	27e8a4 <_stack+0x1fe8a4>
  33c08e:	229e      	movs	r2, #158
  33c090:	2398      	movs	r3, #152
  33c092:	9009      	str	r0, [sp, #36]
  33c094:	0052      	lsls	r2, r2, #1
  33c096:	005b      	lsls	r3, r3, #1
  33c098:	58a0      	ldr	r0, [r4, r2]
  33c09a:	58e1      	ldr	r1, [r4, r3]
  33c09c:	f742 ec02 	blx	27e8a4 <_stack+0x1fe8a4>
  33c0a0:	4642      	mov	r2, r8
  33c0a2:	900a      	str	r0, [sp, #40]
  33c0a4:	2a00      	cmp	r2, #0
  33c0a6:	dc00      	bgt.n	33c0aa <_ZN3Car12UpdatePhysicEf+0xb6a>
  33c0a8:	e0a0      	b.n	33c1ec <_ZN3Car12UpdatePhysicEf+0xcac>
  33c0aa:	49aa      	ldr	r1, [pc, #680]	(33c354 <_ZN3Car12UpdatePhysicEf+0xe14>)
  33c0ac:	9803      	ldr	r0, [sp, #12]
  33c0ae:	f743 e86e 	blx	27f18c <_stack+0x1ff18c>
  33c0b2:	2601      	movs	r6, #1
  33c0b4:	9006      	str	r0, [sp, #24]
  33c0b6:	23d0      	movs	r3, #208
  33c0b8:	2000      	movs	r0, #0
  33c0ba:	2100      	movs	r1, #0
  33c0bc:	4699      	mov	r9, r3
  33c0be:	46b2      	mov	sl, r6
  33c0c0:	4680      	mov	r8, r0
  33c0c2:	9105      	str	r1, [sp, #20]
  33c0c4:	2788      	movs	r7, #136
  33c0c6:	e017      	b.n	33c0f8 <_ZN3Car12UpdatePhysicEf+0xbb8>
  33c0c8:	59e5      	ldr	r5, [r4, r7]
  33c0ca:	2100      	movs	r1, #0
  33c0cc:	468b      	mov	fp, r1
  33c0ce:	4445      	add	r5, r8
  33c0d0:	6b2e      	ldr	r6, [r5, #48]
  33c0d2:	9804      	ldr	r0, [sp, #16]
  33c0d4:	4659      	mov	r1, fp
  33c0d6:	f742 ef82 	blx	27efdc <_stack+0x1fefdc>
  33c0da:	1c31      	adds	r1, r6, #0
  33c0dc:	f742 ef7e 	blx	27efdc <_stack+0x1fefdc>
  33c0e0:	2301      	movs	r3, #1
  33c0e2:	6328      	str	r0, [r5, #48]
  33c0e4:	2084      	movs	r0, #132
  33c0e6:	449a      	add	sl, r3
  33c0e8:	9902      	ldr	r1, [sp, #8]
  33c0ea:	5823      	ldr	r3, [r4, r0]
  33c0ec:	2248      	movs	r2, #72
  33c0ee:	26d0      	movs	r6, #208
  33c0f0:	4490      	add	r8, r2
  33c0f2:	44b1      	add	r9, r6
  33c0f4:	428b      	cmp	r3, r1
  33c0f6:	dd79      	ble.n	33c1ec <_ZN3Car12UpdatePhysicEf+0xcac>
  33c0f8:	69a6      	ldr	r6, [r4, #24]
  33c0fa:	4652      	mov	r2, sl
  33c0fc:	9202      	str	r2, [sp, #8]
  33c0fe:	2e00      	cmp	r6, #0
  33c100:	d027      	beq.n	33c152 <_ZN3Car12UpdatePhysicEf+0xc12>
  33c102:	6b35      	ldr	r5, [r6, #48]
  33c104:	2080      	movs	r0, #128
  33c106:	0600      	lsls	r0, r0, #24
  33c108:	444d      	add	r5, r9
  33c10a:	6aa9      	ldr	r1, [r5, #40]
  33c10c:	1809      	adds	r1, r1, r0
  33c10e:	9808      	ldr	r0, [sp, #32]
  33c110:	f743 e83c 	blx	27f18c <_stack+0x1ff18c>
  33c114:	6ae9      	ldr	r1, [r5, #44]
  33c116:	2280      	movs	r2, #128
  33c118:	0612      	lsls	r2, r2, #24
  33c11a:	1889      	adds	r1, r1, r2
  33c11c:	4683      	mov	fp, r0
  33c11e:	9809      	ldr	r0, [sp, #36]
  33c120:	f743 e834 	blx	27f18c <_stack+0x1ff18c>
  33c124:	1c01      	adds	r1, r0, #0
  33c126:	4658      	mov	r0, fp
  33c128:	f742 ef58 	blx	27efdc <_stack+0x1fefdc>
  33c12c:	6b29      	ldr	r1, [r5, #48]
  33c12e:	2380      	movs	r3, #128
  33c130:	061b      	lsls	r3, r3, #24
  33c132:	18c9      	adds	r1, r1, r3
  33c134:	4683      	mov	fp, r0
  33c136:	980a      	ldr	r0, [sp, #40]
  33c138:	f743 e828 	blx	27f18c <_stack+0x1ff18c>
  33c13c:	1c01      	adds	r1, r0, #0
  33c13e:	4658      	mov	r0, fp
  33c140:	f742 ef4c 	blx	27efdc <_stack+0x1fefdc>
  33c144:	4984      	ldr	r1, [pc, #528]	(33c358 <_ZN3Car12UpdatePhysicEf+0xe18>)
  33c146:	f743 e822 	blx	27f18c <_stack+0x1ff18c>
  33c14a:	9903      	ldr	r1, [sp, #12]
  33c14c:	f743 e81e 	blx	27f18c <_stack+0x1ff18c>
  33c150:	9005      	str	r0, [sp, #20]
  33c152:	9905      	ldr	r1, [sp, #20]
  33c154:	9806      	ldr	r0, [sp, #24]
  33c156:	f742 ef42 	blx	27efdc <_stack+0x1fefdc>
  33c15a:	9004      	str	r0, [sp, #16]
  33c15c:	59e1      	ldr	r1, [r4, r7]
  33c15e:	4441      	add	r1, r8
  33c160:	6948      	ldr	r0, [r1, #20]
  33c162:	310c      	adds	r1, #12
  33c164:	4683      	mov	fp, r0
  33c166:	1c30      	adds	r0, r6, #0
  33c168:	f769 fbae 	bl	2a58c8 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  33c16c:	1c05      	adds	r5, r0, #0
  33c16e:	1c29      	adds	r1, r5, #0
  33c170:	4658      	mov	r0, fp
  33c172:	f742 ed36 	blx	27ebe0 <_stack+0x1febe0>
  33c176:	2800      	cmp	r0, #0
  33c178:	d0a6      	beq.n	33c0c8 <_ZN3Car12UpdatePhysicEf+0xb88>
  33c17a:	9a04      	ldr	r2, [sp, #16]
  33c17c:	2380      	movs	r3, #128
  33c17e:	061b      	lsls	r3, r3, #24
  33c180:	1c29      	adds	r1, r5, #0
  33c182:	4658      	mov	r0, fp
  33c184:	18d6      	adds	r6, r2, r3
  33c186:	f742 eb8e 	blx	27e8a4 <_stack+0x1fe8a4>
  33c18a:	1c01      	adds	r1, r0, #0
  33c18c:	1c30      	adds	r0, r6, #0
  33c18e:	26b8      	movs	r6, #184
  33c190:	f742 effc 	blx	27f18c <_stack+0x1ff18c>
  33c194:	59a1      	ldr	r1, [r4, r6]
  33c196:	f742 ef8e 	blx	27f0b4 <_stack+0x1ff0b4>
  33c19a:	59e5      	ldr	r5, [r4, r7]
  33c19c:	496f      	ldr	r1, [pc, #444]	(33c35c <_ZN3Car12UpdatePhysicEf+0xe1c>)
  33c19e:	4683      	mov	fp, r0
  33c1a0:	4445      	add	r5, r8
  33c1a2:	6b2e      	ldr	r6, [r5, #48]
  33c1a4:	1c30      	adds	r0, r6, #0
  33c1a6:	4008      	ands	r0, r1
  33c1a8:	2100      	movs	r1, #0
  33c1aa:	f742 eb46 	blx	27e838 <_stack+0x1fe838>
  33c1ae:	2800      	cmp	r0, #0
  33c1b0:	d08f      	beq.n	33c0d2 <_ZN3Car12UpdatePhysicEf+0xb92>
  33c1b2:	496b      	ldr	r1, [pc, #428]	(33c360 <_ZN3Car12UpdatePhysicEf+0xe20>)
  33c1b4:	9803      	ldr	r0, [sp, #12]
  33c1b6:	f742 efea 	blx	27f18c <_stack+0x1ff18c>
  33c1ba:	2100      	movs	r1, #0
  33c1bc:	900c      	str	r0, [sp, #48]
  33c1be:	1c30      	adds	r0, r6, #0
  33c1c0:	f742 eb3a 	blx	27e838 <_stack+0x1fe838>
  33c1c4:	2800      	cmp	r0, #0
  33c1c6:	d008      	beq.n	33c1da <_ZN3Car12UpdatePhysicEf+0xc9a>
  33c1c8:	1c30      	adds	r0, r6, #0
  33c1ca:	990c      	ldr	r1, [sp, #48]
  33c1cc:	f742 eb6a 	blx	27e8a4 <_stack+0x1fe8a4>
  33c1d0:	6328      	str	r0, [r5, #48]
  33c1d2:	59e5      	ldr	r5, [r4, r7]
  33c1d4:	4445      	add	r5, r8
  33c1d6:	6b2e      	ldr	r6, [r5, #48]
  33c1d8:	e77b      	b.n	33c0d2 <_ZN3Car12UpdatePhysicEf+0xb92>
  33c1da:	1c30      	adds	r0, r6, #0
  33c1dc:	990c      	ldr	r1, [sp, #48]
  33c1de:	f742 eefe 	blx	27efdc <_stack+0x1fefdc>
  33c1e2:	6328      	str	r0, [r5, #48]
  33c1e4:	59e5      	ldr	r5, [r4, r7]
  33c1e6:	4445      	add	r5, r8
  33c1e8:	6b2e      	ldr	r6, [r5, #48]
  33c1ea:	e772      	b.n	33c0d2 <_ZN3Car12UpdatePhysicEf+0xb92>
  33c1ec:	2388      	movs	r3, #136
  33c1ee:	58e5      	ldr	r5, [r4, r3]
  33c1f0:	2100      	movs	r1, #0
  33c1f2:	2700      	movs	r7, #0
  33c1f4:	6aaa      	ldr	r2, [r5, #40]
  33c1f6:	1c10      	adds	r0, r2, #0
  33c1f8:	4692      	mov	sl, r2
  33c1fa:	f742 ecf2 	blx	27ebe0 <_stack+0x1febe0>
  33c1fe:	2800      	cmp	r0, #0
  33c200:	d000      	beq.n	33c204 <_ZN3Car12UpdatePhysicEf+0xcc4>
  33c202:	2701      	movs	r7, #1
  33c204:	063f      	lsls	r7, r7, #24
  33c206:	0e3f      	lsrs	r7, r7, #24
  33c208:	2f00      	cmp	r7, #0
  33c20a:	d100      	bne.n	33c20e <_ZN3Car12UpdatePhysicEf+0xcce>
  33c20c:	e1a2      	b.n	33c554 <_ZN3Car12UpdatePhysicEf+0x1014>
  33c20e:	1c2b      	adds	r3, r5, #0
  33c210:	33d8      	adds	r3, #216
  33c212:	6a98      	ldr	r0, [r3, #40]
  33c214:	2100      	movs	r1, #0
  33c216:	f742 ece4 	blx	27ebe0 <_stack+0x1febe0>
  33c21a:	2800      	cmp	r0, #0
  33c21c:	d100      	bne.n	33c220 <_ZN3Car12UpdatePhysicEf+0xce0>
  33c21e:	e2e1      	b.n	33c7e4 <_ZN3Car12UpdatePhysicEf+0x12a4>
  33c220:	2048      	movs	r0, #72
  33c222:	1940      	adds	r0, r0, r5
  33c224:	6a86      	ldr	r6, [r0, #40]
  33c226:	4680      	mov	r8, r0
  33c228:	4681      	mov	r9, r0
  33c22a:	2100      	movs	r1, #0
  33c22c:	1c30      	adds	r0, r6, #0
  33c22e:	f742 eb04 	blx	27e838 <_stack+0x1fe838>
  33c232:	2800      	cmp	r0, #0
  33c234:	d100      	bne.n	33c238 <_ZN3Car12UpdatePhysicEf+0xcf8>
  33c236:	e192      	b.n	33c55e <_ZN3Car12UpdatePhysicEf+0x101e>
  33c238:	1c2b      	adds	r3, r5, #0
  33c23a:	3390      	adds	r3, #144
  33c23c:	6a98      	ldr	r0, [r3, #40]
  33c23e:	2100      	movs	r1, #0
  33c240:	f742 eafa 	blx	27e838 <_stack+0x1fe838>
  33c244:	2800      	cmp	r0, #0
  33c246:	d100      	bne.n	33c24a <_ZN3Car12UpdatePhysicEf+0xd0a>
  33c248:	e189      	b.n	33c55e <_ZN3Car12UpdatePhysicEf+0x101e>
  33c24a:	2384      	movs	r3, #132
  33c24c:	58e3      	ldr	r3, [r4, r3]
  33c24e:	2b00      	cmp	r3, #0
  33c250:	dc01      	bgt.n	33c256 <_ZN3Car12UpdatePhysicEf+0xd16>
  33c252:	f000 fe7e 	bl	33cf52 <_ZN3Car12UpdatePhysicEf+0x1a12>
  33c256:	2200      	movs	r2, #0
  33c258:	2300      	movs	r3, #0
  33c25a:	2100      	movs	r1, #0
  33c25c:	2684      	movs	r6, #132
  33c25e:	2788      	movs	r7, #136
  33c260:	1c28      	adds	r0, r5, #0
  33c262:	e000      	b.n	33c266 <_ZN3Car12UpdatePhysicEf+0xd26>
  33c264:	59e0      	ldr	r0, [r4, r7]
  33c266:	1880      	adds	r0, r0, r2
  33c268:	6301      	str	r1, [r0, #48]
  33c26a:	59a0      	ldr	r0, [r4, r6]
  33c26c:	3301      	adds	r3, #1
  33c26e:	3248      	adds	r2, #72
  33c270:	4298      	cmp	r0, r3
  33c272:	dcf7      	bgt.n	33c264 <_ZN3Car12UpdatePhysicEf+0xd24>
  33c274:	2388      	movs	r3, #136
  33c276:	58e5      	ldr	r5, [r4, r3]
  33c278:	2700      	movs	r7, #0
  33c27a:	6aa8      	ldr	r0, [r5, #40]
  33c27c:	f742 ecb0 	blx	27ebe0 <_stack+0x1febe0>
  33c280:	2800      	cmp	r0, #0
  33c282:	d000      	beq.n	33c286 <_ZN3Car12UpdatePhysicEf+0xd46>
  33c284:	2701      	movs	r7, #1
  33c286:	2648      	movs	r6, #72
  33c288:	1976      	adds	r6, r6, r5
  33c28a:	46b1      	mov	r9, r6
  33c28c:	6ab6      	ldr	r6, [r6, #40]
  33c28e:	063f      	lsls	r7, r7, #24
  33c290:	0e3f      	lsrs	r7, r7, #24
  33c292:	2f00      	cmp	r7, #0
  33c294:	d01e      	beq.n	33c2d4 <_ZN3Car12UpdatePhysicEf+0xd94>
  33c296:	1c2b      	adds	r3, r5, #0
  33c298:	3390      	adds	r3, #144
  33c29a:	2700      	movs	r7, #0
  33c29c:	6a98      	ldr	r0, [r3, #40]
  33c29e:	1c39      	adds	r1, r7, #0
  33c2a0:	f742 ec9e 	blx	27ebe0 <_stack+0x1febe0>
  33c2a4:	2800      	cmp	r0, #0
  33c2a6:	d014      	beq.n	33c2d2 <_ZN3Car12UpdatePhysicEf+0xd92>
  33c2a8:	20d8      	movs	r0, #216
  33c2aa:	1940      	adds	r0, r0, r5
  33c2ac:	4680      	mov	r8, r0
  33c2ae:	1c39      	adds	r1, r7, #0
  33c2b0:	6a80      	ldr	r0, [r0, #40]
  33c2b2:	f742 eac2 	blx	27e838 <_stack+0x1fe838>
  33c2b6:	2800      	cmp	r0, #0
  33c2b8:	d00b      	beq.n	33c2d2 <_ZN3Car12UpdatePhysicEf+0xd92>
  33c2ba:	1c30      	adds	r0, r6, #0
  33c2bc:	1c39      	adds	r1, r7, #0
  33c2be:	f742 eabc 	blx	27e838 <_stack+0x1fe838>
  33c2c2:	2800      	cmp	r0, #0
  33c2c4:	d006      	beq.n	33c2d4 <_ZN3Car12UpdatePhysicEf+0xd94>
  33c2c6:	4649      	mov	r1, r9
  33c2c8:	4642      	mov	r2, r8
  33c2ca:	630f      	str	r7, [r1, #48]
  33c2cc:	2388      	movs	r3, #136
  33c2ce:	6317      	str	r7, [r2, #48]
  33c2d0:	58e5      	ldr	r5, [r4, r3]
  33c2d2:	6f2e      	ldr	r6, [r5, #112]
  33c2d4:	2700      	movs	r7, #0
  33c2d6:	1c30      	adds	r0, r6, #0
  33c2d8:	1c39      	adds	r1, r7, #0
  33c2da:	f742 ec82 	blx	27ebe0 <_stack+0x1febe0>
  33c2de:	2800      	cmp	r0, #0
  33c2e0:	d008      	beq.n	33c2f4 <_ZN3Car12UpdatePhysicEf+0xdb4>
  33c2e2:	1c2b      	adds	r3, r5, #0
  33c2e4:	33d8      	adds	r3, #216
  33c2e6:	6a98      	ldr	r0, [r3, #40]
  33c2e8:	1c39      	adds	r1, r7, #0
  33c2ea:	f742 ec7a 	blx	27ebe0 <_stack+0x1febe0>
  33c2ee:	2800      	cmp	r0, #0
  33c2f0:	d000      	beq.n	33c2f4 <_ZN3Car12UpdatePhysicEf+0xdb4>
  33c2f2:	e260      	b.n	33c7b6 <_ZN3Car12UpdatePhysicEf+0x1276>
  33c2f4:	6823      	ldr	r3, [r4, #0]
  33c2f6:	ad11      	add	r5, sp, #68
  33c2f8:	1c21      	adds	r1, r4, #0
  33c2fa:	6ddb      	ldr	r3, [r3, #92]
  33c2fc:	1c28      	adds	r0, r5, #0
  33c2fe:	69a6      	ldr	r6, [r4, #24]
  33c300:	4798      	blx	r3
  33c302:	6822      	ldr	r2, [r4, #0]
  33c304:	239c      	movs	r3, #156
  33c306:	1c20      	adds	r0, r4, #0
  33c308:	58d3      	ldr	r3, [r2, r3]
  33c30a:	4798      	blx	r3
  33c30c:	1c03      	adds	r3, r0, #0
  33c30e:	6899      	ldr	r1, [r3, #8]
  33c310:	6940      	ldr	r0, [r0, #20]
  33c312:	f742 eac8 	blx	27e8a4 <_stack+0x1fe8a4>
  33c316:	2300      	movs	r3, #0
  33c318:	1c02      	adds	r2, r0, #0
  33c31a:	1c29      	adds	r1, r5, #0
  33c31c:	1c30      	adds	r0, r6, #0
  33c31e:	9300      	str	r3, [sp, #0]
  33c320:	f772 fb88 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  33c324:	239b      	movs	r3, #155
  33c326:	009b      	lsls	r3, r3, #2
  33c328:	50e0      	str	r0, [r4, r3]
  33c32a:	2384      	movs	r3, #132
  33c32c:	58e3      	ldr	r3, [r4, r3]
  33c32e:	2b00      	cmp	r3, #0
  33c330:	dc00      	bgt.n	33c334 <_ZN3Car12UpdatePhysicEf+0xdf4>
  33c332:	e14c      	b.n	33c5ce <_ZN3Car12UpdatePhysicEf+0x108e>
  33c334:	23d0      	movs	r3, #208
  33c336:	2601      	movs	r6, #1
  33c338:	2000      	movs	r0, #0
  33c33a:	2134      	movs	r1, #52
  33c33c:	469a      	mov	sl, r3
  33c33e:	46b0      	mov	r8, r6
  33c340:	4681      	mov	r9, r0
  33c342:	468b      	mov	fp, r1
  33c344:	e06e      	b.n	33c424 <_ZN3Car12UpdatePhysicEf+0xee4>
  33c346:	46c0      	nop			(mov r8, r8)
  33c348:	00000225 	.word	0x00000225
  33c34c:	3c8efa35 	.word	0x3c8efa35
  33c350:	bf800000 	.word	0xbf800000
  33c354:	c4f52a8f 	.word	0xc4f52a8f
  33c358:	42c80000 	.word	0x42c80000
  33c35c:	7fffffff 	.word	0x7fffffff
  33c360:	44160000 	.word	0x44160000
  33c364:	2301      	movs	r3, #1
  33c366:	465e      	mov	r6, fp
  33c368:	616f      	str	r7, [r5, #20]
  33c36a:	55ab      	strb	r3, [r5, r6]
  33c36c:	23e8      	movs	r3, #232
  33c36e:	58e0      	ldr	r0, [r4, r3]
  33c370:	49d3      	ldr	r1, [pc, #844]	(33c6c0 <_ZN3Car12UpdatePhysicEf+0x1180>)
  33c372:	f742 ef0c 	blx	27f18c <_stack+0x1ff18c>
  33c376:	2180      	movs	r1, #128
  33c378:	0609      	lsls	r1, r1, #24
  33c37a:	1840      	adds	r0, r0, r1
  33c37c:	6be9      	ldr	r1, [r5, #60]
  33c37e:	f742 ef06 	blx	27f18c <_stack+0x1ff18c>
  33c382:	6ba9      	ldr	r1, [r5, #56]
  33c384:	f742 ee96 	blx	27f0b4 <_stack+0x1ff0b4>
  33c388:	6c2f      	ldr	r7, [r5, #64]
  33c38a:	23ec      	movs	r3, #236
  33c38c:	58e1      	ldr	r1, [r4, r3]
  33c38e:	1c06      	adds	r6, r0, #0
  33c390:	1c38      	adds	r0, r7, #0
  33c392:	f742 eefc 	blx	27f18c <_stack+0x1ff18c>
  33c396:	1c01      	adds	r1, r0, #0
  33c398:	1c30      	adds	r0, r6, #0
  33c39a:	f742 ea84 	blx	27e8a4 <_stack+0x1fe8a4>
  33c39e:	49c9      	ldr	r1, [pc, #804]	(33c6c4 <_ZN3Car12UpdatePhysicEf+0x1184>)
  33c3a0:	f742 ea80 	blx	27e8a4 <_stack+0x1fe8a4>
  33c3a4:	1c01      	adds	r1, r0, #0
  33c3a6:	9803      	ldr	r0, [sp, #12]
  33c3a8:	f742 eef0 	blx	27f18c <_stack+0x1ff18c>
  33c3ac:	1c01      	adds	r1, r0, #0
  33c3ae:	1c38      	adds	r0, r7, #0
  33c3b0:	f742 ee14 	blx	27efdc <_stack+0x1fefdc>
  33c3b4:	6428      	str	r0, [r5, #64]
  33c3b6:	1c01      	adds	r1, r0, #0
  33c3b8:	9803      	ldr	r0, [sp, #12]
  33c3ba:	f742 eee8 	blx	27f18c <_stack+0x1ff18c>
  33c3be:	6be9      	ldr	r1, [r5, #60]
  33c3c0:	f742 ee0c 	blx	27efdc <_stack+0x1fefdc>
  33c3c4:	6ae9      	ldr	r1, [r5, #44]
  33c3c6:	1c06      	adds	r6, r0, #0
  33c3c8:	63e8      	str	r0, [r5, #60]
  33c3ca:	6aa8      	ldr	r0, [r5, #40]
  33c3cc:	f742 ea6a 	blx	27e8a4 <_stack+0x1fe8a4>
  33c3d0:	1c01      	adds	r1, r0, #0
  33c3d2:	1c30      	adds	r0, r6, #0
  33c3d4:	f742 ea66 	blx	27e8a4 <_stack+0x1fe8a4>
  33c3d8:	23f4      	movs	r3, #244
  33c3da:	63e8      	str	r0, [r5, #60]
  33c3dc:	58e7      	ldr	r7, [r4, r3]
  33c3de:	2280      	movs	r2, #128
  33c3e0:	0612      	lsls	r2, r2, #24
  33c3e2:	18ba      	adds	r2, r7, r2
  33c3e4:	1c11      	adds	r1, r2, #0
  33c3e6:	1c06      	adds	r6, r0, #0
  33c3e8:	1c17      	adds	r7, r2, #0
  33c3ea:	f742 ebfa 	blx	27ebe0 <_stack+0x1febe0>
  33c3ee:	2800      	cmp	r0, #0
  33c3f0:	d000      	beq.n	33c3f4 <_ZN3Car12UpdatePhysicEf+0xeb4>
  33c3f2:	1c3e      	adds	r6, r7, #0
  33c3f4:	23f0      	movs	r3, #240
  33c3f6:	58e7      	ldr	r7, [r4, r3]
  33c3f8:	1c30      	adds	r0, r6, #0
  33c3fa:	1c39      	adds	r1, r7, #0
  33c3fc:	f742 ebf0 	blx	27ebe0 <_stack+0x1febe0>
  33c400:	2800      	cmp	r0, #0
  33c402:	d100      	bne.n	33c406 <_ZN3Car12UpdatePhysicEf+0xec6>
  33c404:	1c3e      	adds	r6, r7, #0
  33c406:	6aab      	ldr	r3, [r5, #40]
  33c408:	63ee      	str	r6, [r5, #60]
  33c40a:	20d0      	movs	r0, #208
  33c40c:	62eb      	str	r3, [r5, #44]
  33c40e:	2348      	movs	r3, #72
  33c410:	4499      	add	r9, r3
  33c412:	2384      	movs	r3, #132
  33c414:	58e3      	ldr	r3, [r4, r3]
  33c416:	9902      	ldr	r1, [sp, #8]
  33c418:	2601      	movs	r6, #1
  33c41a:	44b0      	add	r8, r6
  33c41c:	4482      	add	sl, r0
  33c41e:	428b      	cmp	r3, r1
  33c420:	dc00      	bgt.n	33c424 <_ZN3Car12UpdatePhysicEf+0xee4>
  33c422:	e0d4      	b.n	33c5ce <_ZN3Car12UpdatePhysicEf+0x108e>
  33c424:	2288      	movs	r2, #136
  33c426:	58a5      	ldr	r5, [r4, r2]
  33c428:	465e      	mov	r6, fp
  33c42a:	444d      	add	r5, r9
  33c42c:	5dab      	ldrb	r3, [r5, r6]
  33c42e:	2b00      	cmp	r3, #0
  33c430:	d100      	bne.n	33c434 <_ZN3Car12UpdatePhysicEf+0xef4>
  33c432:	e0b5      	b.n	33c5a0 <_ZN3Car12UpdatePhysicEf+0x1060>
  33c434:	69a6      	ldr	r6, [r4, #24]
  33c436:	4640      	mov	r0, r8
  33c438:	9002      	str	r0, [sp, #8]
  33c43a:	6b33      	ldr	r3, [r6, #48]
  33c43c:	4453      	add	r3, sl
  33c43e:	885a      	ldrh	r2, [r3, #2]
  33c440:	4ba1      	ldr	r3, [pc, #644]	(33c6c8 <_ZN3Car12UpdatePhysicEf+0x1188>)
  33c442:	429a      	cmp	r2, r3
  33c444:	d100      	bne.n	33c448 <_ZN3Car12UpdatePhysicEf+0xf08>
  33c446:	e0ae      	b.n	33c5a6 <_ZN3Car12UpdatePhysicEf+0x1066>
  33c448:	6823      	ldr	r3, [r4, #0]
  33c44a:	209c      	movs	r0, #156
  33c44c:	1c2f      	adds	r7, r5, #0
  33c44e:	581b      	ldr	r3, [r3, r0]
  33c450:	1c20      	adds	r0, r4, #0
  33c452:	4798      	blx	r3
  33c454:	1c03      	adds	r3, r0, #0
  33c456:	6899      	ldr	r1, [r3, #8]
  33c458:	6940      	ldr	r0, [r0, #20]
  33c45a:	f742 ea24 	blx	27e8a4 <_stack+0x1fe8a4>
  33c45e:	370c      	adds	r7, #12
  33c460:	2300      	movs	r3, #0
  33c462:	1c02      	adds	r2, r0, #0
  33c464:	9300      	str	r3, [sp, #0]
  33c466:	1c30      	adds	r0, r6, #0
  33c468:	1c39      	adds	r1, r7, #0
  33c46a:	4643      	mov	r3, r8
  33c46c:	f772 fae2 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  33c470:	6969      	ldr	r1, [r5, #20]
  33c472:	6268      	str	r0, [r5, #36]
  33c474:	f742 ea16 	blx	27e8a4 <_stack+0x1fe8a4>
  33c478:	69a3      	ldr	r3, [r4, #24]
  33c47a:	6b1b      	ldr	r3, [r3, #48]
  33c47c:	4453      	add	r3, sl
  33c47e:	6b19      	ldr	r1, [r3, #48]
  33c480:	f742 ee84 	blx	27f18c <_stack+0x1ff18c>
  33c484:	23f4      	movs	r3, #244
  33c486:	62a8      	str	r0, [r5, #40]
  33c488:	58e7      	ldr	r7, [r4, r3]
  33c48a:	2280      	movs	r2, #128
  33c48c:	0612      	lsls	r2, r2, #24
  33c48e:	18ba      	adds	r2, r7, r2
  33c490:	1c11      	adds	r1, r2, #0
  33c492:	1c06      	adds	r6, r0, #0
  33c494:	1c17      	adds	r7, r2, #0
  33c496:	f742 eba4 	blx	27ebe0 <_stack+0x1febe0>
  33c49a:	2800      	cmp	r0, #0
  33c49c:	d000      	beq.n	33c4a0 <_ZN3Car12UpdatePhysicEf+0xf60>
  33c49e:	1c3e      	adds	r6, r7, #0
  33c4a0:	23f0      	movs	r3, #240
  33c4a2:	58e7      	ldr	r7, [r4, r3]
  33c4a4:	1c30      	adds	r0, r6, #0
  33c4a6:	1c39      	adds	r1, r7, #0
  33c4a8:	f742 eb9a 	blx	27ebe0 <_stack+0x1febe0>
  33c4ac:	2800      	cmp	r0, #0
  33c4ae:	d100      	bne.n	33c4b2 <_ZN3Car12UpdatePhysicEf+0xf72>
  33c4b0:	1c3e      	adds	r6, r7, #0
  33c4b2:	62ae      	str	r6, [r5, #40]
  33c4b4:	9803      	ldr	r0, [sp, #12]
  33c4b6:	6b29      	ldr	r1, [r5, #48]
  33c4b8:	f742 ee68 	blx	27f18c <_stack+0x1ff18c>
  33c4bc:	6969      	ldr	r1, [r5, #20]
  33c4be:	f742 ed8e 	blx	27efdc <_stack+0x1fefdc>
  33c4c2:	6168      	str	r0, [r5, #20]
  33c4c4:	1c06      	adds	r6, r0, #0
  33c4c6:	4658      	mov	r0, fp
  33c4c8:	5c2b      	ldrb	r3, [r5, r0]
  33c4ca:	2b00      	cmp	r3, #0
  33c4cc:	d031      	beq.n	33c532 <_ZN3Car12UpdatePhysicEf+0xff2>
  33c4ce:	6b28      	ldr	r0, [r5, #48]
  33c4d0:	2100      	movs	r1, #0
  33c4d2:	f742 eb86 	blx	27ebe0 <_stack+0x1febe0>
  33c4d6:	2800      	cmp	r0, #0
  33c4d8:	d02b      	beq.n	33c532 <_ZN3Car12UpdatePhysicEf+0xff2>
  33c4da:	69a3      	ldr	r3, [r4, #24]
  33c4dc:	2180      	movs	r1, #128
  33c4de:	0609      	lsls	r1, r1, #24
  33c4e0:	6b1f      	ldr	r7, [r3, #48]
  33c4e2:	239a      	movs	r3, #154
  33c4e4:	005b      	lsls	r3, r3, #1
  33c4e6:	4457      	add	r7, sl
  33c4e8:	6ab8      	ldr	r0, [r7, #40]
  33c4ea:	1840      	adds	r0, r0, r1
  33c4ec:	58e1      	ldr	r1, [r4, r3]
  33c4ee:	f742 ee4e 	blx	27f18c <_stack+0x1ff18c>
  33c4f2:	9004      	str	r0, [sp, #16]
  33c4f4:	6af8      	ldr	r0, [r7, #44]
  33c4f6:	2280      	movs	r2, #128
  33c4f8:	239c      	movs	r3, #156
  33c4fa:	0612      	lsls	r2, r2, #24
  33c4fc:	005b      	lsls	r3, r3, #1
  33c4fe:	58e1      	ldr	r1, [r4, r3]
  33c500:	1880      	adds	r0, r0, r2
  33c502:	f742 ee44 	blx	27f18c <_stack+0x1ff18c>
  33c506:	1c01      	adds	r1, r0, #0
  33c508:	9804      	ldr	r0, [sp, #16]
  33c50a:	f742 ed68 	blx	27efdc <_stack+0x1fefdc>
  33c50e:	9004      	str	r0, [sp, #16]
  33c510:	6b38      	ldr	r0, [r7, #48]
  33c512:	2380      	movs	r3, #128
  33c514:	061b      	lsls	r3, r3, #24
  33c516:	18c0      	adds	r0, r0, r3
  33c518:	239e      	movs	r3, #158
  33c51a:	005b      	lsls	r3, r3, #1
  33c51c:	58e1      	ldr	r1, [r4, r3]
  33c51e:	f742 ee36 	blx	27f18c <_stack+0x1ff18c>
  33c522:	1c01      	adds	r1, r0, #0
  33c524:	9804      	ldr	r0, [sp, #16]
  33c526:	f742 ed5a 	blx	27efdc <_stack+0x1fefdc>
  33c52a:	4968      	ldr	r1, [pc, #416]	(33c6cc <_ZN3Car12UpdatePhysicEf+0x118c>)
  33c52c:	f742 ee2e 	blx	27f18c <_stack+0x1ff18c>
  33c530:	6328      	str	r0, [r5, #48]
  33c532:	6a6f      	ldr	r7, [r5, #36]
  33c534:	21fe      	movs	r1, #254
  33c536:	0589      	lsls	r1, r1, #22
  33c538:	1c38      	adds	r0, r7, #0
  33c53a:	f742 ed50 	blx	27efdc <_stack+0x1fefdc>
  33c53e:	1c01      	adds	r1, r0, #0
  33c540:	1c30      	adds	r0, r6, #0
  33c542:	f742 ec44 	blx	27edcc <_stack+0x1fedcc>
  33c546:	2800      	cmp	r0, #0
  33c548:	d000      	beq.n	33c54c <_ZN3Car12UpdatePhysicEf+0x100c>
  33c54a:	e70b      	b.n	33c364 <_ZN3Car12UpdatePhysicEf+0xe24>
  33c54c:	2300      	movs	r3, #0
  33c54e:	4658      	mov	r0, fp
  33c550:	542b      	strb	r3, [r5, r0]
  33c552:	e70b      	b.n	33c36c <_ZN3Car12UpdatePhysicEf+0xe2c>
  33c554:	2248      	movs	r2, #72
  33c556:	1952      	adds	r2, r2, r5
  33c558:	6a96      	ldr	r6, [r2, #40]
  33c55a:	4690      	mov	r8, r2
  33c55c:	4691      	mov	r9, r2
  33c55e:	1c30      	adds	r0, r6, #0
  33c560:	2100      	movs	r1, #0
  33c562:	f742 eb3e 	blx	27ebe0 <_stack+0x1febe0>
  33c566:	2800      	cmp	r0, #0
  33c568:	d100      	bne.n	33c56c <_ZN3Car12UpdatePhysicEf+0x102c>
  33c56a:	e692      	b.n	33c292 <_ZN3Car12UpdatePhysicEf+0xd52>
  33c56c:	1c2b      	adds	r3, r5, #0
  33c56e:	3390      	adds	r3, #144
  33c570:	6a98      	ldr	r0, [r3, #40]
  33c572:	2100      	movs	r1, #0
  33c574:	f742 eb34 	blx	27ebe0 <_stack+0x1febe0>
  33c578:	2800      	cmp	r0, #0
  33c57a:	d100      	bne.n	33c57e <_ZN3Car12UpdatePhysicEf+0x103e>
  33c57c:	e689      	b.n	33c292 <_ZN3Car12UpdatePhysicEf+0xd52>
  33c57e:	4650      	mov	r0, sl
  33c580:	2100      	movs	r1, #0
  33c582:	f742 e95a 	blx	27e838 <_stack+0x1fe838>
  33c586:	2800      	cmp	r0, #0
  33c588:	d100      	bne.n	33c58c <_ZN3Car12UpdatePhysicEf+0x104c>
  33c58a:	e682      	b.n	33c292 <_ZN3Car12UpdatePhysicEf+0xd52>
  33c58c:	1c2b      	adds	r3, r5, #0
  33c58e:	33d8      	adds	r3, #216
  33c590:	6a98      	ldr	r0, [r3, #40]
  33c592:	2100      	movs	r1, #0
  33c594:	f742 e950 	blx	27e838 <_stack+0x1fe838>
  33c598:	2800      	cmp	r0, #0
  33c59a:	d000      	beq.n	33c59e <_ZN3Car12UpdatePhysicEf+0x105e>
  33c59c:	e655      	b.n	33c24a <_ZN3Car12UpdatePhysicEf+0xd0a>
  33c59e:	e678      	b.n	33c292 <_ZN3Car12UpdatePhysicEf+0xd52>
  33c5a0:	4641      	mov	r1, r8
  33c5a2:	69a6      	ldr	r6, [r4, #24]
  33c5a4:	9102      	str	r1, [sp, #8]
  33c5a6:	6823      	ldr	r3, [r4, #0]
  33c5a8:	209c      	movs	r0, #156
  33c5aa:	581b      	ldr	r3, [r3, r0]
  33c5ac:	1c20      	adds	r0, r4, #0
  33c5ae:	4798      	blx	r3
  33c5b0:	1c03      	adds	r3, r0, #0
  33c5b2:	6899      	ldr	r1, [r3, #8]
  33c5b4:	6940      	ldr	r0, [r0, #20]
  33c5b6:	f742 e976 	blx	27e8a4 <_stack+0x1fe8a4>
  33c5ba:	4641      	mov	r1, r8
  33c5bc:	1c2b      	adds	r3, r5, #0
  33c5be:	1c02      	adds	r2, r0, #0
  33c5c0:	9100      	str	r1, [sp, #0]
  33c5c2:	330c      	adds	r3, #12
  33c5c4:	1c30      	adds	r0, r6, #0
  33c5c6:	2100      	movs	r1, #0
  33c5c8:	f772 fba2 	bl	2aed10 <_ZN16PhysicAttributes13GetHeightFromEifRKN6glitch4core8vector3dIfEEi>
  33c5cc:	e750      	b.n	33c470 <_ZN3Car12UpdatePhysicEf+0xf30>
  33c5ce:	1c20      	adds	r0, r4, #0
  33c5d0:	f009 ffa2 	bl	346518 <_ZNK7Vehicle10isAirborneEv>
  33c5d4:	2800      	cmp	r0, #0
  33c5d6:	d059      	beq.n	33c68c <_ZN3Car12UpdatePhysicEf+0x114c>
  33c5d8:	4b3d      	ldr	r3, [pc, #244]	(33c6d0 <_ZN3Car12UpdatePhysicEf+0x1190>)
  33c5da:	2201      	movs	r2, #1
  33c5dc:	54e2      	strb	r2, [r4, r3]
  33c5de:	1c20      	adds	r0, r4, #0
  33c5e0:	9903      	ldr	r1, [sp, #12]
  33c5e2:	f012 fe01 	bl	34f1e8 <_ZN7Vehicle12HandleLightsEf>
  33c5e6:	23c0      	movs	r3, #192
  33c5e8:	005b      	lsls	r3, r3, #1
  33c5ea:	58e3      	ldr	r3, [r4, r3]
  33c5ec:	0798      	lsls	r0, r3, #30
  33c5ee:	d440      	bmi.n	33c672 <_ZN3Car12UpdatePhysicEf+0x1132>
  33c5f0:	2399      	movs	r3, #153
  33c5f2:	009b      	lsls	r3, r3, #2
  33c5f4:	58e0      	ldr	r0, [r4, r3]
  33c5f6:	2100      	movs	r1, #0
  33c5f8:	f742 ebe8 	blx	27edcc <_stack+0x1fedcc>
  33c5fc:	2800      	cmp	r0, #0
  33c5fe:	d038      	beq.n	33c672 <_ZN3Car12UpdatePhysicEf+0x1132>
  33c600:	2384      	movs	r3, #132
  33c602:	58e3      	ldr	r3, [r4, r3]
  33c604:	2b00      	cmp	r3, #0
  33c606:	dd10      	ble.n	33c62a <_ZN3Car12UpdatePhysicEf+0x10ea>
  33c608:	2200      	movs	r2, #0
  33c60a:	2300      	movs	r3, #0
  33c60c:	2588      	movs	r5, #136
  33c60e:	2744      	movs	r7, #68
  33c610:	2601      	movs	r6, #1
  33c612:	2084      	movs	r0, #132
  33c614:	5961      	ldr	r1, [r4, r5]
  33c616:	1889      	adds	r1, r1, r2
  33c618:	6c49      	ldr	r1, [r1, #68]
  33c61a:	2900      	cmp	r1, #0
  33c61c:	d000      	beq.n	33c620 <_ZN3Car12UpdatePhysicEf+0x10e0>
  33c61e:	55ce      	strb	r6, [r1, r7]
  33c620:	5821      	ldr	r1, [r4, r0]
  33c622:	3301      	adds	r3, #1
  33c624:	3248      	adds	r2, #72
  33c626:	4299      	cmp	r1, r3
  33c628:	dcf4      	bgt.n	33c614 <_ZN3Car12UpdatePhysicEf+0x10d4>
  33c62a:	23c6      	movs	r3, #198
  33c62c:	005b      	lsls	r3, r3, #1
  33c62e:	58e0      	ldr	r0, [r4, r3]
  33c630:	2100      	movs	r1, #0
  33c632:	f741 efa6 	blx	27e580 <_stack+0x1fe580>
  33c636:	2800      	cmp	r0, #0
  33c638:	d010      	beq.n	33c65c <_ZN3Car12UpdatePhysicEf+0x111c>
  33c63a:	23c8      	movs	r3, #200
  33c63c:	005b      	lsls	r3, r3, #1
  33c63e:	58e0      	ldr	r0, [r4, r3]
  33c640:	2100      	movs	r1, #0
  33c642:	f741 ef9e 	blx	27e580 <_stack+0x1fe580>
  33c646:	2800      	cmp	r0, #0
  33c648:	d008      	beq.n	33c65c <_ZN3Car12UpdatePhysicEf+0x111c>
  33c64a:	23bc      	movs	r3, #188
  33c64c:	005b      	lsls	r3, r3, #1
  33c64e:	58e0      	ldr	r0, [r4, r3]
  33c650:	2100      	movs	r1, #0
  33c652:	f741 ef96 	blx	27e580 <_stack+0x1fe580>
  33c656:	2800      	cmp	r0, #0
  33c658:	d000      	beq.n	33c65c <_ZN3Car12UpdatePhysicEf+0x111c>
  33c65a:	e0fd      	b.n	33c858 <_ZN3Car12UpdatePhysicEf+0x1318>
  33c65c:	23d4      	movs	r3, #212
  33c65e:	005b      	lsls	r3, r3, #1
  33c660:	2200      	movs	r2, #0
  33c662:	b02d      	add	sp, #180
  33c664:	54e2      	strb	r2, [r4, r3]
  33c666:	bc3c      	pop	{r2, r3, r4, r5}
  33c668:	4690      	mov	r8, r2
  33c66a:	4699      	mov	r9, r3
  33c66c:	46a2      	mov	sl, r4
  33c66e:	46ab      	mov	fp, r5
  33c670:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33c672:	2388      	movs	r3, #136
  33c674:	58e3      	ldr	r3, [r4, r3]
  33c676:	1c1a      	adds	r2, r3, #0
  33c678:	32c4      	adds	r2, #196
  33c67a:	7812      	ldrb	r2, [r2, #0]
  33c67c:	2a00      	cmp	r2, #0
  33c67e:	d0bf      	beq.n	33c600 <_ZN3Car12UpdatePhysicEf+0x10c0>
  33c680:	330d      	adds	r3, #13
  33c682:	33ff      	adds	r3, #255
  33c684:	781b      	ldrb	r3, [r3, #0]
  33c686:	2b00      	cmp	r3, #0
  33c688:	d1cf      	bne.n	33c62a <_ZN3Car12UpdatePhysicEf+0x10ea>
  33c68a:	e7b9      	b.n	33c600 <_ZN3Car12UpdatePhysicEf+0x10c0>
  33c68c:	4b10      	ldr	r3, [pc, #64]	(33c6d0 <_ZN3Car12UpdatePhysicEf+0x1190>)
  33c68e:	5ce2      	ldrb	r2, [r4, r3]
  33c690:	2a00      	cmp	r2, #0
  33c692:	d0a4      	beq.n	33c5de <_ZN3Car12UpdatePhysicEf+0x109e>
  33c694:	54e0      	strb	r0, [r4, r3]
  33c696:	23a0      	movs	r3, #160
  33c698:	009b      	lsls	r3, r3, #2
  33c69a:	58e2      	ldr	r2, [r4, r3]
  33c69c:	9e07      	ldr	r6, [sp, #28]
  33c69e:	4b0d      	ldr	r3, [pc, #52]	(33c6d4 <_ZN3Car12UpdatePhysicEf+0x1194>)
  33c6a0:	58f3      	ldr	r3, [r6, r3]
  33c6a2:	6818      	ldr	r0, [r3, #0]
  33c6a4:	1c01      	adds	r1, r0, #0
  33c6a6:	1e4d      	subs	r5, r1, #1
  33c6a8:	41a9      	sbcs	r1, r5
  33c6aa:	1d03      	adds	r3, r0, #4
  33c6ac:	4249      	negs	r1, r1
  33c6ae:	400b      	ands	r3, r1
  33c6b0:	4293      	cmp	r3, r2
  33c6b2:	d194      	bne.n	33c5de <_ZN3Car12UpdatePhysicEf+0x109e>
  33c6b4:	f7eb fd3c 	bl	328130 <_ZN6Player12jumpFinishedEv>
  33c6b8:	e791      	b.n	33c5de <_ZN3Car12UpdatePhysicEf+0x109e>
  33c6ba:	5166      	str	r6, [r4, r5]
  33c6bc:	f7fe ffd1 	bl	33b662 <_ZN3Car12UpdatePhysicEf+0x122>
  33c6c0:	447a0000 	.word	0x447a0000
  33c6c4:	411ccccd 	.word	0x411ccccd
  33c6c8:	00005ffd 	.word	0x00005ffd
  33c6cc:	42c80000 	.word	0x42c80000
  33c6d0:	0000021d 	.word	0x0000021d
  33c6d4:	00002844 	.word	0x00002844
  33c6d8:	2394      	movs	r3, #148
  33c6da:	009b      	lsls	r3, r3, #2
  33c6dc:	58e5      	ldr	r5, [r4, r3]
  33c6de:	2388      	movs	r3, #136
  33c6e0:	58e7      	ldr	r7, [r4, r3]
  33c6e2:	1c3e      	adds	r6, r7, #0
  33c6e4:	3690      	adds	r6, #144
  33c6e6:	37d8      	adds	r7, #216
  33c6e8:	68f9      	ldr	r1, [r7, #12]
  33c6ea:	68f0      	ldr	r0, [r6, #12]
  33c6ec:	f742 ec76 	blx	27efdc <_stack+0x1fefdc>
  33c6f0:	21fc      	movs	r1, #252
  33c6f2:	0589      	lsls	r1, r1, #22
  33c6f4:	f742 ed4a 	blx	27f18c <_stack+0x1ff18c>
  33c6f8:	4963      	ldr	r1, [pc, #396]	(33c888 <_ZN3Car12UpdatePhysicEf+0x1348>)
  33c6fa:	f742 ecdc 	blx	27f0b4 <_stack+0x1ff0b4>
  33c6fe:	6939      	ldr	r1, [r7, #16]
  33c700:	4680      	mov	r8, r0
  33c702:	6930      	ldr	r0, [r6, #16]
  33c704:	f742 ec6a 	blx	27efdc <_stack+0x1fefdc>
  33c708:	21fc      	movs	r1, #252
  33c70a:	0589      	lsls	r1, r1, #22
  33c70c:	f742 ed3e 	blx	27f18c <_stack+0x1ff18c>
  33c710:	495d      	ldr	r1, [pc, #372]	(33c888 <_ZN3Car12UpdatePhysicEf+0x1348>)
  33c712:	f742 ecd0 	blx	27f0b4 <_stack+0x1ff0b4>
  33c716:	6caa      	ldr	r2, [r5, #72]
  33c718:	6ae9      	ldr	r1, [r5, #44]
  33c71a:	1c06      	adds	r6, r0, #0
  33c71c:	4640      	mov	r0, r8
  33c71e:	4692      	mov	sl, r2
  33c720:	f742 e8c0 	blx	27e8a4 <_stack+0x1fe8a4>
  33c724:	6b29      	ldr	r1, [r5, #48]
  33c726:	1c07      	adds	r7, r0, #0
  33c728:	1c30      	adds	r0, r6, #0
  33c72a:	f742 e8bc 	blx	27e8a4 <_stack+0x1fe8a4>
  33c72e:	2380      	movs	r3, #128
  33c730:	061b      	lsls	r3, r3, #24
  33c732:	1c19      	adds	r1, r3, #0
  33c734:	4451      	add	r1, sl
  33c736:	f742 ed2a 	blx	27f18c <_stack+0x1ff18c>
  33c73a:	1c39      	adds	r1, r7, #0
  33c73c:	1c06      	adds	r6, r0, #0
  33c73e:	4650      	mov	r0, sl
  33c740:	f742 ed24 	blx	27f18c <_stack+0x1ff18c>
  33c744:	6c29      	ldr	r1, [r5, #64]
  33c746:	1c07      	adds	r7, r0, #0
  33c748:	1c30      	adds	r0, r6, #0
  33c74a:	f742 ec48 	blx	27efdc <_stack+0x1fefdc>
  33c74e:	9002      	str	r0, [sp, #8]
  33c750:	6c69      	ldr	r1, [r5, #68]
  33c752:	1c38      	adds	r0, r7, #0
  33c754:	f742 ec42 	blx	27efdc <_stack+0x1fefdc>
  33c758:	9004      	str	r0, [sp, #16]
  33c75a:	9802      	ldr	r0, [sp, #8]
  33c75c:	1c01      	adds	r1, r0, #0
  33c75e:	f742 ed16 	blx	27f18c <_stack+0x1ff18c>
  33c762:	1c05      	adds	r5, r0, #0
  33c764:	9804      	ldr	r0, [sp, #16]
  33c766:	1c01      	adds	r1, r0, #0
  33c768:	f742 ed10 	blx	27f18c <_stack+0x1ff18c>
  33c76c:	1c01      	adds	r1, r0, #0
  33c76e:	1c28      	adds	r0, r5, #0
  33c770:	f742 ec34 	blx	27efdc <_stack+0x1fefdc>
  33c774:	f741 efa0 	blx	27e6b8 <_stack+0x1fe6b8>
  33c778:	2100      	movs	r1, #0
  33c77a:	1c05      	adds	r5, r0, #0
  33c77c:	f741 ef00 	blx	27e580 <_stack+0x1fe580>
  33c780:	2800      	cmp	r0, #0
  33c782:	d001      	beq.n	33c788 <_ZN3Car12UpdatePhysicEf+0x1248>
  33c784:	f7ff f8fd 	bl	33b982 <_ZN3Car12UpdatePhysicEf+0x442>
  33c788:	23ac      	movs	r3, #172
  33c78a:	58e0      	ldr	r0, [r4, r3]
  33c78c:	1c29      	adds	r1, r5, #0
  33c78e:	f742 ec92 	blx	27f0b4 <_stack+0x1ff0b4>
  33c792:	1c05      	adds	r5, r0, #0
  33c794:	1c29      	adds	r1, r5, #0
  33c796:	9802      	ldr	r0, [sp, #8]
  33c798:	f742 ecf8 	blx	27f18c <_stack+0x1ff18c>
  33c79c:	1c29      	adds	r1, r5, #0
  33c79e:	9002      	str	r0, [sp, #8]
  33c7a0:	9804      	ldr	r0, [sp, #16]
  33c7a2:	f742 ecf4 	blx	27f18c <_stack+0x1ff18c>
  33c7a6:	9004      	str	r0, [sp, #16]
  33c7a8:	f7ff f8eb 	bl	33b982 <_ZN3Car12UpdatePhysicEf+0x442>
  33c7ac:	27fe      	movs	r7, #254
  33c7ae:	05bf      	lsls	r7, r7, #22
  33c7b0:	46b8      	mov	r8, r7
  33c7b2:	f7ff f9d5 	bl	33bb60 <_ZN3Car12UpdatePhysicEf+0x620>
  33c7b6:	1c2e      	adds	r6, r5, #0
  33c7b8:	3690      	adds	r6, #144
  33c7ba:	6ab0      	ldr	r0, [r6, #40]
  33c7bc:	1c39      	adds	r1, r7, #0
  33c7be:	f742 e83c 	blx	27e838 <_stack+0x1fe838>
  33c7c2:	2800      	cmp	r0, #0
  33c7c4:	d100      	bne.n	33c7c8 <_ZN3Car12UpdatePhysicEf+0x1288>
  33c7c6:	e595      	b.n	33c2f4 <_ZN3Car12UpdatePhysicEf+0xdb4>
  33c7c8:	6aa8      	ldr	r0, [r5, #40]
  33c7ca:	1c39      	adds	r1, r7, #0
  33c7cc:	f742 e834 	blx	27e838 <_stack+0x1fe838>
  33c7d0:	2800      	cmp	r0, #0
  33c7d2:	d100      	bne.n	33c7d6 <_ZN3Car12UpdatePhysicEf+0x1296>
  33c7d4:	e58e      	b.n	33c2f4 <_ZN3Car12UpdatePhysicEf+0xdb4>
  33c7d6:	632f      	str	r7, [r5, #48]
  33c7d8:	6337      	str	r7, [r6, #48]
  33c7da:	e58b      	b.n	33c2f4 <_ZN3Car12UpdatePhysicEf+0xdb4>
  33c7dc:	6f69      	ldr	r1, [r5, #116]
  33c7de:	4688      	mov	r8, r1
  33c7e0:	f7fe fecd 	bl	33b57e <_ZN3Car12UpdatePhysicEf+0x3e>
  33c7e4:	2648      	movs	r6, #72
  33c7e6:	1976      	adds	r6, r6, r5
  33c7e8:	46b0      	mov	r8, r6
  33c7ea:	46b1      	mov	r9, r6
  33c7ec:	6ab6      	ldr	r6, [r6, #40]
  33c7ee:	e6b6      	b.n	33c55e <_ZN3Car12UpdatePhysicEf+0x101e>
  33c7f0:	23a0      	movs	r3, #160
  33c7f2:	58e0      	ldr	r0, [r4, r3]
  33c7f4:	4925      	ldr	r1, [pc, #148]	(33c88c <_ZN3Car12UpdatePhysicEf+0x134c>)
  33c7f6:	f742 ecca 	blx	27f18c <_stack+0x1ff18c>
  33c7fa:	1c31      	adds	r1, r6, #0
  33c7fc:	f742 ecc6 	blx	27f18c <_stack+0x1ff18c>
  33c800:	23ba      	movs	r3, #186
  33c802:	005b      	lsls	r3, r3, #1
  33c804:	5ce3      	ldrb	r3, [r4, r3]
  33c806:	2b00      	cmp	r3, #0
  33c808:	d023      	beq.n	33c852 <_ZN3Car12UpdatePhysicEf+0x1312>
  33c80a:	21fe      	movs	r1, #254
  33c80c:	0589      	lsls	r1, r1, #22
  33c80e:	e41d      	b.n	33c04c <_ZN3Car12UpdatePhysicEf+0xb0c>
  33c810:	491f      	ldr	r1, [pc, #124]	(33c890 <_ZN3Car12UpdatePhysicEf+0x1350>)
  33c812:	4650      	mov	r0, sl
  33c814:	f742 ecba 	blx	27f18c <_stack+0x1ff18c>
  33c818:	1c01      	adds	r1, r0, #0
  33c81a:	1c38      	adds	r0, r7, #0
  33c81c:	f742 e80c 	blx	27e838 <_stack+0x1fe838>
  33c820:	2800      	cmp	r0, #0
  33c822:	d000      	beq.n	33c826 <_ZN3Car12UpdatePhysicEf+0x12e6>
  33c824:	e1cf      	b.n	33cbc6 <_ZN3Car12UpdatePhysicEf+0x1686>
  33c826:	491b      	ldr	r1, [pc, #108]	(33c894 <_ZN3Car12UpdatePhysicEf+0x1354>)
  33c828:	4650      	mov	r0, sl
  33c82a:	f742 ecb0 	blx	27f18c <_stack+0x1ff18c>
  33c82e:	1c01      	adds	r1, r0, #0
  33c830:	1c38      	adds	r0, r7, #0
  33c832:	f742 e802 	blx	27e838 <_stack+0x1fe838>
  33c836:	2800      	cmp	r0, #0
  33c838:	d101      	bne.n	33c83e <_ZN3Car12UpdatePhysicEf+0x12fe>
  33c83a:	f7ff fb1b 	bl	33be74 <_ZN3Car12UpdatePhysicEf+0x934>
  33c83e:	23c0      	movs	r3, #192
  33c840:	005b      	lsls	r3, r3, #1
  33c842:	58e3      	ldr	r3, [r4, r3]
  33c844:	0798      	lsls	r0, r3, #30
  33c846:	d401      	bmi.n	33c84c <_ZN3Car12UpdatePhysicEf+0x130c>
  33c848:	f7ff fb14 	bl	33be74 <_ZN3Car12UpdatePhysicEf+0x934>
  33c84c:	22fe      	movs	r2, #254
  33c84e:	0592      	lsls	r2, r2, #22
  33c850:	e1c1      	b.n	33cbd6 <_ZN3Car12UpdatePhysicEf+0x1696>
  33c852:	4911      	ldr	r1, [pc, #68]	(33c898 <_ZN3Car12UpdatePhysicEf+0x1358>)
  33c854:	f7ff fbfa 	bl	33c04c <_ZN3Car12UpdatePhysicEf+0xb0c>
  33c858:	2394      	movs	r3, #148
  33c85a:	009b      	lsls	r3, r3, #2
  33c85c:	58e5      	ldr	r5, [r4, r3]
  33c85e:	9a03      	ldr	r2, [sp, #12]
  33c860:	1c20      	adds	r0, r4, #0
  33c862:	6ca9      	ldr	r1, [r5, #72]
  33c864:	4b0d      	ldr	r3, [pc, #52]	(33c89c <_ZN3Car12UpdatePhysicEf+0x135c>)
  33c866:	9200      	str	r2, [sp, #0]
  33c868:	2200      	movs	r2, #0
  33c86a:	f00a f899 	bl	3469a0 <_ZNK7Vehicle19_accelerateVelocityEffff>
  33c86e:	64a8      	str	r0, [r5, #72]
  33c870:	e6f4      	b.n	33c65c <_ZN3Car12UpdatePhysicEf+0x111c>
  33c872:	6822      	ldr	r2, [r4, #0]
  33c874:	23a4      	movs	r3, #164
  33c876:	1c20      	adds	r0, r4, #0
  33c878:	58d3      	ldr	r3, [r2, r3]
  33c87a:	4798      	blx	r3
  33c87c:	4b08      	ldr	r3, [pc, #32]	(33c8a0 <_ZN3Car12UpdatePhysicEf+0x1360>)
  33c87e:	2200      	movs	r2, #0
  33c880:	54e2      	strb	r2, [r4, r3]
  33c882:	f7ff f99b 	bl	33bbbc <_ZN3Car12UpdatePhysicEf+0x67c>
  33c886:	46c0      	nop			(mov r8, r8)
  33c888:	42c80000 	.word	0x42c80000
  33c88c:	3c8efa35 	.word	0x3c8efa35
  33c890:	469c4000 	.word	0x469c4000
  33c894:	459c4000 	.word	0x459c4000
  33c898:	bf800000 	.word	0xbf800000
  33c89c:	3e4ccccd 	.word	0x3e4ccccd
  33c8a0:	00000225 	.word	0x00000225
  33c8a4:	6823      	ldr	r3, [r4, #0]
  33c8a6:	ad23      	add	r5, sp, #140
  33c8a8:	1c28      	adds	r0, r5, #0
  33c8aa:	6ddb      	ldr	r3, [r3, #92]
  33c8ac:	1c21      	adds	r1, r4, #0
  33c8ae:	4798      	blx	r3
  33c8b0:	1c29      	adds	r1, r5, #0
  33c8b2:	69a0      	ldr	r0, [r4, #24]
  33c8b4:	f769 f808 	bl	2a58c8 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  33c8b8:	68a9      	ldr	r1, [r5, #8]
  33c8ba:	1c07      	adds	r7, r0, #0
  33c8bc:	2600      	movs	r6, #0
  33c8be:	f741 efbc 	blx	27e838 <_stack+0x1fe838>
  33c8c2:	2800      	cmp	r0, #0
  33c8c4:	d000      	beq.n	33c8c8 <_ZN3Car12UpdatePhysicEf+0x1388>
  33c8c6:	2601      	movs	r6, #1
  33c8c8:	0636      	lsls	r6, r6, #24
  33c8ca:	0e36      	lsrs	r6, r6, #24
  33c8cc:	1c20      	adds	r0, r4, #0
  33c8ce:	46b2      	mov	sl, r6
  33c8d0:	f009 fe54 	bl	34657c <_ZNK7Vehicle13hasAWheelDownEv>
  33c8d4:	2800      	cmp	r0, #0
  33c8d6:	d100      	bne.n	33c8da <_ZN3Car12UpdatePhysicEf+0x139a>
  33c8d8:	e182      	b.n	33cbe0 <_ZN3Car12UpdatePhysicEf+0x16a0>
  33c8da:	23e7      	movs	r3, #231
  33c8dc:	009b      	lsls	r3, r3, #2
  33c8de:	58e0      	ldr	r0, [r4, r3]
  33c8e0:	f742 ea56 	blx	27ed90 <_stack+0x1fed90>
  33c8e4:	23e6      	movs	r3, #230
  33c8e6:	009b      	lsls	r3, r3, #2
  33c8e8:	1c05      	adds	r5, r0, #0
  33c8ea:	58e0      	ldr	r0, [r4, r3]
  33c8ec:	f742 ea50 	blx	27ed90 <_stack+0x1fed90>
  33c8f0:	1c01      	adds	r1, r0, #0
  33c8f2:	1c28      	adds	r0, r5, #0
  33c8f4:	f742 ebde 	blx	27f0b4 <_stack+0x1ff0b4>
  33c8f8:	49be      	ldr	r1, [pc, #760]	(33cbf4 <_ZN3Car12UpdatePhysicEf+0x16b4>)
  33c8fa:	1c05      	adds	r5, r0, #0
  33c8fc:	f741 ef9c 	blx	27e838 <_stack+0x1fe838>
  33c900:	2800      	cmp	r0, #0
  33c902:	d000      	beq.n	33c906 <_ZN3Car12UpdatePhysicEf+0x13c6>
  33c904:	e170      	b.n	33cbe8 <_ZN3Car12UpdatePhysicEf+0x16a8>
  33c906:	1c28      	adds	r0, r5, #0
  33c908:	49bb      	ldr	r1, [pc, #748]	(33cbf8 <_ZN3Car12UpdatePhysicEf+0x16b8>)
  33c90a:	f742 e96a 	blx	27ebe0 <_stack+0x1febe0>
  33c90e:	2800      	cmp	r0, #0
  33c910:	d100      	bne.n	33c914 <_ZN3Car12UpdatePhysicEf+0x13d4>
  33c912:	e319      	b.n	33cf48 <_ZN3Car12UpdatePhysicEf+0x1a08>
  33c914:	23a8      	movs	r3, #168
  33c916:	009b      	lsls	r3, r3, #2
  33c918:	58e0      	ldr	r0, [r4, r3]
  33c91a:	49b7      	ldr	r1, [pc, #732]	(33cbf8 <_ZN3Car12UpdatePhysicEf+0x16b8>)
  33c91c:	f742 ec36 	blx	27f18c <_stack+0x1ff18c>
  33c920:	1c01      	adds	r1, r0, #0
  33c922:	f742 eb5c 	blx	27efdc <_stack+0x1fefdc>
  33c926:	4681      	mov	r9, r0
  33c928:	23c0      	movs	r3, #192
  33c92a:	005b      	lsls	r3, r3, #1
  33c92c:	58e3      	ldr	r3, [r4, r3]
  33c92e:	00d9      	lsls	r1, r3, #3
  33c930:	d500      	bpl.n	33c934 <_ZN3Car12UpdatePhysicEf+0x13f4>
  33c932:	e23b      	b.n	33cdac <_ZN3Car12UpdatePhysicEf+0x186c>
  33c934:	2388      	movs	r3, #136
  33c936:	58e5      	ldr	r5, [r4, r3]
  33c938:	23d8      	movs	r3, #216
  33c93a:	1c2e      	adds	r6, r5, #0
  33c93c:	195b      	adds	r3, r3, r5
  33c93e:	3690      	adds	r6, #144
  33c940:	68d9      	ldr	r1, [r3, #12]
  33c942:	68f0      	ldr	r0, [r6, #12]
  33c944:	4698      	mov	r8, r3
  33c946:	f742 eb4a 	blx	27efdc <_stack+0x1fefdc>
  33c94a:	21fc      	movs	r1, #252
  33c94c:	0589      	lsls	r1, r1, #22
  33c94e:	f742 ec1e 	blx	27f18c <_stack+0x1ff18c>
  33c952:	49aa      	ldr	r1, [pc, #680]	(33cbfc <_ZN3Car12UpdatePhysicEf+0x16bc>)
  33c954:	f742 ebae 	blx	27f0b4 <_stack+0x1ff0b4>
  33c958:	900c      	str	r0, [sp, #48]
  33c95a:	6930      	ldr	r0, [r6, #16]
  33c95c:	4646      	mov	r6, r8
  33c95e:	6931      	ldr	r1, [r6, #16]
  33c960:	f742 eb3c 	blx	27efdc <_stack+0x1fefdc>
  33c964:	21fc      	movs	r1, #252
  33c966:	0589      	lsls	r1, r1, #22
  33c968:	f742 ec10 	blx	27f18c <_stack+0x1ff18c>
  33c96c:	49a3      	ldr	r1, [pc, #652]	(33cbfc <_ZN3Car12UpdatePhysicEf+0x16bc>)
  33c96e:	f742 eba2 	blx	27f0b4 <_stack+0x1ff0b4>
  33c972:	1c2b      	adds	r3, r5, #0
  33c974:	900a      	str	r0, [sp, #40]
  33c976:	3348      	adds	r3, #72
  33c978:	68d9      	ldr	r1, [r3, #12]
  33c97a:	68e8      	ldr	r0, [r5, #12]
  33c97c:	2200      	movs	r2, #0
  33c97e:	910f      	str	r1, [sp, #60]
  33c980:	692d      	ldr	r5, [r5, #16]
  33c982:	4683      	mov	fp, r0
  33c984:	950e      	str	r5, [sp, #56]
  33c986:	691b      	ldr	r3, [r3, #16]
  33c988:	930d      	str	r3, [sp, #52]
  33c98a:	2392      	movs	r3, #146
  33c98c:	005b      	lsls	r3, r3, #1
  33c98e:	54e2      	strb	r2, [r4, r3]
  33c990:	69a3      	ldr	r3, [r4, #24]
  33c992:	9e07      	ldr	r6, [sp, #28]
  33c994:	6b1a      	ldr	r2, [r3, #48]
  33c996:	8811      	ldrh	r1, [r2, #0]
  33c998:	4a99      	ldr	r2, [pc, #612]	(33cc00 <_ZN3Car12UpdatePhysicEf+0x16c0>)
  33c99a:	58b2      	ldr	r2, [r6, r2]
  33c99c:	6812      	ldr	r2, [r2, #0]
  33c99e:	4291      	cmp	r1, r2
  33c9a0:	d100      	bne.n	33c9a4 <_ZN3Car12UpdatePhysicEf+0x1464>
  33c9a2:	e2db      	b.n	33cf5c <_ZN3Car12UpdatePhysicEf+0x1a1c>
  33c9a4:	2b00      	cmp	r3, #0
  33c9a6:	d100      	bne.n	33c9aa <_ZN3Car12UpdatePhysicEf+0x146a>
  33c9a8:	e12e      	b.n	33cc08 <_ZN3Car12UpdatePhysicEf+0x16c8>
  33c9aa:	222c      	movs	r2, #44
  33c9ac:	5c9a      	ldrb	r2, [r3, r2]
  33c9ae:	2a00      	cmp	r2, #0
  33c9b0:	d000      	beq.n	33c9b4 <_ZN3Car12UpdatePhysicEf+0x1474>
  33c9b2:	e129      	b.n	33cc08 <_ZN3Car12UpdatePhysicEf+0x16c8>
  33c9b4:	2394      	movs	r3, #148
  33c9b6:	009b      	lsls	r3, r3, #2
  33c9b8:	58e5      	ldr	r5, [r4, r3]
  33c9ba:	6c2f      	ldr	r7, [r5, #64]
  33c9bc:	6c6e      	ldr	r6, [r5, #68]
  33c9be:	1c39      	adds	r1, r7, #0
  33c9c0:	1c38      	adds	r0, r7, #0
  33c9c2:	f742 ebe4 	blx	27f18c <_stack+0x1ff18c>
  33c9c6:	1c31      	adds	r1, r6, #0
  33c9c8:	4680      	mov	r8, r0
  33c9ca:	1c30      	adds	r0, r6, #0
  33c9cc:	f742 ebde 	blx	27f18c <_stack+0x1ff18c>
  33c9d0:	1c01      	adds	r1, r0, #0
  33c9d2:	4640      	mov	r0, r8
  33c9d4:	f742 eb02 	blx	27efdc <_stack+0x1fefdc>
  33c9d8:	23a7      	movs	r3, #167
  33c9da:	009b      	lsls	r3, r3, #2
  33c9dc:	58e1      	ldr	r1, [r4, r3]
  33c9de:	4682      	mov	sl, r0
  33c9e0:	1c08      	adds	r0, r1, #0
  33c9e2:	f742 ebd4 	blx	27f18c <_stack+0x1ff18c>
  33c9e6:	4651      	mov	r1, sl
  33c9e8:	4680      	mov	r8, r0
  33c9ea:	f742 e8fa 	blx	27ebe0 <_stack+0x1febe0>
  33c9ee:	2800      	cmp	r0, #0
  33c9f0:	d100      	bne.n	33c9f4 <_ZN3Car12UpdatePhysicEf+0x14b4>
  33c9f2:	e25e      	b.n	33ceb2 <_ZN3Car12UpdatePhysicEf+0x1972>
  33c9f4:	4640      	mov	r0, r8
  33c9f6:	4651      	mov	r1, sl
  33c9f8:	f742 eb5c 	blx	27f0b4 <_stack+0x1ff0b4>
  33c9fc:	1c31      	adds	r1, r6, #0
  33c9fe:	4680      	mov	r8, r0
  33ca00:	f742 ebc4 	blx	27f18c <_stack+0x1ff18c>
  33ca04:	1c39      	adds	r1, r7, #0
  33ca06:	6468      	str	r0, [r5, #68]
  33ca08:	4640      	mov	r0, r8
  33ca0a:	f742 ebc0 	blx	27f18c <_stack+0x1ff18c>
  33ca0e:	6428      	str	r0, [r5, #64]
  33ca10:	2394      	movs	r3, #148
  33ca12:	009b      	lsls	r3, r3, #2
  33ca14:	58e5      	ldr	r5, [r4, r3]
  33ca16:	2208      	movs	r2, #8
  33ca18:	882b      	ldrh	r3, [r5, #0]
  33ca1a:	4213      	tst	r3, r2
  33ca1c:	d004      	beq.n	33ca28 <_ZN3Car12UpdatePhysicEf+0x14e8>
  33ca1e:	4393      	bics	r3, r2
  33ca20:	802b      	strh	r3, [r5, #0]
  33ca22:	2200      	movs	r2, #0
  33ca24:	238c      	movs	r3, #140
  33ca26:	50ea      	str	r2, [r5, r3]
  33ca28:	6fae      	ldr	r6, [r5, #120]
  33ca2a:	9905      	ldr	r1, [sp, #20]
  33ca2c:	1c30      	adds	r0, r6, #0
  33ca2e:	f742 ebae 	blx	27f18c <_stack+0x1ff18c>
  33ca32:	1c01      	adds	r1, r0, #0
  33ca34:	6c28      	ldr	r0, [r5, #64]
  33ca36:	f742 ead2 	blx	27efdc <_stack+0x1fefdc>
  33ca3a:	6428      	str	r0, [r5, #64]
  33ca3c:	9806      	ldr	r0, [sp, #24]
  33ca3e:	1c31      	adds	r1, r6, #0
  33ca40:	f742 eba4 	blx	27f18c <_stack+0x1ff18c>
  33ca44:	1c01      	adds	r1, r0, #0
  33ca46:	6c68      	ldr	r0, [r5, #68]
  33ca48:	f742 eac8 	blx	27efdc <_stack+0x1fefdc>
  33ca4c:	6ca9      	ldr	r1, [r5, #72]
  33ca4e:	6468      	str	r0, [r5, #68]
  33ca50:	2380      	movs	r3, #128
  33ca52:	4688      	mov	r8, r1
  33ca54:	980c      	ldr	r0, [sp, #48]
  33ca56:	6ae9      	ldr	r1, [r5, #44]
  33ca58:	58ef      	ldr	r7, [r5, r3]
  33ca5a:	f741 ef24 	blx	27e8a4 <_stack+0x1fe8a4>
  33ca5e:	1c01      	adds	r1, r0, #0
  33ca60:	9806      	ldr	r0, [sp, #24]
  33ca62:	f742 eb94 	blx	27f18c <_stack+0x1ff18c>
  33ca66:	6b29      	ldr	r1, [r5, #48]
  33ca68:	1c06      	adds	r6, r0, #0
  33ca6a:	980a      	ldr	r0, [sp, #40]
  33ca6c:	f741 ef1a 	blx	27e8a4 <_stack+0x1fe8a4>
  33ca70:	9905      	ldr	r1, [sp, #20]
  33ca72:	f742 eb8c 	blx	27f18c <_stack+0x1ff18c>
  33ca76:	1c01      	adds	r1, r0, #0
  33ca78:	1c30      	adds	r0, r6, #0
  33ca7a:	f741 ef14 	blx	27e8a4 <_stack+0x1fe8a4>
  33ca7e:	1c01      	adds	r1, r0, #0
  33ca80:	1c38      	adds	r0, r7, #0
  33ca82:	f742 eb84 	blx	27f18c <_stack+0x1ff18c>
  33ca86:	1c01      	adds	r1, r0, #0
  33ca88:	4640      	mov	r0, r8
  33ca8a:	f742 eaa8 	blx	27efdc <_stack+0x1fefdc>
  33ca8e:	2394      	movs	r3, #148
  33ca90:	009b      	lsls	r3, r3, #2
  33ca92:	64a8      	str	r0, [r5, #72]
  33ca94:	58e5      	ldr	r5, [r4, r3]
  33ca96:	2208      	movs	r2, #8
  33ca98:	882b      	ldrh	r3, [r5, #0]
  33ca9a:	4213      	tst	r3, r2
  33ca9c:	d004      	beq.n	33caa8 <_ZN3Car12UpdatePhysicEf+0x1568>
  33ca9e:	4393      	bics	r3, r2
  33caa0:	802b      	strh	r3, [r5, #0]
  33caa2:	2200      	movs	r2, #0
  33caa4:	238c      	movs	r3, #140
  33caa6:	50ea      	str	r2, [r5, r3]
  33caa8:	6fae      	ldr	r6, [r5, #120]
  33caaa:	9808      	ldr	r0, [sp, #32]
  33caac:	1c31      	adds	r1, r6, #0
  33caae:	f742 eb6e 	blx	27f18c <_stack+0x1ff18c>
  33cab2:	1c01      	adds	r1, r0, #0
  33cab4:	6c28      	ldr	r0, [r5, #64]
  33cab6:	f742 ea92 	blx	27efdc <_stack+0x1fefdc>
  33caba:	6428      	str	r0, [r5, #64]
  33cabc:	9809      	ldr	r0, [sp, #36]
  33cabe:	1c31      	adds	r1, r6, #0
  33cac0:	f742 eb64 	blx	27f18c <_stack+0x1ff18c>
  33cac4:	1c01      	adds	r1, r0, #0
  33cac6:	6c68      	ldr	r0, [r5, #68]
  33cac8:	f742 ea88 	blx	27efdc <_stack+0x1fefdc>
  33cacc:	6caa      	ldr	r2, [r5, #72]
  33cace:	6468      	str	r0, [r5, #68]
  33cad0:	2380      	movs	r3, #128
  33cad2:	990f      	ldr	r1, [sp, #60]
  33cad4:	4658      	mov	r0, fp
  33cad6:	4690      	mov	r8, r2
  33cad8:	58ef      	ldr	r7, [r5, r3]
  33cada:	f742 ea80 	blx	27efdc <_stack+0x1fefdc>
  33cade:	21fc      	movs	r1, #252
  33cae0:	0589      	lsls	r1, r1, #22
  33cae2:	f742 eb54 	blx	27f18c <_stack+0x1ff18c>
  33cae6:	4945      	ldr	r1, [pc, #276]	(33cbfc <_ZN3Car12UpdatePhysicEf+0x16bc>)
  33cae8:	f742 eae4 	blx	27f0b4 <_stack+0x1ff0b4>
  33caec:	6ae9      	ldr	r1, [r5, #44]
  33caee:	f741 eeda 	blx	27e8a4 <_stack+0x1fe8a4>
  33caf2:	1c01      	adds	r1, r0, #0
  33caf4:	9809      	ldr	r0, [sp, #36]
  33caf6:	f742 eb4a 	blx	27f18c <_stack+0x1ff18c>
  33cafa:	990d      	ldr	r1, [sp, #52]
  33cafc:	1c06      	adds	r6, r0, #0
  33cafe:	980e      	ldr	r0, [sp, #56]
  33cb00:	f742 ea6c 	blx	27efdc <_stack+0x1fefdc>
  33cb04:	21fc      	movs	r1, #252
  33cb06:	0589      	lsls	r1, r1, #22
  33cb08:	f742 eb40 	blx	27f18c <_stack+0x1ff18c>
  33cb0c:	493b      	ldr	r1, [pc, #236]	(33cbfc <_ZN3Car12UpdatePhysicEf+0x16bc>)
  33cb0e:	f742 ead2 	blx	27f0b4 <_stack+0x1ff0b4>
  33cb12:	6b29      	ldr	r1, [r5, #48]
  33cb14:	f741 eec6 	blx	27e8a4 <_stack+0x1fe8a4>
  33cb18:	1c01      	adds	r1, r0, #0
  33cb1a:	9808      	ldr	r0, [sp, #32]
  33cb1c:	f742 eb36 	blx	27f18c <_stack+0x1ff18c>
  33cb20:	1c01      	adds	r1, r0, #0
  33cb22:	1c30      	adds	r0, r6, #0
  33cb24:	f741 eebe 	blx	27e8a4 <_stack+0x1fe8a4>
  33cb28:	1c01      	adds	r1, r0, #0
  33cb2a:	1c38      	adds	r0, r7, #0
  33cb2c:	f742 eb2e 	blx	27f18c <_stack+0x1ff18c>
  33cb30:	1c01      	adds	r1, r0, #0
  33cb32:	4640      	mov	r0, r8
  33cb34:	f742 ea52 	blx	27efdc <_stack+0x1fefdc>
  33cb38:	64a8      	str	r0, [r5, #72]
  33cb3a:	4b32      	ldr	r3, [pc, #200]	(33cc04 <_ZN3Car12UpdatePhysicEf+0x16c4>)
  33cb3c:	5ce2      	ldrb	r2, [r4, r3]
  33cb3e:	2301      	movs	r3, #1
  33cb40:	4013      	ands	r3, r2
  33cb42:	f7fe ffcb 	bl	33badc <_ZN3Car12UpdatePhysicEf+0x59c>
  33cb46:	4652      	mov	r2, sl
  33cb48:	445a      	add	r2, fp
  33cb4a:	7813      	ldrb	r3, [r2, #0]
  33cb4c:	2b00      	cmp	r3, #0
  33cb4e:	d101      	bne.n	33cb54 <_ZN3Car12UpdatePhysicEf+0x1614>
  33cb50:	f7ff fa11 	bl	33bf76 <_ZN3Car12UpdatePhysicEf+0xa36>
  33cb54:	9b02      	ldr	r3, [sp, #8]
  33cb56:	22b4      	movs	r2, #180
  33cb58:	58a9      	ldr	r1, [r5, r2]
  33cb5a:	58e8      	ldr	r0, [r5, r3]
  33cb5c:	f742 e840 	blx	27ebe0 <_stack+0x1febe0>
  33cb60:	2800      	cmp	r0, #0
  33cb62:	d101      	bne.n	33cb68 <_ZN3Car12UpdatePhysicEf+0x1628>
  33cb64:	f7ff f9d8 	bl	33bf18 <_ZN3Car12UpdatePhysicEf+0x9d8>
  33cb68:	f7ff fa05 	bl	33bf76 <_ZN3Car12UpdatePhysicEf+0xa36>
  33cb6c:	23c0      	movs	r3, #192
  33cb6e:	005b      	lsls	r3, r3, #1
  33cb70:	58eb      	ldr	r3, [r5, r3]
  33cb72:	0798      	lsls	r0, r3, #30
  33cb74:	d401      	bmi.n	33cb7a <_ZN3Car12UpdatePhysicEf+0x163a>
  33cb76:	f7ff f9ec 	bl	33bf52 <_ZN3Car12UpdatePhysicEf+0xa12>
  33cb7a:	6e6b      	ldr	r3, [r5, #100]
  33cb7c:	2b01      	cmp	r3, #1
  33cb7e:	d001      	beq.n	33cb84 <_ZN3Car12UpdatePhysicEf+0x1644>
  33cb80:	f7ff f9e7 	bl	33bf52 <_ZN3Car12UpdatePhysicEf+0xa12>
  33cb84:	f7ff f9a6 	bl	33bed4 <_ZN3Car12UpdatePhysicEf+0x994>
  33cb88:	22c6      	movs	r2, #198
  33cb8a:	2300      	movs	r3, #0
  33cb8c:	0052      	lsls	r2, r2, #1
  33cb8e:	50a3      	str	r3, [r4, r2]
  33cb90:	22bc      	movs	r2, #188
  33cb92:	0052      	lsls	r2, r2, #1
  33cb94:	50a3      	str	r3, [r4, r2]
  33cb96:	22c8      	movs	r2, #200
  33cb98:	0052      	lsls	r2, r2, #1
  33cb9a:	50a3      	str	r3, [r4, r2]
  33cb9c:	22be      	movs	r2, #190
  33cb9e:	0052      	lsls	r2, r2, #1
  33cba0:	50a3      	str	r3, [r4, r2]
  33cba2:	f7fe fdce 	bl	33b742 <_ZN3Car12UpdatePhysicEf+0x202>
  33cba6:	21fe      	movs	r1, #254
  33cba8:	0589      	lsls	r1, r1, #22
  33cbaa:	f7ff fa38 	bl	33c01e <_ZN3Car12UpdatePhysicEf+0xade>
  33cbae:	21fe      	movs	r1, #254
  33cbb0:	1c28      	adds	r0, r5, #0
  33cbb2:	0589      	lsls	r1, r1, #22
  33cbb4:	f741 ece4 	blx	27e580 <_stack+0x1fe580>
  33cbb8:	2800      	cmp	r0, #0
  33cbba:	d100      	bne.n	33cbbe <_ZN3Car12UpdatePhysicEf+0x167e>
  33cbbc:	e0c3      	b.n	33cd46 <_ZN3Car12UpdatePhysicEf+0x1806>
  33cbbe:	25fe      	movs	r5, #254
  33cbc0:	05ad      	lsls	r5, r5, #22
  33cbc2:	f7ff fa1b 	bl	33bffc <_ZN3Car12UpdatePhysicEf+0xabc>
  33cbc6:	23c0      	movs	r3, #192
  33cbc8:	005b      	lsls	r3, r3, #1
  33cbca:	58e3      	ldr	r3, [r4, r3]
  33cbcc:	0799      	lsls	r1, r3, #30
  33cbce:	d500      	bpl.n	33cbd2 <_ZN3Car12UpdatePhysicEf+0x1692>
  33cbd0:	e63c      	b.n	33c84c <_ZN3Car12UpdatePhysicEf+0x130c>
  33cbd2:	22fc      	movs	r2, #252
  33cbd4:	0592      	lsls	r2, r2, #22
  33cbd6:	2399      	movs	r3, #153
  33cbd8:	009b      	lsls	r3, r3, #2
  33cbda:	50e2      	str	r2, [r4, r3]
  33cbdc:	f7ff f94a 	bl	33be74 <_ZN3Car12UpdatePhysicEf+0x934>
  33cbe0:	2e00      	cmp	r6, #0
  33cbe2:	d000      	beq.n	33cbe6 <_ZN3Car12UpdatePhysicEf+0x16a6>
  33cbe4:	e679      	b.n	33c8da <_ZN3Car12UpdatePhysicEf+0x139a>
  33cbe6:	e7a8      	b.n	33cb3a <_ZN3Car12UpdatePhysicEf+0x15fa>
  33cbe8:	23a8      	movs	r3, #168
  33cbea:	009b      	lsls	r3, r3, #2
  33cbec:	58e3      	ldr	r3, [r4, r3]
  33cbee:	4699      	mov	r9, r3
  33cbf0:	e69a      	b.n	33c928 <_ZN3Car12UpdatePhysicEf+0x13e8>
  33cbf2:	46c0      	nop			(mov r8, r8)
  33cbf4:	3e99999a 	.word	0x3e99999a
  33cbf8:	3e19999a 	.word	0x3e19999a
  33cbfc:	42c80000 	.word	0x42c80000
  33cc00:	000033a4 	.word	0x000033a4
  33cc04:	00000225 	.word	0x00000225
  33cc08:	6b1a      	ldr	r2, [r3, #48]
  33cc0a:	219c      	movs	r1, #156
  33cc0c:	2680      	movs	r6, #128
  33cc0e:	5850      	ldr	r0, [r2, r1]
  33cc10:	0636      	lsls	r6, r6, #24
  33cc12:	21a0      	movs	r1, #160
  33cc14:	1980      	adds	r0, r0, r6
  33cc16:	2698      	movs	r6, #152
  33cc18:	5851      	ldr	r1, [r2, r1]
  33cc1a:	5992      	ldr	r2, [r2, r6]
  33cc1c:	2680      	movs	r6, #128
  33cc1e:	0636      	lsls	r6, r6, #24
  33cc20:	1992      	adds	r2, r2, r6
  33cc22:	ad14      	add	r5, sp, #80
  33cc24:	9214      	str	r2, [sp, #80]
  33cc26:	198a      	adds	r2, r1, r6
  33cc28:	6068      	str	r0, [r5, #4]
  33cc2a:	60aa      	str	r2, [r5, #8]
  33cc2c:	6b1e      	ldr	r6, [r3, #48]
  33cc2e:	6b30      	ldr	r0, [r6, #48]
  33cc30:	f741 efd6 	blx	27ebe0 <_stack+0x1febe0>
  33cc34:	2800      	cmp	r0, #0
  33cc36:	d005      	beq.n	33cc44 <_ZN3Car12UpdatePhysicEf+0x1704>
  33cc38:	6ab3      	ldr	r3, [r6, #40]
  33cc3a:	9314      	str	r3, [sp, #80]
  33cc3c:	6af3      	ldr	r3, [r6, #44]
  33cc3e:	606b      	str	r3, [r5, #4]
  33cc40:	6b33      	ldr	r3, [r6, #48]
  33cc42:	60ab      	str	r3, [r5, #8]
  33cc44:	23b4      	movs	r3, #180
  33cc46:	005b      	lsls	r3, r3, #1
  33cc48:	58e3      	ldr	r3, [r4, r3]
  33cc4a:	2694      	movs	r6, #148
  33cc4c:	00b6      	lsls	r6, r6, #2
  33cc4e:	469a      	mov	sl, r3
  33cc50:	23b6      	movs	r3, #182
  33cc52:	005b      	lsls	r3, r3, #1
  33cc54:	58e3      	ldr	r3, [r4, r3]
  33cc56:	2700      	movs	r7, #0
  33cc58:	4698      	mov	r8, r3
  33cc5a:	59a3      	ldr	r3, [r4, r6]
  33cc5c:	6c18      	ldr	r0, [r3, #64]
  33cc5e:	9005      	str	r0, [sp, #20]
  33cc60:	6c5b      	ldr	r3, [r3, #68]
  33cc62:	1c28      	adds	r0, r5, #0
  33cc64:	60af      	str	r7, [r5, #8]
  33cc66:	9304      	str	r3, [sp, #16]
  33cc68:	f753 f906 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33cc6c:	9914      	ldr	r1, [sp, #80]
  33cc6e:	686a      	ldr	r2, [r5, #4]
  33cc70:	68a8      	ldr	r0, [r5, #8]
  33cc72:	4689      	mov	r9, r1
  33cc74:	1c39      	adds	r1, r7, #0
  33cc76:	4693      	mov	fp, r2
  33cc78:	f742 ea88 	blx	27f18c <_stack+0x1ff18c>
  33cc7c:	4649      	mov	r1, r9
  33cc7e:	1c05      	adds	r5, r0, #0
  33cc80:	4650      	mov	r0, sl
  33cc82:	f742 ea84 	blx	27f18c <_stack+0x1ff18c>
  33cc86:	4659      	mov	r1, fp
  33cc88:	9002      	str	r0, [sp, #8]
  33cc8a:	4640      	mov	r0, r8
  33cc8c:	f742 ea7e 	blx	27f18c <_stack+0x1ff18c>
  33cc90:	1c01      	adds	r1, r0, #0
  33cc92:	9802      	ldr	r0, [sp, #8]
  33cc94:	f742 e9a2 	blx	27efdc <_stack+0x1fefdc>
  33cc98:	1c29      	adds	r1, r5, #0
  33cc9a:	f742 e9a0 	blx	27efdc <_stack+0x1fefdc>
  33cc9e:	1c39      	adds	r1, r7, #0
  33cca0:	f741 ef9e 	blx	27ebe0 <_stack+0x1febe0>
  33cca4:	2800      	cmp	r0, #0
  33cca6:	d155      	bne.n	33cd54 <_ZN3Car12UpdatePhysicEf+0x1814>
  33cca8:	4649      	mov	r1, r9
  33ccaa:	9805      	ldr	r0, [sp, #20]
  33ccac:	f742 ea6e 	blx	27f18c <_stack+0x1ff18c>
  33ccb0:	9904      	ldr	r1, [sp, #16]
  33ccb2:	4681      	mov	r9, r0
  33ccb4:	4658      	mov	r0, fp
  33ccb6:	f742 ea6a 	blx	27f18c <_stack+0x1ff18c>
  33ccba:	1c01      	adds	r1, r0, #0
  33ccbc:	4648      	mov	r0, r9
  33ccbe:	f742 e98e 	blx	27efdc <_stack+0x1fefdc>
  33ccc2:	1c01      	adds	r1, r0, #0
  33ccc4:	1c28      	adds	r0, r5, #0
  33ccc6:	f742 e98a 	blx	27efdc <_stack+0x1fefdc>
  33ccca:	1c39      	adds	r1, r7, #0
  33cccc:	f741 ef88 	blx	27ebe0 <_stack+0x1febe0>
  33ccd0:	2800      	cmp	r0, #0
  33ccd2:	d13f      	bne.n	33cd54 <_ZN3Car12UpdatePhysicEf+0x1814>
  33ccd4:	59a5      	ldr	r5, [r4, r6]
  33ccd6:	2208      	movs	r2, #8
  33ccd8:	882b      	ldrh	r3, [r5, #0]
  33ccda:	4213      	tst	r3, r2
  33ccdc:	d003      	beq.n	33cce6 <_ZN3Car12UpdatePhysicEf+0x17a6>
  33ccde:	4393      	bics	r3, r2
  33cce0:	802b      	strh	r3, [r5, #0]
  33cce2:	238c      	movs	r3, #140
  33cce4:	50ef      	str	r7, [r5, r3]
  33cce6:	6ce8      	ldr	r0, [r5, #76]
  33cce8:	4651      	mov	r1, sl
  33ccea:	f742 e978 	blx	27efdc <_stack+0x1fefdc>
  33ccee:	4641      	mov	r1, r8
  33ccf0:	64e8      	str	r0, [r5, #76]
  33ccf2:	6d28      	ldr	r0, [r5, #80]
  33ccf4:	f742 e972 	blx	27efdc <_stack+0x1fefdc>
  33ccf8:	6528      	str	r0, [r5, #80]
  33ccfa:	980c      	ldr	r0, [sp, #48]
  33ccfc:	6ae9      	ldr	r1, [r5, #44]
  33ccfe:	f741 edd2 	blx	27e8a4 <_stack+0x1fe8a4>
  33cd02:	1c01      	adds	r1, r0, #0
  33cd04:	4640      	mov	r0, r8
  33cd06:	f742 ea42 	blx	27f18c <_stack+0x1ff18c>
  33cd0a:	6b29      	ldr	r1, [r5, #48]
  33cd0c:	1c06      	adds	r6, r0, #0
  33cd0e:	980a      	ldr	r0, [sp, #40]
  33cd10:	f741 edc8 	blx	27e8a4 <_stack+0x1fe8a4>
  33cd14:	1c01      	adds	r1, r0, #0
  33cd16:	4650      	mov	r0, sl
  33cd18:	f742 ea38 	blx	27f18c <_stack+0x1ff18c>
  33cd1c:	1c01      	adds	r1, r0, #0
  33cd1e:	1c30      	adds	r0, r6, #0
  33cd20:	f741 edc0 	blx	27e8a4 <_stack+0x1fe8a4>
  33cd24:	6d6f      	ldr	r7, [r5, #84]
  33cd26:	1c01      	adds	r1, r0, #0
  33cd28:	1c38      	adds	r0, r7, #0
  33cd2a:	f742 e958 	blx	27efdc <_stack+0x1fefdc>
  33cd2e:	6568      	str	r0, [r5, #84]
  33cd30:	69a2      	ldr	r2, [r4, #24]
  33cd32:	232c      	movs	r3, #44
  33cd34:	2100      	movs	r1, #0
  33cd36:	54d1      	strb	r1, [r2, r3]
  33cd38:	33fa      	adds	r3, #250
  33cd3a:	33ff      	adds	r3, #255
  33cd3c:	5ce2      	ldrb	r2, [r4, r3]
  33cd3e:	2301      	movs	r3, #1
  33cd40:	4013      	ands	r3, r2
  33cd42:	f7fe fecb 	bl	33badc <_ZN3Car12UpdatePhysicEf+0x59c>
  33cd46:	1c28      	adds	r0, r5, #0
  33cd48:	49cf      	ldr	r1, [pc, #828]	(33d088 <_ZN3Car12UpdatePhysicEf+0x1b48>)
  33cd4a:	f742 e924 	blx	27ef94 <_stack+0x1fef94>
  33cd4e:	1c05      	adds	r5, r0, #0
  33cd50:	f7ff f954 	bl	33bffc <_ZN3Car12UpdatePhysicEf+0xabc>
  33cd54:	2394      	movs	r3, #148
  33cd56:	009b      	lsls	r3, r3, #2
  33cd58:	58e2      	ldr	r2, [r4, r3]
  33cd5a:	2500      	movs	r5, #0
  33cd5c:	6455      	str	r5, [r2, #68]
  33cd5e:	6415      	str	r5, [r2, #64]
  33cd60:	58e3      	ldr	r3, [r4, r3]
  33cd62:	649d      	str	r5, [r3, #72]
  33cd64:	2384      	movs	r3, #132
  33cd66:	58e3      	ldr	r3, [r4, r3]
  33cd68:	2b00      	cmp	r3, #0
  33cd6a:	dd0b      	ble.n	33cd84 <_ZN3Car12UpdatePhysicEf+0x1844>
  33cd6c:	2200      	movs	r2, #0
  33cd6e:	2300      	movs	r3, #0
  33cd70:	2688      	movs	r6, #136
  33cd72:	2084      	movs	r0, #132
  33cd74:	59a1      	ldr	r1, [r4, r6]
  33cd76:	3301      	adds	r3, #1
  33cd78:	1889      	adds	r1, r1, r2
  33cd7a:	630d      	str	r5, [r1, #48]
  33cd7c:	5821      	ldr	r1, [r4, r0]
  33cd7e:	3248      	adds	r2, #72
  33cd80:	4299      	cmp	r1, r3
  33cd82:	dcf7      	bgt.n	33cd74 <_ZN3Car12UpdatePhysicEf+0x1834>
  33cd84:	229a      	movs	r2, #154
  33cd86:	2300      	movs	r3, #0
  33cd88:	0052      	lsls	r2, r2, #1
  33cd8a:	50a3      	str	r3, [r4, r2]
  33cd8c:	229c      	movs	r2, #156
  33cd8e:	0052      	lsls	r2, r2, #1
  33cd90:	50a3      	str	r3, [r4, r2]
  33cd92:	229e      	movs	r2, #158
  33cd94:	0052      	lsls	r2, r2, #1
  33cd96:	50a3      	str	r3, [r4, r2]
  33cd98:	2294      	movs	r2, #148
  33cd9a:	0052      	lsls	r2, r2, #1
  33cd9c:	50a3      	str	r3, [r4, r2]
  33cd9e:	2296      	movs	r2, #150
  33cda0:	0052      	lsls	r2, r2, #1
  33cda2:	50a3      	str	r3, [r4, r2]
  33cda4:	2298      	movs	r2, #152
  33cda6:	0052      	lsls	r2, r2, #1
  33cda8:	50a3      	str	r3, [r4, r2]
  33cdaa:	e7c1      	b.n	33cd30 <_ZN3Car12UpdatePhysicEf+0x17f0>
  33cdac:	4bb7      	ldr	r3, [pc, #732]	(33d08c <_ZN3Car12UpdatePhysicEf+0x1b4c>)
  33cdae:	9a07      	ldr	r2, [sp, #28]
  33cdb0:	58d5      	ldr	r5, [r2, r3]
  33cdb2:	6828      	ldr	r0, [r5, #0]
  33cdb4:	6803      	ldr	r3, [r0, #0]
  33cdb6:	6c5b      	ldr	r3, [r3, #68]
  33cdb8:	4798      	blx	r3
  33cdba:	2800      	cmp	r0, #0
  33cdbc:	d100      	bne.n	33cdc0 <_ZN3Car12UpdatePhysicEf+0x1880>
  33cdbe:	e5b9      	b.n	33c934 <_ZN3Car12UpdatePhysicEf+0x13f4>
  33cdc0:	4648      	mov	r0, r9
  33cdc2:	f741 ef8c 	blx	27ecdc <_stack+0x1fecdc>
  33cdc6:	900a      	str	r0, [sp, #40]
  33cdc8:	910b      	str	r1, [sp, #44]
  33cdca:	23bc      	movs	r3, #188
  33cdcc:	005b      	lsls	r3, r3, #1
  33cdce:	58e0      	ldr	r0, [r4, r3]
  33cdd0:	f741 ef84 	blx	27ecdc <_stack+0x1fecdc>
  33cdd4:	4ba9      	ldr	r3, [pc, #676]	(33d07c <_ZN3Car12UpdatePhysicEf+0x1b3c>)
  33cdd6:	4aa8      	ldr	r2, [pc, #672]	(33d078 <_ZN3Car12UpdatePhysicEf+0x1b38>)
  33cdd8:	f742 e86a 	blx	27eeb0 <_stack+0x1feeb0>
  33cddc:	4aa8      	ldr	r2, [pc, #672]	(33d080 <_ZN3Car12UpdatePhysicEf+0x1b40>)
  33cdde:	4ba9      	ldr	r3, [pc, #676]	(33d084 <_ZN3Car12UpdatePhysicEf+0x1b44>)
  33cde0:	f742 e8c0 	blx	27ef64 <_stack+0x1fef64>
  33cde4:	1c02      	adds	r2, r0, #0
  33cde6:	1c0b      	adds	r3, r1, #0
  33cde8:	980a      	ldr	r0, [sp, #40]
  33cdea:	990b      	ldr	r1, [sp, #44]
  33cdec:	f742 e860 	blx	27eeb0 <_stack+0x1feeb0>
  33cdf0:	f741 eed8 	blx	27eba4 <_stack+0x1feba4>
  33cdf4:	4680      	mov	r8, r0
  33cdf6:	6828      	ldr	r0, [r5, #0]
  33cdf8:	ad20      	add	r5, sp, #128
  33cdfa:	ae1d      	add	r6, sp, #116
  33cdfc:	6803      	ldr	r3, [r0, #0]
  33cdfe:	6c5b      	ldr	r3, [r3, #68]
  33ce00:	4798      	blx	r3
  33ce02:	6803      	ldr	r3, [r0, #0]
  33ce04:	1c01      	adds	r1, r0, #0
  33ce06:	1c28      	adds	r0, r5, #0
  33ce08:	6ddb      	ldr	r3, [r3, #92]
  33ce0a:	4798      	blx	r3
  33ce0c:	6823      	ldr	r3, [r4, #0]
  33ce0e:	1c30      	adds	r0, r6, #0
  33ce10:	1c21      	adds	r1, r4, #0
  33ce12:	6ddb      	ldr	r3, [r3, #92]
  33ce14:	4798      	blx	r3
  33ce16:	991d      	ldr	r1, [sp, #116]
  33ce18:	9820      	ldr	r0, [sp, #128]
  33ce1a:	f741 ed44 	blx	27e8a4 <_stack+0x1fe8a4>
  33ce1e:	6871      	ldr	r1, [r6, #4]
  33ce20:	4681      	mov	r9, r0
  33ce22:	6868      	ldr	r0, [r5, #4]
  33ce24:	f741 ed3e 	blx	27e8a4 <_stack+0x1fe8a4>
  33ce28:	68b1      	ldr	r1, [r6, #8]
  33ce2a:	4683      	mov	fp, r0
  33ce2c:	68a8      	ldr	r0, [r5, #8]
  33ce2e:	f741 ed3a 	blx	27e8a4 <_stack+0x1fe8a4>
  33ce32:	900a      	str	r0, [sp, #40]
  33ce34:	6823      	ldr	r3, [r4, #0]
  33ce36:	ad1a      	add	r5, sp, #104
  33ce38:	1c28      	adds	r0, r5, #0
  33ce3a:	6e9b      	ldr	r3, [r3, #104]
  33ce3c:	1c21      	adds	r1, r4, #0
  33ce3e:	4798      	blx	r3
  33ce40:	991a      	ldr	r1, [sp, #104]
  33ce42:	4648      	mov	r0, r9
  33ce44:	f742 e9a2 	blx	27f18c <_stack+0x1ff18c>
  33ce48:	6869      	ldr	r1, [r5, #4]
  33ce4a:	1c06      	adds	r6, r0, #0
  33ce4c:	4658      	mov	r0, fp
  33ce4e:	f742 e99e 	blx	27f18c <_stack+0x1ff18c>
  33ce52:	1c01      	adds	r1, r0, #0
  33ce54:	1c30      	adds	r0, r6, #0
  33ce56:	f742 e8c2 	blx	27efdc <_stack+0x1fefdc>
  33ce5a:	68a9      	ldr	r1, [r5, #8]
  33ce5c:	1c06      	adds	r6, r0, #0
  33ce5e:	980a      	ldr	r0, [sp, #40]
  33ce60:	f742 e994 	blx	27f18c <_stack+0x1ff18c>
  33ce64:	1c01      	adds	r1, r0, #0
  33ce66:	1c30      	adds	r0, r6, #0
  33ce68:	f742 e8b8 	blx	27efdc <_stack+0x1fefdc>
  33ce6c:	4988      	ldr	r1, [pc, #544]	(33d090 <_ZN3Car12UpdatePhysicEf+0x1b50>)
  33ce6e:	f742 e922 	blx	27f0b4 <_stack+0x1ff0b4>
  33ce72:	4988      	ldr	r1, [pc, #544]	(33d094 <_ZN3Car12UpdatePhysicEf+0x1b54>)
  33ce74:	26fe      	movs	r6, #254
  33ce76:	05b6      	lsls	r6, r6, #22
  33ce78:	1c05      	adds	r5, r0, #0
  33ce7a:	902b      	str	r0, [sp, #172]
  33ce7c:	912a      	str	r1, [sp, #168]
  33ce7e:	9629      	str	r6, [sp, #164]
  33ce80:	f741 eeae 	blx	27ebe0 <_stack+0x1febe0>
  33ce84:	ab2a      	add	r3, sp, #168
  33ce86:	2800      	cmp	r0, #0
  33ce88:	d107      	bne.n	33ce9a <_ZN3Car12UpdatePhysicEf+0x195a>
  33ce8a:	1c28      	adds	r0, r5, #0
  33ce8c:	1c31      	adds	r1, r6, #0
  33ce8e:	f741 eea8 	blx	27ebe0 <_stack+0x1febe0>
  33ce92:	ab2b      	add	r3, sp, #172
  33ce94:	2800      	cmp	r0, #0
  33ce96:	d100      	bne.n	33ce9a <_ZN3Car12UpdatePhysicEf+0x195a>
  33ce98:	ab29      	add	r3, sp, #164
  33ce9a:	6819      	ldr	r1, [r3, #0]
  33ce9c:	4640      	mov	r0, r8
  33ce9e:	f742 e976 	blx	27f18c <_stack+0x1ff18c>
  33cea2:	497d      	ldr	r1, [pc, #500]	(33d098 <_ZN3Car12UpdatePhysicEf+0x1b58>)
  33cea4:	f742 e972 	blx	27f18c <_stack+0x1ff18c>
  33cea8:	4641      	mov	r1, r8
  33ceaa:	f742 e898 	blx	27efdc <_stack+0x1fefdc>
  33ceae:	4681      	mov	r9, r0
  33ceb0:	e540      	b.n	33c934 <_ZN3Car12UpdatePhysicEf+0x13f4>
  33ceb2:	4640      	mov	r0, r8
  33ceb4:	4651      	mov	r1, sl
  33ceb6:	f741 eb64 	blx	27e580 <_stack+0x1fe580>
  33ceba:	2800      	cmp	r0, #0
  33cebc:	d000      	beq.n	33cec0 <_ZN3Car12UpdatePhysicEf+0x1980>
  33cebe:	e5a7      	b.n	33ca10 <_ZN3Car12UpdatePhysicEf+0x14d0>
  33cec0:	23f5      	movs	r3, #245
  33cec2:	009b      	lsls	r3, r3, #2
  33cec4:	58e0      	ldr	r0, [r4, r3]
  33cec6:	4649      	mov	r1, r9
  33cec8:	f741 ee8a 	blx	27ebe0 <_stack+0x1febe0>
  33cecc:	2800      	cmp	r0, #0
  33cece:	d000      	beq.n	33ced2 <_ZN3Car12UpdatePhysicEf+0x1992>
  33ced0:	e0c2      	b.n	33d058 <_ZN3Car12UpdatePhysicEf+0x1b18>
  33ced2:	2000      	movs	r0, #0
  33ced4:	1c06      	adds	r6, r0, #0
  33ced6:	9902      	ldr	r1, [sp, #8]
  33ced8:	f741 ece4 	blx	27e8a4 <_stack+0x1fe8a4>
  33cedc:	9904      	ldr	r1, [sp, #16]
  33cede:	1c07      	adds	r7, r0, #0
  33cee0:	1c30      	adds	r0, r6, #0
  33cee2:	f741 ece0 	blx	27e8a4 <_stack+0x1fe8a4>
  33cee6:	882b      	ldrh	r3, [r5, #0]
  33cee8:	2208      	movs	r2, #8
  33ceea:	1c06      	adds	r6, r0, #0
  33ceec:	4213      	tst	r3, r2
  33ceee:	d004      	beq.n	33cefa <_ZN3Car12UpdatePhysicEf+0x19ba>
  33cef0:	4393      	bics	r3, r2
  33cef2:	802b      	strh	r3, [r5, #0]
  33cef4:	2200      	movs	r2, #0
  33cef6:	238c      	movs	r3, #140
  33cef8:	50ea      	str	r2, [r5, r3]
  33cefa:	6ce8      	ldr	r0, [r5, #76]
  33cefc:	1c39      	adds	r1, r7, #0
  33cefe:	f742 e86e 	blx	27efdc <_stack+0x1fefdc>
  33cf02:	1c31      	adds	r1, r6, #0
  33cf04:	64e8      	str	r0, [r5, #76]
  33cf06:	6d28      	ldr	r0, [r5, #80]
  33cf08:	f742 e868 	blx	27efdc <_stack+0x1fefdc>
  33cf0c:	6528      	str	r0, [r5, #80]
  33cf0e:	6d68      	ldr	r0, [r5, #84]
  33cf10:	6ae9      	ldr	r1, [r5, #44]
  33cf12:	4680      	mov	r8, r0
  33cf14:	980c      	ldr	r0, [sp, #48]
  33cf16:	f741 ecc6 	blx	27e8a4 <_stack+0x1fe8a4>
  33cf1a:	1c01      	adds	r1, r0, #0
  33cf1c:	1c30      	adds	r0, r6, #0
  33cf1e:	f742 e936 	blx	27f18c <_stack+0x1ff18c>
  33cf22:	6b29      	ldr	r1, [r5, #48]
  33cf24:	1c06      	adds	r6, r0, #0
  33cf26:	980a      	ldr	r0, [sp, #40]
  33cf28:	f741 ecbc 	blx	27e8a4 <_stack+0x1fe8a4>
  33cf2c:	1c01      	adds	r1, r0, #0
  33cf2e:	1c38      	adds	r0, r7, #0
  33cf30:	f742 e92c 	blx	27f18c <_stack+0x1ff18c>
  33cf34:	1c01      	adds	r1, r0, #0
  33cf36:	1c30      	adds	r0, r6, #0
  33cf38:	f741 ecb4 	blx	27e8a4 <_stack+0x1fe8a4>
  33cf3c:	1c01      	adds	r1, r0, #0
  33cf3e:	4640      	mov	r0, r8
  33cf40:	f742 e84c 	blx	27efdc <_stack+0x1fefdc>
  33cf44:	6568      	str	r0, [r5, #84]
  33cf46:	e563      	b.n	33ca10 <_ZN3Car12UpdatePhysicEf+0x14d0>
  33cf48:	23a8      	movs	r3, #168
  33cf4a:	009b      	lsls	r3, r3, #2
  33cf4c:	1c28      	adds	r0, r5, #0
  33cf4e:	58e1      	ldr	r1, [r4, r3]
  33cf50:	e4e4      	b.n	33c91c <_ZN3Car12UpdatePhysicEf+0x13dc>
  33cf52:	4641      	mov	r1, r8
  33cf54:	46c1      	mov	r9, r8
  33cf56:	6a8e      	ldr	r6, [r1, #40]
  33cf58:	f7ff f99b 	bl	33c292 <_ZN3Car12UpdatePhysicEf+0xd52>
  33cf5c:	6823      	ldr	r3, [r4, #0]
  33cf5e:	ad17      	add	r5, sp, #92
  33cf60:	1c28      	adds	r0, r5, #0
  33cf62:	1c21      	adds	r1, r4, #0
  33cf64:	6ddb      	ldr	r3, [r3, #92]
  33cf66:	4798      	blx	r3
  33cf68:	4651      	mov	r1, sl
  33cf6a:	68a8      	ldr	r0, [r5, #8]
  33cf6c:	2900      	cmp	r1, #0
  33cf6e:	d101      	bne.n	33cf74 <_ZN3Car12UpdatePhysicEf+0x1a34>
  33cf70:	69a3      	ldr	r3, [r4, #24]
  33cf72:	e517      	b.n	33c9a4 <_ZN3Car12UpdatePhysicEf+0x1464>
  33cf74:	1c39      	adds	r1, r7, #0
  33cf76:	f741 ec96 	blx	27e8a4 <_stack+0x1fe8a4>
  33cf7a:	1c05      	adds	r5, r0, #0
  33cf7c:	1c20      	adds	r0, r4, #0
  33cf7e:	f009 facb 	bl	346518 <_ZNK7Vehicle10isAirborneEv>
  33cf82:	4946      	ldr	r1, [pc, #280]	(33d09c <_ZN3Car12UpdatePhysicEf+0x1b5c>)
  33cf84:	1c06      	adds	r6, r0, #0
  33cf86:	1c28      	adds	r0, r5, #0
  33cf88:	f741 ee2a 	blx	27ebe0 <_stack+0x1febe0>
  33cf8c:	2800      	cmp	r0, #0
  33cf8e:	d16a      	bne.n	33d066 <_ZN3Car12UpdatePhysicEf+0x1b26>
  33cf90:	2e00      	cmp	r6, #0
  33cf92:	d168      	bne.n	33d066 <_ZN3Car12UpdatePhysicEf+0x1b26>
  33cf94:	1c28      	adds	r0, r5, #0
  33cf96:	4941      	ldr	r1, [pc, #260]	(33d09c <_ZN3Car12UpdatePhysicEf+0x1b5c>)
  33cf98:	f742 e88c 	blx	27f0b4 <_stack+0x1ff0b4>
  33cf9c:	1c06      	adds	r6, r0, #0
  33cf9e:	2394      	movs	r3, #148
  33cfa0:	009b      	lsls	r3, r3, #2
  33cfa2:	58e5      	ldr	r5, [r4, r3]
  33cfa4:	980c      	ldr	r0, [sp, #48]
  33cfa6:	6ae9      	ldr	r1, [r5, #44]
  33cfa8:	f741 ec7c 	blx	27e8a4 <_stack+0x1fe8a4>
  33cfac:	6caf      	ldr	r7, [r5, #72]
  33cfae:	6b29      	ldr	r1, [r5, #48]
  33cfb0:	4680      	mov	r8, r0
  33cfb2:	980a      	ldr	r0, [sp, #40]
  33cfb4:	f741 ec76 	blx	27e8a4 <_stack+0x1fe8a4>
  33cfb8:	2380      	movs	r3, #128
  33cfba:	061b      	lsls	r3, r3, #24
  33cfbc:	18f9      	adds	r1, r7, r3
  33cfbe:	f742 e8e6 	blx	27f18c <_stack+0x1ff18c>
  33cfc2:	4641      	mov	r1, r8
  33cfc4:	4682      	mov	sl, r0
  33cfc6:	1c38      	adds	r0, r7, #0
  33cfc8:	f742 e8e0 	blx	27f18c <_stack+0x1ff18c>
  33cfcc:	6c29      	ldr	r1, [r5, #64]
  33cfce:	1c07      	adds	r7, r0, #0
  33cfd0:	4650      	mov	r0, sl
  33cfd2:	f742 e804 	blx	27efdc <_stack+0x1fefdc>
  33cfd6:	9002      	str	r0, [sp, #8]
  33cfd8:	6c69      	ldr	r1, [r5, #68]
  33cfda:	1c38      	adds	r0, r7, #0
  33cfdc:	f741 effe 	blx	27efdc <_stack+0x1fefdc>
  33cfe0:	9004      	str	r0, [sp, #16]
  33cfe2:	9802      	ldr	r0, [sp, #8]
  33cfe4:	1c01      	adds	r1, r0, #0
  33cfe6:	f742 e8d2 	blx	27f18c <_stack+0x1ff18c>
  33cfea:	1c05      	adds	r5, r0, #0
  33cfec:	9804      	ldr	r0, [sp, #16]
  33cfee:	1c01      	adds	r1, r0, #0
  33cff0:	f742 e8cc 	blx	27f18c <_stack+0x1ff18c>
  33cff4:	1c01      	adds	r1, r0, #0
  33cff6:	1c28      	adds	r0, r5, #0
  33cff8:	f741 eff0 	blx	27efdc <_stack+0x1fefdc>
  33cffc:	f741 eb5c 	blx	27e6b8 <_stack+0x1fe6b8>
  33d000:	2100      	movs	r1, #0
  33d002:	1c05      	adds	r5, r0, #0
  33d004:	f741 ec18 	blx	27e838 <_stack+0x1fe838>
  33d008:	2800      	cmp	r0, #0
  33d00a:	d015      	beq.n	33d038 <_ZN3Car12UpdatePhysicEf+0x1af8>
  33d00c:	23ac      	movs	r3, #172
  33d00e:	58e1      	ldr	r1, [r4, r3]
  33d010:	1c30      	adds	r0, r6, #0
  33d012:	f742 e8bc 	blx	27f18c <_stack+0x1ff18c>
  33d016:	4922      	ldr	r1, [pc, #136]	(33d0a0 <_ZN3Car12UpdatePhysicEf+0x1b60>)
  33d018:	f742 e8b8 	blx	27f18c <_stack+0x1ff18c>
  33d01c:	1c29      	adds	r1, r5, #0
  33d01e:	f742 e84a 	blx	27f0b4 <_stack+0x1ff0b4>
  33d022:	1c05      	adds	r5, r0, #0
  33d024:	1c29      	adds	r1, r5, #0
  33d026:	9802      	ldr	r0, [sp, #8]
  33d028:	f742 e8b0 	blx	27f18c <_stack+0x1ff18c>
  33d02c:	1c29      	adds	r1, r5, #0
  33d02e:	9002      	str	r0, [sp, #8]
  33d030:	9804      	ldr	r0, [sp, #16]
  33d032:	f742 e8ac 	blx	27f18c <_stack+0x1ff18c>
  33d036:	9004      	str	r0, [sp, #16]
  33d038:	20fe      	movs	r0, #254
  33d03a:	1c31      	adds	r1, r6, #0
  33d03c:	0580      	lsls	r0, r0, #22
  33d03e:	f741 ec32 	blx	27e8a4 <_stack+0x1fe8a4>
  33d042:	1c01      	adds	r1, r0, #0
  33d044:	4648      	mov	r0, r9
  33d046:	f742 e8a2 	blx	27f18c <_stack+0x1ff18c>
  33d04a:	69a3      	ldr	r3, [r4, #24]
  33d04c:	4681      	mov	r9, r0
  33d04e:	e4a9      	b.n	33c9a4 <_ZN3Car12UpdatePhysicEf+0x1464>
  33d050:	f7eb f888 	bl	328164 <_ZN6Player13driftFinishedEv>
  33d054:	f7fe ff0e 	bl	33be74 <_ZN3Car12UpdatePhysicEf+0x934>
  33d058:	23b6      	movs	r3, #182
  33d05a:	005b      	lsls	r3, r3, #1
  33d05c:	58e6      	ldr	r6, [r4, r3]
  33d05e:	23b4      	movs	r3, #180
  33d060:	005b      	lsls	r3, r3, #1
  33d062:	58e0      	ldr	r0, [r4, r3]
  33d064:	e737      	b.n	33ced6 <_ZN3Car12UpdatePhysicEf+0x1996>
  33d066:	2392      	movs	r3, #146
  33d068:	005b      	lsls	r3, r3, #1
  33d06a:	2201      	movs	r2, #1
  33d06c:	26fe      	movs	r6, #254
  33d06e:	54e2      	strb	r2, [r4, r3]
  33d070:	05b6      	lsls	r6, r6, #22
  33d072:	e794      	b.n	33cf9e <_ZN3Car12UpdatePhysicEf+0x1a5e>
  33d074:	46c0      	nop			(mov r8, r8)
  33d076:	46c0      	nop			(mov r8, r8)
  33d078:	66666666 	.word	0x66666666
  33d07c:	bfe66666 	.word	0xbfe66666
  33d080:	00000000 	.word	0x00000000
  33d084:	3ff00000 	.word	0x3ff00000
  33d088:	3fcf1bbd 	.word	0x3fcf1bbd
  33d08c:	00002844 	.word	0x00002844
  33d090:	44bb8000 	.word	0x44bb8000
  33d094:	bf800000 	.word	0xbf800000
  33d098:	3f4ccccd 	.word	0x3f4ccccd
  33d09c:	c3160000 	.word	0xc3160000
  33d0a0:	40a00000 	.word	0x40a00000
