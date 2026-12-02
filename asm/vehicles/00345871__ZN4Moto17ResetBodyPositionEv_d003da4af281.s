/* _ZN4Moto17ResetBodyPositionEv
 * Moto::ResetBodyPosition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54806
 * Address: 0x00345871  Size: 0x148
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54806
 * Status: analysis listing
 */

00345870 <_ZN4Moto17ResetBodyPositionEv>:
  345870:	b5f0      	push	{r4, r5, r6, r7, lr}
  345872:	4657      	mov	r7, sl
  345874:	464e      	mov	r6, r9
  345876:	4645      	mov	r5, r8
  345878:	b4e0      	push	{r5, r6, r7}
  34587a:	b08c      	sub	sp, #48
  34587c:	1c04      	adds	r4, r0, #0
  34587e:	f759 ff4f 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  345882:	2800      	cmp	r0, #0
  345884:	d100      	bne.n	345888 <_ZN4Moto17ResetBodyPositionEv+0x18>
  345886:	e08a      	b.n	34599e <_ZN4Moto17ResetBodyPositionEv+0x12e>
  345888:	ae07      	add	r6, sp, #28
  34588a:	2500      	movs	r5, #0
  34588c:	6075      	str	r5, [r6, #4]
  34588e:	60b5      	str	r5, [r6, #8]
  345890:	6823      	ldr	r3, [r4, #0]
  345892:	9507      	str	r5, [sp, #28]
  345894:	1c20      	adds	r0, r4, #0
  345896:	6e1b      	ldr	r3, [r3, #96]
  345898:	4798      	blx	r3
  34589a:	1c31      	adds	r1, r6, #0
  34589c:	f760 f928 	bl	2a5af0 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  3458a0:	2394      	movs	r3, #148
  3458a2:	009b      	lsls	r3, r3, #2
  3458a4:	58e3      	ldr	r3, [r4, r3]
  3458a6:	a804      	add	r0, sp, #16
  3458a8:	1c21      	adds	r1, r4, #0
  3458aa:	469a      	mov	sl, r3
  3458ac:	6823      	ldr	r3, [r4, #0]
  3458ae:	af01      	add	r7, sp, #4
  3458b0:	6ddb      	ldr	r3, [r3, #92]
  3458b2:	4798      	blx	r3
  3458b4:	9804      	ldr	r0, [sp, #16]
  3458b6:	493d      	ldr	r1, [pc, #244]	(3459ac <_ZN4Moto17ResetBodyPositionEv+0x13c>)
  3458b8:	f739 ebfc 	blx	27f0b4 <_stack+0x1ff0b4>
  3458bc:	6823      	ldr	r3, [r4, #0]
  3458be:	4680      	mov	r8, r0
  3458c0:	1c21      	adds	r1, r4, #0
  3458c2:	6ddb      	ldr	r3, [r3, #92]
  3458c4:	1c38      	adds	r0, r7, #0
  3458c6:	4798      	blx	r3
  3458c8:	6878      	ldr	r0, [r7, #4]
  3458ca:	4938      	ldr	r1, [pc, #224]	(3459ac <_ZN4Moto17ResetBodyPositionEv+0x13c>)
  3458cc:	f739 ebf2 	blx	27f0b4 <_stack+0x1ff0b4>
  3458d0:	af0a      	add	r7, sp, #40
  3458d2:	4642      	mov	r2, r8
  3458d4:	920a      	str	r2, [sp, #40]
  3458d6:	6078      	str	r0, [r7, #4]
  3458d8:	68b0      	ldr	r0, [r6, #8]
  3458da:	4935      	ldr	r1, [pc, #212]	(3459b0 <_ZN4Moto17ResetBodyPositionEv+0x140>)
  3458dc:	f739 ec56 	blx	27f18c <_stack+0x1ff18c>
  3458e0:	1c39      	adds	r1, r7, #0
  3458e2:	1c02      	adds	r2, r0, #0
  3458e4:	4650      	mov	r0, sl
  3458e6:	f221 fe3d 	bl	567564 <_ZN6b2Body8SetXFormERK6b2Vec2f>
  3458ea:	2688      	movs	r6, #136
  3458ec:	1c20      	adds	r0, r4, #0
  3458ee:	f000 ff59 	bl	3467a4 <_ZN7Vehicle16resetPreviousPosEv>
  3458f2:	59a7      	ldr	r7, [r4, r6]
  3458f4:	6838      	ldr	r0, [r7, #0]
  3458f6:	2800      	cmp	r0, #0
  3458f8:	d04d      	beq.n	345996 <_ZN4Moto17ResetBodyPositionEv+0x126>
  3458fa:	6803      	ldr	r3, [r0, #0]
  3458fc:	22a0      	movs	r2, #160
  3458fe:	4690      	mov	r8, r2
  345900:	589b      	ldr	r3, [r3, r2]
  345902:	4798      	blx	r3
  345904:	6883      	ldr	r3, [r0, #8]
  345906:	6801      	ldr	r1, [r0, #0]
  345908:	6842      	ldr	r2, [r0, #4]
  34590a:	623b      	str	r3, [r7, #32]
  34590c:	61b9      	str	r1, [r7, #24]
  34590e:	61fa      	str	r2, [r7, #28]
  345910:	59a3      	ldr	r3, [r4, r6]
  345912:	4642      	mov	r2, r8
  345914:	621d      	str	r5, [r3, #32]
  345916:	59a3      	ldr	r3, [r4, r6]
  345918:	6c98      	ldr	r0, [r3, #72]
  34591a:	1c1f      	adds	r7, r3, #0
  34591c:	3748      	adds	r7, #72
  34591e:	6803      	ldr	r3, [r0, #0]
  345920:	589b      	ldr	r3, [r3, r2]
  345922:	4798      	blx	r3
  345924:	6842      	ldr	r2, [r0, #4]
  345926:	6801      	ldr	r1, [r0, #0]
  345928:	6883      	ldr	r3, [r0, #8]
  34592a:	61fa      	str	r2, [r7, #28]
  34592c:	61b9      	str	r1, [r7, #24]
  34592e:	623b      	str	r3, [r7, #32]
  345930:	59a3      	ldr	r3, [r4, r6]
  345932:	669d      	str	r5, [r3, #104]
  345934:	2384      	movs	r3, #132
  345936:	58e0      	ldr	r0, [r4, r3]
  345938:	f739 ea2a 	blx	27ed90 <_stack+0x1fed90>
  34593c:	1c01      	adds	r1, r0, #0
  34593e:	20fe      	movs	r0, #254
  345940:	0580      	lsls	r0, r0, #22
  345942:	f739 ebb8 	blx	27f0b4 <_stack+0x1ff0b4>
  345946:	59a5      	ldr	r5, [r4, r6]
  345948:	1c07      	adds	r7, r0, #0
  34594a:	1c2e      	adds	r6, r5, #0
  34594c:	3648      	adds	r6, #72
  34594e:	69f1      	ldr	r1, [r6, #28]
  345950:	69e8      	ldr	r0, [r5, #28]
  345952:	f739 eb44 	blx	27efdc <_stack+0x1fefdc>
  345956:	1c39      	adds	r1, r7, #0
  345958:	f739 ec18 	blx	27f18c <_stack+0x1ff18c>
  34595c:	6a31      	ldr	r1, [r6, #32]
  34595e:	4682      	mov	sl, r0
  345960:	6a28      	ldr	r0, [r5, #32]
  345962:	f739 eb3c 	blx	27efdc <_stack+0x1fefdc>
  345966:	1c39      	adds	r1, r7, #0
  345968:	f739 ec10 	blx	27f18c <_stack+0x1ff18c>
  34596c:	238e      	movs	r3, #142
  34596e:	009a      	lsls	r2, r3, #2
  345970:	69b1      	ldr	r1, [r6, #24]
  345972:	4681      	mov	r9, r0
  345974:	69a8      	ldr	r0, [r5, #24]
  345976:	4690      	mov	r8, r2
  345978:	f739 eb30 	blx	27efdc <_stack+0x1fefdc>
  34597c:	1c39      	adds	r1, r7, #0
  34597e:	f739 ec06 	blx	27f18c <_stack+0x1ff18c>
  345982:	4643      	mov	r3, r8
  345984:	50e0      	str	r0, [r4, r3]
  345986:	238f      	movs	r3, #143
  345988:	009b      	lsls	r3, r3, #2
  34598a:	4652      	mov	r2, sl
  34598c:	50e2      	str	r2, [r4, r3]
  34598e:	2390      	movs	r3, #144
  345990:	009b      	lsls	r3, r3, #2
  345992:	464a      	mov	r2, r9
  345994:	50e2      	str	r2, [r4, r3]
  345996:	4a07      	ldr	r2, [pc, #28]	(3459b4 <_ZN4Moto17ResetBodyPositionEv+0x144>)
  345998:	23ff      	movs	r3, #255
  34599a:	009b      	lsls	r3, r3, #2
  34599c:	50e2      	str	r2, [r4, r3]
  34599e:	b00c      	add	sp, #48
  3459a0:	bc1c      	pop	{r2, r3, r4}
  3459a2:	4690      	mov	r8, r2
  3459a4:	4699      	mov	r9, r3
  3459a6:	46a2      	mov	sl, r4
  3459a8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3459aa:	46c0      	nop			(mov r8, r8)
  3459ac:	42c80000 	.word	0x42c80000
  3459b0:	bc8efa35 	.word	0xbc8efa35
  3459b4:	447a0000 	.word	0x447a0000
