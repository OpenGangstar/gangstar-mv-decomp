/* _ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE
 * SlideControl::SlideControl(ASprite*, int, int, SlideControl::SlideControlMode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66139
 * Address: 0x002be4dd  Size: 0x2e4
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: SlideControl.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66139
 * Status: analysis listing
 */

002be4dc <_ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE>:
  2be4dc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2be4de:	4657      	mov	r7, sl
  2be4e0:	464e      	mov	r6, r9
  2be4e2:	4645      	mov	r5, r8
  2be4e4:	b4e0      	push	{r5, r6, r7}
  2be4e6:	1c1d      	adds	r5, r3, #0
  2be4e8:	4eb3      	ldr	r6, [pc, #716]	(2be7b8 <_ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE+0x2dc>)
  2be4ea:	2301      	movs	r3, #1
  2be4ec:	1c04      	adds	r4, r0, #0
  2be4ee:	f7fc f95d 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2be4f2:	4bb2      	ldr	r3, [pc, #712]	(2be7bc <_ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE+0x2e0>)
  2be4f4:	447e      	add	r6, pc
  2be4f6:	2000      	movs	r0, #0
  2be4f8:	58f3      	ldr	r3, [r6, r3]
  2be4fa:	2700      	movs	r7, #0
  2be4fc:	2684      	movs	r6, #132
  2be4fe:	1c1a      	adds	r2, r3, #0
  2be500:	3370      	adds	r3, #112
  2be502:	60a3      	str	r3, [r4, #8]
  2be504:	9b08      	ldr	r3, [sp, #32]
  2be506:	3208      	adds	r2, #8
  2be508:	6022      	str	r2, [r4, #0]
  2be50a:	66a3      	str	r3, [r4, #104]
  2be50c:	2380      	movs	r3, #128
  2be50e:	324c      	adds	r2, #76
  2be510:	54e0      	strb	r0, [r4, r3]
  2be512:	2381      	movs	r3, #129
  2be514:	54e0      	strb	r0, [r4, r3]
  2be516:	51a5      	str	r5, [r4, r6]
  2be518:	6062      	str	r2, [r4, #4]
  2be51a:	66e7      	str	r7, [r4, #108]
  2be51c:	6727      	str	r7, [r4, #112]
  2be51e:	6767      	str	r7, [r4, #116]
  2be520:	67a7      	str	r7, [r4, #120]
  2be522:	67e7      	str	r7, [r4, #124]
  2be524:	6b21      	ldr	r1, [r4, #48]
  2be526:	4682      	mov	sl, r0
  2be528:	6ae0      	ldr	r0, [r4, #44]
  2be52a:	f0a4 ffb5 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2be52e:	1c03      	adds	r3, r0, #0
  2be530:	7d59      	ldrb	r1, [r3, #21]
  2be532:	7d1a      	ldrb	r2, [r3, #20]
  2be534:	6ae0      	ldr	r0, [r4, #44]
  2be536:	0209      	lsls	r1, r1, #8
  2be538:	4311      	orrs	r1, r2
  2be53a:	0409      	lsls	r1, r1, #16
  2be53c:	1409      	asrs	r1, r1, #16
  2be53e:	f0a4 ffb3 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2be542:	7903      	ldrb	r3, [r0, #4]
  2be544:	1c05      	adds	r5, r0, #0
  2be546:	7940      	ldrb	r0, [r0, #5]
  2be548:	0200      	lsls	r0, r0, #8
  2be54a:	4318      	orrs	r0, r3
  2be54c:	0400      	lsls	r0, r0, #16
  2be54e:	1400      	asrs	r0, r0, #16
  2be550:	f7c0 ec1e 	blx	27ed90 <_stack+0x1fed90>
  2be554:	4680      	mov	r8, r0
  2be556:	78e8      	ldrb	r0, [r5, #3]
  2be558:	78ab      	ldrb	r3, [r5, #2]
  2be55a:	0200      	lsls	r0, r0, #8
  2be55c:	4318      	orrs	r0, r3
  2be55e:	0400      	lsls	r0, r0, #16
  2be560:	1400      	asrs	r0, r0, #16
  2be562:	f7c0 ec16 	blx	27ed90 <_stack+0x1fed90>
  2be566:	4642      	mov	r2, r8
  2be568:	6262      	str	r2, [r4, #36]
  2be56a:	6220      	str	r0, [r4, #32]
  2be56c:	7869      	ldrb	r1, [r5, #1]
  2be56e:	782b      	ldrb	r3, [r5, #0]
  2be570:	6ae0      	ldr	r0, [r4, #44]
  2be572:	0209      	lsls	r1, r1, #8
  2be574:	4319      	orrs	r1, r3
  2be576:	f0a4 ff9d 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2be57a:	59a1      	ldr	r1, [r4, r6]
  2be57c:	4680      	mov	r8, r0
  2be57e:	6ae0      	ldr	r0, [r4, #44]
  2be580:	f0a4 ff8a 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2be584:	1c03      	adds	r3, r0, #0
  2be586:	7d59      	ldrb	r1, [r3, #21]
  2be588:	7d1a      	ldrb	r2, [r3, #20]
  2be58a:	6ae0      	ldr	r0, [r4, #44]
  2be58c:	0209      	lsls	r1, r1, #8
  2be58e:	4311      	orrs	r1, r2
  2be590:	0409      	lsls	r1, r1, #16
  2be592:	1409      	asrs	r1, r1, #16
  2be594:	f0a4 ff88 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2be598:	6727      	str	r7, [r4, #112]
  2be59a:	1c06      	adds	r6, r0, #0
  2be59c:	6767      	str	r7, [r4, #116]
  2be59e:	7871      	ldrb	r1, [r6, #1]
  2be5a0:	7833      	ldrb	r3, [r6, #0]
  2be5a2:	6ae0      	ldr	r0, [r4, #44]
  2be5a4:	0209      	lsls	r1, r1, #8
  2be5a6:	4319      	orrs	r1, r3
  2be5a8:	f0a4 ff84 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2be5ac:	7a03      	ldrb	r3, [r0, #8]
  2be5ae:	1c07      	adds	r7, r0, #0
  2be5b0:	7a40      	ldrb	r0, [r0, #9]
  2be5b2:	7932      	ldrb	r2, [r6, #4]
  2be5b4:	0200      	lsls	r0, r0, #8
  2be5b6:	4318      	orrs	r0, r3
  2be5b8:	7973      	ldrb	r3, [r6, #5]
  2be5ba:	0400      	lsls	r0, r0, #16
  2be5bc:	1440      	asrs	r0, r0, #17
  2be5be:	021b      	lsls	r3, r3, #8
  2be5c0:	4313      	orrs	r3, r2
  2be5c2:	041b      	lsls	r3, r3, #16
  2be5c4:	141b      	asrs	r3, r3, #16
  2be5c6:	18c0      	adds	r0, r0, r3
  2be5c8:	f7c0 ebe2 	blx	27ed90 <_stack+0x1fed90>
  2be5cc:	4681      	mov	r9, r0
  2be5ce:	79f8      	ldrb	r0, [r7, #7]
  2be5d0:	79bb      	ldrb	r3, [r7, #6]
  2be5d2:	78b2      	ldrb	r2, [r6, #2]
  2be5d4:	0200      	lsls	r0, r0, #8
  2be5d6:	4318      	orrs	r0, r3
  2be5d8:	78f3      	ldrb	r3, [r6, #3]
  2be5da:	0400      	lsls	r0, r0, #16
  2be5dc:	1440      	asrs	r0, r0, #17
  2be5de:	021b      	lsls	r3, r3, #8
  2be5e0:	4313      	orrs	r3, r2
  2be5e2:	041b      	lsls	r3, r3, #16
  2be5e4:	141b      	asrs	r3, r3, #16
  2be5e6:	18c0      	adds	r0, r0, r3
  2be5e8:	f7c0 ebd2 	blx	27ed90 <_stack+0x1fed90>
  2be5ec:	464b      	mov	r3, r9
  2be5ee:	67e3      	str	r3, [r4, #124]
  2be5f0:	6ea3      	ldr	r3, [r4, #104]
  2be5f2:	67a0      	str	r0, [r4, #120]
  2be5f4:	2b00      	cmp	r3, #0
  2be5f6:	d000      	beq.n	2be5fa <_ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE+0x11e>
  2be5f8:	e079      	b.n	2be6ee <_ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE+0x212>
  2be5fa:	2201      	movs	r2, #1
  2be5fc:	2382      	movs	r3, #130
  2be5fe:	54e2      	strb	r2, [r4, r3]
  2be600:	4640      	mov	r0, r8
  2be602:	7a42      	ldrb	r2, [r0, #9]
  2be604:	7a03      	ldrb	r3, [r0, #8]
  2be606:	7a39      	ldrb	r1, [r7, #8]
  2be608:	0212      	lsls	r2, r2, #8
  2be60a:	431a      	orrs	r2, r3
  2be60c:	7a7b      	ldrb	r3, [r7, #9]
  2be60e:	0412      	lsls	r2, r2, #16
  2be610:	1412      	asrs	r2, r2, #16
  2be612:	021b      	lsls	r3, r3, #8
  2be614:	430b      	orrs	r3, r1
  2be616:	041b      	lsls	r3, r3, #16
  2be618:	78f1      	ldrb	r1, [r6, #3]
  2be61a:	141b      	asrs	r3, r3, #16
  2be61c:	1ad3      	subs	r3, r2, r3
  2be61e:	78b2      	ldrb	r2, [r6, #2]
  2be620:	0209      	lsls	r1, r1, #8
  2be622:	78a8      	ldrb	r0, [r5, #2]
  2be624:	4311      	orrs	r1, r2
  2be626:	78ea      	ldrb	r2, [r5, #3]
  2be628:	0409      	lsls	r1, r1, #16
  2be62a:	1409      	asrs	r1, r1, #16
  2be62c:	0212      	lsls	r2, r2, #8
  2be62e:	4302      	orrs	r2, r0
  2be630:	0412      	lsls	r2, r2, #16
  2be632:	1412      	asrs	r2, r2, #16
  2be634:	105b      	asrs	r3, r3, #1
  2be636:	1a8a      	subs	r2, r1, r2
  2be638:	1ad2      	subs	r2, r2, r3
  2be63a:	65a2      	str	r2, [r4, #88]
  2be63c:	4641      	mov	r1, r8
  2be63e:	798a      	ldrb	r2, [r1, #6]
  2be640:	79c9      	ldrb	r1, [r1, #7]
  2be642:	78a8      	ldrb	r0, [r5, #2]
  2be644:	0209      	lsls	r1, r1, #8
  2be646:	4311      	orrs	r1, r2
  2be648:	78ea      	ldrb	r2, [r5, #3]
  2be64a:	0409      	lsls	r1, r1, #16
  2be64c:	1409      	asrs	r1, r1, #16
  2be64e:	0212      	lsls	r2, r2, #8
  2be650:	4302      	orrs	r2, r0
  2be652:	0412      	lsls	r2, r2, #16
  2be654:	1412      	asrs	r2, r2, #16
  2be656:	188a      	adds	r2, r1, r2
  2be658:	78f1      	ldrb	r1, [r6, #3]
  2be65a:	78b0      	ldrb	r0, [r6, #2]
  2be65c:	0209      	lsls	r1, r1, #8
  2be65e:	4301      	orrs	r1, r0
  2be660:	0409      	lsls	r1, r1, #16
  2be662:	1409      	asrs	r1, r1, #16
  2be664:	1a52      	subs	r2, r2, r1
  2be666:	79f9      	ldrb	r1, [r7, #7]
  2be668:	79b8      	ldrb	r0, [r7, #6]
  2be66a:	0209      	lsls	r1, r1, #8
  2be66c:	4301      	orrs	r1, r0
  2be66e:	0409      	lsls	r1, r1, #16
  2be670:	1409      	asrs	r1, r1, #16
  2be672:	1a52      	subs	r2, r2, r1
  2be674:	1ad3      	subs	r3, r2, r3
  2be676:	65e3      	str	r3, [r4, #92]
  2be678:	78e8      	ldrb	r0, [r5, #3]
  2be67a:	78ab      	ldrb	r3, [r5, #2]
  2be67c:	0200      	lsls	r0, r0, #8
  2be67e:	4318      	orrs	r0, r3
  2be680:	0400      	lsls	r0, r0, #16
  2be682:	1400      	asrs	r0, r0, #16
  2be684:	f7c0 eb84 	blx	27ed90 <_stack+0x1fed90>
  2be688:	1c06      	adds	r6, r0, #0
  2be68a:	7968      	ldrb	r0, [r5, #5]
  2be68c:	792b      	ldrb	r3, [r5, #4]
  2be68e:	0200      	lsls	r0, r0, #8
  2be690:	4318      	orrs	r0, r3
  2be692:	0400      	lsls	r0, r0, #16
  2be694:	1400      	asrs	r0, r0, #16
  2be696:	3814      	subs	r0, #20
  2be698:	f7c0 eb7a 	blx	27ed90 <_stack+0x1fed90>
  2be69c:	4642      	mov	r2, r8
  2be69e:	1c05      	adds	r5, r0, #0
  2be6a0:	79d0      	ldrb	r0, [r2, #7]
  2be6a2:	7993      	ldrb	r3, [r2, #6]
  2be6a4:	0200      	lsls	r0, r0, #8
  2be6a6:	4318      	orrs	r0, r3
  2be6a8:	0400      	lsls	r0, r0, #16
  2be6aa:	1400      	asrs	r0, r0, #16
  2be6ac:	f7c0 eb70 	blx	27ed90 <_stack+0x1fed90>
  2be6b0:	1c07      	adds	r7, r0, #0
  2be6b2:	4640      	mov	r0, r8
  2be6b4:	7a03      	ldrb	r3, [r0, #8]
  2be6b6:	7a40      	ldrb	r0, [r0, #9]
  2be6b8:	0200      	lsls	r0, r0, #8
  2be6ba:	4318      	orrs	r0, r3
  2be6bc:	0400      	lsls	r0, r0, #16
  2be6be:	1400      	asrs	r0, r0, #16
  2be6c0:	3028      	adds	r0, #40
  2be6c2:	f7c0 eb66 	blx	27ed90 <_stack+0x1fed90>
  2be6c6:	1c39      	adds	r1, r7, #0
  2be6c8:	4680      	mov	r8, r0
  2be6ca:	1c30      	adds	r0, r6, #0
  2be6cc:	f7c0 ec86 	blx	27efdc <_stack+0x1fefdc>
  2be6d0:	4641      	mov	r1, r8
  2be6d2:	1c07      	adds	r7, r0, #0
  2be6d4:	1c28      	adds	r0, r5, #0
  2be6d6:	f7c0 ec82 	blx	27efdc <_stack+0x1fefdc>
  2be6da:	6126      	str	r6, [r4, #16]
  2be6dc:	6165      	str	r5, [r4, #20]
  2be6de:	61a7      	str	r7, [r4, #24]
  2be6e0:	61e0      	str	r0, [r4, #28]
  2be6e2:	1c20      	adds	r0, r4, #0
  2be6e4:	bc1c      	pop	{r2, r3, r4}
  2be6e6:	4690      	mov	r8, r2
  2be6e8:	4699      	mov	r9, r3
  2be6ea:	46a2      	mov	sl, r4
  2be6ec:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2be6ee:	2382      	movs	r3, #130
  2be6f0:	4651      	mov	r1, sl
  2be6f2:	54e1      	strb	r1, [r4, r3]
  2be6f4:	4642      	mov	r2, r8
  2be6f6:	7993      	ldrb	r3, [r2, #6]
  2be6f8:	79d2      	ldrb	r2, [r2, #7]
  2be6fa:	79b9      	ldrb	r1, [r7, #6]
  2be6fc:	7928      	ldrb	r0, [r5, #4]
  2be6fe:	0212      	lsls	r2, r2, #8
  2be700:	431a      	orrs	r2, r3
  2be702:	79fb      	ldrb	r3, [r7, #7]
  2be704:	0412      	lsls	r2, r2, #16
  2be706:	1412      	asrs	r2, r2, #16
  2be708:	021b      	lsls	r3, r3, #8
  2be70a:	430b      	orrs	r3, r1
  2be70c:	041b      	lsls	r3, r3, #16
  2be70e:	7971      	ldrb	r1, [r6, #5]
  2be710:	141b      	asrs	r3, r3, #16
  2be712:	1ad3      	subs	r3, r2, r3
  2be714:	7932      	ldrb	r2, [r6, #4]
  2be716:	0209      	lsls	r1, r1, #8
  2be718:	105b      	asrs	r3, r3, #1
  2be71a:	4311      	orrs	r1, r2
  2be71c:	796a      	ldrb	r2, [r5, #5]
  2be71e:	0409      	lsls	r1, r1, #16
  2be720:	1409      	asrs	r1, r1, #16
  2be722:	0212      	lsls	r2, r2, #8
  2be724:	4302      	orrs	r2, r0
  2be726:	0412      	lsls	r2, r2, #16
  2be728:	1412      	asrs	r2, r2, #16
  2be72a:	1a8a      	subs	r2, r1, r2
  2be72c:	1ad2      	subs	r2, r2, r3
  2be72e:	6622      	str	r2, [r4, #96]
  2be730:	4640      	mov	r0, r8
  2be732:	7a41      	ldrb	r1, [r0, #9]
  2be734:	7a02      	ldrb	r2, [r0, #8]
  2be736:	7928      	ldrb	r0, [r5, #4]
  2be738:	0209      	lsls	r1, r1, #8
  2be73a:	4311      	orrs	r1, r2
  2be73c:	796a      	ldrb	r2, [r5, #5]
  2be73e:	0409      	lsls	r1, r1, #16
  2be740:	1409      	asrs	r1, r1, #16
  2be742:	0212      	lsls	r2, r2, #8
  2be744:	4302      	orrs	r2, r0
  2be746:	0412      	lsls	r2, r2, #16
  2be748:	1412      	asrs	r2, r2, #16
  2be74a:	188a      	adds	r2, r1, r2
  2be74c:	7a79      	ldrb	r1, [r7, #9]
  2be74e:	7a38      	ldrb	r0, [r7, #8]
  2be750:	0209      	lsls	r1, r1, #8
  2be752:	4301      	orrs	r1, r0
  2be754:	0409      	lsls	r1, r1, #16
  2be756:	1409      	asrs	r1, r1, #16
  2be758:	1a52      	subs	r2, r2, r1
  2be75a:	7971      	ldrb	r1, [r6, #5]
  2be75c:	7930      	ldrb	r0, [r6, #4]
  2be75e:	0209      	lsls	r1, r1, #8
  2be760:	4301      	orrs	r1, r0
  2be762:	0409      	lsls	r1, r1, #16
  2be764:	1409      	asrs	r1, r1, #16
  2be766:	1a52      	subs	r2, r2, r1
  2be768:	1ad3      	subs	r3, r2, r3
  2be76a:	6663      	str	r3, [r4, #100]
  2be76c:	78e8      	ldrb	r0, [r5, #3]
  2be76e:	78ab      	ldrb	r3, [r5, #2]
  2be770:	0200      	lsls	r0, r0, #8
  2be772:	4318      	orrs	r0, r3
  2be774:	0400      	lsls	r0, r0, #16
  2be776:	1400      	asrs	r0, r0, #16
  2be778:	3810      	subs	r0, #16
  2be77a:	f7c0 eb0a 	blx	27ed90 <_stack+0x1fed90>
  2be77e:	1c06      	adds	r6, r0, #0
  2be780:	7968      	ldrb	r0, [r5, #5]
  2be782:	792b      	ldrb	r3, [r5, #4]
  2be784:	0200      	lsls	r0, r0, #8
  2be786:	4318      	orrs	r0, r3
  2be788:	0400      	lsls	r0, r0, #16
  2be78a:	1400      	asrs	r0, r0, #16
  2be78c:	f7c0 eb00 	blx	27ed90 <_stack+0x1fed90>
  2be790:	4641      	mov	r1, r8
  2be792:	1c05      	adds	r5, r0, #0
  2be794:	79c8      	ldrb	r0, [r1, #7]
  2be796:	798b      	ldrb	r3, [r1, #6]
  2be798:	0200      	lsls	r0, r0, #8
  2be79a:	4318      	orrs	r0, r3
  2be79c:	0400      	lsls	r0, r0, #16
  2be79e:	1400      	asrs	r0, r0, #16
  2be7a0:	3020      	adds	r0, #32
  2be7a2:	f7c0 eaf6 	blx	27ed90 <_stack+0x1fed90>
  2be7a6:	4642      	mov	r2, r8
  2be7a8:	1c07      	adds	r7, r0, #0
  2be7aa:	7a50      	ldrb	r0, [r2, #9]
  2be7ac:	7a13      	ldrb	r3, [r2, #8]
  2be7ae:	0200      	lsls	r0, r0, #8
  2be7b0:	4318      	orrs	r0, r3
  2be7b2:	0400      	lsls	r0, r0, #16
  2be7b4:	1400      	asrs	r0, r0, #16
  2be7b6:	e784      	b.n	2be6c2 <_ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE+0x1e6>
  2be7b8:	003b5690 	.word	0x003b5690
  2be7bc:	00000aa8 	.word	0x00000aa8
