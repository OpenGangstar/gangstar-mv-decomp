/* _ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_
 * PhysicAttributes::SegmentsIntersect(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69039
 * Address: 0x002a3699  Size: 0x198
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69039
 * Status: analysis listing
 */

002a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>:
  2a3698:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a369a:	465f      	mov	r7, fp
  2a369c:	4656      	mov	r6, sl
  2a369e:	464d      	mov	r5, r9
  2a36a0:	4644      	mov	r4, r8
  2a36a2:	b4f0      	push	{r4, r5, r6, r7}
  2a36a4:	4699      	mov	r9, r3
  2a36a6:	6804      	ldr	r4, [r0, #0]
  2a36a8:	680b      	ldr	r3, [r1, #0]
  2a36aa:	1c06      	adds	r6, r0, #0
  2a36ac:	1c0d      	adds	r5, r1, #0
  2a36ae:	b083      	sub	sp, #12
  2a36b0:	1c20      	adds	r0, r4, #0
  2a36b2:	1c19      	adds	r1, r3, #0
  2a36b4:	4692      	mov	sl, r2
  2a36b6:	4698      	mov	r8, r3
  2a36b8:	f7da ef62 	blx	27e580 <_stack+0x1fe580>
  2a36bc:	2800      	cmp	r0, #0
  2a36be:	d006      	beq.n	2a36ce <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x36>
  2a36c0:	6870      	ldr	r0, [r6, #4]
  2a36c2:	6869      	ldr	r1, [r5, #4]
  2a36c4:	f7da ef5c 	blx	27e580 <_stack+0x1fe580>
  2a36c8:	2800      	cmp	r0, #0
  2a36ca:	d000      	beq.n	2a36ce <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x36>
  2a36cc:	e08e      	b.n	2a37ec <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x154>
  2a36ce:	4653      	mov	r3, sl
  2a36d0:	681f      	ldr	r7, [r3, #0]
  2a36d2:	464b      	mov	r3, r9
  2a36d4:	681b      	ldr	r3, [r3, #0]
  2a36d6:	1c38      	adds	r0, r7, #0
  2a36d8:	1c19      	adds	r1, r3, #0
  2a36da:	469b      	mov	fp, r3
  2a36dc:	f7da ef50 	blx	27e580 <_stack+0x1fe580>
  2a36e0:	2800      	cmp	r0, #0
  2a36e2:	d000      	beq.n	2a36e6 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x4e>
  2a36e4:	e08a      	b.n	2a37fc <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x164>
  2a36e6:	4653      	mov	r3, sl
  2a36e8:	685b      	ldr	r3, [r3, #4]
  2a36ea:	469a      	mov	sl, r3
  2a36ec:	464b      	mov	r3, r9
  2a36ee:	685b      	ldr	r3, [r3, #4]
  2a36f0:	4699      	mov	r9, r3
  2a36f2:	4648      	mov	r0, r9
  2a36f4:	4651      	mov	r1, sl
  2a36f6:	f7db e8d6 	blx	27e8a4 <_stack+0x1fe8a4>
  2a36fa:	1c21      	adds	r1, r4, #0
  2a36fc:	9000      	str	r0, [sp, #0]
  2a36fe:	4640      	mov	r0, r8
  2a3700:	f7db e8d0 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3704:	1c39      	adds	r1, r7, #0
  2a3706:	9001      	str	r0, [sp, #4]
  2a3708:	4658      	mov	r0, fp
  2a370a:	f7db e8cc 	blx	27e8a4 <_stack+0x1fe8a4>
  2a370e:	6876      	ldr	r6, [r6, #4]
  2a3710:	4680      	mov	r8, r0
  2a3712:	6868      	ldr	r0, [r5, #4]
  2a3714:	1c31      	adds	r1, r6, #0
  2a3716:	f7db e8c6 	blx	27e8a4 <_stack+0x1fe8a4>
  2a371a:	9901      	ldr	r1, [sp, #4]
  2a371c:	4681      	mov	r9, r0
  2a371e:	9800      	ldr	r0, [sp, #0]
  2a3720:	f7db ed34 	blx	27f18c <_stack+0x1ff18c>
  2a3724:	4649      	mov	r1, r9
  2a3726:	1c05      	adds	r5, r0, #0
  2a3728:	4640      	mov	r0, r8
  2a372a:	f7db ed30 	blx	27f18c <_stack+0x1ff18c>
  2a372e:	1c01      	adds	r1, r0, #0
  2a3730:	1c28      	adds	r0, r5, #0
  2a3732:	f7db e8b8 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3736:	4651      	mov	r1, sl
  2a3738:	4683      	mov	fp, r0
  2a373a:	1c30      	adds	r0, r6, #0
  2a373c:	f7db e8b2 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3740:	1c39      	adds	r1, r7, #0
  2a3742:	1c05      	adds	r5, r0, #0
  2a3744:	1c20      	adds	r0, r4, #0
  2a3746:	f7db e8ae 	blx	27e8a4 <_stack+0x1fe8a4>
  2a374a:	1c29      	adds	r1, r5, #0
  2a374c:	1c04      	adds	r4, r0, #0
  2a374e:	4640      	mov	r0, r8
  2a3750:	f7db ed1c 	blx	27f18c <_stack+0x1ff18c>
  2a3754:	1c21      	adds	r1, r4, #0
  2a3756:	1c06      	adds	r6, r0, #0
  2a3758:	9800      	ldr	r0, [sp, #0]
  2a375a:	f7db ed18 	blx	27f18c <_stack+0x1ff18c>
  2a375e:	1c01      	adds	r1, r0, #0
  2a3760:	1c30      	adds	r0, r6, #0
  2a3762:	f7db e8a0 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3766:	1c29      	adds	r1, r5, #0
  2a3768:	1c06      	adds	r6, r0, #0
  2a376a:	9801      	ldr	r0, [sp, #4]
  2a376c:	f7db ed0e 	blx	27f18c <_stack+0x1ff18c>
  2a3770:	1c21      	adds	r1, r4, #0
  2a3772:	1c05      	adds	r5, r0, #0
  2a3774:	4648      	mov	r0, r9
  2a3776:	f7db ed0a 	blx	27f18c <_stack+0x1ff18c>
  2a377a:	1c01      	adds	r1, r0, #0
  2a377c:	1c28      	adds	r0, r5, #0
  2a377e:	f7db e892 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3782:	2100      	movs	r1, #0
  2a3784:	1c04      	adds	r4, r0, #0
  2a3786:	4658      	mov	r0, fp
  2a3788:	f7da eefa 	blx	27e580 <_stack+0x1fe580>
  2a378c:	2800      	cmp	r0, #0
  2a378e:	d012      	beq.n	2a37b6 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x11e>
  2a3790:	1c30      	adds	r0, r6, #0
  2a3792:	2100      	movs	r1, #0
  2a3794:	f7da eef4 	blx	27e580 <_stack+0x1fe580>
  2a3798:	2800      	cmp	r0, #0
  2a379a:	d027      	beq.n	2a37ec <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x154>
  2a379c:	1c20      	adds	r0, r4, #0
  2a379e:	2100      	movs	r1, #0
  2a37a0:	2500      	movs	r5, #0
  2a37a2:	f7da eeee 	blx	27e580 <_stack+0x1fe580>
  2a37a6:	2800      	cmp	r0, #0
  2a37a8:	d100      	bne.n	2a37ac <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x114>
  2a37aa:	2501      	movs	r5, #1
  2a37ac:	2001      	movs	r0, #1
  2a37ae:	4045      	eors	r5, r0
  2a37b0:	0628      	lsls	r0, r5, #24
  2a37b2:	0e00      	lsrs	r0, r0, #24
  2a37b4:	e01b      	b.n	2a37ee <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x156>
  2a37b6:	4659      	mov	r1, fp
  2a37b8:	1c30      	adds	r0, r6, #0
  2a37ba:	f7db ec7c 	blx	27f0b4 <_stack+0x1ff0b4>
  2a37be:	2100      	movs	r1, #0
  2a37c0:	1c05      	adds	r5, r0, #0
  2a37c2:	f7db e8dc 	blx	27e97c <_stack+0x1fe97c>
  2a37c6:	2800      	cmp	r0, #0
  2a37c8:	d010      	beq.n	2a37ec <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x154>
  2a37ca:	21fe      	movs	r1, #254
  2a37cc:	1c28      	adds	r0, r5, #0
  2a37ce:	0589      	lsls	r1, r1, #22
  2a37d0:	f7db eafc 	blx	27edcc <_stack+0x1fedcc>
  2a37d4:	2800      	cmp	r0, #0
  2a37d6:	d009      	beq.n	2a37ec <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x154>
  2a37d8:	1c20      	adds	r0, r4, #0
  2a37da:	4659      	mov	r1, fp
  2a37dc:	f7db ec6a 	blx	27f0b4 <_stack+0x1ff0b4>
  2a37e0:	2100      	movs	r1, #0
  2a37e2:	1c04      	adds	r4, r0, #0
  2a37e4:	f7db e8ca 	blx	27e97c <_stack+0x1fe97c>
  2a37e8:	2800      	cmp	r0, #0
  2a37ea:	d115      	bne.n	2a3818 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x180>
  2a37ec:	2000      	movs	r0, #0
  2a37ee:	b003      	add	sp, #12
  2a37f0:	bc3c      	pop	{r2, r3, r4, r5}
  2a37f2:	4690      	mov	r8, r2
  2a37f4:	4699      	mov	r9, r3
  2a37f6:	46a2      	mov	sl, r4
  2a37f8:	46ab      	mov	fp, r5
  2a37fa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a37fc:	4653      	mov	r3, sl
  2a37fe:	685b      	ldr	r3, [r3, #4]
  2a3800:	469a      	mov	sl, r3
  2a3802:	464b      	mov	r3, r9
  2a3804:	685b      	ldr	r3, [r3, #4]
  2a3806:	4650      	mov	r0, sl
  2a3808:	1c19      	adds	r1, r3, #0
  2a380a:	4699      	mov	r9, r3
  2a380c:	f7da eeb8 	blx	27e580 <_stack+0x1fe580>
  2a3810:	2800      	cmp	r0, #0
  2a3812:	d100      	bne.n	2a3816 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x17e>
  2a3814:	e76d      	b.n	2a36f2 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x5a>
  2a3816:	e7e9      	b.n	2a37ec <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x154>
  2a3818:	21fe      	movs	r1, #254
  2a381a:	1c20      	adds	r0, r4, #0
  2a381c:	0589      	lsls	r1, r1, #22
  2a381e:	2500      	movs	r5, #0
  2a3820:	f7db ead4 	blx	27edcc <_stack+0x1fedcc>
  2a3824:	2800      	cmp	r0, #0
  2a3826:	d000      	beq.n	2a382a <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x192>
  2a3828:	2501      	movs	r5, #1
  2a382a:	062d      	lsls	r5, r5, #24
  2a382c:	0e28      	lsrs	r0, r5, #24
  2a382e:	e7de      	b.n	2a37ee <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x156>
