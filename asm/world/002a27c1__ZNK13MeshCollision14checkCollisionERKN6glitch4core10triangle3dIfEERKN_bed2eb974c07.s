/* _ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE
 * MeshCollision::checkCollision(glitch::core::triangle3d<float> const&, glitch::core::line3d<float> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48871
 * Address: 0x002a27c1  Size: 0x1fa
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MeshCollision
 * Source file candidate: MeshCollision.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48871
 * Status: analysis listing
 */

002a27c0 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE>:
  2a27c0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a27c2:	465f      	mov	r7, fp
  2a27c4:	4656      	mov	r6, sl
  2a27c6:	464d      	mov	r5, r9
  2a27c8:	4644      	mov	r4, r8
  2a27ca:	b4f0      	push	{r4, r5, r6, r7}
  2a27cc:	6887      	ldr	r7, [r0, #8]
  2a27ce:	680e      	ldr	r6, [r1, #0]
  2a27d0:	1c05      	adds	r5, r0, #0
  2a27d2:	1c0c      	adds	r4, r1, #0
  2a27d4:	b085      	sub	sp, #20
  2a27d6:	1c38      	adds	r0, r7, #0
  2a27d8:	1c31      	adds	r1, r6, #0
  2a27da:	4690      	mov	r8, r2
  2a27dc:	f7dc e82c 	blx	27e838 <_stack+0x1fe838>
  2a27e0:	2800      	cmp	r0, #0
  2a27e2:	d00b      	beq.n	2a27fc <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x3c>
  2a27e4:	1c38      	adds	r0, r7, #0
  2a27e6:	68e1      	ldr	r1, [r4, #12]
  2a27e8:	f7dc e826 	blx	27e838 <_stack+0x1fe838>
  2a27ec:	2800      	cmp	r0, #0
  2a27ee:	d005      	beq.n	2a27fc <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x3c>
  2a27f0:	1c38      	adds	r0, r7, #0
  2a27f2:	69a1      	ldr	r1, [r4, #24]
  2a27f4:	f7dc e820 	blx	27e838 <_stack+0x1fe838>
  2a27f8:	2800      	cmp	r0, #0
  2a27fa:	d16e      	bne.n	2a28da <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x11a>
  2a27fc:	68ef      	ldr	r7, [r5, #12]
  2a27fe:	1c30      	adds	r0, r6, #0
  2a2800:	1c39      	adds	r1, r7, #0
  2a2802:	f7dc e81a 	blx	27e838 <_stack+0x1fe838>
  2a2806:	2800      	cmp	r0, #0
  2a2808:	d00b      	beq.n	2a2822 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x62>
  2a280a:	1c38      	adds	r0, r7, #0
  2a280c:	68e1      	ldr	r1, [r4, #12]
  2a280e:	f7dc e9e8 	blx	27ebe0 <_stack+0x1febe0>
  2a2812:	2800      	cmp	r0, #0
  2a2814:	d005      	beq.n	2a2822 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x62>
  2a2816:	1c38      	adds	r0, r7, #0
  2a2818:	69a1      	ldr	r1, [r4, #24]
  2a281a:	f7dc e9e2 	blx	27ebe0 <_stack+0x1febe0>
  2a281e:	2800      	cmp	r0, #0
  2a2820:	d15b      	bne.n	2a28da <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x11a>
  2a2822:	692f      	ldr	r7, [r5, #16]
  2a2824:	6866      	ldr	r6, [r4, #4]
  2a2826:	1c38      	adds	r0, r7, #0
  2a2828:	1c31      	adds	r1, r6, #0
  2a282a:	f7dc e806 	blx	27e838 <_stack+0x1fe838>
  2a282e:	2800      	cmp	r0, #0
  2a2830:	d00b      	beq.n	2a284a <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x8a>
  2a2832:	1c38      	adds	r0, r7, #0
  2a2834:	6921      	ldr	r1, [r4, #16]
  2a2836:	f7dc e800 	blx	27e838 <_stack+0x1fe838>
  2a283a:	2800      	cmp	r0, #0
  2a283c:	d005      	beq.n	2a284a <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x8a>
  2a283e:	1c38      	adds	r0, r7, #0
  2a2840:	69e1      	ldr	r1, [r4, #28]
  2a2842:	f7db effa 	blx	27e838 <_stack+0x1fe838>
  2a2846:	2800      	cmp	r0, #0
  2a2848:	d147      	bne.n	2a28da <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x11a>
  2a284a:	696f      	ldr	r7, [r5, #20]
  2a284c:	1c30      	adds	r0, r6, #0
  2a284e:	1c39      	adds	r1, r7, #0
  2a2850:	f7db eff2 	blx	27e838 <_stack+0x1fe838>
  2a2854:	2800      	cmp	r0, #0
  2a2856:	d00b      	beq.n	2a2870 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0xb0>
  2a2858:	1c38      	adds	r0, r7, #0
  2a285a:	6921      	ldr	r1, [r4, #16]
  2a285c:	f7dc e9c0 	blx	27ebe0 <_stack+0x1febe0>
  2a2860:	2800      	cmp	r0, #0
  2a2862:	d005      	beq.n	2a2870 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0xb0>
  2a2864:	1c38      	adds	r0, r7, #0
  2a2866:	69e1      	ldr	r1, [r4, #28]
  2a2868:	f7dc e9ba 	blx	27ebe0 <_stack+0x1febe0>
  2a286c:	2800      	cmp	r0, #0
  2a286e:	d134      	bne.n	2a28da <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x11a>
  2a2870:	69af      	ldr	r7, [r5, #24]
  2a2872:	68a6      	ldr	r6, [r4, #8]
  2a2874:	1c38      	adds	r0, r7, #0
  2a2876:	1c31      	adds	r1, r6, #0
  2a2878:	f7db efde 	blx	27e838 <_stack+0x1fe838>
  2a287c:	2800      	cmp	r0, #0
  2a287e:	d00b      	beq.n	2a2898 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0xd8>
  2a2880:	1c38      	adds	r0, r7, #0
  2a2882:	6961      	ldr	r1, [r4, #20]
  2a2884:	f7db efd8 	blx	27e838 <_stack+0x1fe838>
  2a2888:	2800      	cmp	r0, #0
  2a288a:	d005      	beq.n	2a2898 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0xd8>
  2a288c:	1c38      	adds	r0, r7, #0
  2a288e:	6a21      	ldr	r1, [r4, #32]
  2a2890:	f7db efd2 	blx	27e838 <_stack+0x1fe838>
  2a2894:	2800      	cmp	r0, #0
  2a2896:	d120      	bne.n	2a28da <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x11a>
  2a2898:	69ef      	ldr	r7, [r5, #28]
  2a289a:	1c30      	adds	r0, r6, #0
  2a289c:	1c39      	adds	r1, r7, #0
  2a289e:	f7db efcc 	blx	27e838 <_stack+0x1fe838>
  2a28a2:	2800      	cmp	r0, #0
  2a28a4:	d00b      	beq.n	2a28be <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0xfe>
  2a28a6:	1c38      	adds	r0, r7, #0
  2a28a8:	6961      	ldr	r1, [r4, #20]
  2a28aa:	f7dc e99a 	blx	27ebe0 <_stack+0x1febe0>
  2a28ae:	2800      	cmp	r0, #0
  2a28b0:	d005      	beq.n	2a28be <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0xfe>
  2a28b2:	1c38      	adds	r0, r7, #0
  2a28b4:	6a21      	ldr	r1, [r4, #32]
  2a28b6:	f7dc e994 	blx	27ebe0 <_stack+0x1febe0>
  2a28ba:	2800      	cmp	r0, #0
  2a28bc:	d10d      	bne.n	2a28da <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x11a>
  2a28be:	2300      	movs	r3, #0
  2a28c0:	ae01      	add	r6, sp, #4
  2a28c2:	1c2a      	adds	r2, r5, #0
  2a28c4:	9301      	str	r3, [sp, #4]
  2a28c6:	6073      	str	r3, [r6, #4]
  2a28c8:	60b3      	str	r3, [r6, #8]
  2a28ca:	3224      	adds	r2, #36
  2a28cc:	1c20      	adds	r0, r4, #0
  2a28ce:	4641      	mov	r1, r8
  2a28d0:	1c33      	adds	r3, r6, #0
  2a28d2:	f7ff ff67 	bl	2a27a4 <_ZNK6glitch4core10triangle3dIfE23getIntersectionWithLineERKNS0_8vector3dIfEES6_RS4_>
  2a28d6:	2800      	cmp	r0, #0
  2a28d8:	d107      	bne.n	2a28ea <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x12a>
  2a28da:	2000      	movs	r0, #0
  2a28dc:	b005      	add	sp, #20
  2a28de:	bc3c      	pop	{r2, r3, r4, r5}
  2a28e0:	4690      	mov	r8, r2
  2a28e2:	4699      	mov	r9, r3
  2a28e4:	46a2      	mov	sl, r4
  2a28e6:	46ab      	mov	fp, r5
  2a28e8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a28ea:	9b01      	ldr	r3, [sp, #4]
  2a28ec:	1c18      	adds	r0, r3, #0
  2a28ee:	469b      	mov	fp, r3
  2a28f0:	4643      	mov	r3, r8
  2a28f2:	6819      	ldr	r1, [r3, #0]
  2a28f4:	f7db efd6 	blx	27e8a4 <_stack+0x1fe8a4>
  2a28f8:	6873      	ldr	r3, [r6, #4]
  2a28fa:	1c07      	adds	r7, r0, #0
  2a28fc:	4699      	mov	r9, r3
  2a28fe:	1c18      	adds	r0, r3, #0
  2a2900:	4643      	mov	r3, r8
  2a2902:	6859      	ldr	r1, [r3, #4]
  2a2904:	f7db efce 	blx	27e8a4 <_stack+0x1fe8a4>
  2a2908:	68b6      	ldr	r6, [r6, #8]
  2a290a:	4643      	mov	r3, r8
  2a290c:	6899      	ldr	r1, [r3, #8]
  2a290e:	4682      	mov	sl, r0
  2a2910:	1c30      	adds	r0, r6, #0
  2a2912:	f7db efc8 	blx	27e8a4 <_stack+0x1fe8a4>
  2a2916:	1c39      	adds	r1, r7, #0
  2a2918:	1c04      	adds	r4, r0, #0
  2a291a:	1c38      	adds	r0, r7, #0
  2a291c:	f7dc ec36 	blx	27f18c <_stack+0x1ff18c>
  2a2920:	4651      	mov	r1, sl
  2a2922:	1c07      	adds	r7, r0, #0
  2a2924:	4650      	mov	r0, sl
  2a2926:	f7dc ec32 	blx	27f18c <_stack+0x1ff18c>
  2a292a:	1c01      	adds	r1, r0, #0
  2a292c:	1c38      	adds	r0, r7, #0
  2a292e:	f7dc eb56 	blx	27efdc <_stack+0x1fefdc>
  2a2932:	1c21      	adds	r1, r4, #0
  2a2934:	1c07      	adds	r7, r0, #0
  2a2936:	1c20      	adds	r0, r4, #0
  2a2938:	f7dc ec28 	blx	27f18c <_stack+0x1ff18c>
  2a293c:	1c01      	adds	r1, r0, #0
  2a293e:	1c38      	adds	r0, r7, #0
  2a2940:	f7dc eb4c 	blx	27efdc <_stack+0x1fefdc>
  2a2944:	4643      	mov	r3, r8
  2a2946:	68db      	ldr	r3, [r3, #12]
  2a2948:	6a2d      	ldr	r5, [r5, #32]
  2a294a:	1c01      	adds	r1, r0, #0
  2a294c:	469a      	mov	sl, r3
  2a294e:	1c28      	adds	r0, r5, #0
  2a2950:	4643      	mov	r3, r8
  2a2952:	691f      	ldr	r7, [r3, #16]
  2a2954:	695c      	ldr	r4, [r3, #20]
  2a2956:	f7db ef70 	blx	27e838 <_stack+0x1fe838>
  2a295a:	2800      	cmp	r0, #0
  2a295c:	d0bd      	beq.n	2a28da <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x11a>
  2a295e:	1c21      	adds	r1, r4, #0
  2a2960:	1c30      	adds	r0, r6, #0
  2a2962:	f7db efa0 	blx	27e8a4 <_stack+0x1fe8a4>
  2a2966:	1c39      	adds	r1, r7, #0
  2a2968:	1c04      	adds	r4, r0, #0
  2a296a:	4648      	mov	r0, r9
  2a296c:	f7db ef9a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a2970:	4651      	mov	r1, sl
  2a2972:	1c06      	adds	r6, r0, #0
  2a2974:	4658      	mov	r0, fp
  2a2976:	f7db ef96 	blx	27e8a4 <_stack+0x1fe8a4>
  2a297a:	1c01      	adds	r1, r0, #0
  2a297c:	f7dc ec06 	blx	27f18c <_stack+0x1ff18c>
  2a2980:	1c31      	adds	r1, r6, #0
  2a2982:	4680      	mov	r8, r0
  2a2984:	1c30      	adds	r0, r6, #0
  2a2986:	f7dc ec02 	blx	27f18c <_stack+0x1ff18c>
  2a298a:	1c01      	adds	r1, r0, #0
  2a298c:	4640      	mov	r0, r8
  2a298e:	f7dc eb26 	blx	27efdc <_stack+0x1fefdc>
  2a2992:	1c21      	adds	r1, r4, #0
  2a2994:	1c06      	adds	r6, r0, #0
  2a2996:	1c20      	adds	r0, r4, #0
  2a2998:	f7dc ebf8 	blx	27f18c <_stack+0x1ff18c>
  2a299c:	1c01      	adds	r1, r0, #0
  2a299e:	1c30      	adds	r0, r6, #0
  2a29a0:	f7dc eb1c 	blx	27efdc <_stack+0x1fefdc>
  2a29a4:	1c01      	adds	r1, r0, #0
  2a29a6:	1c28      	adds	r0, r5, #0
  2a29a8:	2700      	movs	r7, #0
  2a29aa:	f7db ef46 	blx	27e838 <_stack+0x1fe838>
  2a29ae:	2800      	cmp	r0, #0
  2a29b0:	d000      	beq.n	2a29b4 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x1f4>
  2a29b2:	2701      	movs	r7, #1
  2a29b4:	063f      	lsls	r7, r7, #24
  2a29b6:	0e38      	lsrs	r0, r7, #24
  2a29b8:	e790      	b.n	2a28dc <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x11c>
