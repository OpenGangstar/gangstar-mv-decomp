/* _ZN13VehicleCamera4initEP11LevelObjecti
 * VehicleCamera::init(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52500
 * Address: 0x00354611  Size: 0x164
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: VehicleCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52500
 * Status: analysis listing
 */

00354610 <_ZN13VehicleCamera4initEP11LevelObjecti>:
  354610:	b5f0      	push	{r4, r5, r6, r7, lr}
  354612:	4657      	mov	r7, sl
  354614:	4646      	mov	r6, r8
  354616:	b4c0      	push	{r6, r7}
  354618:	1c04      	adds	r4, r0, #0
  35461a:	2200      	movs	r2, #0
  35461c:	b097      	sub	sp, #92
  35461e:	f7fb fd29 	bl	350074 <_ZN6Camera4initEP11LevelObjecti>
  354622:	6865      	ldr	r5, [r4, #4]
  354624:	2200      	movs	r2, #0
  354626:	2358      	movs	r3, #88
  354628:	54e2      	strb	r2, [r4, r3]
  35462a:	2d00      	cmp	r5, #0
  35462c:	d100      	bne.n	354630 <_ZN13VehicleCamera4initEP11LevelObjecti+0x20>
  35462e:	e09a      	b.n	354766 <_ZN13VehicleCamera4initEP11LevelObjecti+0x156>
  354630:	692b      	ldr	r3, [r5, #16]
  354632:	2b00      	cmp	r3, #0
  354634:	d100      	bne.n	354638 <_ZN13VehicleCamera4initEP11LevelObjecti+0x28>
  354636:	e096      	b.n	354766 <_ZN13VehicleCamera4initEP11LevelObjecti+0x156>
  354638:	23ed      	movs	r3, #237
  35463a:	009b      	lsls	r3, r3, #2
  35463c:	58e8      	ldr	r0, [r5, r3]
  35463e:	4698      	mov	r8, r3
  354640:	f72a eba6 	blx	27ed90 <_stack+0x1fed90>
  354644:	62e0      	str	r0, [r4, #44]
  354646:	682b      	ldr	r3, [r5, #0]
  354648:	ae13      	add	r6, sp, #76
  35464a:	1c30      	adds	r0, r6, #0
  35464c:	1c29      	adds	r1, r5, #0
  35464e:	6ddb      	ldr	r3, [r3, #92]
  354650:	4798      	blx	r3
  354652:	68b3      	ldr	r3, [r6, #8]
  354654:	6861      	ldr	r1, [r4, #4]
  354656:	ae10      	add	r6, sp, #64
  354658:	64e3      	str	r3, [r4, #76]
  35465a:	680b      	ldr	r3, [r1, #0]
  35465c:	1c30      	adds	r0, r6, #0
  35465e:	6e9b      	ldr	r3, [r3, #104]
  354660:	4798      	blx	r3
  354662:	6865      	ldr	r5, [r4, #4]
  354664:	23f0      	movs	r3, #240
  354666:	009b      	lsls	r3, r3, #2
  354668:	58e8      	ldr	r0, [r5, r3]
  35466a:	f72a eb92 	blx	27ed90 <_stack+0x1fed90>
  35466e:	6871      	ldr	r1, [r6, #4]
  354670:	1c07      	adds	r7, r0, #0
  354672:	f72a ed8c 	blx	27f18c <_stack+0x1ff18c>
  354676:	68b1      	ldr	r1, [r6, #8]
  354678:	4682      	mov	sl, r0
  35467a:	1c38      	adds	r0, r7, #0
  35467c:	f72a ed86 	blx	27f18c <_stack+0x1ff18c>
  354680:	9910      	ldr	r1, [sp, #64]
  354682:	1c06      	adds	r6, r0, #0
  354684:	1c38      	adds	r0, r7, #0
  354686:	f72a ed82 	blx	27f18c <_stack+0x1ff18c>
  35468a:	4653      	mov	r3, sl
  35468c:	63a3      	str	r3, [r4, #56]
  35468e:	23ef      	movs	r3, #239
  354690:	63e6      	str	r6, [r4, #60]
  354692:	009b      	lsls	r3, r3, #2
  354694:	6360      	str	r0, [r4, #52]
  354696:	58e8      	ldr	r0, [r5, r3]
  354698:	f72a eb7a 	blx	27ed90 <_stack+0x1fed90>
  35469c:	63e0      	str	r0, [r4, #60]
  35469e:	682b      	ldr	r3, [r5, #0]
  3546a0:	ae0d      	add	r6, sp, #52
  3546a2:	1c30      	adds	r0, r6, #0
  3546a4:	6ddb      	ldr	r3, [r3, #92]
  3546a6:	1c29      	adds	r1, r5, #0
  3546a8:	4798      	blx	r3
  3546aa:	6ba1      	ldr	r1, [r4, #56]
  3546ac:	6870      	ldr	r0, [r6, #4]
  3546ae:	f72a ec96 	blx	27efdc <_stack+0x1fefdc>
  3546b2:	6be1      	ldr	r1, [r4, #60]
  3546b4:	1c07      	adds	r7, r0, #0
  3546b6:	68b0      	ldr	r0, [r6, #8]
  3546b8:	f72a ec90 	blx	27efdc <_stack+0x1fefdc>
  3546bc:	6b61      	ldr	r1, [r4, #52]
  3546be:	1c06      	adds	r6, r0, #0
  3546c0:	980d      	ldr	r0, [sp, #52]
  3546c2:	f72a ec8c 	blx	27efdc <_stack+0x1fefdc>
  3546c6:	ad0a      	add	r5, sp, #40
  3546c8:	606f      	str	r7, [r5, #4]
  3546ca:	60ae      	str	r6, [r5, #8]
  3546cc:	1c29      	adds	r1, r5, #0
  3546ce:	900a      	str	r0, [sp, #40]
  3546d0:	1c20      	adds	r0, r4, #0
  3546d2:	f7fb fc59 	bl	34ff88 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  3546d6:	6861      	ldr	r1, [r4, #4]
  3546d8:	ae07      	add	r6, sp, #28
  3546da:	1c30      	adds	r0, r6, #0
  3546dc:	680b      	ldr	r3, [r1, #0]
  3546de:	6e9b      	ldr	r3, [r3, #104]
  3546e0:	4798      	blx	r3
  3546e2:	6865      	ldr	r5, [r4, #4]
  3546e4:	4643      	mov	r3, r8
  3546e6:	58e8      	ldr	r0, [r5, r3]
  3546e8:	f72a eb52 	blx	27ed90 <_stack+0x1fed90>
  3546ec:	6871      	ldr	r1, [r6, #4]
  3546ee:	2380      	movs	r3, #128
  3546f0:	061b      	lsls	r3, r3, #24
  3546f2:	18c9      	adds	r1, r1, r3
  3546f4:	1c07      	adds	r7, r0, #0
  3546f6:	f72a ed4a 	blx	27f18c <_stack+0x1ff18c>
  3546fa:	68b1      	ldr	r1, [r6, #8]
  3546fc:	2380      	movs	r3, #128
  3546fe:	061b      	lsls	r3, r3, #24
  354700:	18c9      	adds	r1, r1, r3
  354702:	4680      	mov	r8, r0
  354704:	1c38      	adds	r0, r7, #0
  354706:	f72a ed42 	blx	27f18c <_stack+0x1ff18c>
  35470a:	9907      	ldr	r1, [sp, #28]
  35470c:	2380      	movs	r3, #128
  35470e:	061b      	lsls	r3, r3, #24
  354710:	18c9      	adds	r1, r1, r3
  354712:	1c06      	adds	r6, r0, #0
  354714:	1c38      	adds	r0, r7, #0
  354716:	f72a ed3a 	blx	27f18c <_stack+0x1ff18c>
  35471a:	4643      	mov	r3, r8
  35471c:	6463      	str	r3, [r4, #68]
  35471e:	23ee      	movs	r3, #238
  354720:	64a6      	str	r6, [r4, #72]
  354722:	009b      	lsls	r3, r3, #2
  354724:	6420      	str	r0, [r4, #64]
  354726:	58e8      	ldr	r0, [r5, r3]
  354728:	f72a eb32 	blx	27ed90 <_stack+0x1fed90>
  35472c:	64a0      	str	r0, [r4, #72]
  35472e:	682b      	ldr	r3, [r5, #0]
  354730:	ae04      	add	r6, sp, #16
  354732:	1c30      	adds	r0, r6, #0
  354734:	6ddb      	ldr	r3, [r3, #92]
  354736:	1c29      	adds	r1, r5, #0
  354738:	4798      	blx	r3
  35473a:	6c61      	ldr	r1, [r4, #68]
  35473c:	6870      	ldr	r0, [r6, #4]
  35473e:	f72a ec4e 	blx	27efdc <_stack+0x1fefdc>
  354742:	6ca1      	ldr	r1, [r4, #72]
  354744:	1c07      	adds	r7, r0, #0
  354746:	68b0      	ldr	r0, [r6, #8]
  354748:	f72a ec48 	blx	27efdc <_stack+0x1fefdc>
  35474c:	6c21      	ldr	r1, [r4, #64]
  35474e:	1c06      	adds	r6, r0, #0
  354750:	9804      	ldr	r0, [sp, #16]
  354752:	f72a ec44 	blx	27efdc <_stack+0x1fefdc>
  354756:	ad01      	add	r5, sp, #4
  354758:	9001      	str	r0, [sp, #4]
  35475a:	606f      	str	r7, [r5, #4]
  35475c:	60ae      	str	r6, [r5, #8]
  35475e:	1c20      	adds	r0, r4, #0
  354760:	1c29      	adds	r1, r5, #0
  354762:	f7fb fc09 	bl	34ff78 <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  354766:	2300      	movs	r3, #0
  354768:	b017      	add	sp, #92
  35476a:	6323      	str	r3, [r4, #48]
  35476c:	bc0c      	pop	{r2, r3}
  35476e:	4690      	mov	r8, r2
  354770:	469a      	mov	sl, r3
  354772:	bdf0      	pop	{r4, r5, r6, r7, pc}
