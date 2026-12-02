/* _ZN15ContactListener3AddEPK14b2ContactPoint
 * ContactListener::Add(b2ContactPoint const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57616
 * Address: 0x002b2611  Size: 0xcac
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ContactListener; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57616
 * Status: analysis listing
 */

002b2610 <_ZN15ContactListener3AddEPK14b2ContactPoint>:
  2b2610:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b2612:	465f      	mov	r7, fp
  2b2614:	4656      	mov	r6, sl
  2b2616:	464d      	mov	r5, r9
  2b2618:	4644      	mov	r4, r8
  2b261a:	b4f0      	push	{r4, r5, r6, r7}
  2b261c:	680b      	ldr	r3, [r1, #0]
  2b261e:	1c0d      	adds	r5, r1, #0
  2b2620:	2290      	movs	r2, #144
  2b2622:	68d9      	ldr	r1, [r3, #12]
  2b2624:	4cb5      	ldr	r4, [pc, #724]	(2b28fc <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2ec>)
  2b2626:	b0a1      	sub	sp, #132
  2b2628:	588a      	ldr	r2, [r1, r2]
  2b262a:	447c      	add	r4, pc
  2b262c:	2a00      	cmp	r2, #0
  2b262e:	d100      	bne.n	2b2632 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x22>
  2b2630:	e0f5      	b.n	2b281e <_ZN15ContactListener3AddEPK14b2ContactPoint+0x20e>
  2b2632:	6816      	ldr	r6, [r2, #0]
  2b2634:	4692      	mov	sl, r2
  2b2636:	686a      	ldr	r2, [r5, #4]
  2b2638:	2190      	movs	r1, #144
  2b263a:	68d0      	ldr	r0, [r2, #12]
  2b263c:	5841      	ldr	r1, [r0, r1]
  2b263e:	2900      	cmp	r1, #0
  2b2640:	d100      	bne.n	2b2644 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x34>
  2b2642:	e0e8      	b.n	2b2816 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x206>
  2b2644:	4688      	mov	r8, r1
  2b2646:	6809      	ldr	r1, [r1, #0]
  2b2648:	9104      	str	r1, [sp, #16]
  2b264a:	2728      	movs	r7, #40
  2b264c:	5dd9      	ldrb	r1, [r3, r7]
  2b264e:	2900      	cmp	r1, #0
  2b2650:	d003      	beq.n	2b265a <_ZN15ContactListener3AddEPK14b2ContactPoint+0x4a>
  2b2652:	685b      	ldr	r3, [r3, #4]
  2b2654:	2b00      	cmp	r3, #0
  2b2656:	d100      	bne.n	2b265a <_ZN15ContactListener3AddEPK14b2ContactPoint+0x4a>
  2b2658:	e0a9      	b.n	2b27ae <_ZN15ContactListener3AddEPK14b2ContactPoint+0x19e>
  2b265a:	2728      	movs	r7, #40
  2b265c:	5dd3      	ldrb	r3, [r2, r7]
  2b265e:	46b9      	mov	r9, r7
  2b2660:	2b00      	cmp	r3, #0
  2b2662:	d000      	beq.n	2b2666 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x56>
  2b2664:	e08c      	b.n	2b2780 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x170>
  2b2666:	2e00      	cmp	r6, #0
  2b2668:	d007      	beq.n	2b267a <_ZN15ContactListener3AddEPK14b2ContactPoint+0x6a>
  2b266a:	4ba5      	ldr	r3, [pc, #660]	(2b2900 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2f0>)
  2b266c:	58e2      	ldr	r2, [r4, r3]
  2b266e:	2324      	movs	r3, #36
  2b2670:	5cf3      	ldrb	r3, [r6, r3]
  2b2672:	56d3      	ldrsb	r3, [r2, r3]
  2b2674:	2b12      	cmp	r3, #18
  2b2676:	d100      	bne.n	2b267a <_ZN15ContactListener3AddEPK14b2ContactPoint+0x6a>
  2b2678:	e0a0      	b.n	2b27bc <_ZN15ContactListener3AddEPK14b2ContactPoint+0x1ac>
  2b267a:	9804      	ldr	r0, [sp, #16]
  2b267c:	2800      	cmp	r0, #0
  2b267e:	d007      	beq.n	2b2690 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x80>
  2b2680:	4b9f      	ldr	r3, [pc, #636]	(2b2900 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2f0>)
  2b2682:	58e2      	ldr	r2, [r4, r3]
  2b2684:	2324      	movs	r3, #36
  2b2686:	5cc3      	ldrb	r3, [r0, r3]
  2b2688:	56d3      	ldrsb	r3, [r2, r3]
  2b268a:	2b12      	cmp	r3, #18
  2b268c:	d100      	bne.n	2b2690 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x80>
  2b268e:	e104      	b.n	2b289a <_ZN15ContactListener3AddEPK14b2ContactPoint+0x28a>
  2b2690:	2e00      	cmp	r6, #0
  2b2692:	d007      	beq.n	2b26a4 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x94>
  2b2694:	4b9a      	ldr	r3, [pc, #616]	(2b2900 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2f0>)
  2b2696:	58e2      	ldr	r2, [r4, r3]
  2b2698:	2324      	movs	r3, #36
  2b269a:	5cf3      	ldrb	r3, [r6, r3]
  2b269c:	56d3      	ldrsb	r3, [r2, r3]
  2b269e:	2b13      	cmp	r3, #19
  2b26a0:	d100      	bne.n	2b26a4 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x94>
  2b26a2:	e135      	b.n	2b2910 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x300>
  2b26a4:	9b04      	ldr	r3, [sp, #16]
  2b26a6:	2b00      	cmp	r3, #0
  2b26a8:	d008      	beq.n	2b26bc <_ZN15ContactListener3AddEPK14b2ContactPoint+0xac>
  2b26aa:	4b95      	ldr	r3, [pc, #596]	(2b2900 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2f0>)
  2b26ac:	9f04      	ldr	r7, [sp, #16]
  2b26ae:	58e2      	ldr	r2, [r4, r3]
  2b26b0:	2324      	movs	r3, #36
  2b26b2:	5cfb      	ldrb	r3, [r7, r3]
  2b26b4:	56d3      	ldrsb	r3, [r2, r3]
  2b26b6:	2b13      	cmp	r3, #19
  2b26b8:	d100      	bne.n	2b26bc <_ZN15ContactListener3AddEPK14b2ContactPoint+0xac>
  2b26ba:	e1d6      	b.n	2b2a6a <_ZN15ContactListener3AddEPK14b2ContactPoint+0x45a>
  2b26bc:	2e00      	cmp	r6, #0
  2b26be:	d007      	beq.n	2b26d0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc0>
  2b26c0:	4b8f      	ldr	r3, [pc, #572]	(2b2900 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2f0>)
  2b26c2:	58e2      	ldr	r2, [r4, r3]
  2b26c4:	2324      	movs	r3, #36
  2b26c6:	5cf3      	ldrb	r3, [r6, r3]
  2b26c8:	56d3      	ldrsb	r3, [r2, r3]
  2b26ca:	2b14      	cmp	r3, #20
  2b26cc:	d100      	bne.n	2b26d0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc0>
  2b26ce:	e0b5      	b.n	2b283c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x22c>
  2b26d0:	9804      	ldr	r0, [sp, #16]
  2b26d2:	2800      	cmp	r0, #0
  2b26d4:	d007      	beq.n	2b26e6 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xd6>
  2b26d6:	4b8a      	ldr	r3, [pc, #552]	(2b2900 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2f0>)
  2b26d8:	58e2      	ldr	r2, [r4, r3]
  2b26da:	2324      	movs	r3, #36
  2b26dc:	5cc3      	ldrb	r3, [r0, r3]
  2b26de:	56d3      	ldrsb	r3, [r2, r3]
  2b26e0:	2b14      	cmp	r3, #20
  2b26e2:	d100      	bne.n	2b26e6 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xd6>
  2b26e4:	e366      	b.n	2b2db4 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7a4>
  2b26e6:	682b      	ldr	r3, [r5, #0]
  2b26e8:	2128      	movs	r1, #40
  2b26ea:	4689      	mov	r9, r1
  2b26ec:	5c5b      	ldrb	r3, [r3, r1]
  2b26ee:	2b00      	cmp	r3, #0
  2b26f0:	d100      	bne.n	2b26f4 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xe4>
  2b26f2:	e16d      	b.n	2b29d0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x3c0>
  2b26f4:	2e00      	cmp	r6, #0
  2b26f6:	d100      	bne.n	2b26fa <_ZN15ContactListener3AddEPK14b2ContactPoint+0xea>
  2b26f8:	e16a      	b.n	2b29d0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x3c0>
  2b26fa:	1c30      	adds	r0, r6, #0
  2b26fc:	f7eb f83a 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2b2700:	2800      	cmp	r0, #0
  2b2702:	d100      	bne.n	2b2706 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xf6>
  2b2704:	e164      	b.n	2b29d0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x3c0>
  2b2706:	686b      	ldr	r3, [r5, #4]
  2b2708:	464a      	mov	r2, r9
  2b270a:	5c9b      	ldrb	r3, [r3, r2]
  2b270c:	2b00      	cmp	r3, #0
  2b270e:	d130      	bne.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2710:	9b04      	ldr	r3, [sp, #16]
  2b2712:	2b00      	cmp	r3, #0
  2b2714:	d02d      	beq.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2716:	1c18      	adds	r0, r3, #0
  2b2718:	f7eb f82c 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2b271c:	2800      	cmp	r0, #0
  2b271e:	d100      	bne.n	2b2722 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x112>
  2b2720:	e3b7      	b.n	2b2e92 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x882>
  2b2722:	23a9      	movs	r3, #169
  2b2724:	009b      	lsls	r3, r3, #2
  2b2726:	58f2      	ldr	r2, [r6, r3]
  2b2728:	3201      	adds	r2, #1
  2b272a:	50f2      	str	r2, [r6, r3]
  2b272c:	23ab      	movs	r3, #171
  2b272e:	009b      	lsls	r3, r3, #2
  2b2730:	5cf3      	ldrb	r3, [r6, r3]
  2b2732:	2b00      	cmp	r3, #0
  2b2734:	d11d      	bne.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2736:	23a0      	movs	r3, #160
  2b2738:	009b      	lsls	r3, r3, #2
  2b273a:	58f3      	ldr	r3, [r6, r3]
  2b273c:	2b00      	cmp	r3, #0
  2b273e:	d018      	beq.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2740:	6832      	ldr	r2, [r6, #0]
  2b2742:	2388      	movs	r3, #136
  2b2744:	1c30      	adds	r0, r6, #0
  2b2746:	58d3      	ldr	r3, [r2, r3]
  2b2748:	4798      	blx	r3
  2b274a:	2800      	cmp	r0, #0
  2b274c:	d111      	bne.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b274e:	4b6d      	ldr	r3, [pc, #436]	(2b2904 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2f4>)
  2b2750:	58e3      	ldr	r3, [r4, r3]
  2b2752:	6818      	ldr	r0, [r3, #0]
  2b2754:	2800      	cmp	r0, #0
  2b2756:	d003      	beq.n	2b2760 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x150>
  2b2758:	9f04      	ldr	r7, [sp, #16]
  2b275a:	1d03      	adds	r3, r0, #4
  2b275c:	429f      	cmp	r7, r3
  2b275e:	d005      	beq.n	2b276c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x15c>
  2b2760:	6803      	ldr	r3, [r0, #0]
  2b2762:	6c5b      	ldr	r3, [r3, #68]
  2b2764:	4798      	blx	r3
  2b2766:	9904      	ldr	r1, [sp, #16]
  2b2768:	4288      	cmp	r0, r1
  2b276a:	d102      	bne.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b276c:	1c30      	adds	r0, r6, #0
  2b276e:	f094 f8fb 	bl	346968 <_ZN7Vehicle8playHornEv>
  2b2772:	b021      	add	sp, #132
  2b2774:	bc3c      	pop	{r2, r3, r4, r5}
  2b2776:	4690      	mov	r8, r2
  2b2778:	4699      	mov	r9, r3
  2b277a:	46a2      	mov	sl, r4
  2b277c:	46ab      	mov	fp, r5
  2b277e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b2780:	6853      	ldr	r3, [r2, #4]
  2b2782:	2b00      	cmp	r3, #0
  2b2784:	d000      	beq.n	2b2788 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x178>
  2b2786:	e76e      	b.n	2b2666 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x56>
  2b2788:	9804      	ldr	r0, [sp, #16]
  2b278a:	f7eb feaf 	bl	29e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>
  2b278e:	2800      	cmp	r0, #0
  2b2790:	d100      	bne.n	2b2794 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x184>
  2b2792:	e768      	b.n	2b2666 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x56>
  2b2794:	682b      	ldr	r3, [r5, #0]
  2b2796:	4649      	mov	r1, r9
  2b2798:	5c5a      	ldrb	r2, [r3, r1]
  2b279a:	2a00      	cmp	r2, #0
  2b279c:	d1e9      	bne.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b279e:	9300      	str	r3, [sp, #0]
  2b27a0:	9804      	ldr	r0, [sp, #16]
  2b27a2:	1c31      	adds	r1, r6, #0
  2b27a4:	68aa      	ldr	r2, [r5, #8]
  2b27a6:	68eb      	ldr	r3, [r5, #12]
  2b27a8:	f08d fbcc 	bl	33ff44 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape>
  2b27ac:	e7e1      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b27ae:	1c30      	adds	r0, r6, #0
  2b27b0:	f7eb fe9c 	bl	29e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>
  2b27b4:	2800      	cmp	r0, #0
  2b27b6:	d135      	bne.n	2b2824 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x214>
  2b27b8:	686a      	ldr	r2, [r5, #4]
  2b27ba:	e74e      	b.n	2b265a <_ZN15ContactListener3AddEPK14b2ContactPoint+0x4a>
  2b27bc:	9a04      	ldr	r2, [sp, #16]
  2b27be:	2a00      	cmp	r2, #0
  2b27c0:	d007      	beq.n	2b27d2 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x1c2>
  2b27c2:	6b73      	ldr	r3, [r6, #52]
  2b27c4:	4293      	cmp	r3, r2
  2b27c6:	d0d4      	beq.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b27c8:	686a      	ldr	r2, [r5, #4]
  2b27ca:	2328      	movs	r3, #40
  2b27cc:	5cd3      	ldrb	r3, [r2, r3]
  2b27ce:	2b00      	cmp	r3, #0
  2b27d0:	d1cf      	bne.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b27d2:	2358      	movs	r3, #88
  2b27d4:	5cf3      	ldrb	r3, [r6, r3]
  2b27d6:	2b00      	cmp	r3, #0
  2b27d8:	d000      	beq.n	2b27dc <_ZN15ContactListener3AddEPK14b2ContactPoint+0x1cc>
  2b27da:	e74e      	b.n	2b267a <_ZN15ContactListener3AddEPK14b2ContactPoint+0x6a>
  2b27dc:	1c30      	adds	r0, r6, #0
  2b27de:	2101      	movs	r1, #1
  2b27e0:	f012 fb48 	bl	2c4e74 <_ZN6Rocket7explodeEb>
  2b27e4:	9b04      	ldr	r3, [sp, #16]
  2b27e6:	2b00      	cmp	r3, #0
  2b27e8:	d0c3      	beq.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b27ea:	1c18      	adds	r0, r3, #0
  2b27ec:	f7ea ffc2 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2b27f0:	2800      	cmp	r0, #0
  2b27f2:	d0be      	beq.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b27f4:	9f04      	ldr	r7, [sp, #16]
  2b27f6:	2388      	movs	r3, #136
  2b27f8:	683a      	ldr	r2, [r7, #0]
  2b27fa:	1c38      	adds	r0, r7, #0
  2b27fc:	58d3      	ldr	r3, [r2, r3]
  2b27fe:	4798      	blx	r3
  2b2800:	2800      	cmp	r0, #0
  2b2802:	d0b6      	beq.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2804:	4b40      	ldr	r3, [pc, #256]	(2b2908 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2f8>)
  2b2806:	5cfb      	ldrb	r3, [r7, r3]
  2b2808:	2b00      	cmp	r3, #0
  2b280a:	d1b2      	bne.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b280c:	4a3f      	ldr	r2, [pc, #252]	(2b290c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2fc>)
  2b280e:	23e9      	movs	r3, #233
  2b2810:	009b      	lsls	r3, r3, #2
  2b2812:	50fa      	str	r2, [r7, r3]
  2b2814:	e7ad      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2816:	2000      	movs	r0, #0
  2b2818:	9004      	str	r0, [sp, #16]
  2b281a:	4680      	mov	r8, r0
  2b281c:	e715      	b.n	2b264a <_ZN15ContactListener3AddEPK14b2ContactPoint+0x3a>
  2b281e:	2600      	movs	r6, #0
  2b2820:	46b2      	mov	sl, r6
  2b2822:	e708      	b.n	2b2636 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x26>
  2b2824:	686b      	ldr	r3, [r5, #4]
  2b2826:	5dda      	ldrb	r2, [r3, r7]
  2b2828:	2a00      	cmp	r2, #0
  2b282a:	d1a2      	bne.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b282c:	9300      	str	r3, [sp, #0]
  2b282e:	1c30      	adds	r0, r6, #0
  2b2830:	9904      	ldr	r1, [sp, #16]
  2b2832:	68aa      	ldr	r2, [r5, #8]
  2b2834:	68eb      	ldr	r3, [r5, #12]
  2b2836:	f08d fb85 	bl	33ff44 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape>
  2b283a:	e79a      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b283c:	9804      	ldr	r0, [sp, #16]
  2b283e:	2800      	cmp	r0, #0
  2b2840:	d008      	beq.n	2b2854 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x244>
  2b2842:	6b73      	ldr	r3, [r6, #52]
  2b2844:	4283      	cmp	r3, r0
  2b2846:	d094      	beq.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2848:	686a      	ldr	r2, [r5, #4]
  2b284a:	2328      	movs	r3, #40
  2b284c:	5cd3      	ldrb	r3, [r2, r3]
  2b284e:	2b00      	cmp	r3, #0
  2b2850:	d000      	beq.n	2b2854 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x244>
  2b2852:	e78e      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2854:	2364      	movs	r3, #100
  2b2856:	5cf3      	ldrb	r3, [r6, r3]
  2b2858:	2b00      	cmp	r3, #0
  2b285a:	d000      	beq.n	2b285e <_ZN15ContactListener3AddEPK14b2ContactPoint+0x24e>
  2b285c:	e738      	b.n	2b26d0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc0>
  2b285e:	2101      	movs	r1, #1
  2b2860:	1c30      	adds	r0, r6, #0
  2b2862:	f011 fe43 	bl	2c44ec <_ZN7Molotov7explodeEb>
  2b2866:	9904      	ldr	r1, [sp, #16]
  2b2868:	2900      	cmp	r1, #0
  2b286a:	d100      	bne.n	2b286e <_ZN15ContactListener3AddEPK14b2ContactPoint+0x25e>
  2b286c:	e781      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b286e:	1c08      	adds	r0, r1, #0
  2b2870:	f7ea ff80 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2b2874:	2800      	cmp	r0, #0
  2b2876:	d100      	bne.n	2b287a <_ZN15ContactListener3AddEPK14b2ContactPoint+0x26a>
  2b2878:	e77b      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b287a:	9b04      	ldr	r3, [sp, #16]
  2b287c:	9804      	ldr	r0, [sp, #16]
  2b287e:	681a      	ldr	r2, [r3, #0]
  2b2880:	2388      	movs	r3, #136
  2b2882:	58d3      	ldr	r3, [r2, r3]
  2b2884:	4798      	blx	r3
  2b2886:	2800      	cmp	r0, #0
  2b2888:	d100      	bne.n	2b288c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x27c>
  2b288a:	e772      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b288c:	4b1e      	ldr	r3, [pc, #120]	(2b2908 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2f8>)
  2b288e:	9f04      	ldr	r7, [sp, #16]
  2b2890:	5cfb      	ldrb	r3, [r7, r3]
  2b2892:	2b00      	cmp	r3, #0
  2b2894:	d000      	beq.n	2b2898 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x288>
  2b2896:	e76c      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2898:	e7b8      	b.n	2b280c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x1fc>
  2b289a:	2e00      	cmp	r6, #0
  2b289c:	d009      	beq.n	2b28b2 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2a2>
  2b289e:	6b43      	ldr	r3, [r0, #52]
  2b28a0:	42b3      	cmp	r3, r6
  2b28a2:	d100      	bne.n	2b28a6 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x296>
  2b28a4:	e765      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b28a6:	682a      	ldr	r2, [r5, #0]
  2b28a8:	2328      	movs	r3, #40
  2b28aa:	5cd3      	ldrb	r3, [r2, r3]
  2b28ac:	2b00      	cmp	r3, #0
  2b28ae:	d000      	beq.n	2b28b2 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2a2>
  2b28b0:	e75f      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b28b2:	9804      	ldr	r0, [sp, #16]
  2b28b4:	2358      	movs	r3, #88
  2b28b6:	5cc3      	ldrb	r3, [r0, r3]
  2b28b8:	2b00      	cmp	r3, #0
  2b28ba:	d000      	beq.n	2b28be <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2ae>
  2b28bc:	e6e8      	b.n	2b2690 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x80>
  2b28be:	9804      	ldr	r0, [sp, #16]
  2b28c0:	2101      	movs	r1, #1
  2b28c2:	f012 fad7 	bl	2c4e74 <_ZN6Rocket7explodeEb>
  2b28c6:	2e00      	cmp	r6, #0
  2b28c8:	d100      	bne.n	2b28cc <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2bc>
  2b28ca:	e752      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b28cc:	1c30      	adds	r0, r6, #0
  2b28ce:	f7ea ff51 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2b28d2:	2800      	cmp	r0, #0
  2b28d4:	d100      	bne.n	2b28d8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2c8>
  2b28d6:	e74c      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b28d8:	6832      	ldr	r2, [r6, #0]
  2b28da:	2388      	movs	r3, #136
  2b28dc:	1c30      	adds	r0, r6, #0
  2b28de:	58d3      	ldr	r3, [r2, r3]
  2b28e0:	4798      	blx	r3
  2b28e2:	2800      	cmp	r0, #0
  2b28e4:	d100      	bne.n	2b28e8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2d8>
  2b28e6:	e744      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b28e8:	4b07      	ldr	r3, [pc, #28]	(2b2908 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2f8>)
  2b28ea:	5cf3      	ldrb	r3, [r6, r3]
  2b28ec:	2b00      	cmp	r3, #0
  2b28ee:	d000      	beq.n	2b28f2 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2e2>
  2b28f0:	e73f      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b28f2:	4a06      	ldr	r2, [pc, #24]	(2b290c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2fc>)
  2b28f4:	23e9      	movs	r3, #233
  2b28f6:	009b      	lsls	r3, r3, #2
  2b28f8:	50f2      	str	r2, [r6, r3]
  2b28fa:	e73a      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b28fc:	003c155a 	.word	0x003c155a
  2b2900:	000005a4 	.word	0x000005a4
  2b2904:	00002844 	.word	0x00002844
  2b2908:	000001c9 	.word	0x000001c9
  2b290c:	00001770 	.word	0x00001770
  2b2910:	9904      	ldr	r1, [sp, #16]
  2b2912:	2900      	cmp	r1, #0
  2b2914:	d009      	beq.n	2b292a <_ZN15ContactListener3AddEPK14b2ContactPoint+0x31a>
  2b2916:	6b73      	ldr	r3, [r6, #52]
  2b2918:	428b      	cmp	r3, r1
  2b291a:	d100      	bne.n	2b291e <_ZN15ContactListener3AddEPK14b2ContactPoint+0x30e>
  2b291c:	e729      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b291e:	686a      	ldr	r2, [r5, #4]
  2b2920:	2328      	movs	r3, #40
  2b2922:	5cd3      	ldrb	r3, [r2, r3]
  2b2924:	2b00      	cmp	r3, #0
  2b2926:	d000      	beq.n	2b292a <_ZN15ContactListener3AddEPK14b2ContactPoint+0x31a>
  2b2928:	e723      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b292a:	2360      	movs	r3, #96
  2b292c:	5cf3      	ldrb	r3, [r6, r3]
  2b292e:	2b00      	cmp	r3, #0
  2b2930:	d000      	beq.n	2b2934 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x324>
  2b2932:	e6b7      	b.n	2b26a4 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x94>
  2b2934:	6833      	ldr	r3, [r6, #0]
  2b2936:	1c30      	adds	r0, r6, #0
  2b2938:	6fdb      	ldr	r3, [r3, #124]
  2b293a:	4798      	blx	r3
  2b293c:	6833      	ldr	r3, [r6, #0]
  2b293e:	6c42      	ldr	r2, [r0, #68]
  2b2940:	6c04      	ldr	r4, [r0, #64]
  2b2942:	6fdb      	ldr	r3, [r3, #124]
  2b2944:	1c30      	adds	r0, r6, #0
  2b2946:	4690      	mov	r8, r2
  2b2948:	4798      	blx	r3
  2b294a:	6e43      	ldr	r3, [r0, #100]
  2b294c:	1c21      	adds	r1, r4, #0
  2b294e:	1c20      	adds	r0, r4, #0
  2b2950:	69db      	ldr	r3, [r3, #28]
  2b2952:	4699      	mov	r9, r3
  2b2954:	f7cc ec1a 	blx	27f18c <_stack+0x1ff18c>
  2b2958:	4641      	mov	r1, r8
  2b295a:	1c07      	adds	r7, r0, #0
  2b295c:	4640      	mov	r0, r8
  2b295e:	f7cc ec16 	blx	27f18c <_stack+0x1ff18c>
  2b2962:	1c01      	adds	r1, r0, #0
  2b2964:	1c38      	adds	r0, r7, #0
  2b2966:	f7cc eb3a 	blx	27efdc <_stack+0x1fefdc>
  2b296a:	21fc      	movs	r1, #252
  2b296c:	0589      	lsls	r1, r1, #22
  2b296e:	f7cc eb12 	blx	27ef94 <_stack+0x1fef94>
  2b2972:	4682      	mov	sl, r0
  2b2974:	6c30      	ldr	r0, [r6, #64]
  2b2976:	f7cc ea0c 	blx	27ed90 <_stack+0x1fed90>
  2b297a:	1c07      	adds	r7, r0, #0
  2b297c:	1c39      	adds	r1, r7, #0
  2b297e:	4650      	mov	r0, sl
  2b2980:	f7cc eb98 	blx	27f0b4 <_stack+0x1ff0b4>
  2b2984:	69a9      	ldr	r1, [r5, #24]
  2b2986:	4682      	mov	sl, r0
  2b2988:	1c38      	adds	r0, r7, #0
  2b298a:	f7cc ec00 	blx	27f18c <_stack+0x1ff18c>
  2b298e:	4651      	mov	r1, sl
  2b2990:	f7cc ebfc 	blx	27f18c <_stack+0x1ff18c>
  2b2994:	1c01      	adds	r1, r0, #0
  2b2996:	1c20      	adds	r0, r4, #0
  2b2998:	f7cb ef84 	blx	27e8a4 <_stack+0x1fe8a4>
  2b299c:	4649      	mov	r1, r9
  2b299e:	f7cc ebf6 	blx	27f18c <_stack+0x1ff18c>
  2b29a2:	69e9      	ldr	r1, [r5, #28]
  2b29a4:	1c04      	adds	r4, r0, #0
  2b29a6:	1c38      	adds	r0, r7, #0
  2b29a8:	f7cc ebf0 	blx	27f18c <_stack+0x1ff18c>
  2b29ac:	4651      	mov	r1, sl
  2b29ae:	f7cc ebee 	blx	27f18c <_stack+0x1ff18c>
  2b29b2:	1c01      	adds	r1, r0, #0
  2b29b4:	4640      	mov	r0, r8
  2b29b6:	f7cb ef76 	blx	27e8a4 <_stack+0x1fe8a4>
  2b29ba:	4649      	mov	r1, r9
  2b29bc:	f7cc ebe6 	blx	27f18c <_stack+0x1ff18c>
  2b29c0:	6833      	ldr	r3, [r6, #0]
  2b29c2:	1c05      	adds	r5, r0, #0
  2b29c4:	1c30      	adds	r0, r6, #0
  2b29c6:	6fdb      	ldr	r3, [r3, #124]
  2b29c8:	4798      	blx	r3
  2b29ca:	6445      	str	r5, [r0, #68]
  2b29cc:	6404      	str	r4, [r0, #64]
  2b29ce:	e6d0      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b29d0:	686b      	ldr	r3, [r5, #4]
  2b29d2:	2728      	movs	r7, #40
  2b29d4:	46b9      	mov	r9, r7
  2b29d6:	5ddb      	ldrb	r3, [r3, r7]
  2b29d8:	2b00      	cmp	r3, #0
  2b29da:	d100      	bne.n	2b29de <_ZN15ContactListener3AddEPK14b2ContactPoint+0x3ce>
  2b29dc:	e0a6      	b.n	2b2b2c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x51c>
  2b29de:	9a04      	ldr	r2, [sp, #16]
  2b29e0:	2a00      	cmp	r2, #0
  2b29e2:	d100      	bne.n	2b29e6 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x3d6>
  2b29e4:	e0a2      	b.n	2b2b2c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x51c>
  2b29e6:	1c10      	adds	r0, r2, #0
  2b29e8:	f7ea fec4 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2b29ec:	2800      	cmp	r0, #0
  2b29ee:	d100      	bne.n	2b29f2 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x3e2>
  2b29f0:	e09c      	b.n	2b2b2c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x51c>
  2b29f2:	682b      	ldr	r3, [r5, #0]
  2b29f4:	464f      	mov	r7, r9
  2b29f6:	5ddb      	ldrb	r3, [r3, r7]
  2b29f8:	2b00      	cmp	r3, #0
  2b29fa:	d000      	beq.n	2b29fe <_ZN15ContactListener3AddEPK14b2ContactPoint+0x3ee>
  2b29fc:	e6b9      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b29fe:	2e00      	cmp	r6, #0
  2b2a00:	d100      	bne.n	2b2a04 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x3f4>
  2b2a02:	e6b6      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2a04:	1c30      	adds	r0, r6, #0
  2b2a06:	f7ea feb5 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2b2a0a:	2800      	cmp	r0, #0
  2b2a0c:	d101      	bne.n	2b2a12 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x402>
  2b2a0e:	f000 fc21 	bl	2b3254 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc44>
  2b2a12:	9804      	ldr	r0, [sp, #16]
  2b2a14:	23a9      	movs	r3, #169
  2b2a16:	009b      	lsls	r3, r3, #2
  2b2a18:	58c2      	ldr	r2, [r0, r3]
  2b2a1a:	3201      	adds	r2, #1
  2b2a1c:	50c2      	str	r2, [r0, r3]
  2b2a1e:	23ab      	movs	r3, #171
  2b2a20:	009b      	lsls	r3, r3, #2
  2b2a22:	5cc3      	ldrb	r3, [r0, r3]
  2b2a24:	2b00      	cmp	r3, #0
  2b2a26:	d000      	beq.n	2b2a2a <_ZN15ContactListener3AddEPK14b2ContactPoint+0x41a>
  2b2a28:	e6a3      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2a2a:	23a0      	movs	r3, #160
  2b2a2c:	009b      	lsls	r3, r3, #2
  2b2a2e:	58c3      	ldr	r3, [r0, r3]
  2b2a30:	2b00      	cmp	r3, #0
  2b2a32:	d100      	bne.n	2b2a36 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x426>
  2b2a34:	e69d      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2a36:	6802      	ldr	r2, [r0, #0]
  2b2a38:	2388      	movs	r3, #136
  2b2a3a:	9804      	ldr	r0, [sp, #16]
  2b2a3c:	58d3      	ldr	r3, [r2, r3]
  2b2a3e:	4798      	blx	r3
  2b2a40:	2800      	cmp	r0, #0
  2b2a42:	d000      	beq.n	2b2a46 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x436>
  2b2a44:	e695      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2a46:	4bd6      	ldr	r3, [pc, #856]	(2b2da0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x790>)
  2b2a48:	58e3      	ldr	r3, [r4, r3]
  2b2a4a:	6818      	ldr	r0, [r3, #0]
  2b2a4c:	2800      	cmp	r0, #0
  2b2a4e:	d002      	beq.n	2b2a56 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x446>
  2b2a50:	1d03      	adds	r3, r0, #4
  2b2a52:	429e      	cmp	r6, r3
  2b2a54:	d005      	beq.n	2b2a62 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x452>
  2b2a56:	6803      	ldr	r3, [r0, #0]
  2b2a58:	6c5b      	ldr	r3, [r3, #68]
  2b2a5a:	4798      	blx	r3
  2b2a5c:	42b0      	cmp	r0, r6
  2b2a5e:	d000      	beq.n	2b2a62 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x452>
  2b2a60:	e687      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2a62:	9804      	ldr	r0, [sp, #16]
  2b2a64:	f093 ff80 	bl	346968 <_ZN7Vehicle8playHornEv>
  2b2a68:	e683      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2a6a:	2e00      	cmp	r6, #0
  2b2a6c:	d009      	beq.n	2b2a82 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x472>
  2b2a6e:	6b7b      	ldr	r3, [r7, #52]
  2b2a70:	42b3      	cmp	r3, r6
  2b2a72:	d100      	bne.n	2b2a76 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x466>
  2b2a74:	e67d      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2a76:	682a      	ldr	r2, [r5, #0]
  2b2a78:	2328      	movs	r3, #40
  2b2a7a:	5cd3      	ldrb	r3, [r2, r3]
  2b2a7c:	2b00      	cmp	r3, #0
  2b2a7e:	d000      	beq.n	2b2a82 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x472>
  2b2a80:	e677      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2a82:	9904      	ldr	r1, [sp, #16]
  2b2a84:	2360      	movs	r3, #96
  2b2a86:	5ccb      	ldrb	r3, [r1, r3]
  2b2a88:	2b00      	cmp	r3, #0
  2b2a8a:	d000      	beq.n	2b2a8e <_ZN15ContactListener3AddEPK14b2ContactPoint+0x47e>
  2b2a8c:	e616      	b.n	2b26bc <_ZN15ContactListener3AddEPK14b2ContactPoint+0xac>
  2b2a8e:	9804      	ldr	r0, [sp, #16]
  2b2a90:	6803      	ldr	r3, [r0, #0]
  2b2a92:	6fdb      	ldr	r3, [r3, #124]
  2b2a94:	4798      	blx	r3
  2b2a96:	9a04      	ldr	r2, [sp, #16]
  2b2a98:	6c41      	ldr	r1, [r0, #68]
  2b2a9a:	6c04      	ldr	r4, [r0, #64]
  2b2a9c:	6813      	ldr	r3, [r2, #0]
  2b2a9e:	1c10      	adds	r0, r2, #0
  2b2aa0:	4688      	mov	r8, r1
  2b2aa2:	6fdb      	ldr	r3, [r3, #124]
  2b2aa4:	4798      	blx	r3
  2b2aa6:	6e43      	ldr	r3, [r0, #100]
  2b2aa8:	1c21      	adds	r1, r4, #0
  2b2aaa:	1c20      	adds	r0, r4, #0
  2b2aac:	69db      	ldr	r3, [r3, #28]
  2b2aae:	4699      	mov	r9, r3
  2b2ab0:	f7cc eb6c 	blx	27f18c <_stack+0x1ff18c>
  2b2ab4:	4641      	mov	r1, r8
  2b2ab6:	1c06      	adds	r6, r0, #0
  2b2ab8:	4640      	mov	r0, r8
  2b2aba:	f7cc eb68 	blx	27f18c <_stack+0x1ff18c>
  2b2abe:	1c01      	adds	r1, r0, #0
  2b2ac0:	1c30      	adds	r0, r6, #0
  2b2ac2:	f7cc ea8c 	blx	27efdc <_stack+0x1fefdc>
  2b2ac6:	21fc      	movs	r1, #252
  2b2ac8:	0589      	lsls	r1, r1, #22
  2b2aca:	f7cc ea64 	blx	27ef94 <_stack+0x1fef94>
  2b2ace:	9b04      	ldr	r3, [sp, #16]
  2b2ad0:	4682      	mov	sl, r0
  2b2ad2:	6c18      	ldr	r0, [r3, #64]
  2b2ad4:	f7cc e95c 	blx	27ed90 <_stack+0x1fed90>
  2b2ad8:	1c06      	adds	r6, r0, #0
  2b2ada:	1c31      	adds	r1, r6, #0
  2b2adc:	4650      	mov	r0, sl
  2b2ade:	f7cc eaea 	blx	27f0b4 <_stack+0x1ff0b4>
  2b2ae2:	69a9      	ldr	r1, [r5, #24]
  2b2ae4:	4682      	mov	sl, r0
  2b2ae6:	1c30      	adds	r0, r6, #0
  2b2ae8:	f7cc eb50 	blx	27f18c <_stack+0x1ff18c>
  2b2aec:	4651      	mov	r1, sl
  2b2aee:	f7cc eb4e 	blx	27f18c <_stack+0x1ff18c>
  2b2af2:	1c21      	adds	r1, r4, #0
  2b2af4:	f7cc ea72 	blx	27efdc <_stack+0x1fefdc>
  2b2af8:	4649      	mov	r1, r9
  2b2afa:	f7cc eb48 	blx	27f18c <_stack+0x1ff18c>
  2b2afe:	69e9      	ldr	r1, [r5, #28]
  2b2b00:	1c04      	adds	r4, r0, #0
  2b2b02:	1c30      	adds	r0, r6, #0
  2b2b04:	f7cc eb42 	blx	27f18c <_stack+0x1ff18c>
  2b2b08:	4651      	mov	r1, sl
  2b2b0a:	f7cc eb40 	blx	27f18c <_stack+0x1ff18c>
  2b2b0e:	4641      	mov	r1, r8
  2b2b10:	f7cc ea64 	blx	27efdc <_stack+0x1fefdc>
  2b2b14:	4649      	mov	r1, r9
  2b2b16:	f7cc eb3a 	blx	27f18c <_stack+0x1ff18c>
  2b2b1a:	9f04      	ldr	r7, [sp, #16]
  2b2b1c:	1c05      	adds	r5, r0, #0
  2b2b1e:	683b      	ldr	r3, [r7, #0]
  2b2b20:	1c38      	adds	r0, r7, #0
  2b2b22:	6fdb      	ldr	r3, [r3, #124]
  2b2b24:	4798      	blx	r3
  2b2b26:	6445      	str	r5, [r0, #68]
  2b2b28:	6404      	str	r4, [r0, #64]
  2b2b2a:	e622      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2b2c:	2e00      	cmp	r6, #0
  2b2b2e:	d100      	bne.n	2b2b32 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x522>
  2b2b30:	e160      	b.n	2b2df4 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7e4>
  2b2b32:	1c30      	adds	r0, r6, #0
  2b2b34:	f7ea fe1e 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2b2b38:	2800      	cmp	r0, #0
  2b2b3a:	d100      	bne.n	2b2b3e <_ZN15ContactListener3AddEPK14b2ContactPoint+0x52e>
  2b2b3c:	e15a      	b.n	2b2df4 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7e4>
  2b2b3e:	9904      	ldr	r1, [sp, #16]
  2b2b40:	2900      	cmp	r1, #0
  2b2b42:	d010      	beq.n	2b2b66 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x556>
  2b2b44:	1c08      	adds	r0, r1, #0
  2b2b46:	f7ea fe7b 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2b2b4a:	2800      	cmp	r0, #0
  2b2b4c:	d100      	bne.n	2b2b50 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x540>
  2b2b4e:	e154      	b.n	2b2dfa <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7ea>
  2b2b50:	696b      	ldr	r3, [r5, #20]
  2b2b52:	6929      	ldr	r1, [r5, #16]
  2b2b54:	aa1d      	add	r2, sp, #116
  2b2b56:	6053      	str	r3, [r2, #4]
  2b2b58:	2300      	movs	r3, #0
  2b2b5a:	6093      	str	r3, [r2, #8]
  2b2b5c:	911d      	str	r1, [sp, #116]
  2b2b5e:	9804      	ldr	r0, [sp, #16]
  2b2b60:	1c31      	adds	r1, r6, #0
  2b2b62:	f063 fa17 	bl	315f94 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE>
  2b2b66:	1c30      	adds	r0, r6, #0
  2b2b68:	f7ea fe04 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2b2b6c:	2800      	cmp	r0, #0
  2b2b6e:	d100      	bne.n	2b2b72 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x562>
  2b2b70:	e13d      	b.n	2b2dee <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7de>
  2b2b72:	686a      	ldr	r2, [r5, #4]
  2b2b74:	2328      	movs	r3, #40
  2b2b76:	5cd3      	ldrb	r3, [r2, r3]
  2b2b78:	2b00      	cmp	r3, #0
  2b2b7a:	d000      	beq.n	2b2b7e <_ZN15ContactListener3AddEPK14b2ContactPoint+0x56e>
  2b2b7c:	e137      	b.n	2b2dee <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7de>
  2b2b7e:	6928      	ldr	r0, [r5, #16]
  2b2b80:	2280      	movs	r2, #128
  2b2b82:	0612      	lsls	r2, r2, #24
  2b2b84:	69a9      	ldr	r1, [r5, #24]
  2b2b86:	1880      	adds	r0, r0, r2
  2b2b88:	f7cc eb00 	blx	27f18c <_stack+0x1ff18c>
  2b2b8c:	69ef      	ldr	r7, [r5, #28]
  2b2b8e:	4681      	mov	r9, r0
  2b2b90:	6968      	ldr	r0, [r5, #20]
  2b2b92:	2380      	movs	r3, #128
  2b2b94:	061b      	lsls	r3, r3, #24
  2b2b96:	18c0      	adds	r0, r0, r3
  2b2b98:	1c39      	adds	r1, r7, #0
  2b2b9a:	f7cc eaf8 	blx	27f18c <_stack+0x1ff18c>
  2b2b9e:	1c01      	adds	r1, r0, #0
  2b2ba0:	4648      	mov	r0, r9
  2b2ba2:	f7cc ea1c 	blx	27efdc <_stack+0x1fefdc>
  2b2ba6:	6832      	ldr	r2, [r6, #0]
  2b2ba8:	23c2      	movs	r3, #194
  2b2baa:	005b      	lsls	r3, r3, #1
  2b2bac:	58d3      	ldr	r3, [r2, r3]
  2b2bae:	4681      	mov	r9, r0
  2b2bb0:	a817      	add	r0, sp, #92
  2b2bb2:	9303      	str	r3, [sp, #12]
  2b2bb4:	4683      	mov	fp, r0
  2b2bb6:	4649      	mov	r1, r9
  2b2bb8:	69a8      	ldr	r0, [r5, #24]
  2b2bba:	f7cc eae8 	blx	27f18c <_stack+0x1ff18c>
  2b2bbe:	4649      	mov	r1, r9
  2b2bc0:	9017      	str	r0, [sp, #92]
  2b2bc2:	1c38      	adds	r0, r7, #0
  2b2bc4:	f7cc eae2 	blx	27f18c <_stack+0x1ff18c>
  2b2bc8:	4659      	mov	r1, fp
  2b2bca:	2300      	movs	r3, #0
  2b2bcc:	6048      	str	r0, [r1, #4]
  2b2bce:	608b      	str	r3, [r1, #8]
  2b2bd0:	9a04      	ldr	r2, [sp, #16]
  2b2bd2:	2a00      	cmp	r2, #0
  2b2bd4:	d100      	bne.n	2b2bd8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x5c8>
  2b2bd6:	e346      	b.n	2b3266 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc56>
  2b2bd8:	4b72      	ldr	r3, [pc, #456]	(2b2da4 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x794>)
  2b2bda:	9804      	ldr	r0, [sp, #16]
  2b2bdc:	58e2      	ldr	r2, [r4, r3]
  2b2bde:	2324      	movs	r3, #36
  2b2be0:	5cc3      	ldrb	r3, [r0, r3]
  2b2be2:	56d3      	ldrsb	r3, [r2, r3]
  2b2be4:	4699      	mov	r9, r3
  2b2be6:	f7ea fdc5 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2b2bea:	9904      	ldr	r1, [sp, #16]
  2b2bec:	1c03      	adds	r3, r0, #0
  2b2bee:	1e5a      	subs	r2, r3, #1
  2b2bf0:	4193      	sbcs	r3, r2
  2b2bf2:	425b      	negs	r3, r3
  2b2bf4:	400b      	ands	r3, r1
  2b2bf6:	1c30      	adds	r0, r6, #0
  2b2bf8:	464a      	mov	r2, r9
  2b2bfa:	4659      	mov	r1, fp
  2b2bfc:	9f03      	ldr	r7, [sp, #12]
  2b2bfe:	47b8      	blx	r7
  2b2c00:	2001      	movs	r0, #1
  2b2c02:	4681      	mov	r9, r0
  2b2c04:	9904      	ldr	r1, [sp, #16]
  2b2c06:	2900      	cmp	r1, #0
  2b2c08:	d100      	bne.n	2b2c0c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x5fc>
  2b2c0a:	e130      	b.n	2b2e6e <_ZN15ContactListener3AddEPK14b2ContactPoint+0x85e>
  2b2c0c:	1c08      	adds	r0, r1, #0
  2b2c0e:	f7ea fdb1 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2b2c12:	2800      	cmp	r0, #0
  2b2c14:	d100      	bne.n	2b2c18 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x608>
  2b2c16:	e125      	b.n	2b2e64 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x854>
  2b2c18:	464a      	mov	r2, r9
  2b2c1a:	2a00      	cmp	r2, #0
  2b2c1c:	d000      	beq.n	2b2c20 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x610>
  2b2c1e:	e1ee      	b.n	2b2ffe <_ZN15ContactListener3AddEPK14b2ContactPoint+0x9ee>
  2b2c20:	682a      	ldr	r2, [r5, #0]
  2b2c22:	2328      	movs	r3, #40
  2b2c24:	5cd3      	ldrb	r3, [r2, r3]
  2b2c26:	2b00      	cmp	r3, #0
  2b2c28:	d139      	bne.n	2b2c9e <_ZN15ContactListener3AddEPK14b2ContactPoint+0x68e>
  2b2c2a:	6929      	ldr	r1, [r5, #16]
  2b2c2c:	69a8      	ldr	r0, [r5, #24]
  2b2c2e:	f7cc eaae 	blx	27f18c <_stack+0x1ff18c>
  2b2c32:	69ef      	ldr	r7, [r5, #28]
  2b2c34:	6969      	ldr	r1, [r5, #20]
  2b2c36:	4681      	mov	r9, r0
  2b2c38:	1c38      	adds	r0, r7, #0
  2b2c3a:	f7cc eaa8 	blx	27f18c <_stack+0x1ff18c>
  2b2c3e:	1c01      	adds	r1, r0, #0
  2b2c40:	4648      	mov	r0, r9
  2b2c42:	f7cc e9cc 	blx	27efdc <_stack+0x1fefdc>
  2b2c46:	9b04      	ldr	r3, [sp, #16]
  2b2c48:	4683      	mov	fp, r0
  2b2c4a:	a814      	add	r0, sp, #80
  2b2c4c:	681a      	ldr	r2, [r3, #0]
  2b2c4e:	23c2      	movs	r3, #194
  2b2c50:	005b      	lsls	r3, r3, #1
  2b2c52:	58d3      	ldr	r3, [r2, r3]
  2b2c54:	4681      	mov	r9, r0
  2b2c56:	4659      	mov	r1, fp
  2b2c58:	9305      	str	r3, [sp, #20]
  2b2c5a:	69a8      	ldr	r0, [r5, #24]
  2b2c5c:	f7cc ea96 	blx	27f18c <_stack+0x1ff18c>
  2b2c60:	4659      	mov	r1, fp
  2b2c62:	9014      	str	r0, [sp, #80]
  2b2c64:	1c38      	adds	r0, r7, #0
  2b2c66:	f7cc ea92 	blx	27f18c <_stack+0x1ff18c>
  2b2c6a:	4649      	mov	r1, r9
  2b2c6c:	2300      	movs	r3, #0
  2b2c6e:	6048      	str	r0, [r1, #4]
  2b2c70:	608b      	str	r3, [r1, #8]
  2b2c72:	2e00      	cmp	r6, #0
  2b2c74:	d100      	bne.n	2b2c78 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x668>
  2b2c76:	e304      	b.n	2b3282 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc72>
  2b2c78:	4b4a      	ldr	r3, [pc, #296]	(2b2da4 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x794>)
  2b2c7a:	1c30      	adds	r0, r6, #0
  2b2c7c:	58e2      	ldr	r2, [r4, r3]
  2b2c7e:	2324      	movs	r3, #36
  2b2c80:	5cf3      	ldrb	r3, [r6, r3]
  2b2c82:	56d3      	ldrsb	r3, [r2, r3]
  2b2c84:	469b      	mov	fp, r3
  2b2c86:	f7ea fd75 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2b2c8a:	1c03      	adds	r3, r0, #0
  2b2c8c:	1e5a      	subs	r2, r3, #1
  2b2c8e:	4193      	sbcs	r3, r2
  2b2c90:	425b      	negs	r3, r3
  2b2c92:	4033      	ands	r3, r6
  2b2c94:	9804      	ldr	r0, [sp, #16]
  2b2c96:	4649      	mov	r1, r9
  2b2c98:	465a      	mov	r2, fp
  2b2c9a:	9f05      	ldr	r7, [sp, #20]
  2b2c9c:	47b8      	blx	r7
  2b2c9e:	1c37      	adds	r7, r6, #0
  2b2ca0:	1e7b      	subs	r3, r7, #1
  2b2ca2:	419f      	sbcs	r7, r3
  2b2ca4:	46b9      	mov	r9, r7
  2b2ca6:	9f04      	ldr	r7, [sp, #16]
  2b2ca8:	1e7b      	subs	r3, r7, #1
  2b2caa:	419f      	sbcs	r7, r3
  2b2cac:	46bb      	mov	fp, r7
  2b2cae:	2f00      	cmp	r7, #0
  2b2cb0:	d002      	beq.n	2b2cb8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x6a8>
  2b2cb2:	2e00      	cmp	r6, #0
  2b2cb4:	d100      	bne.n	2b2cb8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x6a8>
  2b2cb6:	e0b9      	b.n	2b2e2c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x81c>
  2b2cb8:	464a      	mov	r2, r9
  2b2cba:	2a00      	cmp	r2, #0
  2b2cbc:	d026      	beq.n	2b2d0c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x6fc>
  2b2cbe:	1c30      	adds	r0, r6, #0
  2b2cc0:	f7ea fdbe 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2b2cc4:	2800      	cmp	r0, #0
  2b2cc6:	d021      	beq.n	2b2d0c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x6fc>
  2b2cc8:	465b      	mov	r3, fp
  2b2cca:	2b00      	cmp	r3, #0
  2b2ccc:	d01e      	beq.n	2b2d0c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x6fc>
  2b2cce:	9804      	ldr	r0, [sp, #16]
  2b2cd0:	f7ea fdb6 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2b2cd4:	2800      	cmp	r0, #0
  2b2cd6:	d019      	beq.n	2b2d0c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x6fc>
  2b2cd8:	69a9      	ldr	r1, [r5, #24]
  2b2cda:	6928      	ldr	r0, [r5, #16]
  2b2cdc:	f7cc ea56 	blx	27f18c <_stack+0x1ff18c>
  2b2ce0:	69e9      	ldr	r1, [r5, #28]
  2b2ce2:	4681      	mov	r9, r0
  2b2ce4:	6968      	ldr	r0, [r5, #20]
  2b2ce6:	f7cc ea52 	blx	27f18c <_stack+0x1ff18c>
  2b2cea:	1c01      	adds	r1, r0, #0
  2b2cec:	4648      	mov	r0, r9
  2b2cee:	f7cc e976 	blx	27efdc <_stack+0x1fefdc>
  2b2cf2:	4b2d      	ldr	r3, [pc, #180]	(2b2da8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x798>)
  2b2cf4:	492d      	ldr	r1, [pc, #180]	(2b2dac <_ZN15ContactListener3AddEPK14b2ContactPoint+0x79c>)
  2b2cf6:	4018      	ands	r0, r3
  2b2cf8:	f7cb ed9e 	blx	27e838 <_stack+0x1fe838>
  2b2cfc:	2800      	cmp	r0, #0
  2b2cfe:	d005      	beq.n	2b2d0c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x6fc>
  2b2d00:	1c30      	adds	r0, r6, #0
  2b2d02:	f05a fc75 	bl	30d5f0 <_ZN9Character8onBumpedEv>
  2b2d06:	9804      	ldr	r0, [sp, #16]
  2b2d08:	f05a fc72 	bl	30d5f0 <_ZN9Character8onBumpedEv>
  2b2d0c:	4657      	mov	r7, sl
  2b2d0e:	2f00      	cmp	r7, #0
  2b2d10:	d01f      	beq.n	2b2d52 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x742>
  2b2d12:	69bb      	ldr	r3, [r7, #24]
  2b2d14:	3301      	adds	r3, #1
  2b2d16:	d01c      	beq.n	2b2d52 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x742>
  2b2d18:	f7cf fb76 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b2d1c:	4b24      	ldr	r3, [pc, #144]	(2b2db0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7a0>)
  2b2d1e:	58e3      	ldr	r3, [r4, r3]
  2b2d20:	681e      	ldr	r6, [r3, #0]
  2b2d22:	2e00      	cmp	r6, #0
  2b2d24:	d002      	beq.n	2b2d2c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x71c>
  2b2d26:	6873      	ldr	r3, [r6, #4]
  2b2d28:	3301      	adds	r3, #1
  2b2d2a:	6073      	str	r3, [r6, #4]
  2b2d2c:	4650      	mov	r0, sl
  2b2d2e:	6f32      	ldr	r2, [r6, #112]
  2b2d30:	6983      	ldr	r3, [r0, #24]
  2b2d32:	4353      	muls	r3, r2
  2b2d34:	68b2      	ldr	r2, [r6, #8]
  2b2d36:	18d3      	adds	r3, r2, r3
  2b2d38:	6adb      	ldr	r3, [r3, #44]
  2b2d3a:	881b      	ldrh	r3, [r3, #0]
  2b2d3c:	041b      	lsls	r3, r3, #16
  2b2d3e:	141b      	asrs	r3, r3, #16
  2b2d40:	2b03      	cmp	r3, #3
  2b2d42:	d100      	bne.n	2b2d46 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x736>
  2b2d44:	e1cc      	b.n	2b30e0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xad0>
  2b2d46:	2b05      	cmp	r3, #5
  2b2d48:	d100      	bne.n	2b2d4c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x73c>
  2b2d4a:	e1c9      	b.n	2b30e0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xad0>
  2b2d4c:	1c30      	adds	r0, r6, #0
  2b2d4e:	f7cf f9cd 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2b2d52:	4641      	mov	r1, r8
  2b2d54:	2900      	cmp	r1, #0
  2b2d56:	d100      	bne.n	2b2d5a <_ZN15ContactListener3AddEPK14b2ContactPoint+0x74a>
  2b2d58:	e50b      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2d5a:	698b      	ldr	r3, [r1, #24]
  2b2d5c:	3301      	adds	r3, #1
  2b2d5e:	d100      	bne.n	2b2d62 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x752>
  2b2d60:	e507      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2d62:	f7cf fb51 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b2d66:	4b12      	ldr	r3, [pc, #72]	(2b2db0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7a0>)
  2b2d68:	58e3      	ldr	r3, [r4, r3]
  2b2d6a:	681e      	ldr	r6, [r3, #0]
  2b2d6c:	2e00      	cmp	r6, #0
  2b2d6e:	d002      	beq.n	2b2d76 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x766>
  2b2d70:	6873      	ldr	r3, [r6, #4]
  2b2d72:	3301      	adds	r3, #1
  2b2d74:	6073      	str	r3, [r6, #4]
  2b2d76:	4642      	mov	r2, r8
  2b2d78:	6993      	ldr	r3, [r2, #24]
  2b2d7a:	6f32      	ldr	r2, [r6, #112]
  2b2d7c:	4353      	muls	r3, r2
  2b2d7e:	68b2      	ldr	r2, [r6, #8]
  2b2d80:	18d3      	adds	r3, r2, r3
  2b2d82:	6adb      	ldr	r3, [r3, #44]
  2b2d84:	881b      	ldrh	r3, [r3, #0]
  2b2d86:	041b      	lsls	r3, r3, #16
  2b2d88:	141b      	asrs	r3, r3, #16
  2b2d8a:	2b03      	cmp	r3, #3
  2b2d8c:	d100      	bne.n	2b2d90 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x780>
  2b2d8e:	e087      	b.n	2b2ea0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x890>
  2b2d90:	2b05      	cmp	r3, #5
  2b2d92:	d100      	bne.n	2b2d96 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x786>
  2b2d94:	e084      	b.n	2b2ea0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x890>
  2b2d96:	1c30      	adds	r0, r6, #0
  2b2d98:	f7cf f9a8 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2b2d9c:	e4e9      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2d9e:	46c0      	nop			(mov r8, r8)
  2b2da0:	00002844 	.word	0x00002844
  2b2da4:	000005a4 	.word	0x000005a4
  2b2da8:	7fffffff 	.word	0x7fffffff
  2b2dac:	40855556 	.word	0x40855556
  2b2db0:	00000b24 	.word	0x00000b24
  2b2db4:	2e00      	cmp	r6, #0
  2b2db6:	d009      	beq.n	2b2dcc <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7bc>
  2b2db8:	6b43      	ldr	r3, [r0, #52]
  2b2dba:	42b3      	cmp	r3, r6
  2b2dbc:	d100      	bne.n	2b2dc0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7b0>
  2b2dbe:	e4d8      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2dc0:	682a      	ldr	r2, [r5, #0]
  2b2dc2:	2328      	movs	r3, #40
  2b2dc4:	5cd3      	ldrb	r3, [r2, r3]
  2b2dc6:	2b00      	cmp	r3, #0
  2b2dc8:	d000      	beq.n	2b2dcc <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7bc>
  2b2dca:	e4d2      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2dcc:	9a04      	ldr	r2, [sp, #16]
  2b2dce:	2364      	movs	r3, #100
  2b2dd0:	5cd3      	ldrb	r3, [r2, r3]
  2b2dd2:	2b00      	cmp	r3, #0
  2b2dd4:	d000      	beq.n	2b2dd8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7c8>
  2b2dd6:	e486      	b.n	2b26e6 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xd6>
  2b2dd8:	9804      	ldr	r0, [sp, #16]
  2b2dda:	2101      	movs	r1, #1
  2b2ddc:	f011 fb86 	bl	2c44ec <_ZN7Molotov7explodeEb>
  2b2de0:	2e00      	cmp	r6, #0
  2b2de2:	d000      	beq.n	2b2de6 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7d6>
  2b2de4:	e572      	b.n	2b28cc <_ZN15ContactListener3AddEPK14b2ContactPoint+0x2bc>
  2b2de6:	e4c4      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2de8:	2e00      	cmp	r6, #0
  2b2dea:	d000      	beq.n	2b2dee <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7de>
  2b2dec:	e6bb      	b.n	2b2b66 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x556>
  2b2dee:	2100      	movs	r1, #0
  2b2df0:	4689      	mov	r9, r1
  2b2df2:	e707      	b.n	2b2c04 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x5f4>
  2b2df4:	9804      	ldr	r0, [sp, #16]
  2b2df6:	2800      	cmp	r0, #0
  2b2df8:	d0f6      	beq.n	2b2de8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7d8>
  2b2dfa:	9804      	ldr	r0, [sp, #16]
  2b2dfc:	f7ea fcba 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2b2e00:	2800      	cmp	r0, #0
  2b2e02:	d0f1      	beq.n	2b2de8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7d8>
  2b2e04:	2e00      	cmp	r6, #0
  2b2e06:	d0f2      	beq.n	2b2dee <_ZN15ContactListener3AddEPK14b2ContactPoint+0x7de>
  2b2e08:	1c30      	adds	r0, r6, #0
  2b2e0a:	f7ea fd19 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2b2e0e:	2800      	cmp	r0, #0
  2b2e10:	d100      	bne.n	2b2e14 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x804>
  2b2e12:	e6a8      	b.n	2b2b66 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x556>
  2b2e14:	696b      	ldr	r3, [r5, #20]
  2b2e16:	6929      	ldr	r1, [r5, #16]
  2b2e18:	aa1a      	add	r2, sp, #104
  2b2e1a:	6053      	str	r3, [r2, #4]
  2b2e1c:	2300      	movs	r3, #0
  2b2e1e:	6093      	str	r3, [r2, #8]
  2b2e20:	911a      	str	r1, [sp, #104]
  2b2e22:	1c30      	adds	r0, r6, #0
  2b2e24:	9904      	ldr	r1, [sp, #16]
  2b2e26:	f063 f8b5 	bl	315f94 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE>
  2b2e2a:	e69c      	b.n	2b2b66 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x556>
  2b2e2c:	4b9e      	ldr	r3, [pc, #632]	(2b30a8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xa98>)
  2b2e2e:	9804      	ldr	r0, [sp, #16]
  2b2e30:	58e2      	ldr	r2, [r4, r3]
  2b2e32:	2324      	movs	r3, #36
  2b2e34:	5cc3      	ldrb	r3, [r0, r3]
  2b2e36:	56d3      	ldrsb	r3, [r2, r3]
  2b2e38:	2b08      	cmp	r3, #8
  2b2e3a:	d000      	beq.n	2b2e3e <_ZN15ContactListener3AddEPK14b2ContactPoint+0x82e>
  2b2e3c:	e73c      	b.n	2b2cb8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x6a8>
  2b2e3e:	4b9b      	ldr	r3, [pc, #620]	(2b30ac <_ZN15ContactListener3AddEPK14b2ContactPoint+0xa9c>)
  2b2e40:	5cc3      	ldrb	r3, [r0, r3]
  2b2e42:	2b00      	cmp	r3, #0
  2b2e44:	d100      	bne.n	2b2e48 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x838>
  2b2e46:	e737      	b.n	2b2cb8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x6a8>
  2b2e48:	69ab      	ldr	r3, [r5, #24]
  2b2e4a:	2180      	movs	r1, #128
  2b2e4c:	0609      	lsls	r1, r1, #24
  2b2e4e:	185b      	adds	r3, r3, r1
  2b2e50:	a90e      	add	r1, sp, #56
  2b2e52:	69ea      	ldr	r2, [r5, #28]
  2b2e54:	604b      	str	r3, [r1, #4]
  2b2e56:	2300      	movs	r3, #0
  2b2e58:	608b      	str	r3, [r1, #8]
  2b2e5a:	9804      	ldr	r0, [sp, #16]
  2b2e5c:	920e      	str	r2, [sp, #56]
  2b2e5e:	f059 fc25 	bl	30c6ac <_ZN9Character10followWallERKN6glitch4core8vector3dIfEE>
  2b2e62:	e729      	b.n	2b2cb8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x6a8>
  2b2e64:	1c30      	adds	r0, r6, #0
  2b2e66:	1e43      	subs	r3, r0, #1
  2b2e68:	4198      	sbcs	r0, r3
  2b2e6a:	4681      	mov	r9, r0
  2b2e6c:	e71b      	b.n	2b2ca6 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x696>
  2b2e6e:	1c32      	adds	r2, r6, #0
  2b2e70:	1e53      	subs	r3, r2, #1
  2b2e72:	419a      	sbcs	r2, r3
  2b2e74:	4691      	mov	r9, r2
  2b2e76:	2a00      	cmp	r2, #0
  2b2e78:	d100      	bne.n	2b2e7c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x86c>
  2b2e7a:	e714      	b.n	2b2ca6 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x696>
  2b2e7c:	4b8a      	ldr	r3, [pc, #552]	(2b30a8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xa98>)
  2b2e7e:	58e2      	ldr	r2, [r4, r3]
  2b2e80:	2324      	movs	r3, #36
  2b2e82:	5cf3      	ldrb	r3, [r6, r3]
  2b2e84:	56d3      	ldrsb	r3, [r2, r3]
  2b2e86:	2b08      	cmp	r3, #8
  2b2e88:	d100      	bne.n	2b2e8c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x87c>
  2b2e8a:	e0f8      	b.n	2b307e <_ZN15ContactListener3AddEPK14b2ContactPoint+0xa6e>
  2b2e8c:	2201      	movs	r2, #1
  2b2e8e:	4691      	mov	r9, r2
  2b2e90:	e709      	b.n	2b2ca6 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x696>
  2b2e92:	9804      	ldr	r0, [sp, #16]
  2b2e94:	f7ea fcd4 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2b2e98:	2800      	cmp	r0, #0
  2b2e9a:	d100      	bne.n	2b2e9e <_ZN15ContactListener3AddEPK14b2ContactPoint+0x88e>
  2b2e9c:	e469      	b.n	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b2e9e:	e440      	b.n	2b2722 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x112>
  2b2ea0:	682b      	ldr	r3, [r5, #0]
  2b2ea2:	68df      	ldr	r7, [r3, #12]
  2b2ea4:	6c39      	ldr	r1, [r7, #64]
  2b2ea6:	6c7b      	ldr	r3, [r7, #68]
  2b2ea8:	1c08      	adds	r0, r1, #0
  2b2eaa:	469a      	mov	sl, r3
  2b2eac:	f7cc e96e 	blx	27f18c <_stack+0x1ff18c>
  2b2eb0:	4651      	mov	r1, sl
  2b2eb2:	4681      	mov	r9, r0
  2b2eb4:	4650      	mov	r0, sl
  2b2eb6:	f7cc e96a 	blx	27f18c <_stack+0x1ff18c>
  2b2eba:	1c01      	adds	r1, r0, #0
  2b2ebc:	4648      	mov	r0, r9
  2b2ebe:	f7cc e88e 	blx	27efdc <_stack+0x1fefdc>
  2b2ec2:	497b      	ldr	r1, [pc, #492]	(2b30b0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xaa0>)
  2b2ec4:	4682      	mov	sl, r0
  2b2ec6:	6f78      	ldr	r0, [r7, #116]
  2b2ec8:	f7cc e8f4 	blx	27f0b4 <_stack+0x1ff0b4>
  2b2ecc:	4651      	mov	r1, sl
  2b2ece:	f7cc e95e 	blx	27f18c <_stack+0x1ff18c>
  2b2ed2:	4978      	ldr	r1, [pc, #480]	(2b30b4 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xaa4>)
  2b2ed4:	f7cb ecb0 	blx	27e838 <_stack+0x1fe838>
  2b2ed8:	2800      	cmp	r0, #0
  2b2eda:	d100      	bne.n	2b2ede <_ZN15ContactListener3AddEPK14b2ContactPoint+0x8ce>
  2b2edc:	e75b      	b.n	2b2d96 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x786>
  2b2ede:	4b76      	ldr	r3, [pc, #472]	(2b30b8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xaa8>)
  2b2ee0:	2700      	movs	r7, #0
  2b2ee2:	58e2      	ldr	r2, [r4, r3]
  2b2ee4:	6a91      	ldr	r1, [r2, #40]
  2b2ee6:	3101      	adds	r1, #1
  2b2ee8:	d014      	beq.n	2b2f14 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x904>
  2b2eea:	4974      	ldr	r1, [pc, #464]	(2b30bc <_ZN15ContactListener3AddEPK14b2ContactPoint+0xaac>)
  2b2eec:	2701      	movs	r7, #1
  2b2eee:	5851      	ldr	r1, [r2, r1]
  2b2ef0:	3101      	adds	r1, #1
  2b2ef2:	d00f      	beq.n	2b2f14 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x904>
  2b2ef4:	4972      	ldr	r1, [pc, #456]	(2b30c0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xab0>)
  2b2ef6:	2702      	movs	r7, #2
  2b2ef8:	5851      	ldr	r1, [r2, r1]
  2b2efa:	3101      	adds	r1, #1
  2b2efc:	d00a      	beq.n	2b2f14 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x904>
  2b2efe:	4971      	ldr	r1, [pc, #452]	(2b30c4 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xab4>)
  2b2f00:	2703      	movs	r7, #3
  2b2f02:	5851      	ldr	r1, [r2, r1]
  2b2f04:	3101      	adds	r1, #1
  2b2f06:	d005      	beq.n	2b2f14 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x904>
  2b2f08:	496f      	ldr	r1, [pc, #444]	(2b30c8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xab8>)
  2b2f0a:	5852      	ldr	r2, [r2, r1]
  2b2f0c:	3201      	adds	r2, #1
  2b2f0e:	d000      	beq.n	2b2f12 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x902>
  2b2f10:	e741      	b.n	2b2d96 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x786>
  2b2f12:	2704      	movs	r7, #4
  2b2f14:	2299      	movs	r2, #153
  2b2f16:	0112      	lsls	r2, r2, #4
  2b2f18:	58e4      	ldr	r4, [r4, r3]
  2b2f1a:	437a      	muls	r2, r7
  2b2f1c:	686b      	ldr	r3, [r5, #4]
  2b2f1e:	18a0      	adds	r0, r4, r2
  2b2f20:	4682      	mov	sl, r0
  2b2f22:	5113      	str	r3, [r2, r4]
  2b2f24:	682b      	ldr	r3, [r5, #0]
  2b2f26:	6043      	str	r3, [r0, #4]
  2b2f28:	686b      	ldr	r3, [r5, #4]
  2b2f2a:	68db      	ldr	r3, [r3, #12]
  2b2f2c:	4699      	mov	r9, r3
  2b2f2e:	682b      	ldr	r3, [r5, #0]
  2b2f30:	4649      	mov	r1, r9
  2b2f32:	6848      	ldr	r0, [r1, #4]
  2b2f34:	68dd      	ldr	r5, [r3, #12]
  2b2f36:	6869      	ldr	r1, [r5, #4]
  2b2f38:	f7cb ecb4 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2f3c:	4963      	ldr	r1, [pc, #396]	(2b30cc <_ZN15ContactListener3AddEPK14b2ContactPoint+0xabc>)
  2b2f3e:	f7cc e926 	blx	27f18c <_stack+0x1ff18c>
  2b2f42:	464a      	mov	r2, r9
  2b2f44:	68a9      	ldr	r1, [r5, #8]
  2b2f46:	4683      	mov	fp, r0
  2b2f48:	6890      	ldr	r0, [r2, #8]
  2b2f4a:	f7cb ecac 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2f4e:	495f      	ldr	r1, [pc, #380]	(2b30cc <_ZN15ContactListener3AddEPK14b2ContactPoint+0xabc>)
  2b2f50:	f7cc e91c 	blx	27f18c <_stack+0x1ff18c>
  2b2f54:	2399      	movs	r3, #153
  2b2f56:	005b      	lsls	r3, r3, #1
  2b2f58:	437b      	muls	r3, r7
  2b2f5a:	6c2a      	ldr	r2, [r5, #64]
  2b2f5c:	3301      	adds	r3, #1
  2b2f5e:	00db      	lsls	r3, r3, #3
  2b2f60:	4699      	mov	r9, r3
  2b2f62:	18e3      	adds	r3, r4, r3
  2b2f64:	9303      	str	r3, [sp, #12]
  2b2f66:	6c6b      	ldr	r3, [r5, #68]
  2b2f68:	9903      	ldr	r1, [sp, #12]
  2b2f6a:	604b      	str	r3, [r1, #4]
  2b2f6c:	464b      	mov	r3, r9
  2b2f6e:	511a      	str	r2, [r3, r4]
  2b2f70:	4a57      	ldr	r2, [pc, #348]	(2b30d0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xac0>)
  2b2f72:	ab08      	add	r3, sp, #32
  2b2f74:	4659      	mov	r1, fp
  2b2f76:	6058      	str	r0, [r3, #4]
  2b2f78:	609a      	str	r2, [r3, #8]
  2b2f7a:	1c18      	adds	r0, r3, #0
  2b2f7c:	9108      	str	r1, [sp, #32]
  2b2f7e:	f7dc ff7b 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2b2f82:	464a      	mov	r2, r9
  2b2f84:	5911      	ldr	r1, [r2, r4]
  2b2f86:	9b03      	ldr	r3, [sp, #12]
  2b2f88:	4683      	mov	fp, r0
  2b2f8a:	1c08      	adds	r0, r1, #0
  2b2f8c:	685d      	ldr	r5, [r3, #4]
  2b2f8e:	f7cc e8fe 	blx	27f18c <_stack+0x1ff18c>
  2b2f92:	1c29      	adds	r1, r5, #0
  2b2f94:	4681      	mov	r9, r0
  2b2f96:	1c28      	adds	r0, r5, #0
  2b2f98:	f7cc e8f8 	blx	27f18c <_stack+0x1ff18c>
  2b2f9c:	1c01      	adds	r1, r0, #0
  2b2f9e:	4648      	mov	r0, r9
  2b2fa0:	f7cc e81c 	blx	27efdc <_stack+0x1fefdc>
  2b2fa4:	f7cb eb88 	blx	27e6b8 <_stack+0x1fe6b8>
  2b2fa8:	465a      	mov	r2, fp
  2b2faa:	6851      	ldr	r1, [r2, #4]
  2b2fac:	1c05      	adds	r5, r0, #0
  2b2fae:	f7cc e8ee 	blx	27f18c <_stack+0x1ff18c>
  2b2fb2:	465b      	mov	r3, fp
  2b2fb4:	6899      	ldr	r1, [r3, #8]
  2b2fb6:	4681      	mov	r9, r0
  2b2fb8:	1c28      	adds	r0, r5, #0
  2b2fba:	f7cc e8e8 	blx	27f18c <_stack+0x1ff18c>
  2b2fbe:	00fb      	lsls	r3, r7, #3
  2b2fc0:	9003      	str	r0, [sp, #12]
  2b2fc2:	465a      	mov	r2, fp
  2b2fc4:	19df      	adds	r7, r3, r7
  2b2fc6:	6811      	ldr	r1, [r2, #0]
  2b2fc8:	013b      	lsls	r3, r7, #4
  2b2fca:	1c28      	adds	r0, r5, #0
  2b2fcc:	18ff      	adds	r7, r7, r3
  2b2fce:	f7cc e8de 	blx	27f18c <_stack+0x1ff18c>
  2b2fd2:	3701      	adds	r7, #1
  2b2fd4:	013f      	lsls	r7, r7, #4
  2b2fd6:	5138      	str	r0, [r7, r4]
  2b2fd8:	464b      	mov	r3, r9
  2b2fda:	19e4      	adds	r4, r4, r7
  2b2fdc:	6063      	str	r3, [r4, #4]
  2b2fde:	9803      	ldr	r0, [sp, #12]
  2b2fe0:	4657      	mov	r7, sl
  2b2fe2:	4641      	mov	r1, r8
  2b2fe4:	61b8      	str	r0, [r7, #24]
  2b2fe6:	698b      	ldr	r3, [r1, #24]
  2b2fe8:	4650      	mov	r0, sl
  2b2fea:	62bb      	str	r3, [r7, #40]
  2b2fec:	4b39      	ldr	r3, [pc, #228]	(2b30d4 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xac4>)
  2b2fee:	1c1a      	adds	r2, r3, #0
  2b2ff0:	23fa      	movs	r3, #250
  2b2ff2:	4452      	add	r2, sl
  2b2ff4:	00db      	lsls	r3, r3, #3
  2b2ff6:	6013      	str	r3, [r2, #0]
  2b2ff8:	f7f3 fbb0 	bl	2a675c <_ZN16DestructibleInfo3HitEv>
  2b2ffc:	e6cb      	b.n	2b2d96 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x786>
  2b2ffe:	4b36      	ldr	r3, [pc, #216]	(2b30d8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xac8>)
  2b3000:	1c30      	adds	r0, r6, #0
  2b3002:	58e3      	ldr	r3, [r4, r3]
  2b3004:	681b      	ldr	r3, [r3, #0]
  2b3006:	4699      	mov	r9, r3
  2b3008:	f7eb faba 	bl	29e580 <_ZN17GameObjectManager5isCopEP11LevelObject>
  2b300c:	2800      	cmp	r0, #0
  2b300e:	d008      	beq.n	2b3022 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xa12>
  2b3010:	464f      	mov	r7, r9
  2b3012:	683b      	ldr	r3, [r7, #0]
  2b3014:	4648      	mov	r0, r9
  2b3016:	6c5b      	ldr	r3, [r3, #68]
  2b3018:	4798      	blx	r3
  2b301a:	9904      	ldr	r1, [sp, #16]
  2b301c:	4288      	cmp	r0, r1
  2b301e:	d100      	bne.n	2b3022 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xa12>
  2b3020:	e5fe      	b.n	2b2c20 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x610>
  2b3022:	9804      	ldr	r0, [sp, #16]
  2b3024:	f7eb faac 	bl	29e580 <_ZN17GameObjectManager5isCopEP11LevelObject>
  2b3028:	2800      	cmp	r0, #0
  2b302a:	d000      	beq.n	2b302e <_ZN15ContactListener3AddEPK14b2ContactPoint+0xa1e>
  2b302c:	e120      	b.n	2b3270 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc60>
  2b302e:	23a0      	movs	r3, #160
  2b3030:	009f      	lsls	r7, r3, #2
  2b3032:	59f3      	ldr	r3, [r6, r7]
  2b3034:	46bb      	mov	fp, r7
  2b3036:	2b00      	cmp	r3, #0
  2b3038:	d008      	beq.n	2b304c <_ZN15ContactListener3AddEPK14b2ContactPoint+0xa3c>
  2b303a:	464f      	mov	r7, r9
  2b303c:	683b      	ldr	r3, [r7, #0]
  2b303e:	4648      	mov	r0, r9
  2b3040:	6c5b      	ldr	r3, [r3, #68]
  2b3042:	4798      	blx	r3
  2b3044:	9904      	ldr	r1, [sp, #16]
  2b3046:	4288      	cmp	r0, r1
  2b3048:	d100      	bne.n	2b304c <_ZN15ContactListener3AddEPK14b2ContactPoint+0xa3c>
  2b304a:	e11f      	b.n	2b328c <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc7c>
  2b304c:	9a04      	ldr	r2, [sp, #16]
  2b304e:	20a0      	movs	r0, #160
  2b3050:	0081      	lsls	r1, r0, #2
  2b3052:	5853      	ldr	r3, [r2, r1]
  2b3054:	468b      	mov	fp, r1
  2b3056:	2b00      	cmp	r3, #0
  2b3058:	d100      	bne.n	2b305c <_ZN15ContactListener3AddEPK14b2ContactPoint+0xa4c>
  2b305a:	e5e1      	b.n	2b2c20 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x610>
  2b305c:	464f      	mov	r7, r9
  2b305e:	683b      	ldr	r3, [r7, #0]
  2b3060:	4648      	mov	r0, r9
  2b3062:	6c5b      	ldr	r3, [r3, #68]
  2b3064:	4798      	blx	r3
  2b3066:	42b0      	cmp	r0, r6
  2b3068:	d000      	beq.n	2b306c <_ZN15ContactListener3AddEPK14b2ContactPoint+0xa5c>
  2b306a:	e5d9      	b.n	2b2c20 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x610>
  2b306c:	9804      	ldr	r0, [sp, #16]
  2b306e:	4659      	mov	r1, fp
  2b3070:	5842      	ldr	r2, [r0, r1]
  2b3072:	4b1a      	ldr	r3, [pc, #104]	(2b30dc <_ZN15ContactListener3AddEPK14b2ContactPoint+0xacc>)
  2b3074:	2140      	movs	r1, #64
  2b3076:	58d0      	ldr	r0, [r2, r3]
  2b3078:	4301      	orrs	r1, r0
  2b307a:	50d1      	str	r1, [r2, r3]
  2b307c:	e5d0      	b.n	2b2c20 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x610>
  2b307e:	4b0b      	ldr	r3, [pc, #44]	(2b30ac <_ZN15ContactListener3AddEPK14b2ContactPoint+0xa9c>)
  2b3080:	5cf3      	ldrb	r3, [r6, r3]
  2b3082:	2b00      	cmp	r3, #0
  2b3084:	d100      	bne.n	2b3088 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xa78>
  2b3086:	e701      	b.n	2b2e8c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x87c>
  2b3088:	69ab      	ldr	r3, [r5, #24]
  2b308a:	2080      	movs	r0, #128
  2b308c:	0600      	lsls	r0, r0, #24
  2b308e:	a911      	add	r1, sp, #68
  2b3090:	69ea      	ldr	r2, [r5, #28]
  2b3092:	181b      	adds	r3, r3, r0
  2b3094:	604b      	str	r3, [r1, #4]
  2b3096:	2300      	movs	r3, #0
  2b3098:	608b      	str	r3, [r1, #8]
  2b309a:	1c30      	adds	r0, r6, #0
  2b309c:	9211      	str	r2, [sp, #68]
  2b309e:	f059 fb05 	bl	30c6ac <_ZN9Character10followWallERKN6glitch4core8vector3dIfEE>
  2b30a2:	2101      	movs	r1, #1
  2b30a4:	4689      	mov	r9, r1
  2b30a6:	e5fe      	b.n	2b2ca6 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x696>
  2b30a8:	000005a4 	.word	0x000005a4
  2b30ac:	00000452 	.word	0x00000452
  2b30b0:	447a0000 	.word	0x447a0000
  2b30b4:	41f6e9df 	.word	0x41f6e9df
  2b30b8:	00000800 	.word	0x00000800
  2b30bc:	000009b8 	.word	0x000009b8
  2b30c0:	00001348 	.word	0x00001348
  2b30c4:	00001cd8 	.word	0x00001cd8
  2b30c8:	00002668 	.word	0x00002668
  2b30cc:	42c80000 	.word	0x42c80000
  2b30d0:	42480000 	.word	0x42480000
  2b30d4:	0000098c 	.word	0x0000098c
  2b30d8:	00002844 	.word	0x00002844
  2b30dc:	00000584 	.word	0x00000584
  2b30e0:	686b      	ldr	r3, [r5, #4]
  2b30e2:	68df      	ldr	r7, [r3, #12]
  2b30e4:	6c79      	ldr	r1, [r7, #68]
  2b30e6:	4689      	mov	r9, r1
  2b30e8:	6c39      	ldr	r1, [r7, #64]
  2b30ea:	1c08      	adds	r0, r1, #0
  2b30ec:	f7cc e84e 	blx	27f18c <_stack+0x1ff18c>
  2b30f0:	4649      	mov	r1, r9
  2b30f2:	4683      	mov	fp, r0
  2b30f4:	4648      	mov	r0, r9
  2b30f6:	f7cc e84a 	blx	27f18c <_stack+0x1ff18c>
  2b30fa:	1c01      	adds	r1, r0, #0
  2b30fc:	4658      	mov	r0, fp
  2b30fe:	f7cb ef6e 	blx	27efdc <_stack+0x1fefdc>
  2b3102:	4964      	ldr	r1, [pc, #400]	(2b3294 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc84>)
  2b3104:	4681      	mov	r9, r0
  2b3106:	6f78      	ldr	r0, [r7, #116]
  2b3108:	f7cb efd4 	blx	27f0b4 <_stack+0x1ff0b4>
  2b310c:	4649      	mov	r1, r9
  2b310e:	f7cc e83e 	blx	27f18c <_stack+0x1ff18c>
  2b3112:	4961      	ldr	r1, [pc, #388]	(2b3298 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc88>)
  2b3114:	f7cb eb90 	blx	27e838 <_stack+0x1fe838>
  2b3118:	2800      	cmp	r0, #0
  2b311a:	d100      	bne.n	2b311e <_ZN15ContactListener3AddEPK14b2ContactPoint+0xb0e>
  2b311c:	e616      	b.n	2b2d4c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x73c>
  2b311e:	4b5f      	ldr	r3, [pc, #380]	(2b329c <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc8c>)
  2b3120:	2700      	movs	r7, #0
  2b3122:	58e2      	ldr	r2, [r4, r3]
  2b3124:	6a91      	ldr	r1, [r2, #40]
  2b3126:	3101      	adds	r1, #1
  2b3128:	d014      	beq.n	2b3154 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xb44>
  2b312a:	495d      	ldr	r1, [pc, #372]	(2b32a0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc90>)
  2b312c:	2701      	movs	r7, #1
  2b312e:	5851      	ldr	r1, [r2, r1]
  2b3130:	3101      	adds	r1, #1
  2b3132:	d00f      	beq.n	2b3154 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xb44>
  2b3134:	495b      	ldr	r1, [pc, #364]	(2b32a4 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc94>)
  2b3136:	2702      	movs	r7, #2
  2b3138:	5851      	ldr	r1, [r2, r1]
  2b313a:	3101      	adds	r1, #1
  2b313c:	d00a      	beq.n	2b3154 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xb44>
  2b313e:	495a      	ldr	r1, [pc, #360]	(2b32a8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc98>)
  2b3140:	2703      	movs	r7, #3
  2b3142:	5851      	ldr	r1, [r2, r1]
  2b3144:	3101      	adds	r1, #1
  2b3146:	d005      	beq.n	2b3154 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xb44>
  2b3148:	4958      	ldr	r1, [pc, #352]	(2b32ac <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc9c>)
  2b314a:	5852      	ldr	r2, [r2, r1]
  2b314c:	3201      	adds	r2, #1
  2b314e:	d000      	beq.n	2b3152 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xb42>
  2b3150:	e5fc      	b.n	2b2d4c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x73c>
  2b3152:	2704      	movs	r7, #4
  2b3154:	58e3      	ldr	r3, [r4, r3]
  2b3156:	2299      	movs	r2, #153
  2b3158:	0112      	lsls	r2, r2, #4
  2b315a:	4699      	mov	r9, r3
  2b315c:	437a      	muls	r2, r7
  2b315e:	682b      	ldr	r3, [r5, #0]
  2b3160:	4648      	mov	r0, r9
  2b3162:	4693      	mov	fp, r2
  2b3164:	5013      	str	r3, [r2, r0]
  2b3166:	686b      	ldr	r3, [r5, #4]
  2b3168:	44cb      	add	fp, r9
  2b316a:	4659      	mov	r1, fp
  2b316c:	604b      	str	r3, [r1, #4]
  2b316e:	682b      	ldr	r3, [r5, #0]
  2b3170:	68db      	ldr	r3, [r3, #12]
  2b3172:	9304      	str	r3, [sp, #16]
  2b3174:	686b      	ldr	r3, [r5, #4]
  2b3176:	9a04      	ldr	r2, [sp, #16]
  2b3178:	68db      	ldr	r3, [r3, #12]
  2b317a:	9303      	str	r3, [sp, #12]
  2b317c:	6859      	ldr	r1, [r3, #4]
  2b317e:	6850      	ldr	r0, [r2, #4]
  2b3180:	f7cb eb90 	blx	27e8a4 <_stack+0x1fe8a4>
  2b3184:	494a      	ldr	r1, [pc, #296]	(2b32b0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xca0>)
  2b3186:	f7cc e802 	blx	27f18c <_stack+0x1ff18c>
  2b318a:	9b04      	ldr	r3, [sp, #16]
  2b318c:	9a03      	ldr	r2, [sp, #12]
  2b318e:	9007      	str	r0, [sp, #28]
  2b3190:	6898      	ldr	r0, [r3, #8]
  2b3192:	6891      	ldr	r1, [r2, #8]
  2b3194:	f7cb eb86 	blx	27e8a4 <_stack+0x1fe8a4>
  2b3198:	4945      	ldr	r1, [pc, #276]	(2b32b0 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xca0>)
  2b319a:	f7cb eff8 	blx	27f18c <_stack+0x1ff18c>
  2b319e:	2199      	movs	r1, #153
  2b31a0:	0049      	lsls	r1, r1, #1
  2b31a2:	4379      	muls	r1, r7
  2b31a4:	1c03      	adds	r3, r0, #0
  2b31a6:	9803      	ldr	r0, [sp, #12]
  2b31a8:	3101      	adds	r1, #1
  2b31aa:	00c9      	lsls	r1, r1, #3
  2b31ac:	6c02      	ldr	r2, [r0, #64]
  2b31ae:	9803      	ldr	r0, [sp, #12]
  2b31b0:	9105      	str	r1, [sp, #20]
  2b31b2:	4449      	add	r1, r9
  2b31b4:	9106      	str	r1, [sp, #24]
  2b31b6:	6c41      	ldr	r1, [r0, #68]
  2b31b8:	9806      	ldr	r0, [sp, #24]
  2b31ba:	6041      	str	r1, [r0, #4]
  2b31bc:	9905      	ldr	r1, [sp, #20]
  2b31be:	4648      	mov	r0, r9
  2b31c0:	500a      	str	r2, [r1, r0]
  2b31c2:	a80b      	add	r0, sp, #44
  2b31c4:	9907      	ldr	r1, [sp, #28]
  2b31c6:	6043      	str	r3, [r0, #4]
  2b31c8:	4b3a      	ldr	r3, [pc, #232]	(2b32b4 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xca4>)
  2b31ca:	910b      	str	r1, [sp, #44]
  2b31cc:	6083      	str	r3, [r0, #8]
  2b31ce:	f7dc fe53 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2b31d2:	9a05      	ldr	r2, [sp, #20]
  2b31d4:	9004      	str	r0, [sp, #16]
  2b31d6:	9806      	ldr	r0, [sp, #24]
  2b31d8:	464b      	mov	r3, r9
  2b31da:	58d1      	ldr	r1, [r2, r3]
  2b31dc:	6840      	ldr	r0, [r0, #4]
  2b31de:	9003      	str	r0, [sp, #12]
  2b31e0:	1c08      	adds	r0, r1, #0
  2b31e2:	f7cb efd4 	blx	27f18c <_stack+0x1ff18c>
  2b31e6:	9005      	str	r0, [sp, #20]
  2b31e8:	9803      	ldr	r0, [sp, #12]
  2b31ea:	1c01      	adds	r1, r0, #0
  2b31ec:	f7cb efce 	blx	27f18c <_stack+0x1ff18c>
  2b31f0:	1c01      	adds	r1, r0, #0
  2b31f2:	9805      	ldr	r0, [sp, #20]
  2b31f4:	f7cb eef2 	blx	27efdc <_stack+0x1fefdc>
  2b31f8:	f7cb ea5e 	blx	27e6b8 <_stack+0x1fe6b8>
  2b31fc:	9a04      	ldr	r2, [sp, #16]
  2b31fe:	9003      	str	r0, [sp, #12]
  2b3200:	6851      	ldr	r1, [r2, #4]
  2b3202:	f7cb efc4 	blx	27f18c <_stack+0x1ff18c>
  2b3206:	9b04      	ldr	r3, [sp, #16]
  2b3208:	9005      	str	r0, [sp, #20]
  2b320a:	9803      	ldr	r0, [sp, #12]
  2b320c:	6899      	ldr	r1, [r3, #8]
  2b320e:	f7cb efbe 	blx	27f18c <_stack+0x1ff18c>
  2b3212:	9a04      	ldr	r2, [sp, #16]
  2b3214:	00fb      	lsls	r3, r7, #3
  2b3216:	9006      	str	r0, [sp, #24]
  2b3218:	19df      	adds	r7, r3, r7
  2b321a:	9803      	ldr	r0, [sp, #12]
  2b321c:	6811      	ldr	r1, [r2, #0]
  2b321e:	013b      	lsls	r3, r7, #4
  2b3220:	18ff      	adds	r7, r7, r3
  2b3222:	f7cb efb4 	blx	27f18c <_stack+0x1ff18c>
  2b3226:	3701      	adds	r7, #1
  2b3228:	464b      	mov	r3, r9
  2b322a:	013f      	lsls	r7, r7, #4
  2b322c:	50f8      	str	r0, [r7, r3]
  2b322e:	9805      	ldr	r0, [sp, #20]
  2b3230:	444f      	add	r7, r9
  2b3232:	4659      	mov	r1, fp
  2b3234:	6078      	str	r0, [r7, #4]
  2b3236:	9a06      	ldr	r2, [sp, #24]
  2b3238:	4657      	mov	r7, sl
  2b323a:	481f      	ldr	r0, [pc, #124]	(2b32b8 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xca8>)
  2b323c:	618a      	str	r2, [r1, #24]
  2b323e:	69bb      	ldr	r3, [r7, #24]
  2b3240:	1c02      	adds	r2, r0, #0
  2b3242:	445a      	add	r2, fp
  2b3244:	628b      	str	r3, [r1, #40]
  2b3246:	23fa      	movs	r3, #250
  2b3248:	00db      	lsls	r3, r3, #3
  2b324a:	6013      	str	r3, [r2, #0]
  2b324c:	4658      	mov	r0, fp
  2b324e:	f7f3 fa85 	bl	2a675c <_ZN16DestructibleInfo3HitEv>
  2b3252:	e57b      	b.n	2b2d4c <_ZN15ContactListener3AddEPK14b2ContactPoint+0x73c>
  2b3254:	1c30      	adds	r0, r6, #0
  2b3256:	f7ea faf3 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2b325a:	2800      	cmp	r0, #0
  2b325c:	d101      	bne.n	2b3262 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc52>
  2b325e:	f7ff fa88 	bl	2b2772 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x162>
  2b3262:	f7ff fbd6 	bl	2b2a12 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x402>
  2b3266:	2301      	movs	r3, #1
  2b3268:	425f      	negs	r7, r3
  2b326a:	46b9      	mov	r9, r7
  2b326c:	2300      	movs	r3, #0
  2b326e:	e4c2      	b.n	2b2bf6 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x5e6>
  2b3270:	464a      	mov	r2, r9
  2b3272:	6813      	ldr	r3, [r2, #0]
  2b3274:	4648      	mov	r0, r9
  2b3276:	6c5b      	ldr	r3, [r3, #68]
  2b3278:	4798      	blx	r3
  2b327a:	42b0      	cmp	r0, r6
  2b327c:	d000      	beq.n	2b3280 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xc70>
  2b327e:	e6d6      	b.n	2b302e <_ZN15ContactListener3AddEPK14b2ContactPoint+0xa1e>
  2b3280:	e4ce      	b.n	2b2c20 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x610>
  2b3282:	2201      	movs	r2, #1
  2b3284:	4253      	negs	r3, r2
  2b3286:	469b      	mov	fp, r3
  2b3288:	2300      	movs	r3, #0
  2b328a:	e503      	b.n	2b2c94 <_ZN15ContactListener3AddEPK14b2ContactPoint+0x684>
  2b328c:	465b      	mov	r3, fp
  2b328e:	58f2      	ldr	r2, [r6, r3]
  2b3290:	e6ef      	b.n	2b3072 <_ZN15ContactListener3AddEPK14b2ContactPoint+0xa62>
  2b3292:	46c0      	nop			(mov r8, r8)
  2b3294:	447a0000 	.word	0x447a0000
  2b3298:	41f6e9df 	.word	0x41f6e9df
  2b329c:	00000800 	.word	0x00000800
  2b32a0:	000009b8 	.word	0x000009b8
  2b32a4:	00001348 	.word	0x00001348
  2b32a8:	00001cd8 	.word	0x00001cd8
  2b32ac:	00002668 	.word	0x00002668
  2b32b0:	42c80000 	.word	0x42c80000
  2b32b4:	42480000 	.word	0x42480000
  2b32b8:	0000098c 	.word	0x0000098c
