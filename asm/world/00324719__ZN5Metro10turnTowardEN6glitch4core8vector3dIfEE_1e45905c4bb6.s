/* _ZN5Metro10turnTowardEN6glitch4core8vector3dIfEE
 * Metro::turnToward(glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72413
 * Address: 0x00324719  Size: 0x19a
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Metro
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72413
 * Status: analysis listing
 */

00324718 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEE>:
  324718:	b5f0      	push	{r4, r5, r6, r7, lr}
  32471a:	465f      	mov	r7, fp
  32471c:	4656      	mov	r6, sl
  32471e:	464d      	mov	r5, r9
  324720:	4644      	mov	r4, r8
  324722:	b4f0      	push	{r4, r5, r6, r7}
  324724:	6803      	ldr	r3, [r0, #0]
  324726:	b0a5      	sub	sp, #148
  324728:	1c06      	adds	r6, r0, #0
  32472a:	ac21      	add	r4, sp, #132
  32472c:	6ddb      	ldr	r3, [r3, #92]
  32472e:	1c0d      	adds	r5, r1, #0
  324730:	1c20      	adds	r0, r4, #0
  324732:	1c31      	adds	r1, r6, #0
  324734:	4798      	blx	r3
  324736:	6868      	ldr	r0, [r5, #4]
  324738:	6861      	ldr	r1, [r4, #4]
  32473a:	f75a e8b4 	blx	27e8a4 <_stack+0x1fe8a4>
  32473e:	68a1      	ldr	r1, [r4, #8]
  324740:	4680      	mov	r8, r0
  324742:	68a8      	ldr	r0, [r5, #8]
  324744:	f75a e8ae 	blx	27e8a4 <_stack+0x1fe8a4>
  324748:	9921      	ldr	r1, [sp, #132]
  32474a:	1c07      	adds	r7, r0, #0
  32474c:	6828      	ldr	r0, [r5, #0]
  32474e:	f75a e8aa 	blx	27e8a4 <_stack+0x1fe8a4>
  324752:	ac1e      	add	r4, sp, #120
  324754:	4642      	mov	r2, r8
  324756:	901e      	str	r0, [sp, #120]
  324758:	6062      	str	r2, [r4, #4]
  32475a:	60a7      	str	r7, [r4, #8]
  32475c:	1c20      	adds	r0, r4, #0
  32475e:	f76b fb8b 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  324762:	6803      	ldr	r3, [r0, #0]
  324764:	2280      	movs	r2, #128
  324766:	0612      	lsls	r2, r2, #24
  324768:	6847      	ldr	r7, [r0, #4]
  32476a:	469b      	mov	fp, r3
  32476c:	6880      	ldr	r0, [r0, #8]
  32476e:	1c13      	adds	r3, r2, #0
  324770:	445b      	add	r3, fp
  324772:	9303      	str	r3, [sp, #12]
  324774:	1c39      	adds	r1, r7, #0
  324776:	9001      	str	r0, [sp, #4]
  324778:	9803      	ldr	r0, [sp, #12]
  32477a:	f759 ee4e 	blx	27e418 <_stack+0x1fe418>
  32477e:	4680      	mov	r8, r0
  324780:	6af0      	ldr	r0, [r6, #44]
  324782:	4642      	mov	r2, r8
  324784:	2400      	movs	r4, #0
  324786:	1d01      	adds	r1, r0, #4
  324788:	f242 feec 	bl	567564 <_ZN6b2Body8SetXFormERK6b2Vec2f>
  32478c:	23fe      	movs	r3, #254
  32478e:	aa11      	add	r2, sp, #68
  324790:	059b      	lsls	r3, r3, #22
  324792:	4691      	mov	r9, r2
  324794:	6054      	str	r4, [r2, #4]
  324796:	6094      	str	r4, [r2, #8]
  324798:	60d3      	str	r3, [r2, #12]
  32479a:	aa0d      	add	r2, sp, #52
  32479c:	4692      	mov	sl, r2
  32479e:	6054      	str	r4, [r2, #4]
  3247a0:	6094      	str	r4, [r2, #8]
  3247a2:	60d3      	str	r3, [r2, #12]
  3247a4:	2280      	movs	r2, #128
  3247a6:	0612      	lsls	r2, r2, #24
  3247a8:	ad09      	add	r5, sp, #36
  3247aa:	1c11      	adds	r1, r2, #0
  3247ac:	aa1b      	add	r2, sp, #108
  3247ae:	606c      	str	r4, [r5, #4]
  3247b0:	60ac      	str	r4, [r5, #8]
  3247b2:	60eb      	str	r3, [r5, #12]
  3247b4:	9411      	str	r4, [sp, #68]
  3247b6:	940d      	str	r4, [sp, #52]
  3247b8:	9409      	str	r4, [sp, #36]
  3247ba:	4441      	add	r1, r8
  3247bc:	6054      	str	r4, [r2, #4]
  3247be:	6093      	str	r3, [r2, #8]
  3247c0:	4648      	mov	r0, r9
  3247c2:	941b      	str	r4, [sp, #108]
  3247c4:	f780 fc5e 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  3247c8:	466b      	mov	r3, sp
  3247ca:	2280      	movs	r2, #128
  3247cc:	3360      	adds	r3, #96
  3247ce:	0612      	lsls	r2, r2, #24
  3247d0:	46b8      	mov	r8, r7
  3247d2:	9801      	ldr	r0, [sp, #4]
  3247d4:	1c21      	adds	r1, r4, #0
  3247d6:	4490      	add	r8, r2
  3247d8:	9302      	str	r3, [sp, #8]
  3247da:	f75a ecd8 	blx	27f18c <_stack+0x1ff18c>
  3247de:	1c01      	adds	r1, r0, #0
  3247e0:	4640      	mov	r0, r8
  3247e2:	f75a ebfc 	blx	27efdc <_stack+0x1fefdc>
  3247e6:	9b01      	ldr	r3, [sp, #4]
  3247e8:	2280      	movs	r2, #128
  3247ea:	0612      	lsls	r2, r2, #24
  3247ec:	9018      	str	r0, [sp, #96]
  3247ee:	1c21      	adds	r1, r4, #0
  3247f0:	1898      	adds	r0, r3, r2
  3247f2:	f75a eccc 	blx	27f18c <_stack+0x1ff18c>
  3247f6:	1c01      	adds	r1, r0, #0
  3247f8:	4658      	mov	r0, fp
  3247fa:	f75a ebf0 	blx	27efdc <_stack+0x1fefdc>
  3247fe:	9b02      	ldr	r3, [sp, #8]
  324800:	1c21      	adds	r1, r4, #0
  324802:	6058      	str	r0, [r3, #4]
  324804:	9803      	ldr	r0, [sp, #12]
  324806:	f75a ecc2 	blx	27f18c <_stack+0x1ff18c>
  32480a:	1c21      	adds	r1, r4, #0
  32480c:	4680      	mov	r8, r0
  32480e:	1c38      	adds	r0, r7, #0
  324810:	f75a ecbc 	blx	27f18c <_stack+0x1ff18c>
  324814:	1c01      	adds	r1, r0, #0
  324816:	4640      	mov	r0, r8
  324818:	f75a ebe0 	blx	27efdc <_stack+0x1fefdc>
  32481c:	9a02      	ldr	r2, [sp, #8]
  32481e:	6090      	str	r0, [r2, #8]
  324820:	1c10      	adds	r0, r2, #0
  324822:	f76b fb29 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  324826:	ab15      	add	r3, sp, #84
  324828:	465a      	mov	r2, fp
  32482a:	605f      	str	r7, [r3, #4]
  32482c:	609c      	str	r4, [r3, #8]
  32482e:	1c18      	adds	r0, r3, #0
  324830:	4698      	mov	r8, r3
  324832:	9215      	str	r2, [sp, #84]
  324834:	f76b fb20 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  324838:	9915      	ldr	r1, [sp, #84]
  32483a:	4658      	mov	r0, fp
  32483c:	f75a eca6 	blx	27f18c <_stack+0x1ff18c>
  324840:	4643      	mov	r3, r8
  324842:	6859      	ldr	r1, [r3, #4]
  324844:	1c04      	adds	r4, r0, #0
  324846:	1c38      	adds	r0, r7, #0
  324848:	f75a eca0 	blx	27f18c <_stack+0x1ff18c>
  32484c:	1c01      	adds	r1, r0, #0
  32484e:	1c20      	adds	r0, r4, #0
  324850:	f75a ebc4 	blx	27efdc <_stack+0x1fefdc>
  324854:	4642      	mov	r2, r8
  324856:	6891      	ldr	r1, [r2, #8]
  324858:	1c04      	adds	r4, r0, #0
  32485a:	9801      	ldr	r0, [sp, #4]
  32485c:	f75a ec96 	blx	27f18c <_stack+0x1ff18c>
  324860:	1c01      	adds	r1, r0, #0
  324862:	1c20      	adds	r0, r4, #0
  324864:	f75a ebba 	blx	27efdc <_stack+0x1fefdc>
  324868:	1c01      	adds	r1, r0, #0
  32486a:	9801      	ldr	r0, [sp, #4]
  32486c:	f759 edd4 	blx	27e418 <_stack+0x1fe418>
  324870:	ac05      	add	r4, sp, #20
  324872:	1c01      	adds	r1, r0, #0
  324874:	9a02      	ldr	r2, [sp, #8]
  324876:	4650      	mov	r0, sl
  324878:	f780 fc04 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  32487c:	4651      	mov	r1, sl
  32487e:	464a      	mov	r2, r9
  324880:	1c20      	adds	r0, r4, #0
  324882:	f7e7 facd 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  324886:	9b05      	ldr	r3, [sp, #20]
  324888:	1c29      	adds	r1, r5, #0
  32488a:	9309      	str	r3, [sp, #36]
  32488c:	6863      	ldr	r3, [r4, #4]
  32488e:	606b      	str	r3, [r5, #4]
  324890:	68a3      	ldr	r3, [r4, #8]
  324892:	60ab      	str	r3, [r5, #8]
  324894:	68e3      	ldr	r3, [r4, #12]
  324896:	60eb      	str	r3, [r5, #12]
  324898:	6930      	ldr	r0, [r6, #16]
  32489a:	239c      	movs	r3, #156
  32489c:	6802      	ldr	r2, [r0, #0]
  32489e:	58d3      	ldr	r3, [r2, r3]
  3248a0:	4798      	blx	r3
  3248a2:	b025      	add	sp, #148
  3248a4:	2000      	movs	r0, #0
  3248a6:	bc3c      	pop	{r2, r3, r4, r5}
  3248a8:	4690      	mov	r8, r2
  3248aa:	4699      	mov	r9, r3
  3248ac:	46a2      	mov	sl, r4
  3248ae:	46ab      	mov	fp, r5
  3248b0:	bdf0      	pop	{r4, r5, r6, r7, pc}
