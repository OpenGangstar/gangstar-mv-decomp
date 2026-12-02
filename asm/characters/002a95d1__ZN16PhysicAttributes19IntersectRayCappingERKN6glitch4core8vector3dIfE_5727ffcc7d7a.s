/* _ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_
 * PhysicAttributes::IntersectRayCapping(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, b2PolygonShape*, Box2DUserInfo*, float*, glitch::core::vector3d<float>*, glitch::core::vector3d<float>*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70064
 * Address: 0x002a95d1  Size: 0x488
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70064
 * Status: analysis listing
 */

002a95d0 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_>:
  2a95d0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a95d2:	465f      	mov	r7, fp
  2a95d4:	4656      	mov	r6, sl
  2a95d6:	464d      	mov	r5, r9
  2a95d8:	4644      	mov	r4, r8
  2a95da:	b4f0      	push	{r4, r5, r6, r7}
  2a95dc:	b0b3      	sub	sp, #204
  2a95de:	910c      	str	r1, [sp, #48]
  2a95e0:	900b      	str	r0, [sp, #44]
  2a95e2:	1c1d      	adds	r5, r3, #0
  2a95e4:	23b8      	movs	r3, #184
  2a95e6:	58d3      	ldr	r3, [r2, r3]
  2a95e8:	49c2      	ldr	r1, [pc, #776]	(2a98f4 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x324>)
  2a95ea:	1c14      	adds	r4, r2, #0
  2a95ec:	9313      	str	r3, [sp, #76]
  2a95ee:	68d7      	ldr	r7, [r2, #12]
  2a95f0:	6878      	ldr	r0, [r7, #4]
  2a95f2:	f7d5 edcc 	blx	27f18c <_stack+0x1ff18c>
  2a95f6:	49bf      	ldr	r1, [pc, #764]	(2a98f4 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x324>)
  2a95f8:	1c06      	adds	r6, r0, #0
  2a95fa:	68b8      	ldr	r0, [r7, #8]
  2a95fc:	f7d5 edc6 	blx	27f18c <_stack+0x1ff18c>
  2a9600:	49bc      	ldr	r1, [pc, #752]	(2a98f4 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x324>)
  2a9602:	1c07      	adds	r7, r0, #0
  2a9604:	6da0      	ldr	r0, [r4, #88]
  2a9606:	f7d5 edc2 	blx	27f18c <_stack+0x1ff18c>
  2a960a:	49ba      	ldr	r1, [pc, #744]	(2a98f4 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x324>)
  2a960c:	4681      	mov	r9, r0
  2a960e:	6de0      	ldr	r0, [r4, #92]
  2a9610:	f7d5 edbc 	blx	27f18c <_stack+0x1ff18c>
  2a9614:	4683      	mov	fp, r0
  2a9616:	68e8      	ldr	r0, [r5, #12]
  2a9618:	2160      	movs	r1, #96
  2a961a:	1909      	adds	r1, r1, r4
  2a961c:	9009      	str	r0, [sp, #36]
  2a961e:	6e20      	ldr	r0, [r4, #96]
  2a9620:	4688      	mov	r8, r1
  2a9622:	49b4      	ldr	r1, [pc, #720]	(2a98f4 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x324>)
  2a9624:	f7d5 edb2 	blx	27f18c <_stack+0x1ff18c>
  2a9628:	4642      	mov	r2, r8
  2a962a:	9004      	str	r0, [sp, #16]
  2a962c:	6850      	ldr	r0, [r2, #4]
  2a962e:	49b1      	ldr	r1, [pc, #708]	(2a98f4 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x324>)
  2a9630:	f7d5 edac 	blx	27f18c <_stack+0x1ff18c>
  2a9634:	9005      	str	r0, [sp, #20]
  2a9636:	692b      	ldr	r3, [r5, #16]
  2a9638:	2068      	movs	r0, #104
  2a963a:	1900      	adds	r0, r0, r4
  2a963c:	9308      	str	r3, [sp, #32]
  2a963e:	4680      	mov	r8, r0
  2a9640:	49ac      	ldr	r1, [pc, #688]	(2a98f4 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x324>)
  2a9642:	6ea0      	ldr	r0, [r4, #104]
  2a9644:	f7d5 eda2 	blx	27f18c <_stack+0x1ff18c>
  2a9648:	4641      	mov	r1, r8
  2a964a:	9006      	str	r0, [sp, #24]
  2a964c:	6848      	ldr	r0, [r1, #4]
  2a964e:	49a9      	ldr	r1, [pc, #676]	(2a98f4 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x324>)
  2a9650:	f7d5 ed9c 	blx	27f18c <_stack+0x1ff18c>
  2a9654:	9007      	str	r0, [sp, #28]
  2a9656:	69ea      	ldr	r2, [r5, #28]
  2a9658:	4649      	mov	r1, r9
  2a965a:	1c30      	adds	r0, r6, #0
  2a965c:	920a      	str	r2, [sp, #40]
  2a965e:	f7d5 ecbe 	blx	27efdc <_stack+0x1fefdc>
  2a9662:	4659      	mov	r1, fp
  2a9664:	900d      	str	r0, [sp, #52]
  2a9666:	1c38      	adds	r0, r7, #0
  2a9668:	f7d5 ecb8 	blx	27efdc <_stack+0x1fefdc>
  2a966c:	2100      	movs	r1, #0
  2a966e:	900e      	str	r0, [sp, #56]
  2a9670:	9809      	ldr	r0, [sp, #36]
  2a9672:	f7d5 ecb4 	blx	27efdc <_stack+0x1fefdc>
  2a9676:	990e      	ldr	r1, [sp, #56]
  2a9678:	ab2f      	add	r3, sp, #188
  2a967a:	900f      	str	r0, [sp, #60]
  2a967c:	980d      	ldr	r0, [sp, #52]
  2a967e:	6059      	str	r1, [r3, #4]
  2a9680:	9a0f      	ldr	r2, [sp, #60]
  2a9682:	4698      	mov	r8, r3
  2a9684:	902f      	str	r0, [sp, #188]
  2a9686:	609a      	str	r2, [r3, #8]
  2a9688:	9904      	ldr	r1, [sp, #16]
  2a968a:	ab2c      	add	r3, sp, #176
  2a968c:	1c30      	adds	r0, r6, #0
  2a968e:	469a      	mov	sl, r3
  2a9690:	f7d5 eca4 	blx	27efdc <_stack+0x1fefdc>
  2a9694:	9905      	ldr	r1, [sp, #20]
  2a9696:	902c      	str	r0, [sp, #176]
  2a9698:	1c38      	adds	r0, r7, #0
  2a969a:	f7d5 eca0 	blx	27efdc <_stack+0x1fefdc>
  2a969e:	4651      	mov	r1, sl
  2a96a0:	6048      	str	r0, [r1, #4]
  2a96a2:	9808      	ldr	r0, [sp, #32]
  2a96a4:	2100      	movs	r1, #0
  2a96a6:	f7d5 ec9a 	blx	27efdc <_stack+0x1fefdc>
  2a96aa:	4652      	mov	r2, sl
  2a96ac:	6090      	str	r0, [r2, #8]
  2a96ae:	9906      	ldr	r1, [sp, #24]
  2a96b0:	1c30      	adds	r0, r6, #0
  2a96b2:	f7d5 ec94 	blx	27efdc <_stack+0x1fefdc>
  2a96b6:	9907      	ldr	r1, [sp, #28]
  2a96b8:	9010      	str	r0, [sp, #64]
  2a96ba:	1c38      	adds	r0, r7, #0
  2a96bc:	f7d5 ec8e 	blx	27efdc <_stack+0x1fefdc>
  2a96c0:	2100      	movs	r1, #0
  2a96c2:	9011      	str	r0, [sp, #68]
  2a96c4:	980a      	ldr	r0, [sp, #40]
  2a96c6:	f7d5 ec8a 	blx	27efdc <_stack+0x1fefdc>
  2a96ca:	9911      	ldr	r1, [sp, #68]
  2a96cc:	ab29      	add	r3, sp, #164
  2a96ce:	9012      	str	r0, [sp, #72]
  2a96d0:	9810      	ldr	r0, [sp, #64]
  2a96d2:	6059      	str	r1, [r3, #4]
  2a96d4:	9a12      	ldr	r2, [sp, #72]
  2a96d6:	9029      	str	r0, [sp, #164]
  2a96d8:	609a      	str	r2, [r3, #8]
  2a96da:	983d      	ldr	r0, [sp, #244]
  2a96dc:	9300      	str	r3, [sp, #0]
  2a96de:	9b3c      	ldr	r3, [sp, #240]
  2a96e0:	9002      	str	r0, [sp, #8]
  2a96e2:	990c      	ldr	r1, [sp, #48]
  2a96e4:	9301      	str	r3, [sp, #4]
  2a96e6:	980b      	ldr	r0, [sp, #44]
  2a96e8:	4642      	mov	r2, r8
  2a96ea:	4653      	mov	r3, sl
  2a96ec:	f7ff fd6a 	bl	2a91c4 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_>
  2a96f0:	2800      	cmp	r0, #0
  2a96f2:	d000      	beq.n	2a96f6 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x126>
  2a96f4:	e093      	b.n	2a981e <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x24e>
  2a96f6:	9913      	ldr	r1, [sp, #76]
  2a96f8:	2903      	cmp	r1, #3
  2a96fa:	d100      	bne.n	2a96fe <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x12e>
  2a96fc:	e0f8      	b.n	2a98f0 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x320>
  2a96fe:	2270      	movs	r2, #112
  2a9700:	6f20      	ldr	r0, [r4, #112]
  2a9702:	1912      	adds	r2, r2, r4
  2a9704:	497b      	ldr	r1, [pc, #492]	(2a98f4 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x324>)
  2a9706:	4690      	mov	r8, r2
  2a9708:	f7d5 ed40 	blx	27f18c <_stack+0x1ff18c>
  2a970c:	4643      	mov	r3, r8
  2a970e:	9004      	str	r0, [sp, #16]
  2a9710:	6858      	ldr	r0, [r3, #4]
  2a9712:	4978      	ldr	r1, [pc, #480]	(2a98f4 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x324>)
  2a9714:	f7d5 ed3a 	blx	27f18c <_stack+0x1ff18c>
  2a9718:	9005      	str	r0, [sp, #20]
  2a971a:	6a28      	ldr	r0, [r5, #32]
  2a971c:	9b0e      	ldr	r3, [sp, #56]
  2a971e:	a926      	add	r1, sp, #152
  2a9720:	9a0d      	ldr	r2, [sp, #52]
  2a9722:	9008      	str	r0, [sp, #32]
  2a9724:	604b      	str	r3, [r1, #4]
  2a9726:	980f      	ldr	r0, [sp, #60]
  2a9728:	468a      	mov	sl, r1
  2a972a:	9226      	str	r2, [sp, #152]
  2a972c:	6088      	str	r0, [r1, #8]
  2a972e:	9b11      	ldr	r3, [sp, #68]
  2a9730:	a923      	add	r1, sp, #140
  2a9732:	9a10      	ldr	r2, [sp, #64]
  2a9734:	604b      	str	r3, [r1, #4]
  2a9736:	9812      	ldr	r0, [sp, #72]
  2a9738:	4688      	mov	r8, r1
  2a973a:	9223      	str	r2, [sp, #140]
  2a973c:	6088      	str	r0, [r1, #8]
  2a973e:	9904      	ldr	r1, [sp, #16]
  2a9740:	1c30      	adds	r0, r6, #0
  2a9742:	f7d5 ec4c 	blx	27efdc <_stack+0x1fefdc>
  2a9746:	9905      	ldr	r1, [sp, #20]
  2a9748:	9020      	str	r0, [sp, #128]
  2a974a:	1c38      	adds	r0, r7, #0
  2a974c:	f7d5 ec46 	blx	27efdc <_stack+0x1fefdc>
  2a9750:	ac20      	add	r4, sp, #128
  2a9752:	6060      	str	r0, [r4, #4]
  2a9754:	9808      	ldr	r0, [sp, #32]
  2a9756:	2100      	movs	r1, #0
  2a9758:	f7d5 ec40 	blx	27efdc <_stack+0x1fefdc>
  2a975c:	60a0      	str	r0, [r4, #8]
  2a975e:	993c      	ldr	r1, [sp, #240]
  2a9760:	9a3d      	ldr	r2, [sp, #244]
  2a9762:	980b      	ldr	r0, [sp, #44]
  2a9764:	9101      	str	r1, [sp, #4]
  2a9766:	9202      	str	r2, [sp, #8]
  2a9768:	990c      	ldr	r1, [sp, #48]
  2a976a:	4652      	mov	r2, sl
  2a976c:	4643      	mov	r3, r8
  2a976e:	9400      	str	r4, [sp, #0]
  2a9770:	f7ff fd28 	bl	2a91c4 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_>
  2a9774:	2800      	cmp	r0, #0
  2a9776:	d100      	bne.n	2a977a <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x1aa>
  2a9778:	e0ba      	b.n	2a98f0 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x320>
  2a977a:	68a8      	ldr	r0, [r5, #8]
  2a977c:	495e      	ldr	r1, [pc, #376]	(2a98f8 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x328>)
  2a977e:	f7d4 ef00 	blx	27e580 <_stack+0x1fe580>
  2a9782:	2800      	cmp	r0, #0
  2a9784:	d100      	bne.n	2a9788 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x1b8>
  2a9786:	e11d      	b.n	2a99c4 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x3f4>
  2a9788:	9804      	ldr	r0, [sp, #16]
  2a978a:	4649      	mov	r1, r9
  2a978c:	f7d5 e88a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9790:	4659      	mov	r1, fp
  2a9792:	9004      	str	r0, [sp, #16]
  2a9794:	9805      	ldr	r0, [sp, #20]
  2a9796:	f7d5 e886 	blx	27e8a4 <_stack+0x1fe8a4>
  2a979a:	9909      	ldr	r1, [sp, #36]
  2a979c:	9005      	str	r0, [sp, #20]
  2a979e:	9808      	ldr	r0, [sp, #32]
  2a97a0:	f7d5 e880 	blx	27e8a4 <_stack+0x1fe8a4>
  2a97a4:	4649      	mov	r1, r9
  2a97a6:	1c07      	adds	r7, r0, #0
  2a97a8:	9806      	ldr	r0, [sp, #24]
  2a97aa:	f7d5 e87c 	blx	27e8a4 <_stack+0x1fe8a4>
  2a97ae:	4659      	mov	r1, fp
  2a97b0:	4680      	mov	r8, r0
  2a97b2:	9807      	ldr	r0, [sp, #28]
  2a97b4:	f7d5 e876 	blx	27e8a4 <_stack+0x1fe8a4>
  2a97b8:	9909      	ldr	r1, [sp, #36]
  2a97ba:	1c04      	adds	r4, r0, #0
  2a97bc:	980a      	ldr	r0, [sp, #40]
  2a97be:	f7d5 e872 	blx	27e8a4 <_stack+0x1fe8a4>
  2a97c2:	9b05      	ldr	r3, [sp, #20]
  2a97c4:	1c06      	adds	r6, r0, #0
  2a97c6:	2080      	movs	r0, #128
  2a97c8:	0600      	lsls	r0, r0, #24
  2a97ca:	1819      	adds	r1, r3, r0
  2a97cc:	1c30      	adds	r0, r6, #0
  2a97ce:	f7d5 ecde 	blx	27f18c <_stack+0x1ff18c>
  2a97d2:	1c21      	adds	r1, r4, #0
  2a97d4:	4682      	mov	sl, r0
  2a97d6:	1c38      	adds	r0, r7, #0
  2a97d8:	f7d5 ecd8 	blx	27f18c <_stack+0x1ff18c>
  2a97dc:	1c01      	adds	r1, r0, #0
  2a97de:	4650      	mov	r0, sl
  2a97e0:	f7d5 ebfc 	blx	27efdc <_stack+0x1fefdc>
  2a97e4:	2280      	movs	r2, #128
  2a97e6:	0612      	lsls	r2, r2, #24
  2a97e8:	18b9      	adds	r1, r7, r2
  2a97ea:	901d      	str	r0, [sp, #116]
  2a97ec:	4640      	mov	r0, r8
  2a97ee:	f7d5 ecce 	blx	27f18c <_stack+0x1ff18c>
  2a97f2:	1c31      	adds	r1, r6, #0
  2a97f4:	1c07      	adds	r7, r0, #0
  2a97f6:	9804      	ldr	r0, [sp, #16]
  2a97f8:	f7d5 ecc8 	blx	27f18c <_stack+0x1ff18c>
  2a97fc:	1c01      	adds	r1, r0, #0
  2a97fe:	1c38      	adds	r0, r7, #0
  2a9800:	f7d5 ebec 	blx	27efdc <_stack+0x1fefdc>
  2a9804:	ad1d      	add	r5, sp, #116
  2a9806:	6068      	str	r0, [r5, #4]
  2a9808:	9b04      	ldr	r3, [sp, #16]
  2a980a:	2080      	movs	r0, #128
  2a980c:	0600      	lsls	r0, r0, #24
  2a980e:	1819      	adds	r1, r3, r0
  2a9810:	1c20      	adds	r0, r4, #0
  2a9812:	f7d5 ecbc 	blx	27f18c <_stack+0x1ff18c>
  2a9816:	4641      	mov	r1, r8
  2a9818:	1c04      	adds	r4, r0, #0
  2a981a:	9805      	ldr	r0, [sp, #20]
  2a981c:	e0b8      	b.n	2a9990 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x3c0>
  2a981e:	68a8      	ldr	r0, [r5, #8]
  2a9820:	4935      	ldr	r1, [pc, #212]	(2a98f8 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x328>)
  2a9822:	f7d4 eeae 	blx	27e580 <_stack+0x1fe580>
  2a9826:	2800      	cmp	r0, #0
  2a9828:	d168      	bne.n	2a98fc <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x32c>
  2a982a:	9806      	ldr	r0, [sp, #24]
  2a982c:	4649      	mov	r1, r9
  2a982e:	f7d5 e83a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9832:	4659      	mov	r1, fp
  2a9834:	9006      	str	r0, [sp, #24]
  2a9836:	9807      	ldr	r0, [sp, #28]
  2a9838:	f7d5 e834 	blx	27e8a4 <_stack+0x1fe8a4>
  2a983c:	9909      	ldr	r1, [sp, #36]
  2a983e:	9007      	str	r0, [sp, #28]
  2a9840:	980a      	ldr	r0, [sp, #40]
  2a9842:	f7d5 e830 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9846:	4649      	mov	r1, r9
  2a9848:	4682      	mov	sl, r0
  2a984a:	9804      	ldr	r0, [sp, #16]
  2a984c:	f7d5 e82a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9850:	4659      	mov	r1, fp
  2a9852:	1c07      	adds	r7, r0, #0
  2a9854:	9805      	ldr	r0, [sp, #20]
  2a9856:	f7d5 e826 	blx	27e8a4 <_stack+0x1fe8a4>
  2a985a:	9909      	ldr	r1, [sp, #36]
  2a985c:	1c04      	adds	r4, r0, #0
  2a985e:	9808      	ldr	r0, [sp, #32]
  2a9860:	f7d5 e820 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9864:	9a07      	ldr	r2, [sp, #28]
  2a9866:	2380      	movs	r3, #128
  2a9868:	061b      	lsls	r3, r3, #24
  2a986a:	18d1      	adds	r1, r2, r3
  2a986c:	1c06      	adds	r6, r0, #0
  2a986e:	f7d5 ec8e 	blx	27f18c <_stack+0x1ff18c>
  2a9872:	1c21      	adds	r1, r4, #0
  2a9874:	4680      	mov	r8, r0
  2a9876:	4650      	mov	r0, sl
  2a9878:	f7d5 ec88 	blx	27f18c <_stack+0x1ff18c>
  2a987c:	1c01      	adds	r1, r0, #0
  2a987e:	4640      	mov	r0, r8
  2a9880:	f7d5 ebac 	blx	27efdc <_stack+0x1fefdc>
  2a9884:	9014      	str	r0, [sp, #80]
  2a9886:	2080      	movs	r0, #128
  2a9888:	0600      	lsls	r0, r0, #24
  2a988a:	1c01      	adds	r1, r0, #0
  2a988c:	4451      	add	r1, sl
  2a988e:	1c38      	adds	r0, r7, #0
  2a9890:	f7d5 ec7c 	blx	27f18c <_stack+0x1ff18c>
  2a9894:	1c31      	adds	r1, r6, #0
  2a9896:	4680      	mov	r8, r0
  2a9898:	9806      	ldr	r0, [sp, #24]
  2a989a:	f7d5 ec78 	blx	27f18c <_stack+0x1ff18c>
  2a989e:	1c01      	adds	r1, r0, #0
  2a98a0:	4640      	mov	r0, r8
  2a98a2:	f7d5 eb9c 	blx	27efdc <_stack+0x1fefdc>
  2a98a6:	ad14      	add	r5, sp, #80
  2a98a8:	6068      	str	r0, [r5, #4]
  2a98aa:	9a06      	ldr	r2, [sp, #24]
  2a98ac:	2380      	movs	r3, #128
  2a98ae:	061b      	lsls	r3, r3, #24
  2a98b0:	18d1      	adds	r1, r2, r3
  2a98b2:	1c20      	adds	r0, r4, #0
  2a98b4:	f7d5 ec6a 	blx	27f18c <_stack+0x1ff18c>
  2a98b8:	1c04      	adds	r4, r0, #0
  2a98ba:	9807      	ldr	r0, [sp, #28]
  2a98bc:	1c39      	adds	r1, r7, #0
  2a98be:	f7d5 ec66 	blx	27f18c <_stack+0x1ff18c>
  2a98c2:	1c01      	adds	r1, r0, #0
  2a98c4:	1c20      	adds	r0, r4, #0
  2a98c6:	f7d5 eb8a 	blx	27efdc <_stack+0x1fefdc>
  2a98ca:	60a8      	str	r0, [r5, #8]
  2a98cc:	1c28      	adds	r0, r5, #0
  2a98ce:	f7e6 fad3 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2a98d2:	993e      	ldr	r1, [sp, #248]
  2a98d4:	6803      	ldr	r3, [r0, #0]
  2a98d6:	600b      	str	r3, [r1, #0]
  2a98d8:	6843      	ldr	r3, [r0, #4]
  2a98da:	604b      	str	r3, [r1, #4]
  2a98dc:	6883      	ldr	r3, [r0, #8]
  2a98de:	2001      	movs	r0, #1
  2a98e0:	608b      	str	r3, [r1, #8]
  2a98e2:	b033      	add	sp, #204
  2a98e4:	bc3c      	pop	{r2, r3, r4, r5}
  2a98e6:	4690      	mov	r8, r2
  2a98e8:	4699      	mov	r9, r3
  2a98ea:	46a2      	mov	sl, r4
  2a98ec:	46ab      	mov	fp, r5
  2a98ee:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a98f0:	2000      	movs	r0, #0
  2a98f2:	e7f6      	b.n	2a98e2 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x312>
  2a98f4:	42c80000 	.word	0x42c80000
  2a98f8:	497423f0 	.word	0x497423f0
  2a98fc:	9806      	ldr	r0, [sp, #24]
  2a98fe:	4649      	mov	r1, r9
  2a9900:	f7d4 efd0 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9904:	4659      	mov	r1, fp
  2a9906:	9006      	str	r0, [sp, #24]
  2a9908:	9807      	ldr	r0, [sp, #28]
  2a990a:	f7d4 efcc 	blx	27e8a4 <_stack+0x1fe8a4>
  2a990e:	9909      	ldr	r1, [sp, #36]
  2a9910:	9007      	str	r0, [sp, #28]
  2a9912:	980a      	ldr	r0, [sp, #40]
  2a9914:	f7d4 efc6 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9918:	4649      	mov	r1, r9
  2a991a:	4682      	mov	sl, r0
  2a991c:	9804      	ldr	r0, [sp, #16]
  2a991e:	f7d4 efc2 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9922:	4659      	mov	r1, fp
  2a9924:	1c07      	adds	r7, r0, #0
  2a9926:	9805      	ldr	r0, [sp, #20]
  2a9928:	f7d4 efbc 	blx	27e8a4 <_stack+0x1fe8a4>
  2a992c:	9909      	ldr	r1, [sp, #36]
  2a992e:	1c04      	adds	r4, r0, #0
  2a9930:	9808      	ldr	r0, [sp, #32]
  2a9932:	f7d4 efb8 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9936:	9a07      	ldr	r2, [sp, #28]
  2a9938:	2380      	movs	r3, #128
  2a993a:	061b      	lsls	r3, r3, #24
  2a993c:	18d1      	adds	r1, r2, r3
  2a993e:	1c06      	adds	r6, r0, #0
  2a9940:	f7d5 ec24 	blx	27f18c <_stack+0x1ff18c>
  2a9944:	1c21      	adds	r1, r4, #0
  2a9946:	4680      	mov	r8, r0
  2a9948:	4650      	mov	r0, sl
  2a994a:	f7d5 ec20 	blx	27f18c <_stack+0x1ff18c>
  2a994e:	1c01      	adds	r1, r0, #0
  2a9950:	4640      	mov	r0, r8
  2a9952:	f7d5 eb44 	blx	27efdc <_stack+0x1fefdc>
  2a9956:	9017      	str	r0, [sp, #92]
  2a9958:	2080      	movs	r0, #128
  2a995a:	0600      	lsls	r0, r0, #24
  2a995c:	1c01      	adds	r1, r0, #0
  2a995e:	4451      	add	r1, sl
  2a9960:	1c38      	adds	r0, r7, #0
  2a9962:	f7d5 ec14 	blx	27f18c <_stack+0x1ff18c>
  2a9966:	1c31      	adds	r1, r6, #0
  2a9968:	4680      	mov	r8, r0
  2a996a:	9806      	ldr	r0, [sp, #24]
  2a996c:	f7d5 ec0e 	blx	27f18c <_stack+0x1ff18c>
  2a9970:	1c01      	adds	r1, r0, #0
  2a9972:	4640      	mov	r0, r8
  2a9974:	f7d5 eb32 	blx	27efdc <_stack+0x1fefdc>
  2a9978:	ad17      	add	r5, sp, #92
  2a997a:	6068      	str	r0, [r5, #4]
  2a997c:	9a06      	ldr	r2, [sp, #24]
  2a997e:	2380      	movs	r3, #128
  2a9980:	061b      	lsls	r3, r3, #24
  2a9982:	18d1      	adds	r1, r2, r3
  2a9984:	1c20      	adds	r0, r4, #0
  2a9986:	f7d5 ec02 	blx	27f18c <_stack+0x1ff18c>
  2a998a:	1c04      	adds	r4, r0, #0
  2a998c:	9807      	ldr	r0, [sp, #28]
  2a998e:	1c39      	adds	r1, r7, #0
  2a9990:	f7d5 ebfc 	blx	27f18c <_stack+0x1ff18c>
  2a9994:	1c01      	adds	r1, r0, #0
  2a9996:	1c20      	adds	r0, r4, #0
  2a9998:	f7d5 eb20 	blx	27efdc <_stack+0x1fefdc>
  2a999c:	60a8      	str	r0, [r5, #8]
  2a999e:	1c28      	adds	r0, r5, #0
  2a99a0:	f7e6 fa6a 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2a99a4:	6842      	ldr	r2, [r0, #4]
  2a99a6:	6883      	ldr	r3, [r0, #8]
  2a99a8:	2180      	movs	r1, #128
  2a99aa:	0609      	lsls	r1, r1, #24
  2a99ac:	1852      	adds	r2, r2, r1
  2a99ae:	185b      	adds	r3, r3, r1
  2a99b0:	6801      	ldr	r1, [r0, #0]
  2a99b2:	2080      	movs	r0, #128
  2a99b4:	0600      	lsls	r0, r0, #24
  2a99b6:	1809      	adds	r1, r1, r0
  2a99b8:	983e      	ldr	r0, [sp, #248]
  2a99ba:	6001      	str	r1, [r0, #0]
  2a99bc:	6042      	str	r2, [r0, #4]
  2a99be:	6083      	str	r3, [r0, #8]
  2a99c0:	2001      	movs	r0, #1
  2a99c2:	e78e      	b.n	2a98e2 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x312>
  2a99c4:	9804      	ldr	r0, [sp, #16]
  2a99c6:	4649      	mov	r1, r9
  2a99c8:	f7d4 ef6c 	blx	27e8a4 <_stack+0x1fe8a4>
  2a99cc:	4659      	mov	r1, fp
  2a99ce:	9004      	str	r0, [sp, #16]
  2a99d0:	9805      	ldr	r0, [sp, #20]
  2a99d2:	f7d4 ef68 	blx	27e8a4 <_stack+0x1fe8a4>
  2a99d6:	9909      	ldr	r1, [sp, #36]
  2a99d8:	9005      	str	r0, [sp, #20]
  2a99da:	9808      	ldr	r0, [sp, #32]
  2a99dc:	f7d4 ef62 	blx	27e8a4 <_stack+0x1fe8a4>
  2a99e0:	4649      	mov	r1, r9
  2a99e2:	1c07      	adds	r7, r0, #0
  2a99e4:	9806      	ldr	r0, [sp, #24]
  2a99e6:	f7d4 ef5e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a99ea:	4659      	mov	r1, fp
  2a99ec:	4680      	mov	r8, r0
  2a99ee:	9807      	ldr	r0, [sp, #28]
  2a99f0:	f7d4 ef58 	blx	27e8a4 <_stack+0x1fe8a4>
  2a99f4:	9909      	ldr	r1, [sp, #36]
  2a99f6:	1c04      	adds	r4, r0, #0
  2a99f8:	980a      	ldr	r0, [sp, #40]
  2a99fa:	f7d4 ef54 	blx	27e8a4 <_stack+0x1fe8a4>
  2a99fe:	9a05      	ldr	r2, [sp, #20]
  2a9a00:	2380      	movs	r3, #128
  2a9a02:	061b      	lsls	r3, r3, #24
  2a9a04:	18d1      	adds	r1, r2, r3
  2a9a06:	1c06      	adds	r6, r0, #0
  2a9a08:	f7d5 ebc0 	blx	27f18c <_stack+0x1ff18c>
  2a9a0c:	1c21      	adds	r1, r4, #0
  2a9a0e:	4682      	mov	sl, r0
  2a9a10:	1c38      	adds	r0, r7, #0
  2a9a12:	f7d5 ebbc 	blx	27f18c <_stack+0x1ff18c>
  2a9a16:	1c01      	adds	r1, r0, #0
  2a9a18:	4650      	mov	r0, sl
  2a9a1a:	f7d5 eae0 	blx	27efdc <_stack+0x1fefdc>
  2a9a1e:	901a      	str	r0, [sp, #104]
  2a9a20:	2080      	movs	r0, #128
  2a9a22:	0600      	lsls	r0, r0, #24
  2a9a24:	1839      	adds	r1, r7, r0
  2a9a26:	4640      	mov	r0, r8
  2a9a28:	f7d5 ebb0 	blx	27f18c <_stack+0x1ff18c>
  2a9a2c:	1c31      	adds	r1, r6, #0
  2a9a2e:	1c07      	adds	r7, r0, #0
  2a9a30:	9804      	ldr	r0, [sp, #16]
  2a9a32:	f7d5 ebac 	blx	27f18c <_stack+0x1ff18c>
  2a9a36:	1c01      	adds	r1, r0, #0
  2a9a38:	1c38      	adds	r0, r7, #0
  2a9a3a:	f7d5 ead0 	blx	27efdc <_stack+0x1fefdc>
  2a9a3e:	ad1a      	add	r5, sp, #104
  2a9a40:	6068      	str	r0, [r5, #4]
  2a9a42:	9a04      	ldr	r2, [sp, #16]
  2a9a44:	2380      	movs	r3, #128
  2a9a46:	061b      	lsls	r3, r3, #24
  2a9a48:	18d1      	adds	r1, r2, r3
  2a9a4a:	1c20      	adds	r0, r4, #0
  2a9a4c:	f7d5 eb9e 	blx	27f18c <_stack+0x1ff18c>
  2a9a50:	4641      	mov	r1, r8
  2a9a52:	1c04      	adds	r4, r0, #0
  2a9a54:	9805      	ldr	r0, [sp, #20]
  2a9a56:	e732      	b.n	2a98be <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_+0x2ee>
