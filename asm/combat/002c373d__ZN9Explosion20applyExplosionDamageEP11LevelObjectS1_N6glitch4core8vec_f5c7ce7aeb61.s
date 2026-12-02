/* _ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib
 * Explosion::applyExplosionDamage(LevelObject*, LevelObject*, glitch::core::vector3d<float>, float, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65866
 * Address: 0x002c373d  Size: 0x360
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Explosion
 * Source file candidate: Explosion.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65866
 * Status: analysis listing
 */

002c373c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib>:
  2c373c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c373e:	465f      	mov	r7, fp
  2c3740:	4656      	mov	r6, sl
  2c3742:	464d      	mov	r5, r9
  2c3744:	4644      	mov	r4, r8
  2c3746:	b4f0      	push	{r4, r5, r6, r7}
  2c3748:	4cce      	ldr	r4, [pc, #824]	(2c3a84 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x348>)
  2c374a:	b0fd      	sub	sp, #500
  2c374c:	9105      	str	r1, [sp, #20]
  2c374e:	447c      	add	r4, pc
  2c3750:	9407      	str	r4, [sp, #28]
  2c3752:	9303      	str	r3, [sp, #12]
  2c3754:	ab86      	add	r3, sp, #536
  2c3756:	cb80      	ldmia	r3!, {r7}
  2c3758:	9907      	ldr	r1, [sp, #28]
  2c375a:	1c14      	adds	r4, r2, #0
  2c375c:	781b      	ldrb	r3, [r3, #0]
  2c375e:	ad08      	add	r5, sp, #32
  2c3760:	22c8      	movs	r2, #200
  2c3762:	9306      	str	r3, [sp, #24]
  2c3764:	4bc8      	ldr	r3, [pc, #800]	(2c3a88 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x34c>)
  2c3766:	0052      	lsls	r2, r2, #1
  2c3768:	1c06      	adds	r6, r0, #0
  2c376a:	58cb      	ldr	r3, [r1, r3]
  2c376c:	1c28      	adds	r0, r5, #0
  2c376e:	2100      	movs	r1, #0
  2c3770:	9786      	str	r7, [sp, #536]
  2c3772:	681f      	ldr	r7, [r3, #0]
  2c3774:	f7bb e8f0 	blx	27e958 <_stack+0x1fe958>
  2c3778:	22d8      	movs	r2, #216
  2c377a:	0052      	lsls	r2, r2, #1
  2c377c:	446a      	add	r2, sp
  2c377e:	6820      	ldr	r0, [r4, #0]
  2c3780:	9903      	ldr	r1, [sp, #12]
  2c3782:	4691      	mov	r9, r2
  2c3784:	f7bb e88e 	blx	27e8a4 <_stack+0x1fe8a4>
  2c3788:	49c0      	ldr	r1, [pc, #768]	(2c3a8c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x350>)
  2c378a:	f7bb ec94 	blx	27f0b4 <_stack+0x1ff0b4>
  2c378e:	906c      	str	r0, [sp, #432]
  2c3790:	6860      	ldr	r0, [r4, #4]
  2c3792:	9903      	ldr	r1, [sp, #12]
  2c3794:	f7bb e886 	blx	27e8a4 <_stack+0x1fe8a4>
  2c3798:	49bc      	ldr	r1, [pc, #752]	(2c3a8c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x350>)
  2c379a:	f7bb ec8c 	blx	27f0b4 <_stack+0x1ff0b4>
  2c379e:	464b      	mov	r3, r9
  2c37a0:	6058      	str	r0, [r3, #4]
  2c37a2:	6821      	ldr	r1, [r4, #0]
  2c37a4:	9803      	ldr	r0, [sp, #12]
  2c37a6:	f7bb ec1a 	blx	27efdc <_stack+0x1fefdc>
  2c37aa:	49b8      	ldr	r1, [pc, #736]	(2c3a8c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x350>)
  2c37ac:	f7bb ec82 	blx	27f0b4 <_stack+0x1ff0b4>
  2c37b0:	4649      	mov	r1, r9
  2c37b2:	6088      	str	r0, [r1, #8]
  2c37b4:	6861      	ldr	r1, [r4, #4]
  2c37b6:	9803      	ldr	r0, [sp, #12]
  2c37b8:	f7bb ec10 	blx	27efdc <_stack+0x1fefdc>
  2c37bc:	49b3      	ldr	r1, [pc, #716]	(2c3a8c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x350>)
  2c37be:	f7bb ec7a 	blx	27f0b4 <_stack+0x1ff0b4>
  2c37c2:	464a      	mov	r2, r9
  2c37c4:	60d0      	str	r0, [r2, #12]
  2c37c6:	2364      	movs	r3, #100
  2c37c8:	1c38      	adds	r0, r7, #0
  2c37ca:	4649      	mov	r1, r9
  2c37cc:	1c2a      	adds	r2, r5, #0
  2c37ce:	f2a8 ff5f 	bl	56c690 <_ZN7b2World5QueryERK6b2AABBPP7b2Shapei>
  2c37d2:	466c      	mov	r4, sp
  2c37d4:	466b      	mov	r3, sp
  2c37d6:	33cd      	adds	r3, #205
  2c37d8:	34c1      	adds	r4, #193
  2c37da:	33ff      	adds	r3, #255
  2c37dc:	34ff      	adds	r4, #255
  2c37de:	464f      	mov	r7, r9
  2c37e0:	9301      	str	r3, [sp, #4]
  2c37e2:	9402      	str	r4, [sp, #8]
  2c37e4:	9704      	str	r7, [sp, #16]
  2c37e6:	e09b      	b.n	2c3920 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1e4>
  2c37e8:	9803      	ldr	r0, [sp, #12]
  2c37ea:	49a9      	ldr	r1, [pc, #676]	(2c3a90 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x354>)
  2c37ec:	f7bb ecce 	blx	27f18c <_stack+0x1ff18c>
  2c37f0:	6823      	ldr	r3, [r4, #0]
  2c37f2:	af79      	add	r7, sp, #484
  2c37f4:	4683      	mov	fp, r0
  2c37f6:	6ddb      	ldr	r3, [r3, #92]
  2c37f8:	1c38      	adds	r0, r7, #0
  2c37fa:	1c21      	adds	r1, r4, #0
  2c37fc:	4798      	blx	r3
  2c37fe:	23ec      	movs	r3, #236
  2c3800:	005b      	lsls	r3, r3, #1
  2c3802:	446b      	add	r3, sp
  2c3804:	4698      	mov	r8, r3
  2c3806:	6833      	ldr	r3, [r6, #0]
  2c3808:	4640      	mov	r0, r8
  2c380a:	1c31      	adds	r1, r6, #0
  2c380c:	6ddb      	ldr	r3, [r3, #92]
  2c380e:	4798      	blx	r3
  2c3810:	9976      	ldr	r1, [sp, #472]
  2c3812:	9879      	ldr	r0, [sp, #484]
  2c3814:	f7bb e846 	blx	27e8a4 <_stack+0x1fe8a4>
  2c3818:	4642      	mov	r2, r8
  2c381a:	6851      	ldr	r1, [r2, #4]
  2c381c:	4682      	mov	sl, r0
  2c381e:	6878      	ldr	r0, [r7, #4]
  2c3820:	f7bb e840 	blx	27e8a4 <_stack+0x1fe8a4>
  2c3824:	4643      	mov	r3, r8
  2c3826:	6899      	ldr	r1, [r3, #8]
  2c3828:	4681      	mov	r9, r0
  2c382a:	68b8      	ldr	r0, [r7, #8]
  2c382c:	f7bb e83a 	blx	27e8a4 <_stack+0x1fe8a4>
  2c3830:	4651      	mov	r1, sl
  2c3832:	1c07      	adds	r7, r0, #0
  2c3834:	4650      	mov	r0, sl
  2c3836:	f7bb ecaa 	blx	27f18c <_stack+0x1ff18c>
  2c383a:	4649      	mov	r1, r9
  2c383c:	4680      	mov	r8, r0
  2c383e:	4648      	mov	r0, r9
  2c3840:	f7bb eca4 	blx	27f18c <_stack+0x1ff18c>
  2c3844:	1c01      	adds	r1, r0, #0
  2c3846:	4640      	mov	r0, r8
  2c3848:	f7bb ebc8 	blx	27efdc <_stack+0x1fefdc>
  2c384c:	1c39      	adds	r1, r7, #0
  2c384e:	4680      	mov	r8, r0
  2c3850:	1c38      	adds	r0, r7, #0
  2c3852:	f7bb ec9c 	blx	27f18c <_stack+0x1ff18c>
  2c3856:	1c01      	adds	r1, r0, #0
  2c3858:	4640      	mov	r0, r8
  2c385a:	f7bb ebc0 	blx	27efdc <_stack+0x1fefdc>
  2c385e:	f7bb ea3e 	blx	27ecdc <_stack+0x1fecdc>
  2c3862:	f7ba ef66 	blx	27e730 <_stack+0x1fe730>
  2c3866:	f7bb e99e 	blx	27eba4 <_stack+0x1feba4>
  2c386a:	1c01      	adds	r1, r0, #0
  2c386c:	4658      	mov	r0, fp
  2c386e:	f7bb e81a 	blx	27e8a4 <_stack+0x1fe8a4>
  2c3872:	4659      	mov	r1, fp
  2c3874:	f7bb ec1e 	blx	27f0b4 <_stack+0x1ff0b4>
  2c3878:	2100      	movs	r1, #0
  2c387a:	1c07      	adds	r7, r0, #0
  2c387c:	f7bb e9b0 	blx	27ebe0 <_stack+0x1febe0>
  2c3880:	2800      	cmp	r0, #0
  2c3882:	d100      	bne.n	2c3886 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x14a>
  2c3884:	e0ca      	b.n	2c3a1c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x2e0>
  2c3886:	2700      	movs	r7, #0
  2c3888:	1c20      	adds	r0, r4, #0
  2c388a:	f7d9 ff73 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2c388e:	2800      	cmp	r0, #0
  2c3890:	d100      	bne.n	2c3894 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x158>
  2c3892:	e0bc      	b.n	2c3a0e <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x2d2>
  2c3894:	6821      	ldr	r1, [r4, #0]
  2c3896:	9886      	ldr	r0, [sp, #536]
  2c3898:	4688      	mov	r8, r1
  2c389a:	f7bb ea7a 	blx	27ed90 <_stack+0x1fed90>
  2c389e:	1c39      	adds	r1, r7, #0
  2c38a0:	f7bb ec74 	blx	27f18c <_stack+0x1ff18c>
  2c38a4:	21fa      	movs	r1, #250
  2c38a6:	0589      	lsls	r1, r1, #22
  2c38a8:	f7bb ec70 	blx	27f18c <_stack+0x1ff18c>
  2c38ac:	f7bb e872 	blx	27e994 <_stack+0x1fe994>
  2c38b0:	4642      	mov	r2, r8
  2c38b2:	23b8      	movs	r3, #184
  2c38b4:	58d7      	ldr	r7, [r2, r3]
  2c38b6:	1c01      	adds	r1, r0, #0
  2c38b8:	2204      	movs	r2, #4
  2c38ba:	1c20      	adds	r0, r4, #0
  2c38bc:	9b05      	ldr	r3, [sp, #20]
  2c38be:	47b8      	blx	r7
  2c38c0:	1c20      	adds	r0, r4, #0
  2c38c2:	f7d9 ffbd 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2c38c6:	2800      	cmp	r0, #0
  2c38c8:	d012      	beq.n	2c38f0 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1b4>
  2c38ca:	4b72      	ldr	r3, [pc, #456]	(2c3a94 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x358>)
  2c38cc:	5ce3      	ldrb	r3, [r4, r3]
  2c38ce:	2b00      	cmp	r3, #0
  2c38d0:	d10e      	bne.n	2c38f0 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1b4>
  2c38d2:	1c20      	adds	r0, r4, #0
  2c38d4:	f048 fdbc 	bl	30c450 <_ZNK9Character8isPlayerEv>
  2c38d8:	2800      	cmp	r0, #0
  2c38da:	d000      	beq.n	2c38de <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1a2>
  2c38dc:	e0b8      	b.n	2c3a50 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x314>
  2c38de:	9f05      	ldr	r7, [sp, #20]
  2c38e0:	2f00      	cmp	r7, #0
  2c38e2:	d005      	beq.n	2c38f0 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1b4>
  2c38e4:	1c38      	adds	r0, r7, #0
  2c38e6:	f7d9 ffab 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2c38ea:	2800      	cmp	r0, #0
  2c38ec:	d000      	beq.n	2c38f0 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1b4>
  2c38ee:	e0b9      	b.n	2c3a64 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x328>
  2c38f0:	4b69      	ldr	r3, [pc, #420]	(2c3a98 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x35c>)
  2c38f2:	9907      	ldr	r1, [sp, #28]
  2c38f4:	58ca      	ldr	r2, [r1, r3]
  2c38f6:	2324      	movs	r3, #36
  2c38f8:	5ce3      	ldrb	r3, [r4, r3]
  2c38fa:	5cd3      	ldrb	r3, [r2, r3]
  2c38fc:	061b      	lsls	r3, r3, #24
  2c38fe:	161b      	asrs	r3, r3, #24
  2c3900:	2b05      	cmp	r3, #5
  2c3902:	d100      	bne.n	2c3906 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1ca>
  2c3904:	e09f      	b.n	2c3a46 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x30a>
  2c3906:	2b03      	cmp	r3, #3
  2c3908:	d100      	bne.n	2c390c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1d0>
  2c390a:	e09c      	b.n	2c3a46 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x30a>
  2c390c:	2b04      	cmp	r3, #4
  2c390e:	d100      	bne.n	2c3912 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1d6>
  2c3910:	e099      	b.n	2c3a46 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x30a>
  2c3912:	2b06      	cmp	r3, #6
  2c3914:	d100      	bne.n	2c3918 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1dc>
  2c3916:	e096      	b.n	2c3a46 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x30a>
  2c3918:	9c04      	ldr	r4, [sp, #16]
  2c391a:	3504      	adds	r5, #4
  2c391c:	42ac      	cmp	r4, r5
  2c391e:	d06f      	beq.n	2c3a00 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x2c4>
  2c3920:	682b      	ldr	r3, [r5, #0]
  2c3922:	2b00      	cmp	r3, #0
  2c3924:	d06c      	beq.n	2c3a00 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x2c4>
  2c3926:	68db      	ldr	r3, [r3, #12]
  2c3928:	2190      	movs	r1, #144
  2c392a:	585b      	ldr	r3, [r3, r1]
  2c392c:	2b00      	cmp	r3, #0
  2c392e:	d0f3      	beq.n	2c3918 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1dc>
  2c3930:	681c      	ldr	r4, [r3, #0]
  2c3932:	2c00      	cmp	r4, #0
  2c3934:	d0f0      	beq.n	2c3918 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1dc>
  2c3936:	42b4      	cmp	r4, r6
  2c3938:	d0ee      	beq.n	2c3918 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1dc>
  2c393a:	9a06      	ldr	r2, [sp, #24]
  2c393c:	2a00      	cmp	r2, #0
  2c393e:	d000      	beq.n	2c3942 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x206>
  2c3940:	e752      	b.n	2c37e8 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0xac>
  2c3942:	6823      	ldr	r3, [r4, #0]
  2c3944:	9801      	ldr	r0, [sp, #4]
  2c3946:	1c21      	adds	r1, r4, #0
  2c3948:	6ddb      	ldr	r3, [r3, #92]
  2c394a:	4798      	blx	r3
  2c394c:	6833      	ldr	r3, [r6, #0]
  2c394e:	9802      	ldr	r0, [sp, #8]
  2c3950:	1c31      	adds	r1, r6, #0
  2c3952:	6ddb      	ldr	r3, [r3, #92]
  2c3954:	4798      	blx	r3
  2c3956:	9b02      	ldr	r3, [sp, #8]
  2c3958:	9a01      	ldr	r2, [sp, #4]
  2c395a:	6819      	ldr	r1, [r3, #0]
  2c395c:	6810      	ldr	r0, [r2, #0]
  2c395e:	f7ba efa2 	blx	27e8a4 <_stack+0x1fe8a4>
  2c3962:	9a02      	ldr	r2, [sp, #8]
  2c3964:	9901      	ldr	r1, [sp, #4]
  2c3966:	1c07      	adds	r7, r0, #0
  2c3968:	6848      	ldr	r0, [r1, #4]
  2c396a:	6851      	ldr	r1, [r2, #4]
  2c396c:	f7ba ef9a 	blx	27e8a4 <_stack+0x1fe8a4>
  2c3970:	9b01      	ldr	r3, [sp, #4]
  2c3972:	9a02      	ldr	r2, [sp, #8]
  2c3974:	4680      	mov	r8, r0
  2c3976:	6898      	ldr	r0, [r3, #8]
  2c3978:	6891      	ldr	r1, [r2, #8]
  2c397a:	f7ba ef94 	blx	27e8a4 <_stack+0x1fe8a4>
  2c397e:	1c39      	adds	r1, r7, #0
  2c3980:	4682      	mov	sl, r0
  2c3982:	1c38      	adds	r0, r7, #0
  2c3984:	f7bb ec02 	blx	27f18c <_stack+0x1ff18c>
  2c3988:	4641      	mov	r1, r8
  2c398a:	1c07      	adds	r7, r0, #0
  2c398c:	4640      	mov	r0, r8
  2c398e:	f7bb ebfe 	blx	27f18c <_stack+0x1ff18c>
  2c3992:	1c01      	adds	r1, r0, #0
  2c3994:	1c38      	adds	r0, r7, #0
  2c3996:	f7bb eb22 	blx	27efdc <_stack+0x1fefdc>
  2c399a:	4651      	mov	r1, sl
  2c399c:	1c07      	adds	r7, r0, #0
  2c399e:	4650      	mov	r0, sl
  2c39a0:	f7bb ebf4 	blx	27f18c <_stack+0x1ff18c>
  2c39a4:	1c01      	adds	r1, r0, #0
  2c39a6:	1c38      	adds	r0, r7, #0
  2c39a8:	f7bb eb18 	blx	27efdc <_stack+0x1fefdc>
  2c39ac:	f7bb e996 	blx	27ecdc <_stack+0x1fecdc>
  2c39b0:	f7ba eebe 	blx	27e730 <_stack+0x1fe730>
  2c39b4:	f7bb e8f6 	blx	27eba4 <_stack+0x1feba4>
  2c39b8:	1c01      	adds	r1, r0, #0
  2c39ba:	9803      	ldr	r0, [sp, #12]
  2c39bc:	f7ba ef72 	blx	27e8a4 <_stack+0x1fe8a4>
  2c39c0:	9903      	ldr	r1, [sp, #12]
  2c39c2:	f7bb eb78 	blx	27f0b4 <_stack+0x1ff0b4>
  2c39c6:	2100      	movs	r1, #0
  2c39c8:	1c07      	adds	r7, r0, #0
  2c39ca:	f7bb e90a 	blx	27ebe0 <_stack+0x1febe0>
  2c39ce:	2800      	cmp	r0, #0
  2c39d0:	d02f      	beq.n	2c3a32 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x2f6>
  2c39d2:	2700      	movs	r7, #0
  2c39d4:	6823      	ldr	r3, [r4, #0]
  2c39d6:	9886      	ldr	r0, [sp, #536]
  2c39d8:	3504      	adds	r5, #4
  2c39da:	4698      	mov	r8, r3
  2c39dc:	f7bb e9d8 	blx	27ed90 <_stack+0x1fed90>
  2c39e0:	1c39      	adds	r1, r7, #0
  2c39e2:	f7bb ebd4 	blx	27f18c <_stack+0x1ff18c>
  2c39e6:	f7ba efd6 	blx	27e994 <_stack+0x1fe994>
  2c39ea:	4642      	mov	r2, r8
  2c39ec:	23b8      	movs	r3, #184
  2c39ee:	58d7      	ldr	r7, [r2, r3]
  2c39f0:	1c01      	adds	r1, r0, #0
  2c39f2:	2203      	movs	r2, #3
  2c39f4:	1c20      	adds	r0, r4, #0
  2c39f6:	9b05      	ldr	r3, [sp, #20]
  2c39f8:	47b8      	blx	r7
  2c39fa:	9c04      	ldr	r4, [sp, #16]
  2c39fc:	42ac      	cmp	r4, r5
  2c39fe:	d18f      	bne.n	2c3920 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1e4>
  2c3a00:	b07d      	add	sp, #500
  2c3a02:	bc3c      	pop	{r2, r3, r4, r5}
  2c3a04:	4690      	mov	r8, r2
  2c3a06:	4699      	mov	r9, r3
  2c3a08:	46a2      	mov	sl, r4
  2c3a0a:	46ab      	mov	fp, r5
  2c3a0c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c3a0e:	6821      	ldr	r1, [r4, #0]
  2c3a10:	9886      	ldr	r0, [sp, #536]
  2c3a12:	4688      	mov	r8, r1
  2c3a14:	f7bb e9bc 	blx	27ed90 <_stack+0x1fed90>
  2c3a18:	1c39      	adds	r1, r7, #0
  2c3a1a:	e745      	b.n	2c38a8 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x16c>
  2c3a1c:	21fe      	movs	r1, #254
  2c3a1e:	1c38      	adds	r0, r7, #0
  2c3a20:	0589      	lsls	r1, r1, #22
  2c3a22:	f7bb e8de 	blx	27ebe0 <_stack+0x1febe0>
  2c3a26:	2800      	cmp	r0, #0
  2c3a28:	d000      	beq.n	2c3a2c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x2f0>
  2c3a2a:	e72d      	b.n	2c3888 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x14c>
  2c3a2c:	27fe      	movs	r7, #254
  2c3a2e:	05bf      	lsls	r7, r7, #22
  2c3a30:	e72a      	b.n	2c3888 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x14c>
  2c3a32:	21fe      	movs	r1, #254
  2c3a34:	1c38      	adds	r0, r7, #0
  2c3a36:	0589      	lsls	r1, r1, #22
  2c3a38:	f7bb e8d2 	blx	27ebe0 <_stack+0x1febe0>
  2c3a3c:	2800      	cmp	r0, #0
  2c3a3e:	d1c9      	bne.n	2c39d4 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x298>
  2c3a40:	27fe      	movs	r7, #254
  2c3a42:	05bf      	lsls	r7, r7, #22
  2c3a44:	e7c6      	b.n	2c39d4 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x298>
  2c3a46:	1c20      	adds	r0, r4, #0
  2c3a48:	2101      	movs	r1, #1
  2c3a4a:	f084 fa53 	bl	347ef4 <_ZN7Vehicle13setFireSwitchEb>
  2c3a4e:	e763      	b.n	2c3918 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1dc>
  2c3a50:	9805      	ldr	r0, [sp, #20]
  2c3a52:	f048 fcfd 	bl	30c450 <_ZNK9Character8isPlayerEv>
  2c3a56:	2800      	cmp	r0, #0
  2c3a58:	d100      	bne.n	2c3a5c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x320>
  2c3a5a:	e740      	b.n	2c38de <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1a2>
  2c3a5c:	1c20      	adds	r0, r4, #0
  2c3a5e:	f04c fbbb 	bl	3101d8 <_ZN9Character9setOnFireEv>
  2c3a62:	e73c      	b.n	2c38de <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1a2>
  2c3a64:	f7ff fe4a 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  2c3a68:	23b3      	movs	r3, #179
  2c3a6a:	00db      	lsls	r3, r3, #3
  2c3a6c:	58e1      	ldr	r1, [r4, r3]
  2c3a6e:	58fa      	ldr	r2, [r7, r3]
  2c3a70:	f05e f98a 	bl	321d88 <_ZN15FactionsManager10isFriendlyEii>
  2c3a74:	2800      	cmp	r0, #0
  2c3a76:	d000      	beq.n	2c3a7a <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x33e>
  2c3a78:	e73a      	b.n	2c38f0 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1b4>
  2c3a7a:	1c20      	adds	r0, r4, #0
  2c3a7c:	f04c fbac 	bl	3101d8 <_ZN9Character9setOnFireEv>
  2c3a80:	e736      	b.n	2c38f0 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib+0x1b4>
  2c3a82:	46c0      	nop			(mov r8, r8)
  2c3a84:	003b0436 	.word	0x003b0436
  2c3a88:	000012ac 	.word	0x000012ac
  2c3a8c:	42c80000 	.word	0x42c80000
  2c3a90:	40400000 	.word	0x40400000
  2c3a94:	000006e4 	.word	0x000006e4
  2c3a98:	000005a4 	.word	0x000005a4
