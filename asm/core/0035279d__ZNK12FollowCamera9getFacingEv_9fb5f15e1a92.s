/* _ZNK12FollowCamera9getFacingEv
 * FollowCamera::getFacing() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61773
 * Address: 0x0035279d  Size: 0xbc
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61773
 * Status: analysis listing
 */

0035279c <_ZNK12FollowCamera9getFacingEv>:
  35279c:	b5f0      	push	{r4, r5, r6, r7, lr}
  35279e:	4657      	mov	r7, sl
  3527a0:	4646      	mov	r6, r8
  3527a2:	b4c0      	push	{r6, r7}
  3527a4:	2500      	movs	r5, #0
  3527a6:	6005      	str	r5, [r0, #0]
  3527a8:	6045      	str	r5, [r0, #4]
  3527aa:	6085      	str	r5, [r0, #8]
  3527ac:	1c0e      	adds	r6, r1, #0
  3527ae:	6849      	ldr	r1, [r1, #4]
  3527b0:	b085      	sub	sp, #20
  3527b2:	1c04      	adds	r4, r0, #0
  3527b4:	2900      	cmp	r1, #0
  3527b6:	d049      	beq.n	35284c <_ZNK12FollowCamera9getFacingEv+0xb0>
  3527b8:	680b      	ldr	r3, [r1, #0]
  3527ba:	af01      	add	r7, sp, #4
  3527bc:	1c38      	adds	r0, r7, #0
  3527be:	6ddb      	ldr	r3, [r3, #92]
  3527c0:	4798      	blx	r3
  3527c2:	68b1      	ldr	r1, [r6, #8]
  3527c4:	9801      	ldr	r0, [sp, #4]
  3527c6:	f72c e86e 	blx	27e8a4 <_stack+0x1fe8a4>
  3527ca:	68f1      	ldr	r1, [r6, #12]
  3527cc:	4680      	mov	r8, r0
  3527ce:	6878      	ldr	r0, [r7, #4]
  3527d0:	f72c e868 	blx	27e8a4 <_stack+0x1fe8a4>
  3527d4:	6931      	ldr	r1, [r6, #16]
  3527d6:	4682      	mov	sl, r0
  3527d8:	68b8      	ldr	r0, [r7, #8]
  3527da:	f72c e864 	blx	27e8a4 <_stack+0x1fe8a4>
  3527de:	4643      	mov	r3, r8
  3527e0:	6023      	str	r3, [r4, #0]
  3527e2:	4653      	mov	r3, sl
  3527e4:	6063      	str	r3, [r4, #4]
  3527e6:	2380      	movs	r3, #128
  3527e8:	061b      	lsls	r3, r3, #24
  3527ea:	1c29      	adds	r1, r5, #0
  3527ec:	60a0      	str	r0, [r4, #8]
  3527ee:	1c1f      	adds	r7, r3, #0
  3527f0:	1c06      	adds	r6, r0, #0
  3527f2:	f72c eccc 	blx	27f18c <_stack+0x1ff18c>
  3527f6:	4457      	add	r7, sl
  3527f8:	1c01      	adds	r1, r0, #0
  3527fa:	1c38      	adds	r0, r7, #0
  3527fc:	f72c ebee 	blx	27efdc <_stack+0x1fefdc>
  352800:	2380      	movs	r3, #128
  352802:	061b      	lsls	r3, r3, #24
  352804:	6020      	str	r0, [r4, #0]
  352806:	1c29      	adds	r1, r5, #0
  352808:	18f0      	adds	r0, r6, r3
  35280a:	f72c ecc0 	blx	27f18c <_stack+0x1ff18c>
  35280e:	1c01      	adds	r1, r0, #0
  352810:	4640      	mov	r0, r8
  352812:	f72c ebe4 	blx	27efdc <_stack+0x1fefdc>
  352816:	2380      	movs	r3, #128
  352818:	061b      	lsls	r3, r3, #24
  35281a:	6060      	str	r0, [r4, #4]
  35281c:	1c18      	adds	r0, r3, #0
  35281e:	1c29      	adds	r1, r5, #0
  352820:	4440      	add	r0, r8
  352822:	f72c ecb4 	blx	27f18c <_stack+0x1ff18c>
  352826:	1c29      	adds	r1, r5, #0
  352828:	1c06      	adds	r6, r0, #0
  35282a:	4650      	mov	r0, sl
  35282c:	f72c ecae 	blx	27f18c <_stack+0x1ff18c>
  352830:	1c01      	adds	r1, r0, #0
  352832:	1c30      	adds	r0, r6, #0
  352834:	f72c ebd2 	blx	27efdc <_stack+0x1fefdc>
  352838:	60a0      	str	r0, [r4, #8]
  35283a:	1c20      	adds	r0, r4, #0
  35283c:	f73d fb1c 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  352840:	6803      	ldr	r3, [r0, #0]
  352842:	6023      	str	r3, [r4, #0]
  352844:	6843      	ldr	r3, [r0, #4]
  352846:	6063      	str	r3, [r4, #4]
  352848:	6883      	ldr	r3, [r0, #8]
  35284a:	60a3      	str	r3, [r4, #8]
  35284c:	b005      	add	sp, #20
  35284e:	1c20      	adds	r0, r4, #0
  352850:	bc0c      	pop	{r2, r3}
  352852:	4690      	mov	r8, r2
  352854:	469a      	mov	sl, r3
  352856:	bdf0      	pop	{r4, r5, r6, r7, pc}
