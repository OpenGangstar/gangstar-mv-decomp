/* _ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE
 * CCustomSceneManager::drawAll(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59283
 * Address: 0x002d9909  Size: 0x93c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59283
 * Status: analysis listing
 */

002d9908 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE>:
  2d9908:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d990a:	465f      	mov	r7, fp
  2d990c:	4656      	mov	r6, sl
  2d990e:	464d      	mov	r5, r9
  2d9910:	4644      	mov	r4, r8
  2d9912:	b4f0      	push	{r4, r5, r6, r7}
  2d9914:	4ae7      	ldr	r2, [pc, #924]	(2d9cb4 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3ac>)
  2d9916:	b0ab      	sub	sp, #172
  2d9918:	910d      	str	r1, [sp, #52]
  2d991a:	447a      	add	r2, pc
  2d991c:	9206      	str	r2, [sp, #24]
  2d991e:	6947      	ldr	r7, [r0, #20]
  2d9920:	1c04      	adds	r4, r0, #0
  2d9922:	2f00      	cmp	r7, #0
  2d9924:	d101      	bne.n	2d992a <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x22>
  2d9926:	f000 fc1a 	bl	2da15e <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x856>
  2d992a:	23e4      	movs	r3, #228
  2d992c:	ad1d      	add	r5, sp, #116
  2d992e:	26a6      	movs	r6, #166
  2d9930:	58c1      	ldr	r1, [r0, r3]
  2d9932:	00b6      	lsls	r6, r6, #2
  2d9934:	1c28      	adds	r0, r5, #0
  2d9936:	f10f fe33 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  2d993a:	59a1      	ldr	r1, [r4, r6]
  2d993c:	981d      	ldr	r0, [sp, #116]
  2d993e:	f7a4 efb2 	blx	27e8a4 <_stack+0x1fe8a4>
  2d9942:	23a7      	movs	r3, #167
  2d9944:	4681      	mov	r9, r0
  2d9946:	0098      	lsls	r0, r3, #2
  2d9948:	4680      	mov	r8, r0
  2d994a:	4642      	mov	r2, r8
  2d994c:	58a1      	ldr	r1, [r4, r2]
  2d994e:	6868      	ldr	r0, [r5, #4]
  2d9950:	f7a4 efa8 	blx	27e8a4 <_stack+0x1fe8a4>
  2d9954:	23a8      	movs	r3, #168
  2d9956:	4683      	mov	fp, r0
  2d9958:	0098      	lsls	r0, r3, #2
  2d995a:	4682      	mov	sl, r0
  2d995c:	4652      	mov	r2, sl
  2d995e:	58a1      	ldr	r1, [r4, r2]
  2d9960:	68a8      	ldr	r0, [r5, #8]
  2d9962:	f7a4 efa0 	blx	27e8a4 <_stack+0x1fe8a4>
  2d9966:	4649      	mov	r1, r9
  2d9968:	9007      	str	r0, [sp, #28]
  2d996a:	4648      	mov	r0, r9
  2d996c:	f7a5 ec0e 	blx	27f18c <_stack+0x1ff18c>
  2d9970:	4659      	mov	r1, fp
  2d9972:	4681      	mov	r9, r0
  2d9974:	4658      	mov	r0, fp
  2d9976:	f7a5 ec0a 	blx	27f18c <_stack+0x1ff18c>
  2d997a:	1c01      	adds	r1, r0, #0
  2d997c:	4648      	mov	r0, r9
  2d997e:	f7a5 eb2e 	blx	27efdc <_stack+0x1fefdc>
  2d9982:	4681      	mov	r9, r0
  2d9984:	9807      	ldr	r0, [sp, #28]
  2d9986:	1c01      	adds	r1, r0, #0
  2d9988:	f7a5 ec00 	blx	27f18c <_stack+0x1ff18c>
  2d998c:	1c01      	adds	r1, r0, #0
  2d998e:	4648      	mov	r0, r9
  2d9990:	f7a5 eb24 	blx	27efdc <_stack+0x1fefdc>
  2d9994:	f7a5 e9a2 	blx	27ecdc <_stack+0x1fecdc>
  2d9998:	f7a4 eeca 	blx	27e730 <_stack+0x1fe730>
  2d999c:	f7a5 e902 	blx	27eba4 <_stack+0x1feba4>
  2d99a0:	49c5      	ldr	r1, [pc, #788]	(2d9cb8 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3b0>)
  2d99a2:	f7a4 ef4a 	blx	27e838 <_stack+0x1fe838>
  2d99a6:	2800      	cmp	r0, #0
  2d99a8:	d101      	bne.n	2d99ae <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0xa6>
  2d99aa:	f000 fbdf 	bl	2da16c <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x864>
  2d99ae:	9b1d      	ldr	r3, [sp, #116]
  2d99b0:	4650      	mov	r0, sl
  2d99b2:	2200      	movs	r2, #0
  2d99b4:	51a3      	str	r3, [r4, r6]
  2d99b6:	686b      	ldr	r3, [r5, #4]
  2d99b8:	4646      	mov	r6, r8
  2d99ba:	51a3      	str	r3, [r4, r6]
  2d99bc:	68ab      	ldr	r3, [r5, #8]
  2d99be:	5023      	str	r3, [r4, r0]
  2d99c0:	23a4      	movs	r3, #164
  2d99c2:	009b      	lsls	r3, r3, #2
  2d99c4:	54e2      	strb	r2, [r4, r3]
  2d99c6:	23a5      	movs	r3, #165
  2d99c8:	009b      	lsls	r3, r3, #2
  2d99ca:	2200      	movs	r2, #0
  2d99cc:	50e2      	str	r2, [r4, r3]
  2d99ce:	23a4      	movs	r3, #164
  2d99d0:	009b      	lsls	r3, r3, #2
  2d99d2:	2201      	movs	r2, #1
  2d99d4:	54e2      	strb	r2, [r4, r3]
  2d99d6:	6be3      	ldr	r3, [r4, #60]
  2d99d8:	6c22      	ldr	r2, [r4, #64]
  2d99da:	4293      	cmp	r3, r2
  2d99dc:	d000      	beq.n	2d99e0 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0xd8>
  2d99de:	6423      	str	r3, [r4, #64]
  2d99e0:	6ca3      	ldr	r3, [r4, #72]
  2d99e2:	6ce2      	ldr	r2, [r4, #76]
  2d99e4:	4293      	cmp	r3, r2
  2d99e6:	d000      	beq.n	2d99ea <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0xe2>
  2d99e8:	64e3      	str	r3, [r4, #76]
  2d99ea:	6fa1      	ldr	r1, [r4, #120]
  2d99ec:	6fe2      	ldr	r2, [r4, #124]
  2d99ee:	1c23      	adds	r3, r4, #0
  2d99f0:	3378      	adds	r3, #120
  2d99f2:	930b      	str	r3, [sp, #44]
  2d99f4:	4291      	cmp	r1, r2
  2d99f6:	d003      	beq.n	2d9a00 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0xf8>
  2d99f8:	1c18      	adds	r0, r3, #0
  2d99fa:	ab29      	add	r3, sp, #164
  2d99fc:	f7fe fbe4 	bl	2d81c8 <_ZNSt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE8_M_eraseEPS3_SA_RKSt12__false_type>
  2d9a00:	2384      	movs	r3, #132
  2d9a02:	58e1      	ldr	r1, [r4, r3]
  2d9a04:	2388      	movs	r3, #136
  2d9a06:	58e2      	ldr	r2, [r4, r3]
  2d9a08:	1c25      	adds	r5, r4, #0
  2d9a0a:	3584      	adds	r5, #132
  2d9a0c:	950c      	str	r5, [sp, #48]
  2d9a0e:	4291      	cmp	r1, r2
  2d9a10:	d003      	beq.n	2d9a1a <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x112>
  2d9a12:	1c28      	adds	r0, r5, #0
  2d9a14:	ab28      	add	r3, sp, #160
  2d9a16:	f7fe fc2b 	bl	2d8270 <_ZNSt6vectorIN6glitch5scene13CSceneManager21STransparentNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE8_M_eraseEPS3_SA_RKSt12__false_type>
  2d9a1a:	6e23      	ldr	r3, [r4, #96]
  2d9a1c:	6e62      	ldr	r2, [r4, #100]
  2d9a1e:	4293      	cmp	r3, r2
  2d9a20:	d000      	beq.n	2d9a24 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x11c>
  2d9a22:	6663      	str	r3, [r4, #100]
  2d9a24:	4ba5      	ldr	r3, [pc, #660]	(2d9cbc <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3b4>)
  2d9a26:	2200      	movs	r2, #0
  2d9a28:	54e2      	strb	r2, [r4, r3]
  2d9a2a:	f077 fa1f 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2d9a2e:	6800      	ldr	r0, [r0, #0]
  2d9a30:	238e      	movs	r3, #142
  2d9a32:	005b      	lsls	r3, r3, #1
  2d9a34:	6802      	ldr	r2, [r0, #0]
  2d9a36:	58d3      	ldr	r3, [r2, r3]
  2d9a38:	4798      	blx	r3
  2d9a3a:	4ba1      	ldr	r3, [pc, #644]	(2d9cc0 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3b8>)
  2d9a3c:	9008      	str	r0, [sp, #32]
  2d9a3e:	9806      	ldr	r0, [sp, #24]
  2d9a40:	58c6      	ldr	r6, [r0, r3]
  2d9a42:	68f0      	ldr	r0, [r6, #12]
  2d9a44:	f7a5 e9a4 	blx	27ed90 <_stack+0x1fed90>
  2d9a48:	9009      	str	r0, [sp, #36]
  2d9a4a:	f7fd f8c9 	bl	2d6be0 <_Z17GetLowResFarPlanev>
  2d9a4e:	9906      	ldr	r1, [sp, #24]
  2d9a50:	4b9c      	ldr	r3, [pc, #624]	(2d9cc4 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3bc>)
  2d9a52:	2200      	movs	r2, #0
  2d9a54:	900a      	str	r0, [sp, #40]
  2d9a56:	58cb      	ldr	r3, [r1, r3]
  2d9a58:	9809      	ldr	r0, [sp, #36]
  2d9a5a:	601a      	str	r2, [r3, #0]
  2d9a5c:	4b9a      	ldr	r3, [pc, #616]	(2d9cc8 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3c0>)
  2d9a5e:	22fe      	movs	r2, #254
  2d9a60:	0592      	lsls	r2, r2, #22
  2d9a62:	58cb      	ldr	r3, [r1, r3]
  2d9a64:	601a      	str	r2, [r3, #0]
  2d9a66:	4a99      	ldr	r2, [pc, #612]	(2d9ccc <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3c4>)
  2d9a68:	588b      	ldr	r3, [r1, r2]
  2d9a6a:	9908      	ldr	r1, [sp, #32]
  2d9a6c:	9207      	str	r2, [sp, #28]
  2d9a6e:	4698      	mov	r8, r3
  2d9a70:	f7a4 ef18 	blx	27e8a4 <_stack+0x1fe8a4>
  2d9a74:	9908      	ldr	r1, [sp, #32]
  2d9a76:	1c05      	adds	r5, r0, #0
  2d9a78:	980a      	ldr	r0, [sp, #40]
  2d9a7a:	f7a4 ef14 	blx	27e8a4 <_stack+0x1fe8a4>
  2d9a7e:	1c01      	adds	r1, r0, #0
  2d9a80:	1c28      	adds	r0, r5, #0
  2d9a82:	f7a5 eb18 	blx	27f0b4 <_stack+0x1ff0b4>
  2d9a86:	4645      	mov	r5, r8
  2d9a88:	6028      	str	r0, [r5, #0]
  2d9a8a:	23e4      	movs	r3, #228
  2d9a8c:	58e5      	ldr	r5, [r4, r3]
  2d9a8e:	219a      	movs	r1, #154
  2d9a90:	004a      	lsls	r2, r1, #1
  2d9a92:	6828      	ldr	r0, [r5, #0]
  2d9a94:	4690      	mov	r8, r2
  2d9a96:	4682      	mov	sl, r0
  2d9a98:	68f0      	ldr	r0, [r6, #12]
  2d9a9a:	f7a5 e97a 	blx	27ed90 <_stack+0x1fed90>
  2d9a9e:	4656      	mov	r6, sl
  2d9aa0:	4446      	add	r6, r8
  2d9aa2:	1c01      	adds	r1, r0, #0
  2d9aa4:	6833      	ldr	r3, [r6, #0]
  2d9aa6:	1c28      	adds	r0, r5, #0
  2d9aa8:	4798      	blx	r3
  2d9aaa:	23a3      	movs	r3, #163
  2d9aac:	009b      	lsls	r3, r3, #2
  2d9aae:	58e3      	ldr	r3, [r4, r3]
  2d9ab0:	2b00      	cmp	r3, #0
  2d9ab2:	d00f      	beq.n	2d9ad4 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x1cc>
  2d9ab4:	4b86      	ldr	r3, [pc, #536]	(2d9cd0 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3c8>)
  2d9ab6:	9806      	ldr	r0, [sp, #24]
  2d9ab8:	58c3      	ldr	r3, [r0, r3]
  2d9aba:	681d      	ldr	r5, [r3, #0]
  2d9abc:	2d00      	cmp	r5, #0
  2d9abe:	d009      	beq.n	2d9ad4 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x1cc>
  2d9ac0:	2395      	movs	r3, #149
  2d9ac2:	009b      	lsls	r3, r3, #2
  2d9ac4:	58e0      	ldr	r0, [r4, r3]
  2d9ac6:	f7a4 ef66 	blx	27e994 <_stack+0x1fe994>
  2d9aca:	682e      	ldr	r6, [r5, #0]
  2d9acc:	1c01      	adds	r1, r0, #0
  2d9ace:	1c28      	adds	r0, r5, #0
  2d9ad0:	6973      	ldr	r3, [r6, #20]
  2d9ad2:	4798      	blx	r3
  2d9ad4:	683a      	ldr	r2, [r7, #0]
  2d9ad6:	2500      	movs	r5, #0
  2d9ad8:	23fc      	movs	r3, #252
  2d9ada:	58d3      	ldr	r3, [r2, r3]
  2d9adc:	1c38      	adds	r0, r7, #0
  2d9ade:	1c29      	adds	r1, r5, #0
  2d9ae0:	4a7c      	ldr	r2, [pc, #496]	(2d9cd4 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3cc>)
  2d9ae2:	4798      	blx	r3
  2d9ae4:	218a      	movs	r1, #138
  2d9ae6:	0049      	lsls	r1, r1, #1
  2d9ae8:	1866      	adds	r6, r4, r1
  2d9aea:	9a06      	ldr	r2, [sp, #24]
  2d9aec:	497a      	ldr	r1, [pc, #488]	(2d9cd8 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3d0>)
  2d9aee:	1c30      	adds	r0, r6, #0
  2d9af0:	1851      	adds	r1, r2, r1
  2d9af2:	2200      	movs	r2, #0
  2d9af4:	f125 f8ac 	bl	3fec50 <_ZN6glitch2io11CAttributes12setAttributeEPKci>
  2d9af8:	683a      	ldr	r2, [r7, #0]
  2d9afa:	2380      	movs	r3, #128
  2d9afc:	4977      	ldr	r1, [pc, #476]	(2d9cdc <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3d4>)
  2d9afe:	58d3      	ldr	r3, [r2, r3]
  2d9b00:	1c30      	adds	r0, r6, #0
  2d9b02:	26e8      	movs	r6, #232
  2d9b04:	4698      	mov	r8, r3
  2d9b06:	9b06      	ldr	r3, [sp, #24]
  2d9b08:	1859      	adds	r1, r3, r1
  2d9b0a:	f11e fee1 	bl	3f88d0 <_ZN6glitch2io11CAttributes7getBoolEPKc>
  2d9b0e:	2180      	movs	r1, #128
  2d9b10:	1c02      	adds	r2, r0, #0
  2d9b12:	1c38      	adds	r0, r7, #0
  2d9b14:	47c0      	blx	r8
  2d9b16:	20ec      	movs	r0, #236
  2d9b18:	46b0      	mov	r8, r6
  2d9b1a:	51a5      	str	r5, [r4, r6]
  2d9b1c:	26e4      	movs	r6, #228
  2d9b1e:	4682      	mov	sl, r0
  2d9b20:	5025      	str	r5, [r4, r0]
  2d9b22:	59a0      	ldr	r0, [r4, r6]
  2d9b24:	21f0      	movs	r1, #240
  2d9b26:	4689      	mov	r9, r1
  2d9b28:	5065      	str	r5, [r4, r1]
  2d9b2a:	2800      	cmp	r0, #0
  2d9b2c:	d010      	beq.n	2d9b50 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x248>
  2d9b2e:	6803      	ldr	r3, [r0, #0]
  2d9b30:	ad1a      	add	r5, sp, #104
  2d9b32:	691b      	ldr	r3, [r3, #16]
  2d9b34:	4798      	blx	r3
  2d9b36:	59a1      	ldr	r1, [r4, r6]
  2d9b38:	1c28      	adds	r0, r5, #0
  2d9b3a:	f10f fd31 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  2d9b3e:	9b1a      	ldr	r3, [sp, #104]
  2d9b40:	4642      	mov	r2, r8
  2d9b42:	4656      	mov	r6, sl
  2d9b44:	50a3      	str	r3, [r4, r2]
  2d9b46:	686b      	ldr	r3, [r5, #4]
  2d9b48:	4648      	mov	r0, r9
  2d9b4a:	51a3      	str	r3, [r4, r6]
  2d9b4c:	68ab      	ldr	r3, [r5, #8]
  2d9b4e:	5023      	str	r3, [r4, r0]
  2d9b50:	23a4      	movs	r3, #164
  2d9b52:	009b      	lsls	r3, r3, #2
  2d9b54:	5ce3      	ldrb	r3, [r4, r3]
  2d9b56:	2b00      	cmp	r3, #0
  2d9b58:	d000      	beq.n	2d9b5c <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x254>
  2d9b5a:	e33d      	b.n	2da1d8 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x8d0>
  2d9b5c:	1c21      	adds	r1, r4, #0
  2d9b5e:	22ba      	movs	r2, #186
  2d9b60:	2300      	movs	r3, #0
  2d9b62:	313c      	adds	r1, #60
  2d9b64:	0052      	lsls	r2, r2, #1
  2d9b66:	910d      	str	r1, [sp, #52]
  2d9b68:	50a3      	str	r3, [r4, r2]
  2d9b6a:	6c21      	ldr	r1, [r4, #64]
  2d9b6c:	6be2      	ldr	r2, [r4, #60]
  2d9b6e:	9322      	str	r3, [sp, #136]
  2d9b70:	1a8a      	subs	r2, r1, r2
  2d9b72:	10d2      	asrs	r2, r2, #3
  2d9b74:	4693      	mov	fp, r2
  2d9b76:	aa22      	add	r2, sp, #136
  2d9b78:	6053      	str	r3, [r2, #4]
  2d9b7a:	6c60      	ldr	r0, [r4, #68]
  2d9b7c:	4281      	cmp	r1, r0
  2d9b7e:	d100      	bne.n	2d9b82 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x27a>
  2d9b80:	e34d      	b.n	2da21e <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x916>
  2d9b82:	600b      	str	r3, [r1, #0]
  2d9b84:	6853      	ldr	r3, [r2, #4]
  2d9b86:	604b      	str	r3, [r1, #4]
  2d9b88:	6c23      	ldr	r3, [r4, #64]
  2d9b8a:	3308      	adds	r3, #8
  2d9b8c:	6423      	str	r3, [r4, #64]
  2d9b8e:	6be2      	ldr	r2, [r4, #60]
  2d9b90:	20a8      	movs	r0, #168
  2d9b92:	5821      	ldr	r1, [r4, r0]
  2d9b94:	6813      	ldr	r3, [r2, #0]
  2d9b96:	6852      	ldr	r2, [r2, #4]
  2d9b98:	5023      	str	r3, [r4, r0]
  2d9b9a:	4692      	mov	sl, r2
  2d9b9c:	229c      	movs	r2, #156
  2d9b9e:	50a1      	str	r1, [r4, r2]
  2d9ba0:	21ac      	movs	r1, #172
  2d9ba2:	5862      	ldr	r2, [r4, r1]
  2d9ba4:	4658      	mov	r0, fp
  2d9ba6:	4694      	mov	ip, r2
  2d9ba8:	4665      	mov	r5, ip
  2d9baa:	22a0      	movs	r2, #160
  2d9bac:	50a5      	str	r5, [r4, r2]
  2d9bae:	22b0      	movs	r2, #176
  2d9bb0:	58a6      	ldr	r6, [r4, r2]
  2d9bb2:	25a4      	movs	r5, #164
  2d9bb4:	5166      	str	r6, [r4, r5]
  2d9bb6:	4656      	mov	r6, sl
  2d9bb8:	5066      	str	r6, [r4, r1]
  2d9bba:	2100      	movs	r1, #0
  2d9bbc:	50a1      	str	r1, [r4, r2]
  2d9bbe:	2800      	cmp	r0, #0
  2d9bc0:	d02d      	beq.n	2d9c1e <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x316>
  2d9bc2:	9e0d      	ldr	r6, [sp, #52]
  2d9bc4:	21a8      	movs	r1, #168
  2d9bc6:	22ac      	movs	r2, #172
  2d9bc8:	23b0      	movs	r3, #176
  2d9bca:	2500      	movs	r5, #0
  2d9bcc:	468a      	mov	sl, r1
  2d9bce:	4691      	mov	r9, r2
  2d9bd0:	4698      	mov	r8, r3
  2d9bd2:	9005      	str	r0, [sp, #20]
  2d9bd4:	46bb      	mov	fp, r7
  2d9bd6:	6832      	ldr	r2, [r6, #0]
  2d9bd8:	3501      	adds	r5, #1
  2d9bda:	00eb      	lsls	r3, r5, #3
  2d9bdc:	18d3      	adds	r3, r2, r3
  2d9bde:	681a      	ldr	r2, [r3, #0]
  2d9be0:	4651      	mov	r1, sl
  2d9be2:	685b      	ldr	r3, [r3, #4]
  2d9be4:	5860      	ldr	r0, [r4, r1]
  2d9be6:	464f      	mov	r7, r9
  2d9be8:	59e1      	ldr	r1, [r4, r7]
  2d9bea:	4647      	mov	r7, r8
  2d9bec:	930d      	str	r3, [sp, #52]
  2d9bee:	59e7      	ldr	r7, [r4, r7]
  2d9bf0:	239c      	movs	r3, #156
  2d9bf2:	50e0      	str	r0, [r4, r3]
  2d9bf4:	23a0      	movs	r3, #160
  2d9bf6:	50e1      	str	r1, [r4, r3]
  2d9bf8:	23a4      	movs	r3, #164
  2d9bfa:	50e7      	str	r7, [r4, r3]
  2d9bfc:	9b0d      	ldr	r3, [sp, #52]
  2d9bfe:	4657      	mov	r7, sl
  2d9c00:	51e2      	str	r2, [r4, r7]
  2d9c02:	464a      	mov	r2, r9
  2d9c04:	50a3      	str	r3, [r4, r2]
  2d9c06:	4647      	mov	r7, r8
  2d9c08:	2200      	movs	r2, #0
  2d9c0a:	51e2      	str	r2, [r4, r7]
  2d9c0c:	6803      	ldr	r3, [r0, #0]
  2d9c0e:	69db      	ldr	r3, [r3, #28]
  2d9c10:	4798      	blx	r3
  2d9c12:	9b05      	ldr	r3, [sp, #20]
  2d9c14:	42ab      	cmp	r3, r5
  2d9c16:	d8de      	bhi.n	2d9bd6 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x2ce>
  2d9c18:	23a8      	movs	r3, #168
  2d9c1a:	58e3      	ldr	r3, [r4, r3]
  2d9c1c:	465f      	mov	r7, fp
  2d9c1e:	6c22      	ldr	r2, [r4, #64]
  2d9c20:	219c      	movs	r1, #156
  2d9c22:	3a08      	subs	r2, #8
  2d9c24:	6856      	ldr	r6, [r2, #4]
  2d9c26:	6815      	ldr	r5, [r2, #0]
  2d9c28:	5063      	str	r3, [r4, r1]
  2d9c2a:	21ac      	movs	r1, #172
  2d9c2c:	46b0      	mov	r8, r6
  2d9c2e:	5866      	ldr	r6, [r4, r1]
  2d9c30:	23a0      	movs	r3, #160
  2d9c32:	6422      	str	r2, [r4, #64]
  2d9c34:	50e6      	str	r6, [r4, r3]
  2d9c36:	23b0      	movs	r3, #176
  2d9c38:	58e0      	ldr	r0, [r4, r3]
  2d9c3a:	26a4      	movs	r6, #164
  2d9c3c:	51a0      	str	r0, [r4, r6]
  2d9c3e:	26a8      	movs	r6, #168
  2d9c40:	51a5      	str	r5, [r4, r6]
  2d9c42:	4645      	mov	r5, r8
  2d9c44:	5065      	str	r5, [r4, r1]
  2d9c46:	2100      	movs	r1, #0
  2d9c48:	50e1      	str	r1, [r4, r3]
  2d9c4a:	1c38      	adds	r0, r7, #0
  2d9c4c:	f18a fab8 	bl	4641c0 <_ZN6glitch5video12IVideoDriver22deleteAllDynamicLightsEv>
  2d9c50:	23e4      	movs	r3, #228
  2d9c52:	58f8      	ldr	r0, [r7, r3]
  2d9c54:	2397      	movs	r3, #151
  2d9c56:	005b      	lsls	r3, r3, #1
  2d9c58:	5af9      	ldrh	r1, [r7, r3]
  2d9c5a:	1d63      	adds	r3, r4, #5
  2d9c5c:	33ff      	adds	r3, #255
  2d9c5e:	2200      	movs	r2, #0
  2d9c60:	f155 ffc0 	bl	42fbe4 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS0_7SColorfEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  2d9c64:	6ca3      	ldr	r3, [r4, #72]
  2d9c66:	6ce2      	ldr	r2, [r4, #76]
  2d9c68:	4293      	cmp	r3, r2
  2d9c6a:	d000      	beq.n	2d9c6e <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x366>
  2d9c6c:	64e3      	str	r3, [r4, #76]
  2d9c6e:	4b1c      	ldr	r3, [pc, #112]	(2d9ce0 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3d8>)
  2d9c70:	9e06      	ldr	r6, [sp, #24]
  2d9c72:	58f3      	ldr	r3, [r6, r3]
  2d9c74:	781b      	ldrb	r3, [r3, #0]
  2d9c76:	2b00      	cmp	r3, #0
  2d9c78:	d100      	bne.n	2d9c7c <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x374>
  2d9c7a:	e29d      	b.n	2da1b8 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x8b0>
  2d9c7c:	4b19      	ldr	r3, [pc, #100]	(2d9ce4 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3dc>)
  2d9c7e:	58f3      	ldr	r3, [r6, r3]
  2d9c80:	6819      	ldr	r1, [r3, #0]
  2d9c82:	2900      	cmp	r1, #0
  2d9c84:	d100      	bne.n	2d9c88 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x380>
  2d9c86:	e297      	b.n	2da1b8 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x8b0>
  2d9c88:	6823      	ldr	r3, [r4, #0]
  2d9c8a:	2201      	movs	r2, #1
  2d9c8c:	1c20      	adds	r0, r4, #0
  2d9c8e:	6a5d      	ldr	r5, [r3, #36]
  2d9c90:	2300      	movs	r3, #0
  2d9c92:	9200      	str	r2, [sp, #0]
  2d9c94:	9324      	str	r3, [sp, #144]
  2d9c96:	9301      	str	r3, [sp, #4]
  2d9c98:	9302      	str	r3, [sp, #8]
  2d9c9a:	aa24      	add	r2, sp, #144
  2d9c9c:	47a8      	blx	r5
  2d9c9e:	9d24      	ldr	r5, [sp, #144]
  2d9ca0:	2d00      	cmp	r5, #0
  2d9ca2:	d021      	beq.n	2d9ce8 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3e0>
  2d9ca4:	682b      	ldr	r3, [r5, #0]
  2d9ca6:	3b01      	subs	r3, #1
  2d9ca8:	602b      	str	r3, [r5, #0]
  2d9caa:	2b00      	cmp	r3, #0
  2d9cac:	d100      	bne.n	2d9cb0 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3a8>
  2d9cae:	e29b      	b.n	2da1e8 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x8e0>
  2d9cb0:	e01a      	b.n	2d9ce8 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3e0>
  2d9cb2:	46c0      	nop			(mov r8, r8)
  2d9cb4:	0039a26a 	.word	0x0039a26a
  2d9cb8:	41200000 	.word	0x41200000
  2d9cbc:	00000289 	.word	0x00000289
  2d9cc0:	00001354 	.word	0x00001354
  2d9cc4:	00001980 	.word	0x00001980
  2d9cc8:	000016f8 	.word	0x000016f8
  2d9ccc:	000026b8 	.word	0x000026b8
  2d9cd0:	00003414 	.word	0x00003414
  2d9cd4:	3f4ccccd 	.word	0x3f4ccccd
  2d9cd8:	fff47718 	.word	0xfff47718
  2d9cdc:	fff47720 	.word	0xfff47720
  2d9ce0:	000020a4 	.word	0x000020a4
  2d9ce4:	0000068c 	.word	0x0000068c
  2d9ce8:	6ca0      	ldr	r0, [r4, #72]
  2d9cea:	6ce3      	ldr	r3, [r4, #76]
  2d9cec:	1a19      	subs	r1, r3, r0
  2d9cee:	1109      	asrs	r1, r1, #4
  2d9cf0:	2901      	cmp	r1, #1
  2d9cf2:	d903      	bls.n	2d9cfc <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3f4>
  2d9cf4:	f7fd f82e 	bl	2d6d54 <_ZN6glitch4core8heapsortINS_5scene13CSceneManager18SDistanceNodeEntryEEEvPT_i>
  2d9cf8:	6ca0      	ldr	r0, [r4, #72]
  2d9cfa:	6ce3      	ldr	r3, [r4, #76]
  2d9cfc:	1c21      	adds	r1, r4, #0
  2d9cfe:	3148      	adds	r1, #72
  2d9d00:	910d      	str	r1, [sp, #52]
  2d9d02:	8fba      	ldrh	r2, [r7, #60]
  2d9d04:	1a19      	subs	r1, r3, r0
  2d9d06:	110b      	asrs	r3, r1, #4
  2d9d08:	4293      	cmp	r3, r2
  2d9d0a:	d900      	bls.n	2d9d0e <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x406>
  2d9d0c:	e26a      	b.n	2da1e4 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x8dc>
  2d9d0e:	2600      	movs	r6, #0
  2d9d10:	aa16      	add	r2, sp, #88
  2d9d12:	6056      	str	r6, [r2, #4]
  2d9d14:	49ef      	ldr	r1, [pc, #956]	(2da0d4 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x7cc>)
  2d9d16:	48ee      	ldr	r0, [pc, #952]	(2da0d0 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x7c8>)
  2d9d18:	6090      	str	r0, [r2, #8]
  2d9d1a:	60d1      	str	r1, [r2, #12]
  2d9d1c:	980d      	ldr	r0, [sp, #52]
  2d9d1e:	1c19      	adds	r1, r3, #0
  2d9d20:	9616      	str	r6, [sp, #88]
  2d9d22:	f7fd fbeb 	bl	2d74fc <_ZNSt6vectorIN6glitch5scene13CSceneManager18SDistanceNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE6resizeEjRKS3_>
  2d9d26:	22ba      	movs	r2, #186
  2d9d28:	0052      	lsls	r2, r2, #1
  2d9d2a:	2301      	movs	r3, #1
  2d9d2c:	50a3      	str	r3, [r4, r2]
  2d9d2e:	6ce1      	ldr	r1, [r4, #76]
  2d9d30:	6ca2      	ldr	r2, [r4, #72]
  2d9d32:	960e      	str	r6, [sp, #56]
  2d9d34:	1a8a      	subs	r2, r1, r2
  2d9d36:	1112      	asrs	r2, r2, #4
  2d9d38:	4693      	mov	fp, r2
  2d9d3a:	aa0e      	add	r2, sp, #56
  2d9d3c:	6056      	str	r6, [r2, #4]
  2d9d3e:	4ee5      	ldr	r6, [pc, #916]	(2da0d4 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x7cc>)
  2d9d40:	4de3      	ldr	r5, [pc, #908]	(2da0d0 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x7c8>)
  2d9d42:	6095      	str	r5, [r2, #8]
  2d9d44:	60d6      	str	r6, [r2, #12]
  2d9d46:	6d20      	ldr	r0, [r4, #80]
  2d9d48:	4281      	cmp	r1, r0
  2d9d4a:	d100      	bne.n	2d9d4e <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x446>
  2d9d4c:	e26f      	b.n	2da22e <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x926>
  2d9d4e:	1c08      	adds	r0, r1, #0
  2d9d50:	1c11      	adds	r1, r2, #0
  2d9d52:	2210      	movs	r2, #16
  2d9d54:	f7a4 efaa 	blx	27ecac <_stack+0x1fecac>
  2d9d58:	6ce3      	ldr	r3, [r4, #76]
  2d9d5a:	3310      	adds	r3, #16
  2d9d5c:	64e3      	str	r3, [r4, #76]
  2d9d5e:	6ca2      	ldr	r2, [r4, #72]
  2d9d60:	20a8      	movs	r0, #168
  2d9d62:	5821      	ldr	r1, [r4, r0]
  2d9d64:	6813      	ldr	r3, [r2, #0]
  2d9d66:	6852      	ldr	r2, [r2, #4]
  2d9d68:	5023      	str	r3, [r4, r0]
  2d9d6a:	4692      	mov	sl, r2
  2d9d6c:	229c      	movs	r2, #156
  2d9d6e:	50a1      	str	r1, [r4, r2]
  2d9d70:	21ac      	movs	r1, #172
  2d9d72:	5866      	ldr	r6, [r4, r1]
  2d9d74:	22a0      	movs	r2, #160
  2d9d76:	4650      	mov	r0, sl
  2d9d78:	50a6      	str	r6, [r4, r2]
  2d9d7a:	22b0      	movs	r2, #176
  2d9d7c:	58a5      	ldr	r5, [r4, r2]
  2d9d7e:	5060      	str	r0, [r4, r1]
  2d9d80:	2100      	movs	r1, #0
  2d9d82:	26a4      	movs	r6, #164
  2d9d84:	50a1      	str	r1, [r4, r2]
  2d9d86:	4659      	mov	r1, fp
  2d9d88:	51a5      	str	r5, [r4, r6]
  2d9d8a:	2900      	cmp	r1, #0
  2d9d8c:	d02e      	beq.n	2d9dec <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x4e4>
  2d9d8e:	25b0      	movs	r5, #176
  2d9d90:	23ac      	movs	r3, #172
  2d9d92:	46a8      	mov	r8, r5
  2d9d94:	9d0d      	ldr	r5, [sp, #52]
  2d9d96:	22a8      	movs	r2, #168
  2d9d98:	4699      	mov	r9, r3
  2d9d9a:	1c3b      	adds	r3, r7, #0
  2d9d9c:	2600      	movs	r6, #0
  2d9d9e:	4692      	mov	sl, r2
  2d9da0:	9105      	str	r1, [sp, #20]
  2d9da2:	469b      	mov	fp, r3
  2d9da4:	682a      	ldr	r2, [r5, #0]
  2d9da6:	3601      	adds	r6, #1
  2d9da8:	0133      	lsls	r3, r6, #4
  2d9daa:	18d3      	adds	r3, r2, r3
  2d9dac:	681a      	ldr	r2, [r3, #0]
  2d9dae:	4651      	mov	r1, sl
  2d9db0:	685b      	ldr	r3, [r3, #4]
  2d9db2:	5860      	ldr	r0, [r4, r1]
  2d9db4:	464f      	mov	r7, r9
  2d9db6:	59e1      	ldr	r1, [r4, r7]
  2d9db8:	4647      	mov	r7, r8
  2d9dba:	930d      	str	r3, [sp, #52]
  2d9dbc:	59e7      	ldr	r7, [r4, r7]
  2d9dbe:	239c      	movs	r3, #156
  2d9dc0:	50e0      	str	r0, [r4, r3]
  2d9dc2:	23a0      	movs	r3, #160
  2d9dc4:	50e1      	str	r1, [r4, r3]
  2d9dc6:	23a4      	movs	r3, #164
  2d9dc8:	50e7      	str	r7, [r4, r3]
  2d9dca:	9b0d      	ldr	r3, [sp, #52]
  2d9dcc:	4657      	mov	r7, sl
  2d9dce:	51e2      	str	r2, [r4, r7]
  2d9dd0:	464a      	mov	r2, r9
  2d9dd2:	50a3      	str	r3, [r4, r2]
  2d9dd4:	4647      	mov	r7, r8
  2d9dd6:	2200      	movs	r2, #0
  2d9dd8:	51e2      	str	r2, [r4, r7]
  2d9dda:	6803      	ldr	r3, [r0, #0]
  2d9ddc:	69db      	ldr	r3, [r3, #28]
  2d9dde:	4798      	blx	r3
  2d9de0:	9b05      	ldr	r3, [sp, #20]
  2d9de2:	42b3      	cmp	r3, r6
  2d9de4:	d8de      	bhi.n	2d9da4 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x49c>
  2d9de6:	23a8      	movs	r3, #168
  2d9de8:	58e3      	ldr	r3, [r4, r3]
  2d9dea:	465f      	mov	r7, fp
  2d9dec:	6ce2      	ldr	r2, [r4, #76]
  2d9dee:	219c      	movs	r1, #156
  2d9df0:	3a10      	subs	r2, #16
  2d9df2:	6856      	ldr	r6, [r2, #4]
  2d9df4:	6815      	ldr	r5, [r2, #0]
  2d9df6:	5063      	str	r3, [r4, r1]
  2d9df8:	21ac      	movs	r1, #172
  2d9dfa:	46b0      	mov	r8, r6
  2d9dfc:	5866      	ldr	r6, [r4, r1]
  2d9dfe:	23a0      	movs	r3, #160
  2d9e00:	64e2      	str	r2, [r4, #76]
  2d9e02:	50e6      	str	r6, [r4, r3]
  2d9e04:	23b0      	movs	r3, #176
  2d9e06:	58e0      	ldr	r0, [r4, r3]
  2d9e08:	26a4      	movs	r6, #164
  2d9e0a:	51a0      	str	r0, [r4, r6]
  2d9e0c:	26a8      	movs	r6, #168
  2d9e0e:	51a5      	str	r5, [r4, r6]
  2d9e10:	4645      	mov	r5, r8
  2d9e12:	5065      	str	r5, [r4, r1]
  2d9e14:	2100      	movs	r1, #0
  2d9e16:	50e1      	str	r1, [r4, r3]
  2d9e18:	f7b4 fe62 	bl	28eae0 <_ZN9GS3DStuff9getSkyBoxEv>
  2d9e1c:	2800      	cmp	r0, #0
  2d9e1e:	d005      	beq.n	2d9e2c <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x524>
  2d9e20:	f7b4 fe5e 	bl	28eae0 <_ZN9GS3DStuff9getSkyBoxEv>
  2d9e24:	6803      	ldr	r3, [r0, #0]
  2d9e26:	2100      	movs	r1, #0
  2d9e28:	69db      	ldr	r3, [r3, #28]
  2d9e2a:	4798      	blx	r3
  2d9e2c:	23a4      	movs	r3, #164
  2d9e2e:	009b      	lsls	r3, r3, #2
  2d9e30:	5ce3      	ldrb	r3, [r4, r3]
  2d9e32:	2b00      	cmp	r3, #0
  2d9e34:	d007      	beq.n	2d9e46 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x53e>
  2d9e36:	6fa0      	ldr	r0, [r4, #120]
  2d9e38:	6fe1      	ldr	r1, [r4, #124]
  2d9e3a:	1a09      	subs	r1, r1, r0
  2d9e3c:	1109      	asrs	r1, r1, #4
  2d9e3e:	2901      	cmp	r1, #1
  2d9e40:	d901      	bls.n	2d9e46 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x53e>
  2d9e42:	f7fe faf9 	bl	2d8438 <_ZN6glitch4core8heapsortINS_5scene13CSceneManager17SDefaultNodeEntryEEEvPT_i>
  2d9e46:	25a3      	movs	r5, #163
  2d9e48:	1c20      	adds	r0, r4, #0
  2d9e4a:	990b      	ldr	r1, [sp, #44]
  2d9e4c:	2200      	movs	r2, #0
  2d9e4e:	00ad      	lsls	r5, r5, #2
  2d9e50:	f7fe fdc0 	bl	2d89d4 <_ZN6glitch5scene13CSceneManager22renderListAutoBatchingINS1_17SDefaultNodeEntryEEEvNS0_24E_SCENE_NODE_RENDER_PASSERSt6vectorIT_NS_4core10SAllocatorIS6_LNS_6memory13E_MEMORY_HINTE0EEEEbb.clone.1>
  2d9e54:	5963      	ldr	r3, [r4, r5]
  2d9e56:	2b00      	cmp	r3, #0
  2d9e58:	d06f      	beq.n	2d9f3a <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x632>
  2d9e5a:	4b9f      	ldr	r3, [pc, #636]	(2da0d8 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x7d0>)
  2d9e5c:	5ce6      	ldrb	r6, [r4, r3]
  2d9e5e:	f077 f805 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2d9e62:	6800      	ldr	r0, [r0, #0]
  2d9e64:	2398      	movs	r3, #152
  2d9e66:	005b      	lsls	r3, r3, #1
  2d9e68:	6802      	ldr	r2, [r0, #0]
  2d9e6a:	9909      	ldr	r1, [sp, #36]
  2d9e6c:	58d3      	ldr	r3, [r2, r3]
  2d9e6e:	4798      	blx	r3
  2d9e70:	f076 fffc 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2d9e74:	6800      	ldr	r0, [r0, #0]
  2d9e76:	239a      	movs	r3, #154
  2d9e78:	005b      	lsls	r3, r3, #1
  2d9e7a:	6802      	ldr	r2, [r0, #0]
  2d9e7c:	990a      	ldr	r1, [sp, #40]
  2d9e7e:	58d3      	ldr	r3, [r2, r3]
  2d9e80:	4798      	blx	r3
  2d9e82:	9806      	ldr	r0, [sp, #24]
  2d9e84:	9907      	ldr	r1, [sp, #28]
  2d9e86:	683a      	ldr	r2, [r7, #0]
  2d9e88:	5843      	ldr	r3, [r0, r1]
  2d9e8a:	1c38      	adds	r0, r7, #0
  2d9e8c:	6819      	ldr	r1, [r3, #0]
  2d9e8e:	23fc      	movs	r3, #252
  2d9e90:	58d3      	ldr	r3, [r2, r3]
  2d9e92:	22fe      	movs	r2, #254
  2d9e94:	0592      	lsls	r2, r2, #22
  2d9e96:	4798      	blx	r3
  2d9e98:	f076 ffe8 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2d9e9c:	6800      	ldr	r0, [r0, #0]
  2d9e9e:	6803      	ldr	r3, [r0, #0]
  2d9ea0:	691b      	ldr	r3, [r3, #16]
  2d9ea2:	4798      	blx	r3
  2d9ea4:	f076 ffe2 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2d9ea8:	6800      	ldr	r0, [r0, #0]
  2d9eaa:	2100      	movs	r1, #0
  2d9eac:	6803      	ldr	r3, [r0, #0]
  2d9eae:	69db      	ldr	r3, [r3, #28]
  2d9eb0:	4798      	blx	r3
  2d9eb2:	f076 ffdb 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2d9eb6:	6801      	ldr	r1, [r0, #0]
  2d9eb8:	1c20      	adds	r0, r4, #0
  2d9eba:	f100 fddf 	bl	3daa7c <_ZN6glitch5scene13CSceneManager15setActiveCameraEPNS0_16ICameraSceneNodeE>
  2d9ebe:	4b87      	ldr	r3, [pc, #540]	(2da0dc <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x7d4>)
  2d9ec0:	9a06      	ldr	r2, [sp, #24]
  2d9ec2:	58d3      	ldr	r3, [r2, r3]
  2d9ec4:	781b      	ldrb	r3, [r3, #0]
  2d9ec6:	2b00      	cmp	r3, #0
  2d9ec8:	d000      	beq.n	2d9ecc <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x5c4>
  2d9eca:	e19a      	b.n	2da202 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x8fa>
  2d9ecc:	f076 ffce 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2d9ed0:	6800      	ldr	r0, [r0, #0]
  2d9ed2:	2398      	movs	r3, #152
  2d9ed4:	005b      	lsls	r3, r3, #1
  2d9ed6:	6802      	ldr	r2, [r0, #0]
  2d9ed8:	9908      	ldr	r1, [sp, #32]
  2d9eda:	58d3      	ldr	r3, [r2, r3]
  2d9edc:	4798      	blx	r3
  2d9ede:	f076 ffc5 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2d9ee2:	6800      	ldr	r0, [r0, #0]
  2d9ee4:	239a      	movs	r3, #154
  2d9ee6:	005b      	lsls	r3, r3, #1
  2d9ee8:	6802      	ldr	r2, [r0, #0]
  2d9eea:	9909      	ldr	r1, [sp, #36]
  2d9eec:	58d3      	ldr	r3, [r2, r3]
  2d9eee:	4798      	blx	r3
  2d9ef0:	f076 ffbc 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2d9ef4:	6800      	ldr	r0, [r0, #0]
  2d9ef6:	6803      	ldr	r3, [r0, #0]
  2d9ef8:	691b      	ldr	r3, [r3, #16]
  2d9efa:	4798      	blx	r3
  2d9efc:	f076 ffb6 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2d9f00:	6800      	ldr	r0, [r0, #0]
  2d9f02:	2100      	movs	r1, #0
  2d9f04:	6803      	ldr	r3, [r0, #0]
  2d9f06:	69db      	ldr	r3, [r3, #28]
  2d9f08:	4798      	blx	r3
  2d9f0a:	9807      	ldr	r0, [sp, #28]
  2d9f0c:	9d06      	ldr	r5, [sp, #24]
  2d9f0e:	683a      	ldr	r2, [r7, #0]
  2d9f10:	582b      	ldr	r3, [r5, r0]
  2d9f12:	1c38      	adds	r0, r7, #0
  2d9f14:	6819      	ldr	r1, [r3, #0]
  2d9f16:	23fc      	movs	r3, #252
  2d9f18:	58d3      	ldr	r3, [r2, r3]
  2d9f1a:	22fe      	movs	r2, #254
  2d9f1c:	0592      	lsls	r2, r2, #22
  2d9f1e:	4798      	blx	r3
  2d9f20:	23a3      	movs	r3, #163
  2d9f22:	009b      	lsls	r3, r3, #2
  2d9f24:	58e0      	ldr	r0, [r4, r3]
  2d9f26:	1c21      	adds	r1, r4, #0
  2d9f28:	f7fe fed2 	bl	2d8cd0 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE>
  2d9f2c:	4b6a      	ldr	r3, [pc, #424]	(2da0d8 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x7d0>)
  2d9f2e:	54e6      	strb	r6, [r4, r3]
  2d9f30:	23e4      	movs	r3, #228
  2d9f32:	58e0      	ldr	r0, [r4, r3]
  2d9f34:	6803      	ldr	r3, [r0, #0]
  2d9f36:	691b      	ldr	r3, [r3, #16]
  2d9f38:	4798      	blx	r3
  2d9f3a:	9a06      	ldr	r2, [sp, #24]
  2d9f3c:	9d07      	ldr	r5, [sp, #28]
  2d9f3e:	6839      	ldr	r1, [r7, #0]
  2d9f40:	1c38      	adds	r0, r7, #0
  2d9f42:	5953      	ldr	r3, [r2, r5]
  2d9f44:	1c26      	adds	r6, r4, #0
  2d9f46:	3660      	adds	r6, #96
  2d9f48:	681a      	ldr	r2, [r3, #0]
  2d9f4a:	23fc      	movs	r3, #252
  2d9f4c:	58cb      	ldr	r3, [r1, r3]
  2d9f4e:	2100      	movs	r1, #0
  2d9f50:	4798      	blx	r3
  2d9f52:	23ba      	movs	r3, #186
  2d9f54:	005b      	lsls	r3, r3, #1
  2d9f56:	2206      	movs	r2, #6
  2d9f58:	50e2      	str	r2, [r4, r3]
  2d9f5a:	6e61      	ldr	r1, [r4, #100]
  2d9f5c:	6e23      	ldr	r3, [r4, #96]
  2d9f5e:	aa20      	add	r2, sp, #128
  2d9f60:	960a      	str	r6, [sp, #40]
  2d9f62:	1acb      	subs	r3, r1, r3
  2d9f64:	10db      	asrs	r3, r3, #3
  2d9f66:	469b      	mov	fp, r3
  2d9f68:	2300      	movs	r3, #0
  2d9f6a:	6053      	str	r3, [r2, #4]
  2d9f6c:	6ea0      	ldr	r0, [r4, #104]
  2d9f6e:	9320      	str	r3, [sp, #128]
  2d9f70:	4281      	cmp	r1, r0
  2d9f72:	d100      	bne.n	2d9f76 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x66e>
  2d9f74:	e14b      	b.n	2da20e <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x906>
  2d9f76:	600b      	str	r3, [r1, #0]
  2d9f78:	6853      	ldr	r3, [r2, #4]
  2d9f7a:	604b      	str	r3, [r1, #4]
  2d9f7c:	6e63      	ldr	r3, [r4, #100]
  2d9f7e:	3308      	adds	r3, #8
  2d9f80:	6663      	str	r3, [r4, #100]
  2d9f82:	6e22      	ldr	r2, [r4, #96]
  2d9f84:	20a8      	movs	r0, #168
  2d9f86:	5821      	ldr	r1, [r4, r0]
  2d9f88:	6813      	ldr	r3, [r2, #0]
  2d9f8a:	6852      	ldr	r2, [r2, #4]
  2d9f8c:	5023      	str	r3, [r4, r0]
  2d9f8e:	4692      	mov	sl, r2
  2d9f90:	229c      	movs	r2, #156
  2d9f92:	50a1      	str	r1, [r4, r2]
  2d9f94:	21ac      	movs	r1, #172
  2d9f96:	5862      	ldr	r2, [r4, r1]
  2d9f98:	4658      	mov	r0, fp
  2d9f9a:	4694      	mov	ip, r2
  2d9f9c:	4665      	mov	r5, ip
  2d9f9e:	22a0      	movs	r2, #160
  2d9fa0:	50a5      	str	r5, [r4, r2]
  2d9fa2:	22b0      	movs	r2, #176
  2d9fa4:	58a6      	ldr	r6, [r4, r2]
  2d9fa6:	25a4      	movs	r5, #164
  2d9fa8:	5166      	str	r6, [r4, r5]
  2d9faa:	4656      	mov	r6, sl
  2d9fac:	5066      	str	r6, [r4, r1]
  2d9fae:	2100      	movs	r1, #0
  2d9fb0:	50a1      	str	r1, [r4, r2]
  2d9fb2:	2800      	cmp	r0, #0
  2d9fb4:	d02d      	beq.n	2da012 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x70a>
  2d9fb6:	9e0a      	ldr	r6, [sp, #40]
  2d9fb8:	21a8      	movs	r1, #168
  2d9fba:	22ac      	movs	r2, #172
  2d9fbc:	23b0      	movs	r3, #176
  2d9fbe:	2500      	movs	r5, #0
  2d9fc0:	468a      	mov	sl, r1
  2d9fc2:	4691      	mov	r9, r2
  2d9fc4:	4698      	mov	r8, r3
  2d9fc6:	900b      	str	r0, [sp, #44]
  2d9fc8:	46bb      	mov	fp, r7
  2d9fca:	6832      	ldr	r2, [r6, #0]
  2d9fcc:	3501      	adds	r5, #1
  2d9fce:	00eb      	lsls	r3, r5, #3
  2d9fd0:	18d3      	adds	r3, r2, r3
  2d9fd2:	681a      	ldr	r2, [r3, #0]
  2d9fd4:	4651      	mov	r1, sl
  2d9fd6:	685b      	ldr	r3, [r3, #4]
  2d9fd8:	5860      	ldr	r0, [r4, r1]
  2d9fda:	464f      	mov	r7, r9
  2d9fdc:	59e1      	ldr	r1, [r4, r7]
  2d9fde:	4647      	mov	r7, r8
  2d9fe0:	930a      	str	r3, [sp, #40]
  2d9fe2:	59e7      	ldr	r7, [r4, r7]
  2d9fe4:	239c      	movs	r3, #156
  2d9fe6:	50e0      	str	r0, [r4, r3]
  2d9fe8:	23a0      	movs	r3, #160
  2d9fea:	50e1      	str	r1, [r4, r3]
  2d9fec:	23a4      	movs	r3, #164
  2d9fee:	50e7      	str	r7, [r4, r3]
  2d9ff0:	9b0a      	ldr	r3, [sp, #40]
  2d9ff2:	4657      	mov	r7, sl
  2d9ff4:	51e2      	str	r2, [r4, r7]
  2d9ff6:	464a      	mov	r2, r9
  2d9ff8:	50a3      	str	r3, [r4, r2]
  2d9ffa:	4647      	mov	r7, r8
  2d9ffc:	2200      	movs	r2, #0
  2d9ffe:	51e2      	str	r2, [r4, r7]
  2da000:	6803      	ldr	r3, [r0, #0]
  2da002:	69db      	ldr	r3, [r3, #28]
  2da004:	4798      	blx	r3
  2da006:	9b0b      	ldr	r3, [sp, #44]
  2da008:	42ab      	cmp	r3, r5
  2da00a:	d8de      	bhi.n	2d9fca <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x6c2>
  2da00c:	23a8      	movs	r3, #168
  2da00e:	58e3      	ldr	r3, [r4, r3]
  2da010:	465f      	mov	r7, fp
  2da012:	6e62      	ldr	r2, [r4, #100]
  2da014:	219c      	movs	r1, #156
  2da016:	3a08      	subs	r2, #8
  2da018:	6856      	ldr	r6, [r2, #4]
  2da01a:	6815      	ldr	r5, [r2, #0]
  2da01c:	5063      	str	r3, [r4, r1]
  2da01e:	21ac      	movs	r1, #172
  2da020:	46b0      	mov	r8, r6
  2da022:	5866      	ldr	r6, [r4, r1]
  2da024:	23a0      	movs	r3, #160
  2da026:	6662      	str	r2, [r4, #100]
  2da028:	50e6      	str	r6, [r4, r3]
  2da02a:	23b0      	movs	r3, #176
  2da02c:	58e0      	ldr	r0, [r4, r3]
  2da02e:	26a4      	movs	r6, #164
  2da030:	51a0      	str	r0, [r4, r6]
  2da032:	26a8      	movs	r6, #168
  2da034:	51a5      	str	r5, [r4, r6]
  2da036:	4645      	mov	r5, r8
  2da038:	5065      	str	r5, [r4, r1]
  2da03a:	25a3      	movs	r5, #163
  2da03c:	2100      	movs	r1, #0
  2da03e:	00ad      	lsls	r5, r5, #2
  2da040:	50e1      	str	r1, [r4, r3]
  2da042:	5963      	ldr	r3, [r4, r5]
  2da044:	2b00      	cmp	r3, #0
  2da046:	d02e      	beq.n	2da0a6 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x79e>
  2da048:	f076 ff10 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2da04c:	6800      	ldr	r0, [r0, #0]
  2da04e:	2398      	movs	r3, #152
  2da050:	005b      	lsls	r3, r3, #1
  2da052:	6802      	ldr	r2, [r0, #0]
  2da054:	9908      	ldr	r1, [sp, #32]
  2da056:	58d3      	ldr	r3, [r2, r3]
  2da058:	4798      	blx	r3
  2da05a:	f076 ff07 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2da05e:	6800      	ldr	r0, [r0, #0]
  2da060:	239a      	movs	r3, #154
  2da062:	005b      	lsls	r3, r3, #1
  2da064:	6802      	ldr	r2, [r0, #0]
  2da066:	9909      	ldr	r1, [sp, #36]
  2da068:	58d3      	ldr	r3, [r2, r3]
  2da06a:	4798      	blx	r3
  2da06c:	9e06      	ldr	r6, [sp, #24]
  2da06e:	9807      	ldr	r0, [sp, #28]
  2da070:	6839      	ldr	r1, [r7, #0]
  2da072:	5833      	ldr	r3, [r6, r0]
  2da074:	1c38      	adds	r0, r7, #0
  2da076:	681a      	ldr	r2, [r3, #0]
  2da078:	23fc      	movs	r3, #252
  2da07a:	58cb      	ldr	r3, [r1, r3]
  2da07c:	2100      	movs	r1, #0
  2da07e:	4798      	blx	r3
  2da080:	f076 fef4 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2da084:	6800      	ldr	r0, [r0, #0]
  2da086:	6803      	ldr	r3, [r0, #0]
  2da088:	691b      	ldr	r3, [r3, #16]
  2da08a:	4798      	blx	r3
  2da08c:	f076 feee 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2da090:	6800      	ldr	r0, [r0, #0]
  2da092:	2100      	movs	r1, #0
  2da094:	6803      	ldr	r3, [r0, #0]
  2da096:	69db      	ldr	r3, [r3, #28]
  2da098:	4798      	blx	r3
  2da09a:	4b11      	ldr	r3, [pc, #68]	(2da0e0 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x7d8>)
  2da09c:	58f3      	ldr	r3, [r6, r3]
  2da09e:	781b      	ldrb	r3, [r3, #0]
  2da0a0:	2b00      	cmp	r3, #0
  2da0a2:	d000      	beq.n	2da0a6 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x79e>
  2da0a4:	e0a7      	b.n	2da1f6 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x8ee>
  2da0a6:	23a4      	movs	r3, #164
  2da0a8:	009b      	lsls	r3, r3, #2
  2da0aa:	5ce3      	ldrb	r3, [r4, r3]
  2da0ac:	2b00      	cmp	r3, #0
  2da0ae:	d01b      	beq.n	2da0e8 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x7e0>
  2da0b0:	2384      	movs	r3, #132
  2da0b2:	58e0      	ldr	r0, [r4, r3]
  2da0b4:	2388      	movs	r3, #136
  2da0b6:	58e1      	ldr	r1, [r4, r3]
  2da0b8:	4b0a      	ldr	r3, [pc, #40]	(2da0e4 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x7dc>)
  2da0ba:	1a09      	subs	r1, r1, r0
  2da0bc:	1089      	asrs	r1, r1, #2
  2da0be:	4359      	muls	r1, r3
  2da0c0:	2901      	cmp	r1, #1
  2da0c2:	d911      	bls.n	2da0e8 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x7e0>
  2da0c4:	f7fe fad0 	bl	2d8668 <_ZN6glitch4core8heapsortINS_5scene13CSceneManager21STransparentNodeEntryEEEvPT_i>
  2da0c8:	e00e      	b.n	2da0e8 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x7e0>
  2da0ca:	46c0      	nop			(mov r8, r8)
  2da0cc:	46c0      	nop			(mov r8, r8)
  2da0ce:	46c0      	nop			(mov r8, r8)
  2da0d0:	00000000 	.word	0x00000000
  2da0d4:	00000000 	.word	0x00000000
  2da0d8:	00000289 	.word	0x00000289
  2da0dc:	000010bc 	.word	0x000010bc
  2da0e0:	0000179c 	.word	0x0000179c
  2da0e4:	cccccccd 	.word	0xcccccccd
  2da0e8:	990c      	ldr	r1, [sp, #48]
  2da0ea:	2200      	movs	r2, #0
  2da0ec:	1c20      	adds	r0, r4, #0
  2da0ee:	f7ff f817 	bl	2d9120 <_ZN6glitch5scene13CSceneManager22renderListAutoBatchingINS1_21STransparentNodeEntryEEEvNS0_24E_SCENE_NODE_RENDER_PASSERSt6vectorIT_NS_4core10SAllocatorIS6_LNS_6memory13E_MEMORY_HINTE0EEEEbb.clone.6>
  2da0f2:	f076 febb 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2da0f6:	6800      	ldr	r0, [r0, #0]
  2da0f8:	2398      	movs	r3, #152
  2da0fa:	005b      	lsls	r3, r3, #1
  2da0fc:	6802      	ldr	r2, [r0, #0]
  2da0fe:	9908      	ldr	r1, [sp, #32]
  2da100:	26fc      	movs	r6, #252
  2da102:	58d3      	ldr	r3, [r2, r3]
  2da104:	4798      	blx	r3
  2da106:	f076 feb1 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2da10a:	6800      	ldr	r0, [r0, #0]
  2da10c:	239a      	movs	r3, #154
  2da10e:	005b      	lsls	r3, r3, #1
  2da110:	6802      	ldr	r2, [r0, #0]
  2da112:	9909      	ldr	r1, [sp, #36]
  2da114:	58d3      	ldr	r3, [r2, r3]
  2da116:	4798      	blx	r3
  2da118:	9906      	ldr	r1, [sp, #24]
  2da11a:	9a07      	ldr	r2, [sp, #28]
  2da11c:	683b      	ldr	r3, [r7, #0]
  2da11e:	1c38      	adds	r0, r7, #0
  2da120:	588d      	ldr	r5, [r1, r2]
  2da122:	599b      	ldr	r3, [r3, r6]
  2da124:	2100      	movs	r1, #0
  2da126:	682a      	ldr	r2, [r5, #0]
  2da128:	4798      	blx	r3
  2da12a:	f076 fe9f 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2da12e:	6800      	ldr	r0, [r0, #0]
  2da130:	6803      	ldr	r3, [r0, #0]
  2da132:	691b      	ldr	r3, [r3, #16]
  2da134:	4798      	blx	r3
  2da136:	f076 fe99 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2da13a:	6800      	ldr	r0, [r0, #0]
  2da13c:	2100      	movs	r1, #0
  2da13e:	6803      	ldr	r3, [r0, #0]
  2da140:	69db      	ldr	r3, [r3, #28]
  2da142:	4798      	blx	r3
  2da144:	1c20      	adds	r0, r4, #0
  2da146:	f101 fe8b 	bl	3dbe60 <_ZN6glitch5scene13CSceneManager17clearDeletionListEv>
  2da14a:	23ba      	movs	r3, #186
  2da14c:	005b      	lsls	r3, r3, #1
  2da14e:	2209      	movs	r2, #9
  2da150:	50e2      	str	r2, [r4, r3]
  2da152:	683b      	ldr	r3, [r7, #0]
  2da154:	682a      	ldr	r2, [r5, #0]
  2da156:	1c38      	adds	r0, r7, #0
  2da158:	599b      	ldr	r3, [r3, r6]
  2da15a:	2100      	movs	r1, #0
  2da15c:	4798      	blx	r3
  2da15e:	b02b      	add	sp, #172
  2da160:	bc3c      	pop	{r2, r3, r4, r5}
  2da162:	4690      	mov	r8, r2
  2da164:	4699      	mov	r9, r3
  2da166:	46a2      	mov	sl, r4
  2da168:	46ab      	mov	fp, r5
  2da16a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2da16c:	9b1d      	ldr	r3, [sp, #116]
  2da16e:	4650      	mov	r0, sl
  2da170:	4932      	ldr	r1, [pc, #200]	(2da23c <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x934>)
  2da172:	51a3      	str	r3, [r4, r6]
  2da174:	686b      	ldr	r3, [r5, #4]
  2da176:	4646      	mov	r6, r8
  2da178:	2200      	movs	r2, #0
  2da17a:	51a3      	str	r3, [r4, r6]
  2da17c:	68ab      	ldr	r3, [r5, #8]
  2da17e:	9d06      	ldr	r5, [sp, #24]
  2da180:	5023      	str	r3, [r4, r0]
  2da182:	23a4      	movs	r3, #164
  2da184:	009b      	lsls	r3, r3, #2
  2da186:	54e2      	strb	r2, [r4, r3]
  2da188:	5869      	ldr	r1, [r5, r1]
  2da18a:	23a5      	movs	r3, #165
  2da18c:	009b      	lsls	r3, r3, #2
  2da18e:	58e2      	ldr	r2, [r4, r3]
  2da190:	6809      	ldr	r1, [r1, #0]
  2da192:	1c50      	adds	r0, r2, #1
  2da194:	50e0      	str	r0, [r4, r3]
  2da196:	428a      	cmp	r2, r1
  2da198:	db01      	blt.n	2da19e <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x896>
  2da19a:	f7ff fc14 	bl	2d99c6 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0xbe>
  2da19e:	4b28      	ldr	r3, [pc, #160]	(2da240 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x938>)
  2da1a0:	5ce3      	ldrb	r3, [r4, r3]
  2da1a2:	2b00      	cmp	r3, #0
  2da1a4:	d001      	beq.n	2da1aa <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x8a2>
  2da1a6:	f7ff fc0e 	bl	2d99c6 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0xbe>
  2da1aa:	1c26      	adds	r6, r4, #0
  2da1ac:	1c20      	adds	r0, r4, #0
  2da1ae:	3678      	adds	r6, #120
  2da1b0:	3084      	adds	r0, #132
  2da1b2:	960b      	str	r6, [sp, #44]
  2da1b4:	900c      	str	r0, [sp, #48]
  2da1b6:	e438      	b.n	2d9a2a <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x122>
  2da1b8:	22fe      	movs	r2, #254
  2da1ba:	0592      	lsls	r2, r2, #22
  2da1bc:	ab12      	add	r3, sp, #72
  2da1be:	9212      	str	r2, [sp, #72]
  2da1c0:	605a      	str	r2, [r3, #4]
  2da1c2:	609a      	str	r2, [r3, #8]
  2da1c4:	60da      	str	r2, [r3, #12]
  2da1c6:	22e4      	movs	r2, #228
  2da1c8:	58b8      	ldr	r0, [r7, r2]
  2da1ca:	2297      	movs	r2, #151
  2da1cc:	0052      	lsls	r2, r2, #1
  2da1ce:	5ab9      	ldrh	r1, [r7, r2]
  2da1d0:	2200      	movs	r2, #0
  2da1d2:	f155 fd07 	bl	42fbe4 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS0_7SColorfEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  2da1d6:	e61f      	b.n	2d9e18 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x510>
  2da1d8:	6823      	ldr	r3, [r4, #0]
  2da1da:	1c20      	adds	r0, r4, #0
  2da1dc:	990d      	ldr	r1, [sp, #52]
  2da1de:	6a9b      	ldr	r3, [r3, #40]
  2da1e0:	4798      	blx	r3
  2da1e2:	e4bb      	b.n	2d9b5c <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x254>
  2da1e4:	1c13      	adds	r3, r2, #0
  2da1e6:	e592      	b.n	2d9d0e <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x406>
  2da1e8:	1c28      	adds	r0, r5, #0
  2da1ea:	f15d f81f 	bl	43722c <_ZN6glitch5video9CMaterialD1Ev>
  2da1ee:	1c28      	adds	r0, r5, #0
  2da1f0:	f7a7 f918 	bl	281424 <_ZdlPv>
  2da1f4:	e578      	b.n	2d9ce8 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x3e0>
  2da1f6:	5960      	ldr	r0, [r4, r5]
  2da1f8:	1c21      	adds	r1, r4, #0
  2da1fa:	2200      	movs	r2, #0
  2da1fc:	f7ff f90e 	bl	2d941c <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi>
  2da200:	e751      	b.n	2da0a6 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x79e>
  2da202:	5960      	ldr	r0, [r4, r5]
  2da204:	1c21      	adds	r1, r4, #0
  2da206:	2200      	movs	r2, #0
  2da208:	f7ff f908 	bl	2d941c <_ZN23CLowResCitySceneManager12drawAllWaterEPN6glitch5scene13CSceneManagerEi>
  2da20c:	e65e      	b.n	2d9ecc <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x5c4>
  2da20e:	2301      	movs	r3, #1
  2da210:	9300      	str	r3, [sp, #0]
  2da212:	9301      	str	r3, [sp, #4]
  2da214:	980a      	ldr	r0, [sp, #40]
  2da216:	ab25      	add	r3, sp, #148
  2da218:	f7fd f984 	bl	2d7524 <_ZNSt6vectorIN6glitch5scene13CSceneManager24SRenderDataSortNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE22_M_insert_overflow_auxEPS3_RKS3_RKSt12__false_typejb>
  2da21c:	e6b1      	b.n	2d9f82 <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x67a>
  2da21e:	2301      	movs	r3, #1
  2da220:	9300      	str	r3, [sp, #0]
  2da222:	9301      	str	r3, [sp, #4]
  2da224:	980d      	ldr	r0, [sp, #52]
  2da226:	ab27      	add	r3, sp, #156
  2da228:	f7fd f820 	bl	2d726c <_ZNSt6vectorIN6glitch5scene13CSceneManager18SUnsortedNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE22_M_insert_overflow_auxEPS3_RKS3_RKSt12__false_typejb>
  2da22c:	e4af      	b.n	2d9b8e <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x286>
  2da22e:	9300      	str	r3, [sp, #0]
  2da230:	9301      	str	r3, [sp, #4]
  2da232:	980d      	ldr	r0, [sp, #52]
  2da234:	ab26      	add	r3, sp, #152
  2da236:	f7fd f8b3 	bl	2d73a0 <_ZNSt6vectorIN6glitch5scene13CSceneManager18SDistanceNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE22_M_insert_overflow_auxEPS3_RKS3_RKSt12__false_typejb>
  2da23a:	e590      	b.n	2d9d5e <_ZN19CCustomSceneManager7drawAllEPN6glitch5scene10ISceneNodeE+0x456>
  2da23c:	000021ec 	.word	0x000021ec
  2da240:	00000289 	.word	0x00000289
