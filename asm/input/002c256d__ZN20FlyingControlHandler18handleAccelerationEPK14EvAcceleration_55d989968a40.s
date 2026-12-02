/* _ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration
 * FlyingControlHandler::handleAcceleration(EvAcceleration const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63315
 * Address: 0x002c256d  Size: 0x27c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63315
 * Status: analysis listing
 */

002c256c <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration>:
  2c256c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c256e:	465f      	mov	r7, fp
  2c2570:	4656      	mov	r6, sl
  2c2572:	464d      	mov	r5, r9
  2c2574:	4644      	mov	r4, r8
  2c2576:	b4f0      	push	{r4, r5, r6, r7}
  2c2578:	680b      	ldr	r3, [r1, #0]
  2c257a:	1c0e      	adds	r6, r1, #0
  2c257c:	b083      	sub	sp, #12
  2c257e:	1c04      	adds	r4, r0, #0
  2c2580:	689b      	ldr	r3, [r3, #8]
  2c2582:	1c08      	adds	r0, r1, #0
  2c2584:	4798      	blx	r3
  2c2586:	68b0      	ldr	r0, [r6, #8]
  2c2588:	68f7      	ldr	r7, [r6, #12]
  2c258a:	6936      	ldr	r6, [r6, #16]
  2c258c:	4d8f      	ldr	r5, [pc, #572]	(2c27cc <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x260>)
  2c258e:	4680      	mov	r8, r0
  2c2590:	9601      	str	r6, [sp, #4]
  2c2592:	4e8f      	ldr	r6, [pc, #572]	(2c27d0 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x264>)
  2c2594:	2100      	movs	r1, #0
  2c2596:	447d      	add	r5, pc
  2c2598:	403e      	ands	r6, r7
  2c259a:	1c30      	adds	r0, r6, #0
  2c259c:	f7bc e94c 	blx	27e838 <_stack+0x1fe838>
  2c25a0:	2800      	cmp	r0, #0
  2c25a2:	d000      	beq.n	2c25a6 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x3a>
  2c25a4:	e0e9      	b.n	2c277a <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x20e>
  2c25a6:	2600      	movs	r6, #0
  2c25a8:	498a      	ldr	r1, [pc, #552]	(2c27d4 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x268>)
  2c25aa:	586b      	ldr	r3, [r5, r1]
  2c25ac:	468b      	mov	fp, r1
  2c25ae:	681b      	ldr	r3, [r3, #0]
  2c25b0:	2b01      	cmp	r3, #1
  2c25b2:	d100      	bne.n	2c25b6 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x4a>
  2c25b4:	e0f6      	b.n	2c27a4 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x238>
  2c25b6:	2300      	movs	r3, #0
  2c25b8:	1c38      	adds	r0, r7, #0
  2c25ba:	1c19      	adds	r1, r3, #0
  2c25bc:	469a      	mov	sl, r3
  2c25be:	f7bc e93c 	blx	27e838 <_stack+0x1fe838>
  2c25c2:	2800      	cmp	r0, #0
  2c25c4:	d100      	bne.n	2c25c8 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x5c>
  2c25c6:	e0c2      	b.n	2c274e <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x1e2>
  2c25c8:	6862      	ldr	r2, [r4, #4]
  2c25ca:	23f9      	movs	r3, #249
  2c25cc:	009b      	lsls	r3, r3, #2
  2c25ce:	50d6      	str	r6, [r2, r3]
  2c25d0:	465a      	mov	r2, fp
  2c25d2:	58ab      	ldr	r3, [r5, r2]
  2c25d4:	681e      	ldr	r6, [r3, #0]
  2c25d6:	2e03      	cmp	r6, #3
  2c25d8:	d100      	bne.n	2c25dc <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x70>
  2c25da:	e0cb      	b.n	2c2774 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x208>
  2c25dc:	2e01      	cmp	r6, #1
  2c25de:	d100      	bne.n	2c25e2 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x76>
  2c25e0:	e0f0      	b.n	2c27c4 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x258>
  2c25e2:	487d      	ldr	r0, [pc, #500]	(2c27d8 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x26c>)
  2c25e4:	4682      	mov	sl, r0
  2c25e6:	4651      	mov	r1, sl
  2c25e8:	4640      	mov	r0, r8
  2c25ea:	f7bc e95c 	blx	27e8a4 <_stack+0x1fe8a4>
  2c25ee:	4b78      	ldr	r3, [pc, #480]	(2c27d0 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x264>)
  2c25f0:	2100      	movs	r1, #0
  2c25f2:	4003      	ands	r3, r0
  2c25f4:	1c18      	adds	r0, r3, #0
  2c25f6:	4699      	mov	r9, r3
  2c25f8:	f7bc e91e 	blx	27e838 <_stack+0x1fe838>
  2c25fc:	2800      	cmp	r0, #0
  2c25fe:	d000      	beq.n	2c2602 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x96>
  2c2600:	e08d      	b.n	2c271e <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x1b2>
  2c2602:	2200      	movs	r2, #0
  2c2604:	4691      	mov	r9, r2
  2c2606:	2e01      	cmp	r6, #1
  2c2608:	d100      	bne.n	2c260c <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0xa0>
  2c260a:	e09a      	b.n	2c2742 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x1d6>
  2c260c:	4640      	mov	r0, r8
  2c260e:	4651      	mov	r1, sl
  2c2610:	f7bc e912 	blx	27e838 <_stack+0x1fe838>
  2c2614:	2800      	cmp	r0, #0
  2c2616:	d100      	bne.n	2c261a <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0xae>
  2c2618:	e075      	b.n	2c2706 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x19a>
  2c261a:	2080      	movs	r0, #128
  2c261c:	6862      	ldr	r2, [r4, #4]
  2c261e:	0600      	lsls	r0, r0, #24
  2c2620:	23fa      	movs	r3, #250
  2c2622:	1c01      	adds	r1, r0, #0
  2c2624:	009b      	lsls	r3, r3, #2
  2c2626:	4449      	add	r1, r9
  2c2628:	50d1      	str	r1, [r2, r3]
  2c262a:	496c      	ldr	r1, [pc, #432]	(2c27dc <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x270>)
  2c262c:	1c38      	adds	r0, r7, #0
  2c262e:	f7bc edae 	blx	27f18c <_stack+0x1ff18c>
  2c2632:	496b      	ldr	r1, [pc, #428]	(2c27e0 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x274>)
  2c2634:	1c06      	adds	r6, r0, #0
  2c2636:	68e0      	ldr	r0, [r4, #12]
  2c2638:	f7bc eda8 	blx	27f18c <_stack+0x1ff18c>
  2c263c:	1c01      	adds	r1, r0, #0
  2c263e:	1c30      	adds	r0, r6, #0
  2c2640:	f7bc eccc 	blx	27efdc <_stack+0x1fefdc>
  2c2644:	4965      	ldr	r1, [pc, #404]	(2c27dc <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x270>)
  2c2646:	4681      	mov	r9, r0
  2c2648:	4640      	mov	r0, r8
  2c264a:	f7bc eda0 	blx	27f18c <_stack+0x1ff18c>
  2c264e:	4964      	ldr	r1, [pc, #400]	(2c27e0 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x274>)
  2c2650:	1c06      	adds	r6, r0, #0
  2c2652:	6920      	ldr	r0, [r4, #16]
  2c2654:	f7bc ed9a 	blx	27f18c <_stack+0x1ff18c>
  2c2658:	1c01      	adds	r1, r0, #0
  2c265a:	1c30      	adds	r0, r6, #0
  2c265c:	f7bc ecbe 	blx	27efdc <_stack+0x1fefdc>
  2c2660:	495e      	ldr	r1, [pc, #376]	(2c27dc <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x270>)
  2c2662:	1c06      	adds	r6, r0, #0
  2c2664:	9801      	ldr	r0, [sp, #4]
  2c2666:	f7bc ed92 	blx	27f18c <_stack+0x1ff18c>
  2c266a:	495d      	ldr	r1, [pc, #372]	(2c27e0 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x274>)
  2c266c:	4682      	mov	sl, r0
  2c266e:	6960      	ldr	r0, [r4, #20]
  2c2670:	f7bc ed8c 	blx	27f18c <_stack+0x1ff18c>
  2c2674:	1c01      	adds	r1, r0, #0
  2c2676:	4650      	mov	r0, sl
  2c2678:	f7bc ecb0 	blx	27efdc <_stack+0x1fefdc>
  2c267c:	464a      	mov	r2, r9
  2c267e:	60e2      	str	r2, [r4, #12]
  2c2680:	4682      	mov	sl, r0
  2c2682:	6160      	str	r0, [r4, #20]
  2c2684:	6126      	str	r6, [r4, #16]
  2c2686:	4649      	mov	r1, r9
  2c2688:	1c38      	adds	r0, r7, #0
  2c268a:	f7bc e90c 	blx	27e8a4 <_stack+0x1fe8a4>
  2c268e:	1c31      	adds	r1, r6, #0
  2c2690:	61a0      	str	r0, [r4, #24]
  2c2692:	4640      	mov	r0, r8
  2c2694:	f7bc e906 	blx	27e8a4 <_stack+0x1fe8a4>
  2c2698:	61e0      	str	r0, [r4, #28]
  2c269a:	9801      	ldr	r0, [sp, #4]
  2c269c:	4651      	mov	r1, sl
  2c269e:	f7bc e902 	blx	27e8a4 <_stack+0x1fe8a4>
  2c26a2:	1c31      	adds	r1, r6, #0
  2c26a4:	6220      	str	r0, [r4, #32]
  2c26a6:	1c30      	adds	r0, r6, #0
  2c26a8:	f7bc ed70 	blx	27f18c <_stack+0x1ff18c>
  2c26ac:	4651      	mov	r1, sl
  2c26ae:	1c04      	adds	r4, r0, #0
  2c26b0:	4650      	mov	r0, sl
  2c26b2:	f7bc ed6c 	blx	27f18c <_stack+0x1ff18c>
  2c26b6:	1c01      	adds	r1, r0, #0
  2c26b8:	1c20      	adds	r0, r4, #0
  2c26ba:	f7bc ec90 	blx	27efdc <_stack+0x1fefdc>
  2c26be:	f7bb effc 	blx	27e6b8 <_stack+0x1fe6b8>
  2c26c2:	1c01      	adds	r1, r0, #0
  2c26c4:	4648      	mov	r0, r9
  2c26c6:	f7bb eea8 	blx	27e418 <_stack+0x1fe418>
  2c26ca:	1c04      	adds	r4, r0, #0
  2c26cc:	4658      	mov	r0, fp
  2c26ce:	582b      	ldr	r3, [r5, r0]
  2c26d0:	681b      	ldr	r3, [r3, #0]
  2c26d2:	2b01      	cmp	r3, #1
  2c26d4:	d102      	bne.n	2c26dc <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x170>
  2c26d6:	2180      	movs	r1, #128
  2c26d8:	0609      	lsls	r1, r1, #24
  2c26da:	1864      	adds	r4, r4, r1
  2c26dc:	f08e fbc6 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c26e0:	21fc      	movs	r1, #252
  2c26e2:	1c05      	adds	r5, r0, #0
  2c26e4:	0589      	lsls	r1, r1, #22
  2c26e6:	1c20      	adds	r0, r4, #0
  2c26e8:	f7bc ed50 	blx	27f18c <_stack+0x1ff18c>
  2c26ec:	2280      	movs	r2, #128
  2c26ee:	0612      	lsls	r2, r2, #24
  2c26f0:	1881      	adds	r1, r0, r2
  2c26f2:	1c28      	adds	r0, r5, #0
  2c26f4:	f08e fa5e 	bl	350bb4 <_ZN13CameraManager14updateUpVectorEf>
  2c26f8:	b003      	add	sp, #12
  2c26fa:	bc3c      	pop	{r2, r3, r4, r5}
  2c26fc:	4690      	mov	r8, r2
  2c26fe:	4699      	mov	r9, r3
  2c2700:	46a2      	mov	sl, r4
  2c2702:	46ab      	mov	fp, r5
  2c2704:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c2706:	4640      	mov	r0, r8
  2c2708:	4651      	mov	r1, sl
  2c270a:	f7bc ea6a 	blx	27ebe0 <_stack+0x1febe0>
  2c270e:	2800      	cmp	r0, #0
  2c2710:	d052      	beq.n	2c27b8 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x24c>
  2c2712:	6862      	ldr	r2, [r4, #4]
  2c2714:	23fa      	movs	r3, #250
  2c2716:	009b      	lsls	r3, r3, #2
  2c2718:	4649      	mov	r1, r9
  2c271a:	50d1      	str	r1, [r2, r3]
  2c271c:	e785      	b.n	2c262a <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0xbe>
  2c271e:	4649      	mov	r1, r9
  2c2720:	4648      	mov	r0, r9
  2c2722:	f7bc ec5c 	blx	27efdc <_stack+0x1fefdc>
  2c2726:	21fe      	movs	r1, #254
  2c2728:	0589      	lsls	r1, r1, #22
  2c272a:	4681      	mov	r9, r0
  2c272c:	f7bc e884 	blx	27e838 <_stack+0x1fe838>
  2c2730:	2800      	cmp	r0, #0
  2c2732:	d100      	bne.n	2c2736 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x1ca>
  2c2734:	e767      	b.n	2c2606 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x9a>
  2c2736:	23fe      	movs	r3, #254
  2c2738:	059b      	lsls	r3, r3, #22
  2c273a:	4699      	mov	r9, r3
  2c273c:	2e01      	cmp	r6, #1
  2c273e:	d000      	beq.n	2c2742 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x1d6>
  2c2740:	e764      	b.n	2c260c <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0xa0>
  2c2742:	2080      	movs	r0, #128
  2c2744:	0600      	lsls	r0, r0, #24
  2c2746:	1c03      	adds	r3, r0, #0
  2c2748:	444b      	add	r3, r9
  2c274a:	4699      	mov	r9, r3
  2c274c:	e75e      	b.n	2c260c <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0xa0>
  2c274e:	1c38      	adds	r0, r7, #0
  2c2750:	4651      	mov	r1, sl
  2c2752:	f7bc ea46 	blx	27ebe0 <_stack+0x1febe0>
  2c2756:	2800      	cmp	r0, #0
  2c2758:	d028      	beq.n	2c27ac <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x240>
  2c275a:	6862      	ldr	r2, [r4, #4]
  2c275c:	2080      	movs	r0, #128
  2c275e:	23f9      	movs	r3, #249
  2c2760:	0600      	lsls	r0, r0, #24
  2c2762:	009b      	lsls	r3, r3, #2
  2c2764:	1836      	adds	r6, r6, r0
  2c2766:	50d6      	str	r6, [r2, r3]
  2c2768:	465a      	mov	r2, fp
  2c276a:	58ab      	ldr	r3, [r5, r2]
  2c276c:	681e      	ldr	r6, [r3, #0]
  2c276e:	2e03      	cmp	r6, #3
  2c2770:	d000      	beq.n	2c2774 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x208>
  2c2772:	e733      	b.n	2c25dc <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x70>
  2c2774:	4b18      	ldr	r3, [pc, #96]	(2c27d8 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x26c>)
  2c2776:	469a      	mov	sl, r3
  2c2778:	e735      	b.n	2c25e6 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x7a>
  2c277a:	1c31      	adds	r1, r6, #0
  2c277c:	1c30      	adds	r0, r6, #0
  2c277e:	f7bc ec2e 	blx	27efdc <_stack+0x1fefdc>
  2c2782:	21fe      	movs	r1, #254
  2c2784:	0589      	lsls	r1, r1, #22
  2c2786:	1c06      	adds	r6, r0, #0
  2c2788:	f7bc e856 	blx	27e838 <_stack+0x1fe838>
  2c278c:	2800      	cmp	r0, #0
  2c278e:	d100      	bne.n	2c2792 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x226>
  2c2790:	e70a      	b.n	2c25a8 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x3c>
  2c2792:	4910      	ldr	r1, [pc, #64]	(2c27d4 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x268>)
  2c2794:	26fe      	movs	r6, #254
  2c2796:	05b6      	lsls	r6, r6, #22
  2c2798:	586b      	ldr	r3, [r5, r1]
  2c279a:	468b      	mov	fp, r1
  2c279c:	681b      	ldr	r3, [r3, #0]
  2c279e:	2b01      	cmp	r3, #1
  2c27a0:	d000      	beq.n	2c27a4 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x238>
  2c27a2:	e708      	b.n	2c25b6 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x4a>
  2c27a4:	2280      	movs	r2, #128
  2c27a6:	0612      	lsls	r2, r2, #24
  2c27a8:	18b6      	adds	r6, r6, r2
  2c27aa:	e704      	b.n	2c25b6 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x4a>
  2c27ac:	6862      	ldr	r2, [r4, #4]
  2c27ae:	23f9      	movs	r3, #249
  2c27b0:	009b      	lsls	r3, r3, #2
  2c27b2:	4651      	mov	r1, sl
  2c27b4:	50d1      	str	r1, [r2, r3]
  2c27b6:	e70b      	b.n	2c25d0 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x64>
  2c27b8:	6862      	ldr	r2, [r4, #4]
  2c27ba:	23fa      	movs	r3, #250
  2c27bc:	009b      	lsls	r3, r3, #2
  2c27be:	2100      	movs	r1, #0
  2c27c0:	50d1      	str	r1, [r2, r3]
  2c27c2:	e732      	b.n	2c262a <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0xbe>
  2c27c4:	4907      	ldr	r1, [pc, #28]	(2c27e4 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x278>)
  2c27c6:	468a      	mov	sl, r1
  2c27c8:	e70d      	b.n	2c25e6 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x7a>
  2c27ca:	46c0      	nop			(mov r8, r8)
  2c27cc:	003b15ee 	.word	0x003b15ee
  2c27d0:	7fffffff 	.word	0x7fffffff
  2c27d4:	00000984 	.word	0x00000984
  2c27d8:	3f2aaaab 	.word	0x3f2aaaab
  2c27dc:	3e99999a 	.word	0x3e99999a
  2c27e0:	3f333333 	.word	0x3f333333
  2c27e4:	bf2aaaab 	.word	0xbf2aaaab
