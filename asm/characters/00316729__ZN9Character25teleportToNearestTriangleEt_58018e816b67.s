/* _ZN9Character25teleportToNearestTriangleEt
 * Character::teleportToNearestTriangle(unsigned short)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65458
 * Address: 0x00316729  Size: 0x112
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65458
 * Status: analysis listing
 */

00316728 <_ZN9Character25teleportToNearestTriangleEt>:
  316728:	b5f0      	push	{r4, r5, r6, r7, lr}
  31672a:	4657      	mov	r7, sl
  31672c:	464e      	mov	r6, r9
  31672e:	4645      	mov	r5, r8
  316730:	b4e0      	push	{r5, r6, r7}
  316732:	b09a      	sub	sp, #104
  316734:	1c04      	adds	r4, r0, #0
  316736:	4689      	mov	r9, r1
  316738:	f778 f80a 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  31673c:	2800      	cmp	r0, #0
  31673e:	d000      	beq.n	316742 <_ZN9Character25teleportToNearestTriangleEt+0x1a>
  316740:	e073      	b.n	31682a <_ZN9Character25teleportToNearestTriangleEt+0x102>
  316742:	6823      	ldr	r3, [r4, #0]
  316744:	ae13      	add	r6, sp, #76
  316746:	1c30      	adds	r0, r6, #0
  316748:	1c21      	adds	r1, r4, #0
  31674a:	6ddb      	ldr	r3, [r3, #92]
  31674c:	4798      	blx	r3
  31674e:	af16      	add	r7, sp, #88
  316750:	2266      	movs	r2, #102
  316752:	2500      	movs	r5, #0
  316754:	446a      	add	r2, sp
  316756:	1c38      	adds	r0, r7, #0
  316758:	4649      	mov	r1, r9
  31675a:	1c33      	adds	r3, r6, #0
  31675c:	4692      	mov	sl, r2
  31675e:	9500      	str	r5, [sp, #0]
  316760:	9501      	str	r5, [sp, #4]
  316762:	f799 f86f 	bl	2af844 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff>
  316766:	6823      	ldr	r3, [r4, #0]
  316768:	1c39      	adds	r1, r7, #0
  31676a:	1c20      	adds	r0, r4, #0
  31676c:	6edb      	ldr	r3, [r3, #108]
  31676e:	4798      	blx	r3
  316770:	23fe      	movs	r3, #254
  316772:	ae06      	add	r6, sp, #24
  316774:	aa10      	add	r2, sp, #64
  316776:	059b      	lsls	r3, r3, #22
  316778:	6075      	str	r5, [r6, #4]
  31677a:	60b5      	str	r5, [r6, #8]
  31677c:	60f3      	str	r3, [r6, #12]
  31677e:	9506      	str	r5, [sp, #24]
  316780:	6055      	str	r5, [r2, #4]
  316782:	6093      	str	r3, [r2, #8]
  316784:	6920      	ldr	r0, [r4, #16]
  316786:	9510      	str	r5, [sp, #64]
  316788:	4690      	mov	r8, r2
  31678a:	6803      	ldr	r3, [r0, #0]
  31678c:	ad02      	add	r5, sp, #8
  31678e:	6b9b      	ldr	r3, [r3, #56]
  316790:	4798      	blx	r3
  316792:	6a41      	ldr	r1, [r0, #36]
  316794:	6a83      	ldr	r3, [r0, #40]
  316796:	6a00      	ldr	r0, [r0, #32]
  316798:	aa0d      	add	r2, sp, #52
  31679a:	6051      	str	r1, [r2, #4]
  31679c:	900d      	str	r0, [sp, #52]
  31679e:	4641      	mov	r1, r8
  3167a0:	6093      	str	r3, [r2, #8]
  3167a2:	1c30      	adds	r0, r6, #0
  3167a4:	f792 f8e8 	bl	2a8978 <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  3167a8:	6823      	ldr	r3, [r4, #0]
  3167aa:	1c20      	adds	r0, r4, #0
  3167ac:	6f5a      	ldr	r2, [r3, #116]
  3167ae:	6e1b      	ldr	r3, [r3, #96]
  3167b0:	4690      	mov	r8, r2
  3167b2:	4798      	blx	r3
  3167b4:	1c31      	adds	r1, r6, #0
  3167b6:	1c02      	adds	r2, r0, #0
  3167b8:	1c28      	adds	r0, r5, #0
  3167ba:	f7f5 fb31 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  3167be:	1c20      	adds	r0, r4, #0
  3167c0:	1c29      	adds	r1, r5, #0
  3167c2:	47c0      	blx	r8
  3167c4:	4653      	mov	r3, sl
  3167c6:	881b      	ldrh	r3, [r3, #0]
  3167c8:	69a6      	ldr	r6, [r4, #24]
  3167ca:	ad0a      	add	r5, sp, #40
  3167cc:	4698      	mov	r8, r3
  3167ce:	6823      	ldr	r3, [r4, #0]
  3167d0:	1c28      	adds	r0, r5, #0
  3167d2:	1c21      	adds	r1, r4, #0
  3167d4:	6ddb      	ldr	r3, [r3, #92]
  3167d6:	4798      	blx	r3
  3167d8:	4649      	mov	r1, r9
  3167da:	1c30      	adds	r0, r6, #0
  3167dc:	4642      	mov	r2, r8
  3167de:	1c2b      	adds	r3, r5, #0
  3167e0:	f799 f9a0 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  3167e4:	6822      	ldr	r2, [r4, #0]
  3167e6:	239c      	movs	r3, #156
  3167e8:	1c20      	adds	r0, r4, #0
  3167ea:	58d3      	ldr	r3, [r2, r3]
  3167ec:	69a5      	ldr	r5, [r4, #24]
  3167ee:	4798      	blx	r3
  3167f0:	1c03      	adds	r3, r0, #0
  3167f2:	6899      	ldr	r1, [r3, #8]
  3167f4:	6940      	ldr	r0, [r0, #20]
  3167f6:	f768 e856 	blx	27e8a4 <_stack+0x1fe8a4>
  3167fa:	1c39      	adds	r1, r7, #0
  3167fc:	1c02      	adds	r2, r0, #0
  3167fe:	2300      	movs	r3, #0
  316800:	1c28      	adds	r0, r5, #0
  316802:	9300      	str	r3, [sp, #0]
  316804:	f798 f916 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  316808:	60b8      	str	r0, [r7, #8]
  31680a:	6823      	ldr	r3, [r4, #0]
  31680c:	1c39      	adds	r1, r7, #0
  31680e:	1c20      	adds	r0, r4, #0
  316810:	6edb      	ldr	r3, [r3, #108]
  316812:	4798      	blx	r3
  316814:	1c20      	adds	r0, r4, #0
  316816:	f7ff ff0b 	bl	316630 <_ZN9Character8goToIdleEv>
  31681a:	4652      	mov	r2, sl
  31681c:	b01a      	add	sp, #104
  31681e:	8810      	ldrh	r0, [r2, #0]
  316820:	bc1c      	pop	{r2, r3, r4}
  316822:	4690      	mov	r8, r2
  316824:	4699      	mov	r9, r3
  316826:	46a2      	mov	sl, r4
  316828:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31682a:	6822      	ldr	r2, [r4, #0]
  31682c:	23a6      	movs	r3, #166
  31682e:	005b      	lsls	r3, r3, #1
  316830:	58d3      	ldr	r3, [r2, r3]
  316832:	1c20      	adds	r0, r4, #0
  316834:	2100      	movs	r1, #0
  316836:	4798      	blx	r3
  316838:	e783      	b.n	316742 <_ZN9Character25teleportToNearestTriangleEt+0x1a>
