/* _ZNK7MiniMap6draw2dEv
 * MiniMap::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62562
 * Address: 0x002bc801  Size: 0x53c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62562
 * Status: analysis listing
 */

002bc800 <_ZNK7MiniMap6draw2dEv>:
  2bc800:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bc802:	465f      	mov	r7, fp
  2bc804:	4656      	mov	r6, sl
  2bc806:	464d      	mov	r5, r9
  2bc808:	4644      	mov	r4, r8
  2bc80a:	b4f0      	push	{r4, r5, r6, r7}
  2bc80c:	4908      	ldr	r1, [pc, #32]	(2bc830 <_ZNK7MiniMap6draw2dEv+0x30>)
  2bc80e:	b0b1      	sub	sp, #196
  2bc810:	1c06      	adds	r6, r0, #0
  2bc812:	4689      	mov	r9, r1
  2bc814:	6e41      	ldr	r1, [r0, #100]
  2bc816:	44f9      	add	r9, pc
  2bc818:	2900      	cmp	r1, #0
  2bc81a:	d002      	beq.n	2bc822 <_ZNK7MiniMap6draw2dEv+0x22>
  2bc81c:	68c3      	ldr	r3, [r0, #12]
  2bc81e:	07da      	lsls	r2, r3, #31
  2bc820:	d408      	bmi.n	2bc834 <_ZNK7MiniMap6draw2dEv+0x34>
  2bc822:	b031      	add	sp, #196
  2bc824:	bc3c      	pop	{r2, r3, r4, r5}
  2bc826:	4690      	mov	r8, r2
  2bc828:	4699      	mov	r9, r3
  2bc82a:	46a2      	mov	sl, r4
  2bc82c:	46ab      	mov	fp, r5
  2bc82e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bc830:	003b736e 	.word	0x003b736e
  2bc834:	680b      	ldr	r3, [r1, #0]
  2bc836:	a829      	add	r0, sp, #164
  2bc838:	ac26      	add	r4, sp, #152
  2bc83a:	6ddb      	ldr	r3, [r3, #92]
  2bc83c:	4798      	blx	r3
  2bc83e:	6e71      	ldr	r1, [r6, #100]
  2bc840:	1c20      	adds	r0, r4, #0
  2bc842:	9f29      	ldr	r7, [sp, #164]
  2bc844:	680b      	ldr	r3, [r1, #0]
  2bc846:	6ddb      	ldr	r3, [r3, #92]
  2bc848:	4798      	blx	r3
  2bc84a:	6864      	ldr	r4, [r4, #4]
  2bc84c:	f7fe fbf0 	bl	2bb030 <_ZN3Map11getInstanceEv>
  2bc850:	46a2      	mov	sl, r4
  2bc852:	6b43      	ldr	r3, [r0, #52]
  2bc854:	6ac4      	ldr	r4, [r0, #44]
  2bc856:	6b05      	ldr	r5, [r0, #48]
  2bc858:	6b80      	ldr	r0, [r0, #56]
  2bc85a:	1c21      	adds	r1, r4, #0
  2bc85c:	4698      	mov	r8, r3
  2bc85e:	4683      	mov	fp, r0
  2bc860:	1c38      	adds	r0, r7, #0
  2bc862:	f7c2 e820 	blx	27e8a4 <_stack+0x1fe8a4>
  2bc866:	1c21      	adds	r1, r4, #0
  2bc868:	1c07      	adds	r7, r0, #0
  2bc86a:	4640      	mov	r0, r8
  2bc86c:	f7c2 e81a 	blx	27e8a4 <_stack+0x1fe8a4>
  2bc870:	1c01      	adds	r1, r0, #0
  2bc872:	1c38      	adds	r0, r7, #0
  2bc874:	f7c2 ec1e 	blx	27f0b4 <_stack+0x1ff0b4>
  2bc878:	2180      	movs	r1, #128
  2bc87a:	0609      	lsls	r1, r1, #24
  2bc87c:	1c07      	adds	r7, r0, #0
  2bc87e:	1c08      	adds	r0, r1, #0
  2bc880:	4450      	add	r0, sl
  2bc882:	1c29      	adds	r1, r5, #0
  2bc884:	f7c2 e80e 	blx	27e8a4 <_stack+0x1fe8a4>
  2bc888:	1c29      	adds	r1, r5, #0
  2bc88a:	1c04      	adds	r4, r0, #0
  2bc88c:	4658      	mov	r0, fp
  2bc88e:	f7c2 e80a 	blx	27e8a4 <_stack+0x1fe8a4>
  2bc892:	1c01      	adds	r1, r0, #0
  2bc894:	1c20      	adds	r0, r4, #0
  2bc896:	f7c2 ec0e 	blx	27f0b4 <_stack+0x1ff0b4>
  2bc89a:	1c05      	adds	r5, r0, #0
  2bc89c:	f7fe fbc8 	bl	2bb030 <_ZN3Map11getInstanceEv>
  2bc8a0:	6804      	ldr	r4, [r0, #0]
  2bc8a2:	6a60      	ldr	r0, [r4, #36]
  2bc8a4:	f7c2 ea74 	blx	27ed90 <_stack+0x1fed90>
  2bc8a8:	1c01      	adds	r1, r0, #0
  2bc8aa:	1c38      	adds	r0, r7, #0
  2bc8ac:	f7c2 ec6e 	blx	27f18c <_stack+0x1ff18c>
  2bc8b0:	f7c2 e870 	blx	27e994 <_stack+0x1fe994>
  2bc8b4:	9002      	str	r0, [sp, #8]
  2bc8b6:	6aa0      	ldr	r0, [r4, #40]
  2bc8b8:	f7c2 ea6a 	blx	27ed90 <_stack+0x1fed90>
  2bc8bc:	1c01      	adds	r1, r0, #0
  2bc8be:	1c28      	adds	r0, r5, #0
  2bc8c0:	f7c2 ec64 	blx	27f18c <_stack+0x1ff18c>
  2bc8c4:	f7c2 e866 	blx	27e994 <_stack+0x1fe994>
  2bc8c8:	4682      	mov	sl, r0
  2bc8ca:	f094 facf 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bc8ce:	f094 f80b 	bl	3508e8 <_ZNK13CameraManager9getLookAtEv>
  2bc8d2:	6803      	ldr	r3, [r0, #0]
  2bc8d4:	aa23      	add	r2, sp, #140
  2bc8d6:	4693      	mov	fp, r2
  2bc8d8:	9323      	str	r3, [sp, #140]
  2bc8da:	6843      	ldr	r3, [r0, #4]
  2bc8dc:	6053      	str	r3, [r2, #4]
  2bc8de:	6883      	ldr	r3, [r0, #8]
  2bc8e0:	6093      	str	r3, [r2, #8]
  2bc8e2:	f094 fac3 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bc8e6:	f093 ff91 	bl	35080c <_ZNK13CameraManager11getPositionEv>
  2bc8ea:	6801      	ldr	r1, [r0, #0]
  2bc8ec:	6844      	ldr	r4, [r0, #4]
  2bc8ee:	9823      	ldr	r0, [sp, #140]
  2bc8f0:	f7c1 efd8 	blx	27e8a4 <_stack+0x1fe8a4>
  2bc8f4:	465b      	mov	r3, fp
  2bc8f6:	1c21      	adds	r1, r4, #0
  2bc8f8:	9023      	str	r0, [sp, #140]
  2bc8fa:	6858      	ldr	r0, [r3, #4]
  2bc8fc:	f7c1 efd2 	blx	27e8a4 <_stack+0x1fe8a4>
  2bc900:	2400      	movs	r4, #0
  2bc902:	4659      	mov	r1, fp
  2bc904:	6048      	str	r0, [r1, #4]
  2bc906:	608c      	str	r4, [r1, #8]
  2bc908:	4658      	mov	r0, fp
  2bc90a:	f7d3 fab5 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2bc90e:	1c21      	adds	r1, r4, #0
  2bc910:	9823      	ldr	r0, [sp, #140]
  2bc912:	f7c2 ec3c 	blx	27f18c <_stack+0x1ff18c>
  2bc916:	465a      	mov	r2, fp
  2bc918:	6851      	ldr	r1, [r2, #4]
  2bc91a:	f7c2 eb60 	blx	27efdc <_stack+0x1fefdc>
  2bc91e:	465b      	mov	r3, fp
  2bc920:	1c21      	adds	r1, r4, #0
  2bc922:	4680      	mov	r8, r0
  2bc924:	6898      	ldr	r0, [r3, #8]
  2bc926:	f7c2 ec32 	blx	27f18c <_stack+0x1ff18c>
  2bc92a:	1c01      	adds	r1, r0, #0
  2bc92c:	4640      	mov	r0, r8
  2bc92e:	f7c2 eb56 	blx	27efdc <_stack+0x1fefdc>
  2bc932:	49e7      	ldr	r1, [pc, #924]	(2bccd0 <_ZNK7MiniMap6draw2dEv+0x4d0>)
  2bc934:	1c04      	adds	r4, r0, #0
  2bc936:	f7c2 e954 	blx	27ebe0 <_stack+0x1febe0>
  2bc93a:	2800      	cmp	r0, #0
  2bc93c:	d000      	beq.n	2bc940 <_ZNK7MiniMap6draw2dEv+0x140>
  2bc93e:	e1c4      	b.n	2bccca <_ZNK7MiniMap6draw2dEv+0x4ca>
  2bc940:	21fe      	movs	r1, #254
  2bc942:	1c20      	adds	r0, r4, #0
  2bc944:	0589      	lsls	r1, r1, #22
  2bc946:	f7c2 e94c 	blx	27ebe0 <_stack+0x1febe0>
  2bc94a:	2800      	cmp	r0, #0
  2bc94c:	d101      	bne.n	2bc952 <_ZNK7MiniMap6draw2dEv+0x152>
  2bc94e:	24fe      	movs	r4, #254
  2bc950:	05a4      	lsls	r4, r4, #22
  2bc952:	1c20      	adds	r0, r4, #0
  2bc954:	f7c1 efbe 	blx	27e8d4 <_stack+0x1fe8d4>
  2bc958:	2100      	movs	r1, #0
  2bc95a:	1c04      	adds	r4, r0, #0
  2bc95c:	9823      	ldr	r0, [sp, #140]
  2bc95e:	f7c1 ef6c 	blx	27e838 <_stack+0x1fe838>
  2bc962:	2800      	cmp	r0, #0
  2bc964:	d102      	bne.n	2bc96c <_ZNK7MiniMap6draw2dEv+0x16c>
  2bc966:	2080      	movs	r0, #128
  2bc968:	0600      	lsls	r0, r0, #24
  2bc96a:	1824      	adds	r4, r4, r0
  2bc96c:	f7fe fb60 	bl	2bb030 <_ZN3Map11getInstanceEv>
  2bc970:	6044      	str	r4, [r0, #4]
  2bc972:	f7fe fb5d 	bl	2bb030 <_ZN3Map11getInstanceEv>
  2bc976:	60c7      	str	r7, [r0, #12]
  2bc978:	6105      	str	r5, [r0, #16]
  2bc97a:	f7fe fb59 	bl	2bb030 <_ZN3Map11getInstanceEv>
  2bc97e:	6ef3      	ldr	r3, [r6, #108]
  2bc980:	46b0      	mov	r8, r6
  2bc982:	6083      	str	r3, [r0, #8]
  2bc984:	6b31      	ldr	r1, [r6, #48]
  2bc986:	6af0      	ldr	r0, [r6, #44]
  2bc988:	f0a6 fd86 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2bc98c:	1c03      	adds	r3, r0, #0
  2bc98e:	7d59      	ldrb	r1, [r3, #21]
  2bc990:	7d1a      	ldrb	r2, [r3, #20]
  2bc992:	6af0      	ldr	r0, [r6, #44]
  2bc994:	0209      	lsls	r1, r1, #8
  2bc996:	4311      	orrs	r1, r2
  2bc998:	0409      	lsls	r1, r1, #16
  2bc99a:	1409      	asrs	r1, r1, #16
  2bc99c:	f0a6 fd84 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2bc9a0:	1c04      	adds	r4, r0, #0
  2bc9a2:	7861      	ldrb	r1, [r4, #1]
  2bc9a4:	7823      	ldrb	r3, [r4, #0]
  2bc9a6:	6af0      	ldr	r0, [r6, #44]
  2bc9a8:	0209      	lsls	r1, r1, #8
  2bc9aa:	4319      	orrs	r1, r3
  2bc9ac:	f0a6 fd82 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2bc9b0:	78e3      	ldrb	r3, [r4, #3]
  2bc9b2:	78a2      	ldrb	r2, [r4, #2]
  2bc9b4:	021b      	lsls	r3, r3, #8
  2bc9b6:	4313      	orrs	r3, r2
  2bc9b8:	041b      	lsls	r3, r3, #16
  2bc9ba:	141b      	asrs	r3, r3, #16
  2bc9bc:	9309      	str	r3, [sp, #36]
  2bc9be:	7963      	ldrb	r3, [r4, #5]
  2bc9c0:	7922      	ldrb	r2, [r4, #4]
  2bc9c2:	2400      	movs	r4, #0
  2bc9c4:	021b      	lsls	r3, r3, #8
  2bc9c6:	4313      	orrs	r3, r2
  2bc9c8:	041b      	lsls	r3, r3, #16
  2bc9ca:	141b      	asrs	r3, r3, #16
  2bc9cc:	9308      	str	r3, [sp, #32]
  2bc9ce:	79c2      	ldrb	r2, [r0, #7]
  2bc9d0:	7983      	ldrb	r3, [r0, #6]
  2bc9d2:	0212      	lsls	r2, r2, #8
  2bc9d4:	431a      	orrs	r2, r3
  2bc9d6:	0412      	lsls	r2, r2, #16
  2bc9d8:	1411      	asrs	r1, r2, #16
  2bc9da:	9107      	str	r1, [sp, #28]
  2bc9dc:	7a43      	ldrb	r3, [r0, #9]
  2bc9de:	7a01      	ldrb	r1, [r0, #8]
  2bc9e0:	1452      	asrs	r2, r2, #17
  2bc9e2:	021b      	lsls	r3, r3, #8
  2bc9e4:	430b      	orrs	r3, r1
  2bc9e6:	041b      	lsls	r3, r3, #16
  2bc9e8:	1418      	asrs	r0, r3, #16
  2bc9ea:	9006      	str	r0, [sp, #24]
  2bc9ec:	9902      	ldr	r1, [sp, #8]
  2bc9ee:	6eb7      	ldr	r7, [r6, #104]
  2bc9f0:	4650      	mov	r0, sl
  2bc9f2:	1a8a      	subs	r2, r1, r2
  2bc9f4:	145b      	asrs	r3, r3, #17
  2bc9f6:	a90d      	add	r1, sp, #52
  2bc9f8:	468a      	mov	sl, r1
  2bc9fa:	1ac3      	subs	r3, r0, r3
  2bc9fc:	19d1      	adds	r1, r2, r7
  2bc9fe:	910d      	str	r1, [sp, #52]
  2bca00:	4650      	mov	r0, sl
  2bca02:	19d9      	adds	r1, r3, r7
  2bca04:	6041      	str	r1, [r0, #4]
  2bca06:	9807      	ldr	r0, [sp, #28]
  2bca08:	1bc1      	subs	r1, r0, r7
  2bca0a:	9806      	ldr	r0, [sp, #24]
  2bca0c:	188a      	adds	r2, r1, r2
  2bca0e:	4651      	mov	r1, sl
  2bca10:	608a      	str	r2, [r1, #8]
  2bca12:	1bc2      	subs	r2, r0, r7
  2bca14:	18d3      	adds	r3, r2, r3
  2bca16:	60cb      	str	r3, [r1, #12]
  2bca18:	9a08      	ldr	r2, [sp, #32]
  2bca1a:	9909      	ldr	r1, [sp, #36]
  2bca1c:	19cd      	adds	r5, r1, r7
  2bca1e:	19d7      	adds	r7, r2, r7
  2bca20:	f7fe fb06 	bl	2bb030 <_ZN3Map11getInstanceEv>
  2bca24:	6187      	str	r7, [r0, #24]
  2bca26:	6145      	str	r5, [r0, #20]
  2bca28:	f7fe fb02 	bl	2bb030 <_ZN3Map11getInstanceEv>
  2bca2c:	9b0d      	ldr	r3, [sp, #52]
  2bca2e:	4651      	mov	r1, sl
  2bca30:	af2e      	add	r7, sp, #184
  2bca32:	61c3      	str	r3, [r0, #28]
  2bca34:	684b      	ldr	r3, [r1, #4]
  2bca36:	6203      	str	r3, [r0, #32]
  2bca38:	688b      	ldr	r3, [r1, #8]
  2bca3a:	6243      	str	r3, [r0, #36]
  2bca3c:	68cb      	ldr	r3, [r1, #12]
  2bca3e:	6283      	str	r3, [r0, #40]
  2bca40:	f7fe faf6 	bl	2bb030 <_ZN3Map11getInstanceEv>
  2bca44:	f7fe fb10 	bl	2bb068 <_ZN3Map4drawEv>
  2bca48:	6af0      	ldr	r0, [r6, #44]
  2bca4a:	6b31      	ldr	r1, [r6, #48]
  2bca4c:	2200      	movs	r2, #0
  2bca4e:	2300      	movs	r3, #0
  2bca50:	9400      	str	r4, [sp, #0]
  2bca52:	f0a7 feb7 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2bca56:	aa20      	add	r2, sp, #128
  2bca58:	2300      	movs	r3, #0
  2bca5a:	21fe      	movs	r1, #254
  2bca5c:	6093      	str	r3, [r2, #8]
  2bca5e:	9320      	str	r3, [sp, #128]
  2bca60:	0589      	lsls	r1, r1, #22
  2bca62:	2301      	movs	r3, #1
  2bca64:	6051      	str	r1, [r2, #4]
  2bca66:	1c38      	adds	r0, r7, #0
  2bca68:	1c31      	adds	r1, r6, #0
  2bca6a:	9300      	str	r3, [sp, #0]
  2bca6c:	4653      	mov	r3, sl
  2bca6e:	9401      	str	r4, [sp, #4]
  2bca70:	f7ff fb1c 	bl	2bc0ac <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb>
  2bca74:	2390      	movs	r3, #144
  2bca76:	58f1      	ldr	r1, [r6, r3]
  2bca78:	6af0      	ldr	r0, [r6, #44]
  2bca7a:	687b      	ldr	r3, [r7, #4]
  2bca7c:	9a2e      	ldr	r2, [sp, #184]
  2bca7e:	9400      	str	r4, [sp, #0]
  2bca80:	f0a7 fea0 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2bca84:	1c32      	adds	r2, r6, #0
  2bca86:	325c      	adds	r2, #92
  2bca88:	4668      	mov	r0, sp
  2bca8a:	6df4      	ldr	r4, [r6, #92]
  2bca8c:	3074      	adds	r0, #116
  2bca8e:	9202      	str	r2, [sp, #8]
  2bca90:	4b90      	ldr	r3, [pc, #576]	(2bccd4 <_ZNK7MiniMap6draw2dEv+0x4d4>)
  2bca92:	9005      	str	r0, [sp, #20]
  2bca94:	9802      	ldr	r0, [sp, #8]
  2bca96:	465a      	mov	r2, fp
  2bca98:	a92c      	add	r1, sp, #176
  2bca9a:	9304      	str	r3, [sp, #16]
  2bca9c:	920a      	str	r2, [sp, #40]
  2bca9e:	46d3      	mov	fp, sl
  2bcaa0:	1c0e      	adds	r6, r1, #0
  2bcaa2:	42a0      	cmp	r0, r4
  2bcaa4:	d041      	beq.n	2bcb2a <_ZNK7MiniMap6draw2dEv+0x32a>
  2bcaa6:	9904      	ldr	r1, [sp, #16]
  2bcaa8:	68a5      	ldr	r5, [r4, #8]
  2bcaaa:	4648      	mov	r0, r9
  2bcaac:	5842      	ldr	r2, [r0, r1]
  2bcaae:	2024      	movs	r0, #36
  2bcab0:	5c2b      	ldrb	r3, [r5, r0]
  2bcab2:	5cd3      	ldrb	r3, [r2, r3]
  2bcab4:	061b      	lsls	r3, r3, #24
  2bcab6:	161b      	asrs	r3, r3, #24
  2bcab8:	2b15      	cmp	r3, #21
  2bcaba:	d032      	beq.n	2bcb22 <_ZNK7MiniMap6draw2dEv+0x322>
  2bcabc:	2b16      	cmp	r3, #22
  2bcabe:	d030      	beq.n	2bcb22 <_ZNK7MiniMap6draw2dEv+0x322>
  2bcac0:	2b18      	cmp	r3, #24
  2bcac2:	d100      	bne.n	2bcac6 <_ZNK7MiniMap6draw2dEv+0x2c6>
  2bcac4:	e108      	b.n	2bccd8 <_ZNK7MiniMap6draw2dEv+0x4d8>
  2bcac6:	2200      	movs	r2, #0
  2bcac8:	4692      	mov	sl, r2
  2bcaca:	692b      	ldr	r3, [r5, #16]
  2bcacc:	2b00      	cmp	r3, #0
  2bcace:	d100      	bne.n	2bcad2 <_ZNK7MiniMap6draw2dEv+0x2d2>
  2bcad0:	e11f      	b.n	2bcd12 <_ZNK7MiniMap6draw2dEv+0x512>
  2bcad2:	682b      	ldr	r3, [r5, #0]
  2bcad4:	1c29      	adds	r1, r5, #0
  2bcad6:	9805      	ldr	r0, [sp, #20]
  2bcad8:	6ddb      	ldr	r3, [r3, #92]
  2bcada:	4798      	blx	r3
  2bcadc:	2300      	movs	r3, #0
  2bcade:	4650      	mov	r0, sl
  2bcae0:	9300      	str	r3, [sp, #0]
  2bcae2:	9001      	str	r0, [sp, #4]
  2bcae4:	4641      	mov	r1, r8
  2bcae6:	1c30      	adds	r0, r6, #0
  2bcae8:	9a05      	ldr	r2, [sp, #20]
  2bcaea:	465b      	mov	r3, fp
  2bcaec:	f7ff fade 	bl	2bc0ac <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb>
  2bcaf0:	6830      	ldr	r0, [r6, #0]
  2bcaf2:	6875      	ldr	r5, [r6, #4]
  2bcaf4:	6038      	str	r0, [r7, #0]
  2bcaf6:	607d      	str	r5, [r7, #4]
  2bcaf8:	2800      	cmp	r0, #0
  2bcafa:	dd12      	ble.n	2bcb22 <_ZNK7MiniMap6draw2dEv+0x322>
  2bcafc:	2d00      	cmp	r5, #0
  2bcafe:	dd10      	ble.n	2bcb22 <_ZNK7MiniMap6draw2dEv+0x322>
  2bcb00:	68e3      	ldr	r3, [r4, #12]
  2bcb02:	469a      	mov	sl, r3
  2bcb04:	f7c2 e944 	blx	27ed90 <_stack+0x1fed90>
  2bcb08:	900b      	str	r0, [sp, #44]
  2bcb0a:	1c28      	adds	r0, r5, #0
  2bcb0c:	f7c2 e940 	blx	27ed90 <_stack+0x1fed90>
  2bcb10:	990b      	ldr	r1, [sp, #44]
  2bcb12:	1c02      	adds	r2, r0, #0
  2bcb14:	2300      	movs	r3, #0
  2bcb16:	4650      	mov	r0, sl
  2bcb18:	f0a6 fade 	bl	3630d8 <_ZN10AnimObject11SetPositionEfff>
  2bcb1c:	4650      	mov	r0, sl
  2bcb1e:	f0a6 fb6f 	bl	363200 <_ZN10AnimObject4DrawEv>
  2bcb22:	6824      	ldr	r4, [r4, #0]
  2bcb24:	9802      	ldr	r0, [sp, #8]
  2bcb26:	42a0      	cmp	r0, r4
  2bcb28:	d1bd      	bne.n	2bcaa6 <_ZNK7MiniMap6draw2dEv+0x2a6>
  2bcb2a:	2300      	movs	r3, #0
  2bcb2c:	ac1a      	add	r4, sp, #104
  2bcb2e:	990a      	ldr	r1, [sp, #40]
  2bcb30:	4646      	mov	r6, r8
  2bcb32:	931a      	str	r3, [sp, #104]
  2bcb34:	6063      	str	r3, [r4, #4]
  2bcb36:	60a3      	str	r3, [r4, #8]
  2bcb38:	6e70      	ldr	r0, [r6, #100]
  2bcb3a:	468b      	mov	fp, r1
  2bcb3c:	f7e1 fcd6 	bl	29e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>
  2bcb40:	2800      	cmp	r0, #0
  2bcb42:	d100      	bne.n	2bcb46 <_ZNK7MiniMap6draw2dEv+0x346>
  2bcb44:	e0ed      	b.n	2bcd22 <_ZNK7MiniMap6draw2dEv+0x522>
  2bcb46:	9b23      	ldr	r3, [sp, #140]
  2bcb48:	465a      	mov	r2, fp
  2bcb4a:	931a      	str	r3, [sp, #104]
  2bcb4c:	6853      	ldr	r3, [r2, #4]
  2bcb4e:	6063      	str	r3, [r4, #4]
  2bcb50:	6893      	ldr	r3, [r2, #8]
  2bcb52:	60a3      	str	r3, [r4, #8]
  2bcb54:	1c20      	adds	r0, r4, #0
  2bcb56:	f7d3 f98f 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2bcb5a:	9d23      	ldr	r5, [sp, #140]
  2bcb5c:	465b      	mov	r3, fp
  2bcb5e:	991a      	ldr	r1, [sp, #104]
  2bcb60:	1c28      	adds	r0, r5, #0
  2bcb62:	685e      	ldr	r6, [r3, #4]
  2bcb64:	689f      	ldr	r7, [r3, #8]
  2bcb66:	f7c2 eb12 	blx	27f18c <_stack+0x1ff18c>
  2bcb6a:	6861      	ldr	r1, [r4, #4]
  2bcb6c:	4680      	mov	r8, r0
  2bcb6e:	1c30      	adds	r0, r6, #0
  2bcb70:	f7c2 eb0c 	blx	27f18c <_stack+0x1ff18c>
  2bcb74:	1c01      	adds	r1, r0, #0
  2bcb76:	4640      	mov	r0, r8
  2bcb78:	f7c2 ea30 	blx	27efdc <_stack+0x1fefdc>
  2bcb7c:	68a1      	ldr	r1, [r4, #8]
  2bcb7e:	4680      	mov	r8, r0
  2bcb80:	1c38      	adds	r0, r7, #0
  2bcb82:	f7c2 eb04 	blx	27f18c <_stack+0x1ff18c>
  2bcb86:	1c01      	adds	r1, r0, #0
  2bcb88:	4640      	mov	r0, r8
  2bcb8a:	f7c2 ea28 	blx	27efdc <_stack+0x1fefdc>
  2bcb8e:	1c29      	adds	r1, r5, #0
  2bcb90:	4680      	mov	r8, r0
  2bcb92:	1c28      	adds	r0, r5, #0
  2bcb94:	f7c2 eafa 	blx	27f18c <_stack+0x1ff18c>
  2bcb98:	1c31      	adds	r1, r6, #0
  2bcb9a:	1c05      	adds	r5, r0, #0
  2bcb9c:	1c30      	adds	r0, r6, #0
  2bcb9e:	f7c2 eaf6 	blx	27f18c <_stack+0x1ff18c>
  2bcba2:	1c01      	adds	r1, r0, #0
  2bcba4:	1c28      	adds	r0, r5, #0
  2bcba6:	f7c2 ea1a 	blx	27efdc <_stack+0x1fefdc>
  2bcbaa:	1c39      	adds	r1, r7, #0
  2bcbac:	1c05      	adds	r5, r0, #0
  2bcbae:	1c38      	adds	r0, r7, #0
  2bcbb0:	f7c2 eaec 	blx	27f18c <_stack+0x1ff18c>
  2bcbb4:	1c01      	adds	r1, r0, #0
  2bcbb6:	1c28      	adds	r0, r5, #0
  2bcbb8:	f7c2 ea10 	blx	27efdc <_stack+0x1fefdc>
  2bcbbc:	f7c2 e88e 	blx	27ecdc <_stack+0x1fecdc>
  2bcbc0:	f7c1 edb6 	blx	27e730 <_stack+0x1fe730>
  2bcbc4:	9002      	str	r0, [sp, #8]
  2bcbc6:	9103      	str	r1, [sp, #12]
  2bcbc8:	991a      	ldr	r1, [sp, #104]
  2bcbca:	6865      	ldr	r5, [r4, #4]
  2bcbcc:	68a7      	ldr	r7, [r4, #8]
  2bcbce:	1c08      	adds	r0, r1, #0
  2bcbd0:	f7c2 eadc 	blx	27f18c <_stack+0x1ff18c>
  2bcbd4:	1c29      	adds	r1, r5, #0
  2bcbd6:	1c06      	adds	r6, r0, #0
  2bcbd8:	1c28      	adds	r0, r5, #0
  2bcbda:	f7c2 ead8 	blx	27f18c <_stack+0x1ff18c>
  2bcbde:	1c01      	adds	r1, r0, #0
  2bcbe0:	1c30      	adds	r0, r6, #0
  2bcbe2:	f7c2 e9fc 	blx	27efdc <_stack+0x1fefdc>
  2bcbe6:	1c39      	adds	r1, r7, #0
  2bcbe8:	1c05      	adds	r5, r0, #0
  2bcbea:	1c38      	adds	r0, r7, #0
  2bcbec:	f7c2 eace 	blx	27f18c <_stack+0x1ff18c>
  2bcbf0:	1c01      	adds	r1, r0, #0
  2bcbf2:	1c28      	adds	r0, r5, #0
  2bcbf4:	f7c2 e9f2 	blx	27efdc <_stack+0x1fefdc>
  2bcbf8:	f7c2 e870 	blx	27ecdc <_stack+0x1fecdc>
  2bcbfc:	f7c1 ed98 	blx	27e730 <_stack+0x1fe730>
  2bcc00:	1c05      	adds	r5, r0, #0
  2bcc02:	1c0e      	adds	r6, r1, #0
  2bcc04:	9802      	ldr	r0, [sp, #8]
  2bcc06:	9903      	ldr	r1, [sp, #12]
  2bcc08:	f7c1 efcc 	blx	27eba4 <_stack+0x1feba4>
  2bcc0c:	1c31      	adds	r1, r6, #0
  2bcc0e:	1c07      	adds	r7, r0, #0
  2bcc10:	1c28      	adds	r0, r5, #0
  2bcc12:	f7c1 efc8 	blx	27eba4 <_stack+0x1feba4>
  2bcc16:	1c01      	adds	r1, r0, #0
  2bcc18:	1c38      	adds	r0, r7, #0
  2bcc1a:	f7c2 eab8 	blx	27f18c <_stack+0x1ff18c>
  2bcc1e:	1c01      	adds	r1, r0, #0
  2bcc20:	4640      	mov	r0, r8
  2bcc22:	f7c2 ea48 	blx	27f0b4 <_stack+0x1ff0b4>
  2bcc26:	492a      	ldr	r1, [pc, #168]	(2bccd0 <_ZNK7MiniMap6draw2dEv+0x4d0>)
  2bcc28:	1c05      	adds	r5, r0, #0
  2bcc2a:	f7c1 efda 	blx	27ebe0 <_stack+0x1febe0>
  2bcc2e:	2800      	cmp	r0, #0
  2bcc30:	d065      	beq.n	2bccfe <_ZNK7MiniMap6draw2dEv+0x4fe>
  2bcc32:	4d27      	ldr	r5, [pc, #156]	(2bccd0 <_ZNK7MiniMap6draw2dEv+0x4d0>)
  2bcc34:	1c28      	adds	r0, r5, #0
  2bcc36:	f7c1 ee4e 	blx	27e8d4 <_stack+0x1fe8d4>
  2bcc3a:	9b23      	ldr	r3, [sp, #140]
  2bcc3c:	1c07      	adds	r7, r0, #0
  2bcc3e:	4658      	mov	r0, fp
  2bcc40:	9314      	str	r3, [sp, #80]
  2bcc42:	6843      	ldr	r3, [r0, #4]
  2bcc44:	ad14      	add	r5, sp, #80
  2bcc46:	a911      	add	r1, sp, #68
  2bcc48:	606b      	str	r3, [r5, #4]
  2bcc4a:	6883      	ldr	r3, [r0, #8]
  2bcc4c:	2600      	movs	r6, #0
  2bcc4e:	604e      	str	r6, [r1, #4]
  2bcc50:	60ab      	str	r3, [r5, #8]
  2bcc52:	1c28      	adds	r0, r5, #0
  2bcc54:	608e      	str	r6, [r1, #8]
  2bcc56:	9611      	str	r6, [sp, #68]
  2bcc58:	f7ff f9f4 	bl	2bc044 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_.clone.0>
  2bcc5c:	991a      	ldr	r1, [sp, #104]
  2bcc5e:	9814      	ldr	r0, [sp, #80]
  2bcc60:	f7c2 ea94 	blx	27f18c <_stack+0x1ff18c>
  2bcc64:	6861      	ldr	r1, [r4, #4]
  2bcc66:	4680      	mov	r8, r0
  2bcc68:	6868      	ldr	r0, [r5, #4]
  2bcc6a:	f7c2 ea90 	blx	27f18c <_stack+0x1ff18c>
  2bcc6e:	1c01      	adds	r1, r0, #0
  2bcc70:	4640      	mov	r0, r8
  2bcc72:	f7c2 e9b4 	blx	27efdc <_stack+0x1fefdc>
  2bcc76:	68a1      	ldr	r1, [r4, #8]
  2bcc78:	4680      	mov	r8, r0
  2bcc7a:	68a8      	ldr	r0, [r5, #8]
  2bcc7c:	f7c2 ea86 	blx	27f18c <_stack+0x1ff18c>
  2bcc80:	1c01      	adds	r1, r0, #0
  2bcc82:	4640      	mov	r0, r8
  2bcc84:	f7c2 e9aa 	blx	27efdc <_stack+0x1fefdc>
  2bcc88:	1c31      	adds	r1, r6, #0
  2bcc8a:	f7c1 edd6 	blx	27e838 <_stack+0x1fe838>
  2bcc8e:	2800      	cmp	r0, #0
  2bcc90:	d003      	beq.n	2bcc9a <_ZNK7MiniMap6draw2dEv+0x49a>
  2bcc92:	2280      	movs	r2, #128
  2bcc94:	0612      	lsls	r2, r2, #24
  2bcc96:	18ba      	adds	r2, r7, r2
  2bcc98:	1c17      	adds	r7, r2, #0
  2bcc9a:	9b07      	ldr	r3, [sp, #28]
  2bcc9c:	9906      	ldr	r1, [sp, #24]
  2bcc9e:	9a08      	ldr	r2, [sp, #32]
  2bcca0:	0fdc      	lsrs	r4, r3, #31
  2bcca2:	0fcd      	lsrs	r5, r1, #31
  2bcca4:	9809      	ldr	r0, [sp, #36]
  2bcca6:	18e4      	adds	r4, r4, r3
  2bcca8:	186d      	adds	r5, r5, r1
  2bccaa:	1064      	asrs	r4, r4, #1
  2bccac:	106d      	asrs	r5, r5, #1
  2bccae:	18ad      	adds	r5, r5, r2
  2bccb0:	1824      	adds	r4, r4, r0
  2bccb2:	f7fe feed 	bl	2bba90 <_ZN12TargetMarker11getInstanceEv>
  2bccb6:	60c7      	str	r7, [r0, #12]
  2bccb8:	f7fe feea 	bl	2bba90 <_ZN12TargetMarker11getInstanceEv>
  2bccbc:	6144      	str	r4, [r0, #20]
  2bccbe:	6185      	str	r5, [r0, #24]
  2bccc0:	f7fe fee6 	bl	2bba90 <_ZN12TargetMarker11getInstanceEv>
  2bccc4:	f002 faa4 	bl	2bf210 <_ZNK12TargetMarker4drawEv>
  2bccc8:	e5ab      	b.n	2bc822 <_ZNK7MiniMap6draw2dEv+0x22>
  2bccca:	4c01      	ldr	r4, [pc, #4]	(2bccd0 <_ZNK7MiniMap6draw2dEv+0x4d0>)
  2bcccc:	e641      	b.n	2bc952 <_ZNK7MiniMap6draw2dEv+0x152>
  2bccce:	46c0      	nop			(mov r8, r8)
  2bccd0:	bf800000 	.word	0xbf800000
  2bccd4:	000005a4 	.word	0x000005a4
  2bccd8:	6d2b      	ldr	r3, [r5, #80]
  2bccda:	2b05      	cmp	r3, #5
  2bccdc:	d000      	beq.n	2bcce0 <_ZNK7MiniMap6draw2dEv+0x4e0>
  2bccde:	e6f2      	b.n	2bcac6 <_ZNK7MiniMap6draw2dEv+0x2c6>
  2bcce0:	f7cb fc9c 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2bcce4:	6843      	ldr	r3, [r0, #4]
  2bcce6:	2b00      	cmp	r3, #0
  2bcce8:	dc00      	bgt.n	2bccec <_ZNK7MiniMap6draw2dEv+0x4ec>
  2bccea:	e71a      	b.n	2bcb22 <_ZNK7MiniMap6draw2dEv+0x322>
  2bccec:	1c28      	adds	r0, r5, #0
  2bccee:	f065 f96b 	bl	321fc8 <_ZNK4Item8unlockedEv>
  2bccf2:	2101      	movs	r1, #1
  2bccf4:	468a      	mov	sl, r1
  2bccf6:	2800      	cmp	r0, #0
  2bccf8:	d000      	beq.n	2bccfc <_ZNK7MiniMap6draw2dEv+0x4fc>
  2bccfa:	e6e6      	b.n	2bcaca <_ZNK7MiniMap6draw2dEv+0x2ca>
  2bccfc:	e711      	b.n	2bcb22 <_ZNK7MiniMap6draw2dEv+0x322>
  2bccfe:	21fe      	movs	r1, #254
  2bcd00:	1c28      	adds	r0, r5, #0
  2bcd02:	0589      	lsls	r1, r1, #22
  2bcd04:	f7c1 ef6c 	blx	27ebe0 <_stack+0x1febe0>
  2bcd08:	2800      	cmp	r0, #0
  2bcd0a:	d193      	bne.n	2bcc34 <_ZNK7MiniMap6draw2dEv+0x434>
  2bcd0c:	25fe      	movs	r5, #254
  2bcd0e:	05ad      	lsls	r5, r5, #22
  2bcd10:	e790      	b.n	2bcc34 <_ZNK7MiniMap6draw2dEv+0x434>
  2bcd12:	1c28      	adds	r0, r5, #0
  2bcd14:	f7e0 fd2e 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2bcd18:	2800      	cmp	r0, #0
  2bcd1a:	d100      	bne.n	2bcd1e <_ZNK7MiniMap6draw2dEv+0x51e>
  2bcd1c:	e6d9      	b.n	2bcad2 <_ZNK7MiniMap6draw2dEv+0x2d2>
  2bcd1e:	6824      	ldr	r4, [r4, #0]
  2bcd20:	e700      	b.n	2bcb24 <_ZNK7MiniMap6draw2dEv+0x324>
  2bcd22:	6e71      	ldr	r1, [r6, #100]
  2bcd24:	ad17      	add	r5, sp, #92
  2bcd26:	1c28      	adds	r0, r5, #0
  2bcd28:	680b      	ldr	r3, [r1, #0]
  2bcd2a:	6e9b      	ldr	r3, [r3, #104]
  2bcd2c:	4798      	blx	r3
  2bcd2e:	9b17      	ldr	r3, [sp, #92]
  2bcd30:	931a      	str	r3, [sp, #104]
  2bcd32:	686b      	ldr	r3, [r5, #4]
  2bcd34:	6063      	str	r3, [r4, #4]
  2bcd36:	68ab      	ldr	r3, [r5, #8]
  2bcd38:	60a3      	str	r3, [r4, #8]
  2bcd3a:	e70b      	b.n	2bcb54 <_ZNK7MiniMap6draw2dEv+0x354>
