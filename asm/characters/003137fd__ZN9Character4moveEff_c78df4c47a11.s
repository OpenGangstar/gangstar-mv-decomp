/* _ZN9Character4moveEff
 * Character::move(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55583
 * Address: 0x003137fd  Size: 0x1c4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55583
 * Status: analysis listing
 */

003137fc <_ZN9Character4moveEff>:
  3137fc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3137fe:	4647      	mov	r7, r8
  313800:	b480      	push	{r7}
  313802:	1c15      	adds	r5, r2, #0
  313804:	6802      	ldr	r2, [r0, #0]
  313806:	2388      	movs	r3, #136
  313808:	005b      	lsls	r3, r3, #1
  31380a:	b084      	sub	sp, #16
  31380c:	58d3      	ldr	r3, [r2, r3]
  31380e:	1c04      	adds	r4, r0, #0
  313810:	1c0e      	adds	r6, r1, #0
  313812:	4798      	blx	r3
  313814:	2800      	cmp	r0, #0
  313816:	d15b      	bne.n	3138d0 <_ZN9Character4moveEff+0xd4>
  313818:	4b60      	ldr	r3, [pc, #384]	(31399c <_ZN9Character4moveEff+0x1a0>)
  31381a:	5ce3      	ldrb	r3, [r4, r3]
  31381c:	2b00      	cmp	r3, #0
  31381e:	d010      	beq.n	313842 <_ZN9Character4moveEff+0x46>
  313820:	1c28      	adds	r0, r5, #0
  313822:	2100      	movs	r1, #0
  313824:	f76a eeac 	blx	27e580 <_stack+0x1fe580>
  313828:	2800      	cmp	r0, #0
  31382a:	d006      	beq.n	31383a <_ZN9Character4moveEff+0x3e>
  31382c:	4a5c      	ldr	r2, [pc, #368]	(3139a0 <_ZN9Character4moveEff+0x1a4>)
  31382e:	2301      	movs	r3, #1
  313830:	58a1      	ldr	r1, [r4, r2]
  313832:	4399      	bics	r1, r3
  313834:	50a1      	str	r1, [r4, r2]
  313836:	32f0      	adds	r2, #240
  313838:	54a3      	strb	r3, [r4, r2]
  31383a:	b004      	add	sp, #16
  31383c:	bc04      	pop	{r2}
  31383e:	4690      	mov	r8, r2
  313840:	bdf0      	pop	{r4, r5, r6, r7, pc}
  313842:	4b58      	ldr	r3, [pc, #352]	(3139a4 <_ZN9Character4moveEff+0x1a8>)
  313844:	5ce3      	ldrb	r3, [r4, r3]
  313846:	2b00      	cmp	r3, #0
  313848:	d1ea      	bne.n	313820 <_ZN9Character4moveEff+0x24>
  31384a:	4b57      	ldr	r3, [pc, #348]	(3139a8 <_ZN9Character4moveEff+0x1ac>)
  31384c:	58e3      	ldr	r3, [r4, r3]
  31384e:	2b00      	cmp	r3, #0
  313850:	d1e6      	bne.n	313820 <_ZN9Character4moveEff+0x24>
  313852:	23cf      	movs	r3, #207
  313854:	009b      	lsls	r3, r3, #2
  313856:	58e0      	ldr	r0, [r4, r3]
  313858:	f01c fab4 	bl	32fdc4 <_ZN16AnimationManager15isFullAnimationEi>
  31385c:	1c27      	adds	r7, r4, #0
  31385e:	372c      	adds	r7, #44
  313860:	2800      	cmp	r0, #0
  313862:	d13b      	bne.n	3138dc <_ZN9Character4moveEff+0xe0>
  313864:	1c38      	adds	r0, r7, #0
  313866:	2167      	movs	r1, #103
  313868:	f021 fed6 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31386c:	2800      	cmp	r0, #0
  31386e:	d145      	bne.n	3138fc <_ZN9Character4moveEff+0x100>
  313870:	2386      	movs	r3, #134
  313872:	00db      	lsls	r3, r3, #3
  313874:	2100      	movs	r1, #0
  313876:	54e1      	strb	r1, [r4, r3]
  313878:	2287      	movs	r2, #135
  31387a:	2301      	movs	r3, #1
  31387c:	425b      	negs	r3, r3
  31387e:	00d2      	lsls	r2, r2, #3
  313880:	50a3      	str	r3, [r4, r2]
  313882:	4a4a      	ldr	r2, [pc, #296]	(3139ac <_ZN9Character4moveEff+0x1b0>)
  313884:	4f4a      	ldr	r7, [pc, #296]	(3139b0 <_ZN9Character4moveEff+0x1b4>)
  313886:	50a1      	str	r1, [r4, r2]
  313888:	3208      	adds	r2, #8
  31388a:	50a3      	str	r3, [r4, r2]
  31388c:	2288      	movs	r2, #136
  31388e:	00d2      	lsls	r2, r2, #3
  313890:	50a3      	str	r3, [r4, r2]
  313892:	59e3      	ldr	r3, [r4, r7]
  313894:	2b00      	cmp	r3, #0
  313896:	d150      	bne.n	31393a <_ZN9Character4moveEff+0x13e>
  313898:	1c28      	adds	r0, r5, #0
  31389a:	2100      	movs	r1, #0
  31389c:	f76a ee70 	blx	27e580 <_stack+0x1fe580>
  3138a0:	2800      	cmp	r0, #0
  3138a2:	d031      	beq.n	313908 <_ZN9Character4moveEff+0x10c>
  3138a4:	4a3e      	ldr	r2, [pc, #248]	(3139a0 <_ZN9Character4moveEff+0x1a4>)
  3138a6:	2301      	movs	r3, #1
  3138a8:	58a1      	ldr	r1, [r4, r2]
  3138aa:	4399      	bics	r1, r3
  3138ac:	50a1      	str	r1, [r4, r2]
  3138ae:	32f0      	adds	r2, #240
  3138b0:	54a3      	strb	r3, [r4, r2]
  3138b2:	2201      	movs	r2, #1
  3138b4:	1c29      	adds	r1, r5, #0
  3138b6:	1c20      	adds	r0, r4, #0
  3138b8:	f7fb fada 	bl	30ee70 <_ZN9Character16setMoveAnimationEfb>
  3138bc:	23ec      	movs	r3, #236
  3138be:	009b      	lsls	r3, r3, #2
  3138c0:	5ce3      	ldrb	r3, [r4, r3]
  3138c2:	1c01      	adds	r1, r0, #0
  3138c4:	2b00      	cmp	r3, #0
  3138c6:	d0b8      	beq.n	31383a <_ZN9Character4moveEff+0x3e>
  3138c8:	1c20      	adds	r0, r4, #0
  3138ca:	f7f9 fbc3 	bl	30d054 <_ZN9Character18updateCameraOffsetEf>
  3138ce:	e7b4      	b.n	31383a <_ZN9Character4moveEff+0x3e>
  3138d0:	1c20      	adds	r0, r4, #0
  3138d2:	1c31      	adds	r1, r6, #0
  3138d4:	1c2a      	adds	r2, r5, #0
  3138d6:	f7fa ff0d 	bl	30e6f4 <_ZN9Character11moveCoveredEff>
  3138da:	e7ae      	b.n	31383a <_ZN9Character4moveEff+0x3e>
  3138dc:	1c38      	adds	r0, r7, #0
  3138de:	2101      	movs	r1, #1
  3138e0:	f021 fe9a 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  3138e4:	2800      	cmp	r0, #0
  3138e6:	d0bd      	beq.n	313864 <_ZN9Character4moveEff+0x68>
  3138e8:	2387      	movs	r3, #135
  3138ea:	00db      	lsls	r3, r3, #3
  3138ec:	58e3      	ldr	r3, [r4, r3]
  3138ee:	3301      	adds	r3, #1
  3138f0:	d0b8      	beq.n	313864 <_ZN9Character4moveEff+0x68>
  3138f2:	4b30      	ldr	r3, [pc, #192]	(3139b4 <_ZN9Character4moveEff+0x1b8>)
  3138f4:	5ce3      	ldrb	r3, [r4, r3]
  3138f6:	2b00      	cmp	r3, #0
  3138f8:	d1b4      	bne.n	313864 <_ZN9Character4moveEff+0x68>
  3138fa:	e79e      	b.n	31383a <_ZN9Character4moveEff+0x3e>
  3138fc:	1c38      	adds	r0, r7, #0
  3138fe:	f021 f963 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  313902:	2800      	cmp	r0, #0
  313904:	d099      	beq.n	31383a <_ZN9Character4moveEff+0x3e>
  313906:	e7b3      	b.n	313870 <_ZN9Character4moveEff+0x74>
  313908:	4b25      	ldr	r3, [pc, #148]	(3139a0 <_ZN9Character4moveEff+0x1a4>)
  31390a:	2201      	movs	r2, #1
  31390c:	1c20      	adds	r0, r4, #0
  31390e:	58e1      	ldr	r1, [r4, r3]
  313910:	430a      	orrs	r2, r1
  313912:	50e2      	str	r2, [r4, r3]
  313914:	f7f9 ff46 	bl	30d7a4 <_ZNK9Character8isLockedEv>
  313918:	2800      	cmp	r0, #0
  31391a:	d123      	bne.n	313964 <_ZN9Character4moveEff+0x168>
  31391c:	4668      	mov	r0, sp
  31391e:	1c21      	adds	r1, r4, #0
  313920:	1c32      	adds	r2, r6, #0
  313922:	1c2b      	adds	r3, r5, #0
  313924:	f7ff fe9c 	bl	313660 <_ZN9Character17calculateRotationEff>
  313928:	6920      	ldr	r0, [r4, #16]
  31392a:	239c      	movs	r3, #156
  31392c:	4669      	mov	r1, sp
  31392e:	6802      	ldr	r2, [r0, #0]
  313930:	58d3      	ldr	r3, [r2, r3]
  313932:	4798      	blx	r3
  313934:	4b20      	ldr	r3, [pc, #128]	(3139b8 <_ZN9Character4moveEff+0x1bc>)
  313936:	5ce2      	ldrb	r2, [r4, r3]
  313938:	e7bc      	b.n	3138b4 <_ZN9Character4moveEff+0xb8>
  31393a:	6823      	ldr	r3, [r4, #0]
  31393c:	229e      	movs	r2, #158
  31393e:	0052      	lsls	r2, r2, #1
  313940:	589b      	ldr	r3, [r3, r2]
  313942:	1c20      	adds	r0, r4, #0
  313944:	4690      	mov	r8, r2
  313946:	4798      	blx	r3
  313948:	2800      	cmp	r0, #0
  31394a:	d0a5      	beq.n	313898 <_ZN9Character4moveEff+0x9c>
  31394c:	6823      	ldr	r3, [r4, #0]
  31394e:	4642      	mov	r2, r8
  313950:	1c20      	adds	r0, r4, #0
  313952:	589b      	ldr	r3, [r3, r2]
  313954:	4798      	blx	r3
  313956:	f7b1 fe4b 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  31395a:	2800      	cmp	r0, #0
  31395c:	d09c      	beq.n	313898 <_ZN9Character4moveEff+0x9c>
  31395e:	2301      	movs	r3, #1
  313960:	51e3      	str	r3, [r4, r7]
  313962:	e799      	b.n	313898 <_ZN9Character4moveEff+0x9c>
  313964:	6823      	ldr	r3, [r4, #0]
  313966:	279e      	movs	r7, #158
  313968:	007f      	lsls	r7, r7, #1
  31396a:	59db      	ldr	r3, [r3, r7]
  31396c:	1c20      	adds	r0, r4, #0
  31396e:	4798      	blx	r3
  313970:	f7b1 fe3e 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  313974:	2800      	cmp	r0, #0
  313976:	d1d1      	bne.n	31391c <_ZN9Character4moveEff+0x120>
  313978:	6823      	ldr	r3, [r4, #0]
  31397a:	1c20      	adds	r0, r4, #0
  31397c:	59db      	ldr	r3, [r3, r7]
  31397e:	4798      	blx	r3
  313980:	f7b1 fdd0 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  313984:	280f      	cmp	r0, #15
  313986:	d1c9      	bne.n	31391c <_ZN9Character4moveEff+0x120>
  313988:	1c20      	adds	r0, r4, #0
  31398a:	1c31      	adds	r1, r6, #0
  31398c:	1c2a      	adds	r2, r5, #0
  31398e:	4b0b      	ldr	r3, [pc, #44]	(3139bc <_ZN9Character4moveEff+0x1c0>)
  313990:	f7f9 f804 	bl	30c99c <_ZN9Character9canRotateEfff>
  313994:	2800      	cmp	r0, #0
  313996:	d1c1      	bne.n	31391c <_ZN9Character4moveEff+0x120>
  313998:	e7cc      	b.n	313934 <_ZN9Character4moveEff+0x138>
  31399a:	46c0      	nop			(mov r8, r8)
  31399c:	00000455 	.word	0x00000455
  3139a0:	00000584 	.word	0x00000584
  3139a4:	00000456 	.word	0x00000456
  3139a8:	0000048c 	.word	0x0000048c
  3139ac:	00000434 	.word	0x00000434
  3139b0:	00000684 	.word	0x00000684
  3139b4:	000004a9 	.word	0x000004a9
  3139b8:	00000674 	.word	0x00000674
  3139bc:	3c23d70a 	.word	0x3c23d70a
