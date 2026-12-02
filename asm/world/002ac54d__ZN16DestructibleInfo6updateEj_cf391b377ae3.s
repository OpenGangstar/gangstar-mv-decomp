/* _ZN16DestructibleInfo6updateEj
 * DestructibleInfo::update(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66376
 * Address: 0x002ac54d  Size: 0x59c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructibleInfo; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66376
 * Status: analysis listing
 */

002ac54c <_ZN16DestructibleInfo6updateEj>:
  2ac54c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ac54e:	465f      	mov	r7, fp
  2ac550:	4656      	mov	r6, sl
  2ac552:	464d      	mov	r5, r9
  2ac554:	4644      	mov	r4, r8
  2ac556:	b4f0      	push	{r4, r5, r6, r7}
  2ac558:	b099      	sub	sp, #100
  2ac55a:	4ab9      	ldr	r2, [pc, #740]	(2ac840 <_ZN16DestructibleInfo6updateEj+0x2f4>)
  2ac55c:	910a      	str	r1, [sp, #40]
  2ac55e:	6843      	ldr	r3, [r0, #4]
  2ac560:	4690      	mov	r8, r2
  2ac562:	44f8      	add	r8, pc
  2ac564:	1c06      	adds	r6, r0, #0
  2ac566:	2b00      	cmp	r3, #0
  2ac568:	d100      	bne.n	2ac56c <_ZN16DestructibleInfo6updateEj+0x20>
  2ac56a:	e08e      	b.n	2ac68a <_ZN16DestructibleInfo6updateEj+0x13e>
  2ac56c:	6803      	ldr	r3, [r0, #0]
  2ac56e:	2400      	movs	r4, #0
  2ac570:	4641      	mov	r1, r8
  2ac572:	84dc      	strh	r4, [r3, #38]
  2ac574:	845c      	strh	r4, [r3, #34]
  2ac576:	849c      	strh	r4, [r3, #36]
  2ac578:	4bb2      	ldr	r3, [pc, #712]	(2ac844 <_ZN16DestructibleInfo6updateEj+0x2f8>)
  2ac57a:	58cb      	ldr	r3, [r1, r3]
  2ac57c:	6831      	ldr	r1, [r6, #0]
  2ac57e:	6818      	ldr	r0, [r3, #0]
  2ac580:	f2c0 fa18 	bl	56c9b4 <_ZN7b2World8RefilterEP7b2Shape>
  2ac584:	6873      	ldr	r3, [r6, #4]
  2ac586:	68b2      	ldr	r2, [r6, #8]
  2ac588:	68db      	ldr	r3, [r3, #12]
  2ac58a:	641a      	str	r2, [r3, #64]
  2ac58c:	68f2      	ldr	r2, [r6, #12]
  2ac58e:	645a      	str	r2, [r3, #68]
  2ac590:	6074      	str	r4, [r6, #4]
  2ac592:	f7d5 ff39 	bl	282408 <_ZN11Application11GetInstanceEv>
  2ac596:	4bac      	ldr	r3, [pc, #688]	(2ac848 <_ZN16DestructibleInfo6updateEj+0x2fc>)
  2ac598:	4642      	mov	r2, r8
  2ac59a:	58d3      	ldr	r3, [r2, r3]
  2ac59c:	681d      	ldr	r5, [r3, #0]
  2ac59e:	2d00      	cmp	r5, #0
  2ac5a0:	d002      	beq.n	2ac5a8 <_ZN16DestructibleInfo6updateEj+0x5c>
  2ac5a2:	686b      	ldr	r3, [r5, #4]
  2ac5a4:	3301      	adds	r3, #1
  2ac5a6:	606b      	str	r3, [r5, #4]
  2ac5a8:	6ab3      	ldr	r3, [r6, #40]
  2ac5aa:	696a      	ldr	r2, [r5, #20]
  2ac5ac:	00db      	lsls	r3, r3, #3
  2ac5ae:	18d3      	adds	r3, r2, r3
  2ac5b0:	6819      	ldr	r1, [r3, #0]
  2ac5b2:	6a2a      	ldr	r2, [r5, #32]
  2ac5b4:	685b      	ldr	r3, [r3, #4]
  2ac5b6:	0088      	lsls	r0, r1, #2
  2ac5b8:	1841      	adds	r1, r0, r1
  2ac5ba:	0089      	lsls	r1, r1, #2
  2ac5bc:	1851      	adds	r1, r2, r1
  2ac5be:	8989      	ldrh	r1, [r1, #12]
  2ac5c0:	18cb      	adds	r3, r1, r3
  2ac5c2:	6f29      	ldr	r1, [r5, #112]
  2ac5c4:	434b      	muls	r3, r1
  2ac5c6:	68a9      	ldr	r1, [r5, #8]
  2ac5c8:	18cb      	adds	r3, r1, r3
  2ac5ca:	6819      	ldr	r1, [r3, #0]
  2ac5cc:	6858      	ldr	r0, [r3, #4]
  2ac5ce:	6809      	ldr	r1, [r1, #0]
  2ac5d0:	00c0      	lsls	r0, r0, #3
  2ac5d2:	5841      	ldr	r1, [r0, r1]
  2ac5d4:	0088      	lsls	r0, r1, #2
  2ac5d6:	1841      	adds	r1, r0, r1
  2ac5d8:	0089      	lsls	r1, r1, #2
  2ac5da:	588f      	ldr	r7, [r1, r2]
  2ac5dc:	2f00      	cmp	r7, #0
  2ac5de:	d002      	beq.n	2ac5e6 <_ZN16DestructibleInfo6updateEj+0x9a>
  2ac5e0:	687a      	ldr	r2, [r7, #4]
  2ac5e2:	3201      	adds	r2, #1
  2ac5e4:	607a      	str	r2, [r7, #4]
  2ac5e6:	8c9c      	ldrh	r4, [r3, #36]
  2ac5e8:	8cdb      	ldrh	r3, [r3, #38]
  2ac5ea:	2101      	movs	r1, #1
  2ac5ec:	68f8      	ldr	r0, [r7, #12]
  2ac5ee:	4699      	mov	r9, r3
  2ac5f0:	f17e ffe8 	bl	42b5c4 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  2ac5f4:	693b      	ldr	r3, [r7, #16]
  2ac5f6:	46a3      	mov	fp, r4
  2ac5f8:	18c3      	adds	r3, r0, r3
  2ac5fa:	9301      	str	r3, [sp, #4]
  2ac5fc:	68b9      	ldr	r1, [r7, #8]
  2ac5fe:	1c0c      	adds	r4, r1, #0
  2ac600:	6948      	ldr	r0, [r1, #20]
  2ac602:	468a      	mov	sl, r1
  2ac604:	2105      	movs	r1, #5
  2ac606:	f17e ff93 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2ac60a:	3414      	adds	r4, #20
  2ac60c:	6863      	ldr	r3, [r4, #4]
  2ac60e:	465a      	mov	r2, fp
  2ac610:	18c0      	adds	r0, r0, r3
  2ac612:	454a      	cmp	r2, r9
  2ac614:	da15      	bge.n	2ac642 <_ZN16DestructibleInfo6updateEj+0xf6>
  2ac616:	1c33      	adds	r3, r6, #0
  2ac618:	46ac      	mov	ip, r5
  2ac61a:	1c05      	adds	r5, r0, #0
  2ac61c:	4648      	mov	r0, r9
  2ac61e:	46b1      	mov	r9, r6
  2ac620:	1c26      	adds	r6, r4, #0
  2ac622:	89f1      	ldrh	r1, [r6, #14]
  2ac624:	4351      	muls	r1, r2
  2ac626:	3201      	adds	r2, #1
  2ac628:	1869      	adds	r1, r5, r1
  2ac62a:	680c      	ldr	r4, [r1, #0]
  2ac62c:	62dc      	str	r4, [r3, #44]
  2ac62e:	684c      	ldr	r4, [r1, #4]
  2ac630:	6889      	ldr	r1, [r1, #8]
  2ac632:	631c      	str	r4, [r3, #48]
  2ac634:	6359      	str	r1, [r3, #52]
  2ac636:	330c      	adds	r3, #12
  2ac638:	4282      	cmp	r2, r0
  2ac63a:	d1f2      	bne.n	2ac622 <_ZN16DestructibleInfo6updateEj+0xd6>
  2ac63c:	1c28      	adds	r0, r5, #0
  2ac63e:	464e      	mov	r6, r9
  2ac640:	4665      	mov	r5, ip
  2ac642:	2800      	cmp	r0, #0
  2ac644:	d00c      	beq.n	2ac660 <_ZN16DestructibleInfo6updateEj+0x114>
  2ac646:	4653      	mov	r3, sl
  2ac648:	695c      	ldr	r4, [r3, #20]
  2ac64a:	221f      	movs	r2, #31
  2ac64c:	7de3      	ldrb	r3, [r4, #23]
  2ac64e:	1c19      	adds	r1, r3, #0
  2ac650:	4011      	ands	r1, r2
  2ac652:	2901      	cmp	r1, #1
  2ac654:	d800      	bhi.n	2ac658 <_ZN16DestructibleInfo6updateEj+0x10c>
  2ac656:	e220      	b.n	2aca9a <_ZN16DestructibleInfo6updateEj+0x54e>
  2ac658:	3901      	subs	r1, #1
  2ac65a:	4393      	bics	r3, r2
  2ac65c:	430b      	orrs	r3, r1
  2ac65e:	75e3      	strb	r3, [r4, #23]
  2ac660:	9a01      	ldr	r2, [sp, #4]
  2ac662:	2a00      	cmp	r2, #0
  2ac664:	d00b      	beq.n	2ac67e <_ZN16DestructibleInfo6updateEj+0x132>
  2ac666:	68fc      	ldr	r4, [r7, #12]
  2ac668:	221f      	movs	r2, #31
  2ac66a:	7de3      	ldrb	r3, [r4, #23]
  2ac66c:	1c19      	adds	r1, r3, #0
  2ac66e:	4011      	ands	r1, r2
  2ac670:	2901      	cmp	r1, #1
  2ac672:	d800      	bhi.n	2ac676 <_ZN16DestructibleInfo6updateEj+0x12a>
  2ac674:	e21b      	b.n	2acaae <_ZN16DestructibleInfo6updateEj+0x562>
  2ac676:	3901      	subs	r1, #1
  2ac678:	4393      	bics	r3, r2
  2ac67a:	430b      	orrs	r3, r1
  2ac67c:	75e3      	strb	r3, [r4, #23]
  2ac67e:	1c38      	adds	r0, r7, #0
  2ac680:	f7d5 fd34 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2ac684:	1c28      	adds	r0, r5, #0
  2ac686:	f7d5 fd31 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2ac68a:	6ab3      	ldr	r3, [r6, #40]
  2ac68c:	3301      	adds	r3, #1
  2ac68e:	d100      	bne.n	2ac692 <_ZN16DestructibleInfo6updateEj+0x146>
  2ac690:	e18f      	b.n	2ac9b2 <_ZN16DestructibleInfo6updateEj+0x466>
  2ac692:	f7d5 feb9 	bl	282408 <_ZN11Application11GetInstanceEv>
  2ac696:	4b6c      	ldr	r3, [pc, #432]	(2ac848 <_ZN16DestructibleInfo6updateEj+0x2fc>)
  2ac698:	4642      	mov	r2, r8
  2ac69a:	58d3      	ldr	r3, [r2, r3]
  2ac69c:	681b      	ldr	r3, [r3, #0]
  2ac69e:	469b      	mov	fp, r3
  2ac6a0:	2b00      	cmp	r3, #0
  2ac6a2:	d003      	beq.n	2ac6ac <_ZN16DestructibleInfo6updateEj+0x160>
  2ac6a4:	685b      	ldr	r3, [r3, #4]
  2ac6a6:	465c      	mov	r4, fp
  2ac6a8:	3301      	adds	r3, #1
  2ac6aa:	6063      	str	r3, [r4, #4]
  2ac6ac:	465a      	mov	r2, fp
  2ac6ae:	6f11      	ldr	r1, [r2, #112]
  2ac6b0:	6ab0      	ldr	r0, [r6, #40]
  2ac6b2:	6892      	ldr	r2, [r2, #8]
  2ac6b4:	465c      	mov	r4, fp
  2ac6b6:	1c0b      	adds	r3, r1, #0
  2ac6b8:	4343      	muls	r3, r0
  2ac6ba:	00c0      	lsls	r0, r0, #3
  2ac6bc:	18d3      	adds	r3, r2, r3
  2ac6be:	6adb      	ldr	r3, [r3, #44]
  2ac6c0:	4699      	mov	r9, r3
  2ac6c2:	6963      	ldr	r3, [r4, #20]
  2ac6c4:	1818      	adds	r0, r3, r0
  2ac6c6:	6a23      	ldr	r3, [r4, #32]
  2ac6c8:	6804      	ldr	r4, [r0, #0]
  2ac6ca:	6840      	ldr	r0, [r0, #4]
  2ac6cc:	00a5      	lsls	r5, r4, #2
  2ac6ce:	192c      	adds	r4, r5, r4
  2ac6d0:	00a4      	lsls	r4, r4, #2
  2ac6d2:	191c      	adds	r4, r3, r4
  2ac6d4:	89a4      	ldrh	r4, [r4, #12]
  2ac6d6:	1824      	adds	r4, r4, r0
  2ac6d8:	4361      	muls	r1, r4
  2ac6da:	1854      	adds	r4, r2, r1
  2ac6dc:	6822      	ldr	r2, [r4, #0]
  2ac6de:	6861      	ldr	r1, [r4, #4]
  2ac6e0:	6812      	ldr	r2, [r2, #0]
  2ac6e2:	00c9      	lsls	r1, r1, #3
  2ac6e4:	588a      	ldr	r2, [r1, r2]
  2ac6e6:	0091      	lsls	r1, r2, #2
  2ac6e8:	188a      	adds	r2, r1, r2
  2ac6ea:	0092      	lsls	r2, r2, #2
  2ac6ec:	58d2      	ldr	r2, [r2, r3]
  2ac6ee:	9208      	str	r2, [sp, #32]
  2ac6f0:	2a00      	cmp	r2, #0
  2ac6f2:	d002      	beq.n	2ac6fa <_ZN16DestructibleInfo6updateEj+0x1ae>
  2ac6f4:	6853      	ldr	r3, [r2, #4]
  2ac6f6:	3301      	adds	r3, #1
  2ac6f8:	6053      	str	r3, [r2, #4]
  2ac6fa:	8ca1      	ldrh	r1, [r4, #36]
  2ac6fc:	9b08      	ldr	r3, [sp, #32]
  2ac6fe:	9106      	str	r1, [sp, #24]
  2ac700:	8ce2      	ldrh	r2, [r4, #38]
  2ac702:	2101      	movs	r1, #1
  2ac704:	9207      	str	r2, [sp, #28]
  2ac706:	68d8      	ldr	r0, [r3, #12]
  2ac708:	f17e ff5c 	bl	42b5c4 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  2ac70c:	9908      	ldr	r1, [sp, #32]
  2ac70e:	690b      	ldr	r3, [r1, #16]
  2ac710:	18c3      	adds	r3, r0, r3
  2ac712:	930b      	str	r3, [sp, #44]
  2ac714:	688a      	ldr	r2, [r1, #8]
  2ac716:	2105      	movs	r1, #5
  2ac718:	9209      	str	r2, [sp, #36]
  2ac71a:	6950      	ldr	r0, [r2, #20]
  2ac71c:	1c17      	adds	r7, r2, #0
  2ac71e:	f17e ff07 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2ac722:	3714      	adds	r7, #20
  2ac724:	687b      	ldr	r3, [r7, #4]
  2ac726:	18c0      	adds	r0, r0, r3
  2ac728:	4b48      	ldr	r3, [pc, #288]	(2ac84c <_ZN16DestructibleInfo6updateEj+0x300>)
  2ac72a:	4682      	mov	sl, r0
  2ac72c:	58f3      	ldr	r3, [r6, r3]
  2ac72e:	2b00      	cmp	r3, #0
  2ac730:	dc00      	bgt.n	2ac734 <_ZN16DestructibleInfo6updateEj+0x1e8>
  2ac732:	e145      	b.n	2ac9c0 <_ZN16DestructibleInfo6updateEj+0x474>
  2ac734:	4649      	mov	r1, r9
  2ac736:	2200      	movs	r2, #0
  2ac738:	5e8b      	ldrsh	r3, [r1, r2]
  2ac73a:	68e4      	ldr	r4, [r4, #12]
  2ac73c:	2b02      	cmp	r3, #2
  2ac73e:	d100      	bne.n	2ac742 <_ZN16DestructibleInfo6updateEj+0x1f6>
  2ac740:	e195      	b.n	2aca6e <_ZN16DestructibleInfo6updateEj+0x522>
  2ac742:	6932      	ldr	r2, [r6, #16]
  2ac744:	4d42      	ldr	r5, [pc, #264]	(2ac850 <_ZN16DestructibleInfo6updateEj+0x304>)
  2ac746:	9204      	str	r2, [sp, #16]
  2ac748:	6973      	ldr	r3, [r6, #20]
  2ac74a:	9305      	str	r3, [sp, #20]
  2ac74c:	980a      	ldr	r0, [sp, #40]
  2ac74e:	f7d2 e868 	blx	27e820 <_stack+0x1fe820>
  2ac752:	9001      	str	r0, [sp, #4]
  2ac754:	9901      	ldr	r1, [sp, #4]
  2ac756:	1c28      	adds	r0, r5, #0
  2ac758:	f7d2 ed18 	blx	27f18c <_stack+0x1ff18c>
  2ac75c:	4b3d      	ldr	r3, [pc, #244]	(2ac854 <_ZN16DestructibleInfo6updateEj+0x308>)
  2ac75e:	68b1      	ldr	r1, [r6, #8]
  2ac760:	1c05      	adds	r5, r0, #0
  2ac762:	68f0      	ldr	r0, [r6, #12]
  2ac764:	4019      	ands	r1, r3
  2ac766:	4018      	ands	r0, r3
  2ac768:	f7d2 ec38 	blx	27efdc <_stack+0x1fefdc>
  2ac76c:	1c01      	adds	r1, r0, #0
  2ac76e:	1c28      	adds	r0, r5, #0
  2ac770:	f7d2 ed0c 	blx	27f18c <_stack+0x1ff18c>
  2ac774:	9003      	str	r0, [sp, #12]
  2ac776:	9904      	ldr	r1, [sp, #16]
  2ac778:	6820      	ldr	r0, [r4, #0]
  2ac77a:	f7d2 ec30 	blx	27efdc <_stack+0x1fefdc>
  2ac77e:	6020      	str	r0, [r4, #0]
  2ac780:	9905      	ldr	r1, [sp, #20]
  2ac782:	6860      	ldr	r0, [r4, #4]
  2ac784:	f7d2 ec2a 	blx	27efdc <_stack+0x1fefdc>
  2ac788:	6060      	str	r0, [r4, #4]
  2ac78a:	9903      	ldr	r1, [sp, #12]
  2ac78c:	68a0      	ldr	r0, [r4, #8]
  2ac78e:	f7d2 ec26 	blx	27efdc <_stack+0x1fefdc>
  2ac792:	60a0      	str	r0, [r4, #8]
  2ac794:	9904      	ldr	r1, [sp, #16]
  2ac796:	68e0      	ldr	r0, [r4, #12]
  2ac798:	f7d2 ec20 	blx	27efdc <_stack+0x1fefdc>
  2ac79c:	60e0      	str	r0, [r4, #12]
  2ac79e:	9905      	ldr	r1, [sp, #20]
  2ac7a0:	6920      	ldr	r0, [r4, #16]
  2ac7a2:	f7d2 ec1c 	blx	27efdc <_stack+0x1fefdc>
  2ac7a6:	6120      	str	r0, [r4, #16]
  2ac7a8:	9903      	ldr	r1, [sp, #12]
  2ac7aa:	6960      	ldr	r0, [r4, #20]
  2ac7ac:	f7d2 ec16 	blx	27efdc <_stack+0x1fefdc>
  2ac7b0:	6160      	str	r0, [r4, #20]
  2ac7b2:	9904      	ldr	r1, [sp, #16]
  2ac7b4:	69f0      	ldr	r0, [r6, #28]
  2ac7b6:	f7d2 ec12 	blx	27efdc <_stack+0x1fefdc>
  2ac7ba:	61f0      	str	r0, [r6, #28]
  2ac7bc:	9905      	ldr	r1, [sp, #20]
  2ac7be:	6a30      	ldr	r0, [r6, #32]
  2ac7c0:	f7d2 ec0c 	blx	27efdc <_stack+0x1fefdc>
  2ac7c4:	6230      	str	r0, [r6, #32]
  2ac7c6:	9903      	ldr	r1, [sp, #12]
  2ac7c8:	6a70      	ldr	r0, [r6, #36]
  2ac7ca:	f7d2 ec08 	blx	27efdc <_stack+0x1fefdc>
  2ac7ce:	ab15      	add	r3, sp, #84
  2ac7d0:	6270      	str	r0, [r6, #36]
  2ac7d2:	4698      	mov	r8, r3
  2ac7d4:	68f3      	ldr	r3, [r6, #12]
  2ac7d6:	2180      	movs	r1, #128
  2ac7d8:	68b2      	ldr	r2, [r6, #8]
  2ac7da:	0609      	lsls	r1, r1, #24
  2ac7dc:	185b      	adds	r3, r3, r1
  2ac7de:	2500      	movs	r5, #0
  2ac7e0:	9315      	str	r3, [sp, #84]
  2ac7e2:	4643      	mov	r3, r8
  2ac7e4:	605a      	str	r2, [r3, #4]
  2ac7e6:	609d      	str	r5, [r3, #8]
  2ac7e8:	4640      	mov	r0, r8
  2ac7ea:	f7e3 fb45 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2ac7ee:	4669      	mov	r1, sp
  2ac7f0:	23fe      	movs	r3, #254
  2ac7f2:	3138      	adds	r1, #56
  2ac7f4:	059b      	lsls	r3, r3, #22
  2ac7f6:	9102      	str	r1, [sp, #8]
  2ac7f8:	950e      	str	r5, [sp, #56]
  2ac7fa:	604d      	str	r5, [r1, #4]
  2ac7fc:	608d      	str	r5, [r1, #8]
  2ac7fe:	60cb      	str	r3, [r1, #12]
  2ac800:	464a      	mov	r2, r9
  2ac802:	2100      	movs	r1, #0
  2ac804:	5e53      	ldrsh	r3, [r2, r1]
  2ac806:	2b02      	cmp	r3, #2
  2ac808:	d100      	bne.n	2ac80c <_ZN16DestructibleInfo6updateEj+0x2c0>
  2ac80a:	e156      	b.n	2acaba <_ZN16DestructibleInfo6updateEj+0x56e>
  2ac80c:	4812      	ldr	r0, [pc, #72]	(2ac858 <_ZN16DestructibleInfo6updateEj+0x30c>)
  2ac80e:	9901      	ldr	r1, [sp, #4]
  2ac810:	f7d2 ecbc 	blx	27f18c <_stack+0x1ff18c>
  2ac814:	4642      	mov	r2, r8
  2ac816:	1c01      	adds	r1, r0, #0
  2ac818:	9802      	ldr	r0, [sp, #8]
  2ac81a:	f7f8 fc33 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  2ac81e:	9a06      	ldr	r2, [sp, #24]
  2ac820:	9b07      	ldr	r3, [sp, #28]
  2ac822:	4691      	mov	r9, r2
  2ac824:	429a      	cmp	r2, r3
  2ac826:	db00      	blt.n	2ac82a <_ZN16DestructibleInfo6updateEj+0x2de>
  2ac828:	e09a      	b.n	2ac960 <_ZN16DestructibleInfo6updateEj+0x414>
  2ac82a:	2500      	movs	r5, #0
  2ac82c:	a912      	add	r1, sp, #72
  2ac82e:	465a      	mov	r2, fp
  2ac830:	960d      	str	r6, [sp, #52]
  2ac832:	46b8      	mov	r8, r7
  2ac834:	920c      	str	r2, [sp, #48]
  2ac836:	464f      	mov	r7, r9
  2ac838:	1c0e      	adds	r6, r1, #0
  2ac83a:	46a9      	mov	r9, r5
  2ac83c:	e00e      	b.n	2ac85c <_ZN16DestructibleInfo6updateEj+0x310>
  2ac83e:	46c0      	nop			(mov r8, r8)
  2ac840:	003c7622 	.word	0x003c7622
  2ac844:	000012ac 	.word	0x000012ac
  2ac848:	00000b24 	.word	0x00000b24
  2ac84c:	0000098c 	.word	0x0000098c
  2ac850:	3d23d70a 	.word	0x3d23d70a
  2ac854:	7fffffff 	.word	0x7fffffff
  2ac858:	3c0efa35 	.word	0x3c0efa35
  2ac85c:	4641      	mov	r1, r8
  2ac85e:	89cd      	ldrh	r5, [r1, #14]
  2ac860:	6860      	ldr	r0, [r4, #4]
  2ac862:	6921      	ldr	r1, [r4, #16]
  2ac864:	f7d2 ebba 	blx	27efdc <_stack+0x1fefdc>
  2ac868:	21fc      	movs	r1, #252
  2ac86a:	0589      	lsls	r1, r1, #22
  2ac86c:	f7d2 ec8e 	blx	27f18c <_stack+0x1ff18c>
  2ac870:	1c01      	adds	r1, r0, #0
  2ac872:	9805      	ldr	r0, [sp, #20]
  2ac874:	f7d2 e816 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac878:	6961      	ldr	r1, [r4, #20]
  2ac87a:	4683      	mov	fp, r0
  2ac87c:	68a0      	ldr	r0, [r4, #8]
  2ac87e:	f7d2 ebae 	blx	27efdc <_stack+0x1fefdc>
  2ac882:	21fc      	movs	r1, #252
  2ac884:	0589      	lsls	r1, r1, #22
  2ac886:	f7d2 ec82 	blx	27f18c <_stack+0x1ff18c>
  2ac88a:	1c01      	adds	r1, r0, #0
  2ac88c:	9803      	ldr	r0, [sp, #12]
  2ac88e:	f7d2 e80a 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac892:	9001      	str	r0, [sp, #4]
  2ac894:	68e1      	ldr	r1, [r4, #12]
  2ac896:	6820      	ldr	r0, [r4, #0]
  2ac898:	f7d2 eba0 	blx	27efdc <_stack+0x1fefdc>
  2ac89c:	21fc      	movs	r1, #252
  2ac89e:	0589      	lsls	r1, r1, #22
  2ac8a0:	f7d2 ec74 	blx	27f18c <_stack+0x1ff18c>
  2ac8a4:	1c01      	adds	r1, r0, #0
  2ac8a6:	9804      	ldr	r0, [sp, #16]
  2ac8a8:	f7d1 effc 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac8ac:	437d      	muls	r5, r7
  2ac8ae:	1c01      	adds	r1, r0, #0
  2ac8b0:	4455      	add	r5, sl
  2ac8b2:	6828      	ldr	r0, [r5, #0]
  2ac8b4:	f7d2 eb92 	blx	27efdc <_stack+0x1fefdc>
  2ac8b8:	4659      	mov	r1, fp
  2ac8ba:	6028      	str	r0, [r5, #0]
  2ac8bc:	6868      	ldr	r0, [r5, #4]
  2ac8be:	f7d2 eb8e 	blx	27efdc <_stack+0x1fefdc>
  2ac8c2:	6068      	str	r0, [r5, #4]
  2ac8c4:	9901      	ldr	r1, [sp, #4]
  2ac8c6:	68a8      	ldr	r0, [r5, #8]
  2ac8c8:	f7d2 eb88 	blx	27efdc <_stack+0x1fefdc>
  2ac8cc:	4642      	mov	r2, r8
  2ac8ce:	60a8      	str	r0, [r5, #8]
  2ac8d0:	89d5      	ldrh	r5, [r2, #14]
  2ac8d2:	1c30      	adds	r0, r6, #0
  2ac8d4:	9902      	ldr	r1, [sp, #8]
  2ac8d6:	437d      	muls	r5, r7
  2ac8d8:	4455      	add	r5, sl
  2ac8da:	1c2a      	adds	r2, r5, #0
  2ac8dc:	f7e1 fe32 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  2ac8e0:	6833      	ldr	r3, [r6, #0]
  2ac8e2:	602b      	str	r3, [r5, #0]
  2ac8e4:	6873      	ldr	r3, [r6, #4]
  2ac8e6:	606b      	str	r3, [r5, #4]
  2ac8e8:	68b3      	ldr	r3, [r6, #8]
  2ac8ea:	6921      	ldr	r1, [r4, #16]
  2ac8ec:	6860      	ldr	r0, [r4, #4]
  2ac8ee:	60ab      	str	r3, [r5, #8]
  2ac8f0:	4643      	mov	r3, r8
  2ac8f2:	89dd      	ldrh	r5, [r3, #14]
  2ac8f4:	f7d2 eb72 	blx	27efdc <_stack+0x1fefdc>
  2ac8f8:	21fc      	movs	r1, #252
  2ac8fa:	0589      	lsls	r1, r1, #22
  2ac8fc:	f7d2 ec46 	blx	27f18c <_stack+0x1ff18c>
  2ac900:	6961      	ldr	r1, [r4, #20]
  2ac902:	4683      	mov	fp, r0
  2ac904:	68a0      	ldr	r0, [r4, #8]
  2ac906:	f7d2 eb6a 	blx	27efdc <_stack+0x1fefdc>
  2ac90a:	21fc      	movs	r1, #252
  2ac90c:	0589      	lsls	r1, r1, #22
  2ac90e:	f7d2 ec3e 	blx	27f18c <_stack+0x1ff18c>
  2ac912:	9001      	str	r0, [sp, #4]
  2ac914:	68e1      	ldr	r1, [r4, #12]
  2ac916:	6820      	ldr	r0, [r4, #0]
  2ac918:	f7d2 eb60 	blx	27efdc <_stack+0x1fefdc>
  2ac91c:	21fc      	movs	r1, #252
  2ac91e:	0589      	lsls	r1, r1, #22
  2ac920:	f7d2 ec34 	blx	27f18c <_stack+0x1ff18c>
  2ac924:	437d      	muls	r5, r7
  2ac926:	1c01      	adds	r1, r0, #0
  2ac928:	4455      	add	r5, sl
  2ac92a:	6828      	ldr	r0, [r5, #0]
  2ac92c:	f7d2 eb56 	blx	27efdc <_stack+0x1fefdc>
  2ac930:	4659      	mov	r1, fp
  2ac932:	6028      	str	r0, [r5, #0]
  2ac934:	6868      	ldr	r0, [r5, #4]
  2ac936:	f7d2 eb52 	blx	27efdc <_stack+0x1fefdc>
  2ac93a:	6068      	str	r0, [r5, #4]
  2ac93c:	9901      	ldr	r1, [sp, #4]
  2ac93e:	68a8      	ldr	r0, [r5, #8]
  2ac940:	f7d2 eb4c 	blx	27efdc <_stack+0x1fefdc>
  2ac944:	60a8      	str	r0, [r5, #8]
  2ac946:	9a06      	ldr	r2, [sp, #24]
  2ac948:	2101      	movs	r1, #1
  2ac94a:	4489      	add	r9, r1
  2ac94c:	9907      	ldr	r1, [sp, #28]
  2ac94e:	1c13      	adds	r3, r2, #0
  2ac950:	444b      	add	r3, r9
  2ac952:	3701      	adds	r7, #1
  2ac954:	4299      	cmp	r1, r3
  2ac956:	dd00      	ble.n	2ac95a <_ZN16DestructibleInfo6updateEj+0x40e>
  2ac958:	e780      	b.n	2ac85c <_ZN16DestructibleInfo6updateEj+0x310>
  2ac95a:	9a0c      	ldr	r2, [sp, #48]
  2ac95c:	9e0d      	ldr	r6, [sp, #52]
  2ac95e:	4693      	mov	fp, r2
  2ac960:	4b5c      	ldr	r3, [pc, #368]	(2acad4 <_ZN16DestructibleInfo6updateEj+0x588>)
  2ac962:	9c0a      	ldr	r4, [sp, #40]
  2ac964:	58f2      	ldr	r2, [r6, r3]
  2ac966:	1b12      	subs	r2, r2, r4
  2ac968:	50f2      	str	r2, [r6, r3]
  2ac96a:	4652      	mov	r2, sl
  2ac96c:	2a00      	cmp	r2, #0
  2ac96e:	d00b      	beq.n	2ac988 <_ZN16DestructibleInfo6updateEj+0x43c>
  2ac970:	9b09      	ldr	r3, [sp, #36]
  2ac972:	221f      	movs	r2, #31
  2ac974:	695c      	ldr	r4, [r3, #20]
  2ac976:	7de3      	ldrb	r3, [r4, #23]
  2ac978:	1c19      	adds	r1, r3, #0
  2ac97a:	4011      	ands	r1, r2
  2ac97c:	2901      	cmp	r1, #1
  2ac97e:	d96a      	bls.n	2aca56 <_ZN16DestructibleInfo6updateEj+0x50a>
  2ac980:	3901      	subs	r1, #1
  2ac982:	4393      	bics	r3, r2
  2ac984:	430b      	orrs	r3, r1
  2ac986:	75e3      	strb	r3, [r4, #23]
  2ac988:	9a0b      	ldr	r2, [sp, #44]
  2ac98a:	2a00      	cmp	r2, #0
  2ac98c:	d00b      	beq.n	2ac9a6 <_ZN16DestructibleInfo6updateEj+0x45a>
  2ac98e:	9b08      	ldr	r3, [sp, #32]
  2ac990:	221f      	movs	r2, #31
  2ac992:	68dc      	ldr	r4, [r3, #12]
  2ac994:	7de3      	ldrb	r3, [r4, #23]
  2ac996:	1c19      	adds	r1, r3, #0
  2ac998:	4011      	ands	r1, r2
  2ac99a:	2901      	cmp	r1, #1
  2ac99c:	d961      	bls.n	2aca62 <_ZN16DestructibleInfo6updateEj+0x516>
  2ac99e:	3901      	subs	r1, #1
  2ac9a0:	4393      	bics	r3, r2
  2ac9a2:	430b      	orrs	r3, r1
  2ac9a4:	75e3      	strb	r3, [r4, #23]
  2ac9a6:	9808      	ldr	r0, [sp, #32]
  2ac9a8:	f7d5 fba0 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2ac9ac:	4658      	mov	r0, fp
  2ac9ae:	f7d5 fb9d 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2ac9b2:	b019      	add	sp, #100
  2ac9b4:	bc3c      	pop	{r2, r3, r4, r5}
  2ac9b6:	4690      	mov	r8, r2
  2ac9b8:	4699      	mov	r9, r3
  2ac9ba:	46a2      	mov	sl, r4
  2ac9bc:	46ab      	mov	fp, r5
  2ac9be:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ac9c0:	9a06      	ldr	r2, [sp, #24]
  2ac9c2:	9907      	ldr	r1, [sp, #28]
  2ac9c4:	428a      	cmp	r2, r1
  2ac9c6:	da13      	bge.n	2ac9f0 <_ZN16DestructibleInfo6updateEj+0x4a4>
  2ac9c8:	46a4      	mov	ip, r4
  2ac9ca:	1c33      	adds	r3, r6, #0
  2ac9cc:	1c3c      	adds	r4, r7, #0
  2ac9ce:	1c0d      	adds	r5, r1, #0
  2ac9d0:	1c07      	adds	r7, r0, #0
  2ac9d2:	89e1      	ldrh	r1, [r4, #14]
  2ac9d4:	6ad8      	ldr	r0, [r3, #44]
  2ac9d6:	4351      	muls	r1, r2
  2ac9d8:	3201      	adds	r2, #1
  2ac9da:	1879      	adds	r1, r7, r1
  2ac9dc:	6008      	str	r0, [r1, #0]
  2ac9de:	6b18      	ldr	r0, [r3, #48]
  2ac9e0:	6048      	str	r0, [r1, #4]
  2ac9e2:	6b58      	ldr	r0, [r3, #52]
  2ac9e4:	330c      	adds	r3, #12
  2ac9e6:	6088      	str	r0, [r1, #8]
  2ac9e8:	42aa      	cmp	r2, r5
  2ac9ea:	d1f2      	bne.n	2ac9d2 <_ZN16DestructibleInfo6updateEj+0x486>
  2ac9ec:	46ba      	mov	sl, r7
  2ac9ee:	4664      	mov	r4, ip
  2ac9f0:	68e5      	ldr	r5, [r4, #12]
  2ac9f2:	69f1      	ldr	r1, [r6, #28]
  2ac9f4:	6828      	ldr	r0, [r5, #0]
  2ac9f6:	f7d1 ef56 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac9fa:	6a31      	ldr	r1, [r6, #32]
  2ac9fc:	6028      	str	r0, [r5, #0]
  2ac9fe:	6868      	ldr	r0, [r5, #4]
  2aca00:	f7d1 ef50 	blx	27e8a4 <_stack+0x1fe8a4>
  2aca04:	6a71      	ldr	r1, [r6, #36]
  2aca06:	6068      	str	r0, [r5, #4]
  2aca08:	68a8      	ldr	r0, [r5, #8]
  2aca0a:	f7d1 ef4c 	blx	27e8a4 <_stack+0x1fe8a4>
  2aca0e:	69f1      	ldr	r1, [r6, #28]
  2aca10:	60a8      	str	r0, [r5, #8]
  2aca12:	68e8      	ldr	r0, [r5, #12]
  2aca14:	f7d1 ef46 	blx	27e8a4 <_stack+0x1fe8a4>
  2aca18:	6a31      	ldr	r1, [r6, #32]
  2aca1a:	60e8      	str	r0, [r5, #12]
  2aca1c:	6928      	ldr	r0, [r5, #16]
  2aca1e:	f7d1 ef42 	blx	27e8a4 <_stack+0x1fe8a4>
  2aca22:	6a71      	ldr	r1, [r6, #36]
  2aca24:	6128      	str	r0, [r5, #16]
  2aca26:	6968      	ldr	r0, [r5, #20]
  2aca28:	f7d1 ef3c 	blx	27e8a4 <_stack+0x1fe8a4>
  2aca2c:	2320      	movs	r3, #32
  2aca2e:	6168      	str	r0, [r5, #20]
  2aca30:	2500      	movs	r5, #0
  2aca32:	54e5      	strb	r5, [r4, r3]
  2aca34:	f7d5 fce8 	bl	282408 <_ZN11Application11GetInstanceEv>
  2aca38:	4b27      	ldr	r3, [pc, #156]	(2acad8 <_ZN16DestructibleInfo6updateEj+0x58c>)
  2aca3a:	58c3      	ldr	r3, [r0, r3]
  2aca3c:	69d8      	ldr	r0, [r3, #28]
  2aca3e:	f12e f80f 	bl	3daa60 <_ZN6glitch5scene13CSceneManager23notifyVisibilityChangedEv>
  2aca42:	4b24      	ldr	r3, [pc, #144]	(2acad4 <_ZN16DestructibleInfo6updateEj+0x588>)
  2aca44:	50f5      	str	r5, [r6, r3]
  2aca46:	2301      	movs	r3, #1
  2aca48:	425b      	negs	r3, r3
  2aca4a:	62b3      	str	r3, [r6, #40]
  2aca4c:	2300      	movs	r3, #0
  2aca4e:	61f3      	str	r3, [r6, #28]
  2aca50:	6233      	str	r3, [r6, #32]
  2aca52:	6273      	str	r3, [r6, #36]
  2aca54:	e789      	b.n	2ac96a <_ZN16DestructibleInfo6updateEj+0x41e>
  2aca56:	7da3      	ldrb	r3, [r4, #22]
  2aca58:	0699      	lsls	r1, r3, #26
  2aca5a:	d419      	bmi.n	2aca90 <_ZN16DestructibleInfo6updateEj+0x544>
  2aca5c:	2300      	movs	r3, #0
  2aca5e:	75e3      	strb	r3, [r4, #23]
  2aca60:	e792      	b.n	2ac988 <_ZN16DestructibleInfo6updateEj+0x43c>
  2aca62:	7da3      	ldrb	r3, [r4, #22]
  2aca64:	0699      	lsls	r1, r3, #26
  2aca66:	d40e      	bmi.n	2aca86 <_ZN16DestructibleInfo6updateEj+0x53a>
  2aca68:	2300      	movs	r3, #0
  2aca6a:	75e3      	strb	r3, [r4, #23]
  2aca6c:	e79b      	b.n	2ac9a6 <_ZN16DestructibleInfo6updateEj+0x45a>
  2aca6e:	6930      	ldr	r0, [r6, #16]
  2aca70:	491a      	ldr	r1, [pc, #104]	(2acadc <_ZN16DestructibleInfo6updateEj+0x590>)
  2aca72:	f7d2 eb8c 	blx	27f18c <_stack+0x1ff18c>
  2aca76:	9004      	str	r0, [sp, #16]
  2aca78:	6970      	ldr	r0, [r6, #20]
  2aca7a:	4918      	ldr	r1, [pc, #96]	(2acadc <_ZN16DestructibleInfo6updateEj+0x590>)
  2aca7c:	f7d2 eb86 	blx	27f18c <_stack+0x1ff18c>
  2aca80:	4d17      	ldr	r5, [pc, #92]	(2acae0 <_ZN16DestructibleInfo6updateEj+0x594>)
  2aca82:	9005      	str	r0, [sp, #20]
  2aca84:	e662      	b.n	2ac74c <_ZN16DestructibleInfo6updateEj+0x200>
  2aca86:	6823      	ldr	r3, [r4, #0]
  2aca88:	1c20      	adds	r0, r4, #0
  2aca8a:	6a5b      	ldr	r3, [r3, #36]
  2aca8c:	4798      	blx	r3
  2aca8e:	e7eb      	b.n	2aca68 <_ZN16DestructibleInfo6updateEj+0x51c>
  2aca90:	6823      	ldr	r3, [r4, #0]
  2aca92:	1c20      	adds	r0, r4, #0
  2aca94:	6a5b      	ldr	r3, [r3, #36]
  2aca96:	4798      	blx	r3
  2aca98:	e7e0      	b.n	2aca5c <_ZN16DestructibleInfo6updateEj+0x510>
  2aca9a:	7da3      	ldrb	r3, [r4, #22]
  2aca9c:	0699      	lsls	r1, r3, #26
  2aca9e:	d40e      	bmi.n	2acabe <_ZN16DestructibleInfo6updateEj+0x572>
  2acaa0:	2300      	movs	r3, #0
  2acaa2:	75e3      	strb	r3, [r4, #23]
  2acaa4:	9a01      	ldr	r2, [sp, #4]
  2acaa6:	2a00      	cmp	r2, #0
  2acaa8:	d000      	beq.n	2acaac <_ZN16DestructibleInfo6updateEj+0x560>
  2acaaa:	e5dc      	b.n	2ac666 <_ZN16DestructibleInfo6updateEj+0x11a>
  2acaac:	e5e7      	b.n	2ac67e <_ZN16DestructibleInfo6updateEj+0x132>
  2acaae:	7da3      	ldrb	r3, [r4, #22]
  2acab0:	0699      	lsls	r1, r3, #26
  2acab2:	d409      	bmi.n	2acac8 <_ZN16DestructibleInfo6updateEj+0x57c>
  2acab4:	2300      	movs	r3, #0
  2acab6:	75e3      	strb	r3, [r4, #23]
  2acab8:	e5e1      	b.n	2ac67e <_ZN16DestructibleInfo6updateEj+0x132>
  2acaba:	480a      	ldr	r0, [pc, #40]	(2acae4 <_ZN16DestructibleInfo6updateEj+0x598>)
  2acabc:	e6a7      	b.n	2ac80e <_ZN16DestructibleInfo6updateEj+0x2c2>
  2acabe:	6823      	ldr	r3, [r4, #0]
  2acac0:	1c20      	adds	r0, r4, #0
  2acac2:	6a5b      	ldr	r3, [r3, #36]
  2acac4:	4798      	blx	r3
  2acac6:	e7eb      	b.n	2acaa0 <_ZN16DestructibleInfo6updateEj+0x554>
  2acac8:	6823      	ldr	r3, [r4, #0]
  2acaca:	1c20      	adds	r0, r4, #0
  2acacc:	6a5b      	ldr	r3, [r3, #36]
  2acace:	4798      	blx	r3
  2acad0:	e7f0      	b.n	2acab4 <_ZN16DestructibleInfo6updateEj+0x568>
  2acad2:	46c0      	nop			(mov r8, r8)
  2acad4:	0000098c 	.word	0x0000098c
  2acad8:	000179bc 	.word	0x000179bc
  2acadc:	40400000 	.word	0x40400000
  2acae0:	3da3d70a 	.word	0x3da3d70a
  2acae4:	3b8efa35 	.word	0x3b8efa35
