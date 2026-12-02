/* _ZN5Trail19CreateMeshSceneNodeEv
 * Trail::CreateMeshSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56323
 * Address: 0x002e2539  Size: 0x490
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail
 * Source file candidate: Trail.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56323
 * Status: analysis listing
 */

002e2538 <_ZN5Trail19CreateMeshSceneNodeEv>:
  2e2538:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e253a:	465f      	mov	r7, fp
  2e253c:	4656      	mov	r6, sl
  2e253e:	464d      	mov	r5, r9
  2e2540:	4644      	mov	r4, r8
  2e2542:	b4f0      	push	{r4, r5, r6, r7}
  2e2544:	b0a9      	sub	sp, #164
  2e2546:	466a      	mov	r2, sp
  2e2548:	329c      	adds	r2, #156
  2e254a:	496c      	ldr	r1, [pc, #432]	(2e26fc <_ZN5Trail19CreateMeshSceneNodeEv+0x1c4>)
  2e254c:	1c04      	adds	r4, r0, #0
  2e254e:	1c10      	adds	r0, r2, #0
  2e2550:	9205      	str	r2, [sp, #20]
  2e2552:	f148 fdf5 	bl	42b140 <_ZN6glitch5video14CVertexStreams8allocateEj>
  2e2556:	f79f ff61 	bl	28241c <_Z14GetVideoDriverv>
  2e255a:	2300      	movs	r3, #0
  2e255c:	6802      	ldr	r2, [r0, #0]
  2e255e:	9300      	str	r3, [sp, #0]
  2e2560:	9301      	str	r3, [sp, #4]
  2e2562:	2301      	movs	r3, #1
  2e2564:	9302      	str	r3, [sp, #8]
  2e2566:	1c01      	adds	r1, r0, #0
  2e2568:	6d95      	ldr	r5, [r2, #88]
  2e256a:	a826      	add	r0, sp, #152
  2e256c:	2200      	movs	r2, #0
  2e256e:	4f64      	ldr	r7, [pc, #400]	(2e2700 <_ZN5Trail19CreateMeshSceneNodeEv+0x1c8>)
  2e2570:	47a8      	blx	r5
  2e2572:	9b26      	ldr	r3, [sp, #152]
  2e2574:	447f      	add	r7, pc
  2e2576:	2b00      	cmp	r3, #0
  2e2578:	d002      	beq.n	2e2580 <_ZN5Trail19CreateMeshSceneNodeEv+0x48>
  2e257a:	685a      	ldr	r2, [r3, #4]
  2e257c:	3201      	adds	r2, #1
  2e257e:	605a      	str	r2, [r3, #4]
  2e2580:	6ce0      	ldr	r0, [r4, #76]
  2e2582:	64e3      	str	r3, [r4, #76]
  2e2584:	2800      	cmp	r0, #0
  2e2586:	d001      	beq.n	2e258c <_ZN5Trail19CreateMeshSceneNodeEv+0x54>
  2e2588:	f79f fdb0 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e258c:	9826      	ldr	r0, [sp, #152]
  2e258e:	2800      	cmp	r0, #0
  2e2590:	d001      	beq.n	2e2596 <_ZN5Trail19CreateMeshSceneNodeEv+0x5e>
  2e2592:	f79f fdab 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e2596:	6ce3      	ldr	r3, [r4, #76]
  2e2598:	9827      	ldr	r0, [sp, #156]
  2e259a:	9313      	str	r3, [sp, #76]
  2e259c:	2b00      	cmp	r3, #0
  2e259e:	d002      	beq.n	2e25a6 <_ZN5Trail19CreateMeshSceneNodeEv+0x6e>
  2e25a0:	685a      	ldr	r2, [r3, #4]
  2e25a2:	3201      	adds	r2, #1
  2e25a4:	605a      	str	r2, [r3, #4]
  2e25a6:	aa13      	add	r2, sp, #76
  2e25a8:	2300      	movs	r3, #0
  2e25aa:	6053      	str	r3, [r2, #4]
  2e25ac:	2306      	movs	r3, #6
  2e25ae:	6093      	str	r3, [r2, #8]
  2e25b0:	2303      	movs	r3, #3
  2e25b2:	1c01      	adds	r1, r0, #0
  2e25b4:	8193      	strh	r3, [r2, #12]
  2e25b6:	2324      	movs	r3, #36
  2e25b8:	81d3      	strh	r3, [r2, #14]
  2e25ba:	3114      	adds	r1, #20
  2e25bc:	f7ff fc48 	bl	2e1e50 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.2>
  2e25c0:	9813      	ldr	r0, [sp, #76]
  2e25c2:	2800      	cmp	r0, #0
  2e25c4:	d001      	beq.n	2e25ca <_ZN5Trail19CreateMeshSceneNodeEv+0x92>
  2e25c6:	f79f fd91 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e25ca:	6ce3      	ldr	r3, [r4, #76]
  2e25cc:	9827      	ldr	r0, [sp, #156]
  2e25ce:	930f      	str	r3, [sp, #60]
  2e25d0:	2b00      	cmp	r3, #0
  2e25d2:	d002      	beq.n	2e25da <_ZN5Trail19CreateMeshSceneNodeEv+0xa2>
  2e25d4:	685a      	ldr	r2, [r3, #4]
  2e25d6:	3201      	adds	r2, #1
  2e25d8:	605a      	str	r2, [r3, #4]
  2e25da:	aa0f      	add	r2, sp, #60
  2e25dc:	231c      	movs	r3, #28
  2e25de:	6053      	str	r3, [r2, #4]
  2e25e0:	2306      	movs	r3, #6
  2e25e2:	6093      	str	r3, [r2, #8]
  2e25e4:	2302      	movs	r3, #2
  2e25e6:	1c01      	adds	r1, r0, #0
  2e25e8:	8193      	strh	r3, [r2, #12]
  2e25ea:	2324      	movs	r3, #36
  2e25ec:	81d3      	strh	r3, [r2, #14]
  2e25ee:	3124      	adds	r1, #36
  2e25f0:	f7ff fc2e 	bl	2e1e50 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.2>
  2e25f4:	980f      	ldr	r0, [sp, #60]
  2e25f6:	2800      	cmp	r0, #0
  2e25f8:	d001      	beq.n	2e25fe <_ZN5Trail19CreateMeshSceneNodeEv+0xc6>
  2e25fa:	f79f fd77 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e25fe:	6ce3      	ldr	r3, [r4, #76]
  2e2600:	9827      	ldr	r0, [sp, #156]
  2e2602:	930b      	str	r3, [sp, #44]
  2e2604:	2b00      	cmp	r3, #0
  2e2606:	d002      	beq.n	2e260e <_ZN5Trail19CreateMeshSceneNodeEv+0xd6>
  2e2608:	685a      	ldr	r2, [r3, #4]
  2e260a:	3201      	adds	r2, #1
  2e260c:	605a      	str	r2, [r3, #4]
  2e260e:	aa0b      	add	r2, sp, #44
  2e2610:	2318      	movs	r3, #24
  2e2612:	6053      	str	r3, [r2, #4]
  2e2614:	2301      	movs	r3, #1
  2e2616:	6093      	str	r3, [r2, #8]
  2e2618:	2304      	movs	r3, #4
  2e261a:	1c01      	adds	r1, r0, #0
  2e261c:	8193      	strh	r3, [r2, #12]
  2e261e:	2324      	movs	r3, #36
  2e2620:	81d3      	strh	r3, [r2, #14]
  2e2622:	3134      	adds	r1, #52
  2e2624:	f7ff fc14 	bl	2e1e50 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.2>
  2e2628:	980b      	ldr	r0, [sp, #44]
  2e262a:	2800      	cmp	r0, #0
  2e262c:	d001      	beq.n	2e2632 <_ZN5Trail19CreateMeshSceneNodeEv+0xfa>
  2e262e:	f79f fd5d 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e2632:	69e2      	ldr	r2, [r4, #28]
  2e2634:	9b27      	ldr	r3, [sp, #156]
  2e2636:	609a      	str	r2, [r3, #8]
  2e2638:	69e3      	ldr	r3, [r4, #28]
  2e263a:	226b      	movs	r2, #107
  2e263c:	00d8      	lsls	r0, r3, #3
  2e263e:	18c3      	adds	r3, r0, r3
  2e2640:	0098      	lsls	r0, r3, #2
  2e2642:	4b30      	ldr	r3, [pc, #192]	(2e2704 <_ZN5Trail19CreateMeshSceneNodeEv+0x1cc>)
  2e2644:	18f9      	adds	r1, r7, r3
  2e2646:	469a      	mov	sl, r3
  2e2648:	2302      	movs	r3, #2
  2e264a:	f79e ff69 	bl	281520 <_Z11CustomAllocjPKcii>
  2e264e:	69e3      	ldr	r3, [r4, #28]
  2e2650:	1c02      	adds	r2, r0, #0
  2e2652:	6ce0      	ldr	r0, [r4, #76]
  2e2654:	00d9      	lsls	r1, r3, #3
  2e2656:	18c9      	adds	r1, r1, r3
  2e2658:	0089      	lsls	r1, r1, #2
  2e265a:	2301      	movs	r3, #1
  2e265c:	f149 f844 	bl	42b6e8 <_ZN6glitch5video7IBuffer5resetEjPvb>
  2e2660:	6ce0      	ldr	r0, [r4, #76]
  2e2662:	901f      	str	r0, [sp, #124]
  2e2664:	2800      	cmp	r0, #0
  2e2666:	d003      	beq.n	2e2670 <_ZN5Trail19CreateMeshSceneNodeEv+0x138>
  2e2668:	6843      	ldr	r3, [r0, #4]
  2e266a:	3301      	adds	r3, #1
  2e266c:	6043      	str	r3, [r0, #4]
  2e266e:	6ce0      	ldr	r0, [r4, #76]
  2e2670:	2104      	movs	r1, #4
  2e2672:	f148 ff5d 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2e2676:	ad1f      	add	r5, sp, #124
  2e2678:	6068      	str	r0, [r5, #4]
  2e267a:	69e3      	ldr	r3, [r4, #28]
  2e267c:	2100      	movs	r1, #0
  2e267e:	00da      	lsls	r2, r3, #3
  2e2680:	18d2      	adds	r2, r2, r3
  2e2682:	0092      	lsls	r2, r2, #2
  2e2684:	f79c e968 	blx	27e958 <_stack+0x1fe958>
  2e2688:	1c28      	adds	r0, r5, #0
  2e268a:	f7ff fbff 	bl	2e1e8c <_ZN6glitch5video15SMapBufferWriteD1Ev>
  2e268e:	6ce0      	ldr	r0, [r4, #76]
  2e2690:	7d83      	ldrb	r3, [r0, #22]
  2e2692:	071a      	lsls	r2, r3, #28
  2e2694:	d400      	bmi.n	2e2698 <_ZN5Trail19CreateMeshSceneNodeEv+0x160>
  2e2696:	e168      	b.n	2e296a <_ZN5Trail19CreateMeshSceneNodeEv+0x432>
  2e2698:	079a      	lsls	r2, r3, #30
  2e269a:	d500      	bpl.n	2e269e <_ZN5Trail19CreateMeshSceneNodeEv+0x166>
  2e269c:	e165      	b.n	2e296a <_ZN5Trail19CreateMeshSceneNodeEv+0x432>
  2e269e:	f79f febd 	bl	28241c <_Z14GetVideoDriverv>
  2e26a2:	2300      	movs	r3, #0
  2e26a4:	6802      	ldr	r2, [r0, #0]
  2e26a6:	9300      	str	r3, [sp, #0]
  2e26a8:	9301      	str	r3, [sp, #4]
  2e26aa:	2301      	movs	r3, #1
  2e26ac:	9302      	str	r3, [sp, #8]
  2e26ae:	1c01      	adds	r1, r0, #0
  2e26b0:	6d96      	ldr	r6, [r2, #88]
  2e26b2:	1c28      	adds	r0, r5, #0
  2e26b4:	2201      	movs	r2, #1
  2e26b6:	47b0      	blx	r6
  2e26b8:	6a25      	ldr	r5, [r4, #32]
  2e26ba:	4653      	mov	r3, sl
  2e26bc:	18f9      	adds	r1, r7, r3
  2e26be:	006d      	lsls	r5, r5, #1
  2e26c0:	227d      	movs	r2, #125
  2e26c2:	2302      	movs	r3, #2
  2e26c4:	1c28      	adds	r0, r5, #0
  2e26c6:	f79e ff2b 	bl	281520 <_Z11CustomAllocjPKcii>
  2e26ca:	1c29      	adds	r1, r5, #0
  2e26cc:	1c02      	adds	r2, r0, #0
  2e26ce:	2301      	movs	r3, #1
  2e26d0:	981f      	ldr	r0, [sp, #124]
  2e26d2:	f149 f809 	bl	42b6e8 <_ZN6glitch5video7IBuffer5resetEjPvb>
  2e26d6:	981f      	ldr	r0, [sp, #124]
  2e26d8:	901d      	str	r0, [sp, #116]
  2e26da:	2800      	cmp	r0, #0
  2e26dc:	d003      	beq.n	2e26e6 <_ZN5Trail19CreateMeshSceneNodeEv+0x1ae>
  2e26de:	6843      	ldr	r3, [r0, #4]
  2e26e0:	3301      	adds	r3, #1
  2e26e2:	6043      	str	r3, [r0, #4]
  2e26e4:	981f      	ldr	r0, [sp, #124]
  2e26e6:	2104      	movs	r1, #4
  2e26e8:	f148 ff22 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2e26ec:	ae1d      	add	r6, sp, #116
  2e26ee:	6070      	str	r0, [r6, #4]
  2e26f0:	6923      	ldr	r3, [r4, #16]
  2e26f2:	2b01      	cmp	r3, #1
  2e26f4:	d91b      	bls.n	2e272e <_ZN5Trail19CreateMeshSceneNodeEv+0x1f6>
  2e26f6:	2300      	movs	r3, #0
  2e26f8:	2101      	movs	r1, #1
  2e26fa:	e006      	b.n	2e270a <_ZN5Trail19CreateMeshSceneNodeEv+0x1d2>
  2e26fc:	00040003 	.word	0x00040003
  2e2700:	00391610 	.word	0x00391610
  2e2704:	fff47b80 	.word	0xfff47b80
  2e2708:	1c13      	adds	r3, r2, #0
  2e270a:	1c9a      	adds	r2, r3, #2
  2e270c:	1c5d      	adds	r5, r3, #1
  2e270e:	0412      	lsls	r2, r2, #16
  2e2710:	042d      	lsls	r5, r5, #16
  2e2712:	8003      	strh	r3, [r0, #0]
  2e2714:	0c12      	lsrs	r2, r2, #16
  2e2716:	0c2d      	lsrs	r5, r5, #16
  2e2718:	3303      	adds	r3, #3
  2e271a:	8045      	strh	r5, [r0, #2]
  2e271c:	8082      	strh	r2, [r0, #4]
  2e271e:	80c3      	strh	r3, [r0, #6]
  2e2720:	8102      	strh	r2, [r0, #8]
  2e2722:	8145      	strh	r5, [r0, #10]
  2e2724:	6923      	ldr	r3, [r4, #16]
  2e2726:	3101      	adds	r1, #1
  2e2728:	300c      	adds	r0, #12
  2e272a:	428b      	cmp	r3, r1
  2e272c:	d8ec      	bhi.n	2e2708 <_ZN5Trail19CreateMeshSceneNodeEv+0x1d0>
  2e272e:	9d1d      	ldr	r5, [sp, #116]
  2e2730:	2d00      	cmp	r5, #0
  2e2732:	d017      	beq.n	2e2764 <_ZN5Trail19CreateMeshSceneNodeEv+0x22c>
  2e2734:	6873      	ldr	r3, [r6, #4]
  2e2736:	2b00      	cmp	r3, #0
  2e2738:	d00b      	beq.n	2e2752 <_ZN5Trail19CreateMeshSceneNodeEv+0x21a>
  2e273a:	7deb      	ldrb	r3, [r5, #23]
  2e273c:	221f      	movs	r2, #31
  2e273e:	1c19      	adds	r1, r3, #0
  2e2740:	4011      	ands	r1, r2
  2e2742:	2901      	cmp	r1, #1
  2e2744:	d800      	bhi.n	2e2748 <_ZN5Trail19CreateMeshSceneNodeEv+0x210>
  2e2746:	e124      	b.n	2e2992 <_ZN5Trail19CreateMeshSceneNodeEv+0x45a>
  2e2748:	3901      	subs	r1, #1
  2e274a:	4393      	bics	r3, r2
  2e274c:	430b      	orrs	r3, r1
  2e274e:	75eb      	strb	r3, [r5, #23]
  2e2750:	6835      	ldr	r5, [r6, #0]
  2e2752:	2300      	movs	r3, #0
  2e2754:	931d      	str	r3, [sp, #116]
  2e2756:	2d00      	cmp	r5, #0
  2e2758:	d002      	beq.n	2e2760 <_ZN5Trail19CreateMeshSceneNodeEv+0x228>
  2e275a:	1c28      	adds	r0, r5, #0
  2e275c:	f79f fcc6 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e2760:	2300      	movs	r3, #0
  2e2762:	6073      	str	r3, [r6, #4]
  2e2764:	9d1f      	ldr	r5, [sp, #124]
  2e2766:	7dab      	ldrb	r3, [r5, #22]
  2e2768:	071a      	lsls	r2, r3, #28
  2e276a:	d400      	bmi.n	2e276e <_ZN5Trail19CreateMeshSceneNodeEv+0x236>
  2e276c:	e106      	b.n	2e297c <_ZN5Trail19CreateMeshSceneNodeEv+0x444>
  2e276e:	079a      	lsls	r2, r3, #30
  2e2770:	d500      	bpl.n	2e2774 <_ZN5Trail19CreateMeshSceneNodeEv+0x23c>
  2e2772:	e103      	b.n	2e297c <_ZN5Trail19CreateMeshSceneNodeEv+0x444>
  2e2774:	2d00      	cmp	r5, #0
  2e2776:	d002      	beq.n	2e277e <_ZN5Trail19CreateMeshSceneNodeEv+0x246>
  2e2778:	686b      	ldr	r3, [r5, #4]
  2e277a:	3301      	adds	r3, #1
  2e277c:	606b      	str	r3, [r5, #4]
  2e277e:	69e3      	ldr	r3, [r4, #28]
  2e2780:	1c30      	adds	r0, r6, #0
  2e2782:	4698      	mov	r8, r3
  2e2784:	f7ff fb82 	bl	2e1e8c <_ZN6glitch5video15SMapBufferWriteD1Ev>
  2e2788:	981f      	ldr	r0, [sp, #124]
  2e278a:	2800      	cmp	r0, #0
  2e278c:	d001      	beq.n	2e2792 <_ZN5Trail19CreateMeshSceneNodeEv+0x25a>
  2e278e:	f79f fcad 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e2792:	f79f fe43 	bl	28241c <_Z14GetVideoDriverv>
  2e2796:	ae25      	add	r6, sp, #148
  2e2798:	23dc      	movs	r3, #220
  2e279a:	58c1      	ldr	r1, [r0, r3]
  2e279c:	2206      	movs	r2, #6
  2e279e:	1c30      	adds	r0, r6, #0
  2e27a0:	f15d fd12 	bl	4401c8 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEE>
  2e27a4:	9b25      	ldr	r3, [sp, #148]
  2e27a6:	2200      	movs	r2, #0
  2e27a8:	9321      	str	r3, [sp, #132]
  2e27aa:	2b00      	cmp	r3, #0
  2e27ac:	d003      	beq.n	2e27b6 <_ZN5Trail19CreateMeshSceneNodeEv+0x27e>
  2e27ae:	681a      	ldr	r2, [r3, #0]
  2e27b0:	3201      	adds	r2, #1
  2e27b2:	601a      	str	r2, [r3, #0]
  2e27b4:	9a21      	ldr	r2, [sp, #132]
  2e27b6:	6ca3      	ldr	r3, [r4, #72]
  2e27b8:	a821      	add	r0, sp, #132
  2e27ba:	64a2      	str	r2, [r4, #72]
  2e27bc:	9321      	str	r3, [sp, #132]
  2e27be:	f7a1 fa01 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2e27c2:	1c30      	adds	r0, r6, #0
  2e27c4:	f7a1 f9fe 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2e27c8:	4652      	mov	r2, sl
  2e27ca:	18b9      	adds	r1, r7, r2
  2e27cc:	2301      	movs	r3, #1
  2e27ce:	202c      	movs	r0, #44
  2e27d0:	2297      	movs	r2, #151
  2e27d2:	f79e fea5 	bl	281520 <_Z11CustomAllocjPKcii>
  2e27d6:	2300      	movs	r3, #0
  2e27d8:	6043      	str	r3, [r0, #4]
  2e27da:	4b76      	ldr	r3, [pc, #472]	(2e29b4 <_ZN5Trail19CreateMeshSceneNodeEv+0x47c>)
  2e27dc:	58fb      	ldr	r3, [r7, r3]
  2e27de:	3308      	adds	r3, #8
  2e27e0:	6003      	str	r3, [r0, #0]
  2e27e2:	9b27      	ldr	r3, [sp, #156]
  2e27e4:	6083      	str	r3, [r0, #8]
  2e27e6:	2b00      	cmp	r3, #0
  2e27e8:	d002      	beq.n	2e27f0 <_ZN5Trail19CreateMeshSceneNodeEv+0x2b8>
  2e27ea:	681a      	ldr	r2, [r3, #0]
  2e27ec:	3201      	adds	r2, #1
  2e27ee:	601a      	str	r2, [r3, #0]
  2e27f0:	60c5      	str	r5, [r0, #12]
  2e27f2:	2d00      	cmp	r5, #0
  2e27f4:	d002      	beq.n	2e27fc <_ZN5Trail19CreateMeshSceneNodeEv+0x2c4>
  2e27f6:	686b      	ldr	r3, [r5, #4]
  2e27f8:	3301      	adds	r3, #1
  2e27fa:	606b      	str	r3, [r5, #4]
  2e27fc:	4642      	mov	r2, r8
  2e27fe:	61c2      	str	r2, [r0, #28]
  2e2800:	2201      	movs	r2, #1
  2e2802:	2300      	movs	r3, #0
  2e2804:	8402      	strh	r2, [r0, #32]
  2e2806:	2206      	movs	r2, #6
  2e2808:	6103      	str	r3, [r0, #16]
  2e280a:	6143      	str	r3, [r0, #20]
  2e280c:	6183      	str	r3, [r0, #24]
  2e280e:	8442      	strh	r2, [r0, #34]
  2e2810:	6243      	str	r3, [r0, #36]
  2e2812:	2201      	movs	r2, #1
  2e2814:	2328      	movs	r3, #40
  2e2816:	54c2      	strb	r2, [r0, r3]
  2e2818:	6843      	ldr	r3, [r0, #4]
  2e281a:	3301      	adds	r3, #1
  2e281c:	6043      	str	r3, [r0, #4]
  2e281e:	6d23      	ldr	r3, [r4, #80]
  2e2820:	6520      	str	r0, [r4, #80]
  2e2822:	2b00      	cmp	r3, #0
  2e2824:	d002      	beq.n	2e282c <_ZN5Trail19CreateMeshSceneNodeEv+0x2f4>
  2e2826:	1c18      	adds	r0, r3, #0
  2e2828:	f79f fc60 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e282c:	f79f fdf6 	bl	28241c <_Z14GetVideoDriverv>
  2e2830:	4a61      	ldr	r2, [pc, #388]	(2e29b8 <_ZN5Trail19CreateMeshSceneNodeEv+0x480>)
  2e2832:	23e0      	movs	r3, #224
  2e2834:	ae24      	add	r6, sp, #144
  2e2836:	58c1      	ldr	r1, [r0, r3]
  2e2838:	18ba      	adds	r2, r7, r2
  2e283a:	1c30      	adds	r0, r6, #0
  2e283c:	2300      	movs	r3, #0
  2e283e:	f166 f9cd 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  2e2842:	6ca3      	ldr	r3, [r4, #72]
  2e2844:	2102      	movs	r1, #2
  2e2846:	2200      	movs	r2, #0
  2e2848:	6858      	ldr	r0, [r3, #4]
  2e284a:	f156 fd65 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2e284e:	4b5b      	ldr	r3, [pc, #364]	(2e29bc <_ZN5Trail19CreateMeshSceneNodeEv+0x484>)
  2e2850:	1c01      	adds	r1, r0, #0
  2e2852:	4298      	cmp	r0, r3
  2e2854:	d004      	beq.n	2e2860 <_ZN5Trail19CreateMeshSceneNodeEv+0x328>
  2e2856:	6ca0      	ldr	r0, [r4, #72]
  2e2858:	2200      	movs	r2, #0
  2e285a:	1c33      	adds	r3, r6, #0
  2e285c:	f155 fafe 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  2e2860:	4653      	mov	r3, sl
  2e2862:	18f9      	adds	r1, r7, r3
  2e2864:	202c      	movs	r0, #44
  2e2866:	22a2      	movs	r2, #162
  2e2868:	2301      	movs	r3, #1
  2e286a:	f79e fe59 	bl	281520 <_Z11CustomAllocjPKcii>
  2e286e:	1c06      	adds	r6, r0, #0
  2e2870:	f111 fe72 	bl	3f4558 <_ZN6glitch5scene5CMeshC1Ev>
  2e2874:	2e00      	cmp	r6, #0
  2e2876:	d002      	beq.n	2e287e <_ZN5Trail19CreateMeshSceneNodeEv+0x346>
  2e2878:	6873      	ldr	r3, [r6, #4]
  2e287a:	3301      	adds	r3, #1
  2e287c:	6073      	str	r3, [r6, #4]
  2e287e:	ab23      	add	r3, sp, #140
  2e2880:	4698      	mov	r8, r3
  2e2882:	1c21      	adds	r1, r4, #0
  2e2884:	2300      	movs	r3, #0
  2e2886:	1c22      	adds	r2, r4, #0
  2e2888:	3150      	adds	r1, #80
  2e288a:	3248      	adds	r2, #72
  2e288c:	9323      	str	r3, [sp, #140]
  2e288e:	1c30      	adds	r0, r6, #0
  2e2890:	4643      	mov	r3, r8
  2e2892:	f112 fa39 	bl	3f4d08 <_ZN6glitch5scene5CMesh13addMeshBufferERKN5boost13intrusive_ptrINS0_11CMeshBufferEEERKNS3_INS_5video9CMaterialEEERKNS3_INS8_27CMaterialVertexAttributeMapEEE>
  2e2896:	4640      	mov	r0, r8
  2e2898:	f7ae f8bc 	bl	290a14 <_ZN5boost13intrusive_ptrIN6glitch5video27CMaterialVertexAttributeMapEED1Ev>
  2e289c:	9622      	str	r6, [sp, #136]
  2e289e:	2e00      	cmp	r6, #0
  2e28a0:	d002      	beq.n	2e28a8 <_ZN5Trail19CreateMeshSceneNodeEv+0x370>
  2e28a2:	6873      	ldr	r3, [r6, #4]
  2e28a4:	3301      	adds	r3, #1
  2e28a6:	6073      	str	r3, [r6, #4]
  2e28a8:	2300      	movs	r3, #0
  2e28aa:	aa1a      	add	r2, sp, #104
  2e28ac:	6053      	str	r3, [r2, #4]
  2e28ae:	6093      	str	r3, [r2, #8]
  2e28b0:	4693      	mov	fp, r2
  2e28b2:	aa07      	add	r2, sp, #28
  2e28b4:	6053      	str	r3, [r2, #4]
  2e28b6:	6093      	str	r3, [r2, #8]
  2e28b8:	931a      	str	r3, [sp, #104]
  2e28ba:	9307      	str	r3, [sp, #28]
  2e28bc:	23fe      	movs	r3, #254
  2e28be:	059b      	lsls	r3, r3, #22
  2e28c0:	60d3      	str	r3, [r2, #12]
  2e28c2:	4690      	mov	r8, r2
  2e28c4:	aa17      	add	r2, sp, #92
  2e28c6:	6053      	str	r3, [r2, #4]
  2e28c8:	6093      	str	r3, [r2, #8]
  2e28ca:	9317      	str	r3, [sp, #92]
  2e28cc:	209e      	movs	r0, #158
  2e28ce:	4653      	mov	r3, sl
  2e28d0:	18f9      	adds	r1, r7, r3
  2e28d2:	4691      	mov	r9, r2
  2e28d4:	2301      	movs	r3, #1
  2e28d6:	22a4      	movs	r2, #164
  2e28d8:	0040      	lsls	r0, r0, #1
  2e28da:	f79e fe21 	bl	281520 <_Z11CustomAllocjPKcii>
  2e28de:	4642      	mov	r2, r8
  2e28e0:	9200      	str	r2, [sp, #0]
  2e28e2:	464b      	mov	r3, r9
  2e28e4:	2201      	movs	r2, #1
  2e28e6:	9301      	str	r3, [sp, #4]
  2e28e8:	4252      	negs	r2, r2
  2e28ea:	a922      	add	r1, sp, #136
  2e28ec:	465b      	mov	r3, fp
  2e28ee:	4682      	mov	sl, r0
  2e28f0:	f106 fad0 	bl	3e8e94 <_ZN6glitch5scene14CMeshSceneNodeC1ERKN5boost13intrusive_ptrINS0_5IMeshEEEiRKNS_4core8vector3dIfEERKNS8_10quaternionESC_>
  2e28f4:	9822      	ldr	r0, [sp, #136]
  2e28f6:	4652      	mov	r2, sl
  2e28f8:	6562      	str	r2, [r4, #84]
  2e28fa:	2800      	cmp	r0, #0
  2e28fc:	d001      	beq.n	2e2902 <_ZN5Trail19CreateMeshSceneNodeEv+0x3ca>
  2e28fe:	f79f fbf5 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e2902:	f79f fd81 	bl	282408 <_ZN11Application11GetInstanceEv>
  2e2906:	4b2e      	ldr	r3, [pc, #184]	(2e29c0 <_ZN5Trail19CreateMeshSceneNodeEv+0x488>)
  2e2908:	6d61      	ldr	r1, [r4, #84]
  2e290a:	58c3      	ldr	r3, [r0, r3]
  2e290c:	69db      	ldr	r3, [r3, #28]
  2e290e:	2900      	cmp	r1, #0
  2e2910:	d012      	beq.n	2e2938 <_ZN5Trail19CreateMeshSceneNodeEv+0x400>
  2e2912:	6858      	ldr	r0, [r3, #4]
  2e2914:	6803      	ldr	r3, [r0, #0]
  2e2916:	6ddb      	ldr	r3, [r3, #92]
  2e2918:	4798      	blx	r3
  2e291a:	6d60      	ldr	r0, [r4, #84]
  2e291c:	4929      	ldr	r1, [pc, #164]	(2e29c4 <_ZN5Trail19CreateMeshSceneNodeEv+0x48c>)
  2e291e:	6803      	ldr	r3, [r0, #0]
  2e2920:	1879      	adds	r1, r7, r1
  2e2922:	6a9b      	ldr	r3, [r3, #40]
  2e2924:	4798      	blx	r3
  2e2926:	6d60      	ldr	r0, [r4, #84]
  2e2928:	2100      	movs	r1, #0
  2e292a:	f106 fe41 	bl	3e95b0 <_ZN6glitch5scene10ISceneNode19setAutomaticCullingENS0_14E_CULLING_TYPEE>
  2e292e:	6d60      	ldr	r0, [r4, #84]
  2e2930:	2100      	movs	r1, #0
  2e2932:	6803      	ldr	r3, [r0, #0]
  2e2934:	6c9b      	ldr	r3, [r3, #72]
  2e2936:	4798      	blx	r3
  2e2938:	2e00      	cmp	r6, #0
  2e293a:	d002      	beq.n	2e2942 <_ZN5Trail19CreateMeshSceneNodeEv+0x40a>
  2e293c:	1c30      	adds	r0, r6, #0
  2e293e:	f79f fbd5 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e2942:	9824      	ldr	r0, [sp, #144]
  2e2944:	2800      	cmp	r0, #0
  2e2946:	d001      	beq.n	2e294c <_ZN5Trail19CreateMeshSceneNodeEv+0x414>
  2e2948:	f79f fbd0 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e294c:	2d00      	cmp	r5, #0
  2e294e:	d002      	beq.n	2e2956 <_ZN5Trail19CreateMeshSceneNodeEv+0x41e>
  2e2950:	1c28      	adds	r0, r5, #0
  2e2952:	f79f fbcb 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e2956:	9805      	ldr	r0, [sp, #20]
  2e2958:	f7ff fa22 	bl	2e1da0 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  2e295c:	b029      	add	sp, #164
  2e295e:	bc3c      	pop	{r2, r3, r4, r5}
  2e2960:	4690      	mov	r8, r2
  2e2962:	4699      	mov	r9, r3
  2e2964:	46a2      	mov	sl, r4
  2e2966:	46ab      	mov	fp, r5
  2e2968:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e296a:	7d43      	ldrb	r3, [r0, #21]
  2e296c:	2b04      	cmp	r3, #4
  2e296e:	d100      	bne.n	2e2972 <_ZN5Trail19CreateMeshSceneNodeEv+0x43a>
  2e2970:	e695      	b.n	2e269e <_ZN5Trail19CreateMeshSceneNodeEv+0x166>
  2e2972:	6803      	ldr	r3, [r0, #0]
  2e2974:	2100      	movs	r1, #0
  2e2976:	699b      	ldr	r3, [r3, #24]
  2e2978:	4798      	blx	r3
  2e297a:	e690      	b.n	2e269e <_ZN5Trail19CreateMeshSceneNodeEv+0x166>
  2e297c:	7d6b      	ldrb	r3, [r5, #21]
  2e297e:	2b04      	cmp	r3, #4
  2e2980:	d100      	bne.n	2e2984 <_ZN5Trail19CreateMeshSceneNodeEv+0x44c>
  2e2982:	e6f7      	b.n	2e2774 <_ZN5Trail19CreateMeshSceneNodeEv+0x23c>
  2e2984:	682b      	ldr	r3, [r5, #0]
  2e2986:	1c28      	adds	r0, r5, #0
  2e2988:	2100      	movs	r1, #0
  2e298a:	699b      	ldr	r3, [r3, #24]
  2e298c:	4798      	blx	r3
  2e298e:	9d1f      	ldr	r5, [sp, #124]
  2e2990:	e6f0      	b.n	2e2774 <_ZN5Trail19CreateMeshSceneNodeEv+0x23c>
  2e2992:	7dab      	ldrb	r3, [r5, #22]
  2e2994:	069a      	lsls	r2, r3, #26
  2e2996:	d408      	bmi.n	2e29aa <_ZN5Trail19CreateMeshSceneNodeEv+0x472>
  2e2998:	2300      	movs	r3, #0
  2e299a:	75eb      	strb	r3, [r5, #23]
  2e299c:	9d1d      	ldr	r5, [sp, #116]
  2e299e:	2300      	movs	r3, #0
  2e29a0:	931d      	str	r3, [sp, #116]
  2e29a2:	2d00      	cmp	r5, #0
  2e29a4:	d000      	beq.n	2e29a8 <_ZN5Trail19CreateMeshSceneNodeEv+0x470>
  2e29a6:	e6d8      	b.n	2e275a <_ZN5Trail19CreateMeshSceneNodeEv+0x222>
  2e29a8:	e6da      	b.n	2e2760 <_ZN5Trail19CreateMeshSceneNodeEv+0x228>
  2e29aa:	682b      	ldr	r3, [r5, #0]
  2e29ac:	1c28      	adds	r0, r5, #0
  2e29ae:	6a5b      	ldr	r3, [r3, #36]
  2e29b0:	4798      	blx	r3
  2e29b2:	e7f1      	b.n	2e2998 <_ZN5Trail19CreateMeshSceneNodeEv+0x460>
  2e29b4:	00000994 	.word	0x00000994
  2e29b8:	fff47bb8 	.word	0xfff47bb8
  2e29bc:	0000ffff 	.word	0x0000ffff
  2e29c0:	000179bc 	.word	0x000179bc
  2e29c4:	fff47bc4 	.word	0xfff47bc4
