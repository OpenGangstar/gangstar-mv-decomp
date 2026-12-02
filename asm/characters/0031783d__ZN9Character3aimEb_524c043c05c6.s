/* _ZN9Character3aimEb
 * Character::aim(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65403
 * Address: 0x0031783d  Size: 0x5a4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65403
 * Status: analysis listing
 */

0031783c <_ZN9Character3aimEb>:
  31783c:	b5f0      	push	{r4, r5, r6, r7, lr}
  31783e:	465f      	mov	r7, fp
  317840:	4656      	mov	r6, sl
  317842:	464d      	mov	r5, r9
  317844:	4644      	mov	r4, r8
  317846:	b4f0      	push	{r4, r5, r6, r7}
  317848:	b0b1      	sub	sp, #196
  31784a:	1c04      	adds	r4, r0, #0
  31784c:	468b      	mov	fp, r1
  31784e:	302c      	adds	r0, #44
  317850:	2179      	movs	r1, #121
  317852:	f01d fed1 	bl	3355f8 <_ZNK17CharacterAnimator21isCurrentSubAnimationEi>
  317856:	2600      	movs	r6, #0
  317858:	2800      	cmp	r0, #0
  31785a:	d000      	beq.n	31785e <_ZN9Character3aimEb+0x22>
  31785c:	e13d      	b.n	317ada <_ZN9Character3aimEb+0x29e>
  31785e:	4ac9      	ldr	r2, [pc, #804]	(317b84 <_ZN9Character3aimEb+0x348>)
  317860:	2300      	movs	r3, #0
  317862:	ad29      	add	r5, sp, #164
  317864:	606b      	str	r3, [r5, #4]
  317866:	60ab      	str	r3, [r5, #8]
  317868:	58a6      	ldr	r6, [r4, r2]
  31786a:	9329      	str	r3, [sp, #164]
  31786c:	4690      	mov	r8, r2
  31786e:	2e00      	cmp	r6, #0
  317870:	d100      	bne.n	317874 <_ZN9Character3aimEb+0x38>
  317872:	e23d      	b.n	317cf0 <_ZN9Character3aimEb+0x4b4>
  317874:	6833      	ldr	r3, [r6, #0]
  317876:	af26      	add	r7, sp, #152
  317878:	1c31      	adds	r1, r6, #0
  31787a:	6ddb      	ldr	r3, [r3, #92]
  31787c:	1c38      	adds	r0, r7, #0
  31787e:	4798      	blx	r3
  317880:	6823      	ldr	r3, [r4, #0]
  317882:	ae23      	add	r6, sp, #140
  317884:	1c30      	adds	r0, r6, #0
  317886:	6ddb      	ldr	r3, [r3, #92]
  317888:	1c21      	adds	r1, r4, #0
  31788a:	4798      	blx	r3
  31788c:	6871      	ldr	r1, [r6, #4]
  31788e:	6878      	ldr	r0, [r7, #4]
  317890:	f767 e808 	blx	27e8a4 <_stack+0x1fe8a4>
  317894:	68b1      	ldr	r1, [r6, #8]
  317896:	4682      	mov	sl, r0
  317898:	68b8      	ldr	r0, [r7, #8]
  31789a:	f767 e804 	blx	27e8a4 <_stack+0x1fe8a4>
  31789e:	9923      	ldr	r1, [sp, #140]
  3178a0:	1c06      	adds	r6, r0, #0
  3178a2:	9826      	ldr	r0, [sp, #152]
  3178a4:	f766 effe 	blx	27e8a4 <_stack+0x1fe8a4>
  3178a8:	4653      	mov	r3, sl
  3178aa:	606b      	str	r3, [r5, #4]
  3178ac:	60ae      	str	r6, [r5, #8]
  3178ae:	4642      	mov	r2, r8
  3178b0:	9029      	str	r0, [sp, #164]
  3178b2:	58a0      	ldr	r0, [r4, r2]
  3178b4:	f786 fe58 	bl	29e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>
  3178b8:	2800      	cmp	r0, #0
  3178ba:	d000      	beq.n	3178be <_ZN9Character3aimEb+0x82>
  3178bc:	e115      	b.n	317aea <_ZN9Character3aimEb+0x2ae>
  3178be:	686b      	ldr	r3, [r5, #4]
  3178c0:	682f      	ldr	r7, [r5, #0]
  3178c2:	4698      	mov	r8, r3
  3178c4:	ae1d      	add	r6, sp, #116
  3178c6:	4642      	mov	r2, r8
  3178c8:	2300      	movs	r3, #0
  3178ca:	6072      	str	r2, [r6, #4]
  3178cc:	60b3      	str	r3, [r6, #8]
  3178ce:	1c30      	adds	r0, r6, #0
  3178d0:	971d      	str	r7, [sp, #116]
  3178d2:	f778 fad1 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3178d6:	23ba      	movs	r3, #186
  3178d8:	009b      	lsls	r3, r3, #2
  3178da:	58e0      	ldr	r0, [r4, r3]
  3178dc:	6803      	ldr	r3, [r0, #0]
  3178de:	6b9b      	ldr	r3, [r3, #56]
  3178e0:	4798      	blx	r3
  3178e2:	6903      	ldr	r3, [r0, #16]
  3178e4:	6947      	ldr	r7, [r0, #20]
  3178e6:	6980      	ldr	r0, [r0, #24]
  3178e8:	2280      	movs	r2, #128
  3178ea:	0612      	lsls	r2, r2, #24
  3178ec:	4682      	mov	sl, r0
  3178ee:	991d      	ldr	r1, [sp, #116]
  3178f0:	1898      	adds	r0, r3, r2
  3178f2:	f767 ec4c 	blx	27f18c <_stack+0x1ff18c>
  3178f6:	2380      	movs	r3, #128
  3178f8:	061b      	lsls	r3, r3, #24
  3178fa:	4680      	mov	r8, r0
  3178fc:	6871      	ldr	r1, [r6, #4]
  3178fe:	18f8      	adds	r0, r7, r3
  317900:	f767 ec44 	blx	27f18c <_stack+0x1ff18c>
  317904:	1c01      	adds	r1, r0, #0
  317906:	4640      	mov	r0, r8
  317908:	f767 eb68 	blx	27efdc <_stack+0x1fefdc>
  31790c:	2280      	movs	r2, #128
  31790e:	0612      	lsls	r2, r2, #24
  317910:	1c07      	adds	r7, r0, #0
  317912:	1c10      	adds	r0, r2, #0
  317914:	68b1      	ldr	r1, [r6, #8]
  317916:	4450      	add	r0, sl
  317918:	f767 ec38 	blx	27f18c <_stack+0x1ff18c>
  31791c:	1c01      	adds	r1, r0, #0
  31791e:	1c38      	adds	r0, r7, #0
  317920:	f767 eb5c 	blx	27efdc <_stack+0x1fefdc>
  317924:	4998      	ldr	r1, [pc, #608]	(317b88 <_ZN9Character3aimEb+0x34c>)
  317926:	1c07      	adds	r7, r0, #0
  317928:	f767 e95a 	blx	27ebe0 <_stack+0x1febe0>
  31792c:	2800      	cmp	r0, #0
  31792e:	d100      	bne.n	317932 <_ZN9Character3aimEb+0xf6>
  317930:	e1c1      	b.n	317cb6 <_ZN9Character3aimEb+0x47a>
  317932:	4f95      	ldr	r7, [pc, #596]	(317b88 <_ZN9Character3aimEb+0x34c>)
  317934:	1c38      	adds	r0, r7, #0
  317936:	f766 efce 	blx	27e8d4 <_stack+0x1fe8d4>
  31793a:	4994      	ldr	r1, [pc, #592]	(317b8c <_ZN9Character3aimEb+0x350>)
  31793c:	f767 ec26 	blx	27f18c <_stack+0x1ff18c>
  317940:	1c01      	adds	r1, r0, #0
  317942:	4893      	ldr	r0, [pc, #588]	(317b90 <_ZN9Character3aimEb+0x354>)
  317944:	f766 efae 	blx	27e8a4 <_stack+0x1fe8a4>
  317948:	4991      	ldr	r1, [pc, #580]	(317b90 <_ZN9Character3aimEb+0x354>)
  31794a:	f767 ebb4 	blx	27f0b4 <_stack+0x1ff0b4>
  31794e:	6823      	ldr	r3, [r4, #0]
  317950:	af1a      	add	r7, sp, #104
  317952:	1c21      	adds	r1, r4, #0
  317954:	6e9b      	ldr	r3, [r3, #104]
  317956:	4681      	mov	r9, r0
  317958:	1c38      	adds	r0, r7, #0
  31795a:	4798      	blx	r3
  31795c:	991d      	ldr	r1, [sp, #116]
  31795e:	981a      	ldr	r0, [sp, #104]
  317960:	f767 ec14 	blx	27f18c <_stack+0x1ff18c>
  317964:	6871      	ldr	r1, [r6, #4]
  317966:	4680      	mov	r8, r0
  317968:	6878      	ldr	r0, [r7, #4]
  31796a:	f767 ec10 	blx	27f18c <_stack+0x1ff18c>
  31796e:	1c01      	adds	r1, r0, #0
  317970:	4640      	mov	r0, r8
  317972:	f767 eb34 	blx	27efdc <_stack+0x1fefdc>
  317976:	68b1      	ldr	r1, [r6, #8]
  317978:	4680      	mov	r8, r0
  31797a:	68b8      	ldr	r0, [r7, #8]
  31797c:	f767 ec06 	blx	27f18c <_stack+0x1ff18c>
  317980:	1c01      	adds	r1, r0, #0
  317982:	4640      	mov	r0, r8
  317984:	f767 eb2a 	blx	27efdc <_stack+0x1fefdc>
  317988:	497f      	ldr	r1, [pc, #508]	(317b88 <_ZN9Character3aimEb+0x34c>)
  31798a:	1c07      	adds	r7, r0, #0
  31798c:	f767 e928 	blx	27ebe0 <_stack+0x1febe0>
  317990:	2800      	cmp	r0, #0
  317992:	d100      	bne.n	317996 <_ZN9Character3aimEb+0x15a>
  317994:	e184      	b.n	317ca0 <_ZN9Character3aimEb+0x464>
  317996:	4f7c      	ldr	r7, [pc, #496]	(317b88 <_ZN9Character3aimEb+0x34c>)
  317998:	ab17      	add	r3, sp, #92
  31799a:	4698      	mov	r8, r3
  31799c:	6823      	ldr	r3, [r4, #0]
  31799e:	4640      	mov	r0, r8
  3179a0:	1c21      	adds	r1, r4, #0
  3179a2:	6e5b      	ldr	r3, [r3, #100]
  3179a4:	4798      	blx	r3
  3179a6:	991d      	ldr	r1, [sp, #116]
  3179a8:	9817      	ldr	r0, [sp, #92]
  3179aa:	f767 ebf0 	blx	27f18c <_stack+0x1ff18c>
  3179ae:	4642      	mov	r2, r8
  3179b0:	4682      	mov	sl, r0
  3179b2:	6871      	ldr	r1, [r6, #4]
  3179b4:	6850      	ldr	r0, [r2, #4]
  3179b6:	f767 ebea 	blx	27f18c <_stack+0x1ff18c>
  3179ba:	1c01      	adds	r1, r0, #0
  3179bc:	4650      	mov	r0, sl
  3179be:	f767 eb0e 	blx	27efdc <_stack+0x1fefdc>
  3179c2:	4643      	mov	r3, r8
  3179c4:	68b1      	ldr	r1, [r6, #8]
  3179c6:	4682      	mov	sl, r0
  3179c8:	6898      	ldr	r0, [r3, #8]
  3179ca:	f767 ebe0 	blx	27f18c <_stack+0x1ff18c>
  3179ce:	1c01      	adds	r1, r0, #0
  3179d0:	4650      	mov	r0, sl
  3179d2:	f767 eb04 	blx	27efdc <_stack+0x1fefdc>
  3179d6:	496c      	ldr	r1, [pc, #432]	(317b88 <_ZN9Character3aimEb+0x34c>)
  3179d8:	1c06      	adds	r6, r0, #0
  3179da:	f767 e902 	blx	27ebe0 <_stack+0x1febe0>
  3179de:	2800      	cmp	r0, #0
  3179e0:	d100      	bne.n	3179e4 <_ZN9Character3aimEb+0x1a8>
  3179e2:	e152      	b.n	317c8a <_ZN9Character3aimEb+0x44e>
  3179e4:	4e68      	ldr	r6, [pc, #416]	(317b88 <_ZN9Character3aimEb+0x34c>)
  3179e6:	1c38      	adds	r0, r7, #0
  3179e8:	f766 ef74 	blx	27e8d4 <_stack+0x1fe8d4>
  3179ec:	1c07      	adds	r7, r0, #0
  3179ee:	1c30      	adds	r0, r6, #0
  3179f0:	f766 ef70 	blx	27e8d4 <_stack+0x1fe8d4>
  3179f4:	23d0      	movs	r3, #208
  3179f6:	00db      	lsls	r3, r3, #3
  3179f8:	58e3      	ldr	r3, [r4, r3]
  3179fa:	2b00      	cmp	r3, #0
  3179fc:	d100      	bne.n	317a00 <_ZN9Character3aimEb+0x1c4>
  3179fe:	e07d      	b.n	317afc <_ZN9Character3aimEb+0x2c0>
  317a00:	f76a fd02 	bl	282408 <_ZN11Application11GetInstanceEv>
  317a04:	4b63      	ldr	r3, [pc, #396]	(317b94 <_ZN9Character3aimEb+0x358>)
  317a06:	26d0      	movs	r6, #208
  317a08:	00f6      	lsls	r6, r6, #3
  317a0a:	58c3      	ldr	r3, [r0, r3]
  317a0c:	4f62      	ldr	r7, [pc, #392]	(317b98 <_ZN9Character3aimEb+0x35c>)
  317a0e:	6a18      	ldr	r0, [r3, #32]
  317a10:	6803      	ldr	r3, [r0, #0]
  317a12:	691b      	ldr	r3, [r3, #16]
  317a14:	4798      	blx	r3
  317a16:	1c03      	adds	r3, r0, #0
  317a18:	59a0      	ldr	r0, [r4, r6]
  317a1a:	51a3      	str	r3, [r4, r6]
  317a1c:	1a18      	subs	r0, r3, r0
  317a1e:	f766 ef00 	blx	27e820 <_stack+0x1fe820>
  317a22:	495e      	ldr	r1, [pc, #376]	(317b9c <_ZN9Character3aimEb+0x360>)
  317a24:	f767 ebb2 	blx	27f18c <_stack+0x1ff18c>
  317a28:	59e1      	ldr	r1, [r4, r7]
  317a2a:	4680      	mov	r8, r0
  317a2c:	f767 ead6 	blx	27efdc <_stack+0x1fefdc>
  317a30:	495b      	ldr	r1, [pc, #364]	(317ba0 <_ZN9Character3aimEb+0x364>)
  317a32:	51e0      	str	r0, [r4, r7]
  317a34:	f766 efa2 	blx	27e97c <_stack+0x1fe97c>
  317a38:	2800      	cmp	r0, #0
  317a3a:	d100      	bne.n	317a3e <_ZN9Character3aimEb+0x202>
  317a3c:	e146      	b.n	317ccc <_ZN9Character3aimEb+0x490>
  317a3e:	4b59      	ldr	r3, [pc, #356]	(317ba4 <_ZN9Character3aimEb+0x368>)
  317a40:	2201      	movs	r2, #1
  317a42:	5ce1      	ldrb	r1, [r4, r3]
  317a44:	404a      	eors	r2, r1
  317a46:	54e2      	strb	r2, [r4, r3]
  317a48:	2300      	movs	r3, #0
  317a4a:	51a3      	str	r3, [r4, r6]
  317a4c:	2600      	movs	r6, #0
  317a4e:	1c28      	adds	r0, r5, #0
  317a50:	f778 fa12 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  317a54:	6920      	ldr	r0, [r4, #16]
  317a56:	6803      	ldr	r3, [r0, #0]
  317a58:	6b9b      	ldr	r3, [r3, #56]
  317a5a:	4798      	blx	r3
  317a5c:	1c07      	adds	r7, r0, #0
  317a5e:	6a39      	ldr	r1, [r7, #32]
  317a60:	9829      	ldr	r0, [sp, #164]
  317a62:	f767 eb94 	blx	27f18c <_stack+0x1ff18c>
  317a66:	6a79      	ldr	r1, [r7, #36]
  317a68:	4680      	mov	r8, r0
  317a6a:	6868      	ldr	r0, [r5, #4]
  317a6c:	f767 eb8e 	blx	27f18c <_stack+0x1ff18c>
  317a70:	1c01      	adds	r1, r0, #0
  317a72:	4640      	mov	r0, r8
  317a74:	f767 eab2 	blx	27efdc <_stack+0x1fefdc>
  317a78:	6ab9      	ldr	r1, [r7, #40]
  317a7a:	4680      	mov	r8, r0
  317a7c:	68a8      	ldr	r0, [r5, #8]
  317a7e:	f767 eb86 	blx	27f18c <_stack+0x1ff18c>
  317a82:	1c01      	adds	r1, r0, #0
  317a84:	4640      	mov	r0, r8
  317a86:	f767 eaaa 	blx	27efdc <_stack+0x1fefdc>
  317a8a:	f766 ef24 	blx	27e8d4 <_stack+0x1fe8d4>
  317a8e:	493f      	ldr	r1, [pc, #252]	(317b8c <_ZN9Character3aimEb+0x350>)
  317a90:	f767 eb7c 	blx	27f18c <_stack+0x1ff18c>
  317a94:	4b3b      	ldr	r3, [pc, #236]	(317b84 <_ZN9Character3aimEb+0x348>)
  317a96:	1c05      	adds	r5, r0, #0
  317a98:	58e3      	ldr	r3, [r4, r3]
  317a9a:	2b00      	cmp	r3, #0
  317a9c:	d100      	bne.n	317aa0 <_ZN9Character3aimEb+0x264>
  317a9e:	e184      	b.n	317daa <_ZN9Character3aimEb+0x56e>
  317aa0:	1c29      	adds	r1, r5, #0
  317aa2:	483b      	ldr	r0, [pc, #236]	(317b90 <_ZN9Character3aimEb+0x354>)
  317aa4:	f766 eefe 	blx	27e8a4 <_stack+0x1fe8a4>
  317aa8:	493f      	ldr	r1, [pc, #252]	(317ba8 <_ZN9Character3aimEb+0x36c>)
  317aaa:	f767 eb04 	blx	27f0b4 <_stack+0x1ff0b4>
  317aae:	9001      	str	r0, [sp, #4]
  317ab0:	1c20      	adds	r0, r4, #0
  317ab2:	f776 fe4d 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  317ab6:	2800      	cmp	r0, #0
  317ab8:	d000      	beq.n	317abc <_ZN9Character3aimEb+0x280>
  317aba:	e07f      	b.n	317bbc <_ZN9Character3aimEb+0x380>
  317abc:	1c20      	adds	r0, r4, #0
  317abe:	4649      	mov	r1, r9
  317ac0:	9a01      	ldr	r2, [sp, #4]
  317ac2:	f7ff fe6d 	bl	3177a0 <_ZN9Character3aimEff>
  317ac6:	2300      	movs	r3, #0
  317ac8:	2e00      	cmp	r6, #0
  317aca:	d004      	beq.n	317ad6 <_ZN9Character3aimEb+0x29a>
  317acc:	23d0      	movs	r3, #208
  317ace:	00db      	lsls	r3, r3, #3
  317ad0:	58e3      	ldr	r3, [r4, r3]
  317ad2:	425a      	negs	r2, r3
  317ad4:	4153      	adcs	r3, r2
  317ad6:	4a35      	ldr	r2, [pc, #212]	(317bac <_ZN9Character3aimEb+0x370>)
  317ad8:	54a3      	strb	r3, [r4, r2]
  317ada:	b031      	add	sp, #196
  317adc:	1c30      	adds	r0, r6, #0
  317ade:	bc3c      	pop	{r2, r3, r4, r5}
  317ae0:	4690      	mov	r8, r2
  317ae2:	4699      	mov	r9, r3
  317ae4:	46a2      	mov	sl, r4
  317ae6:	46ab      	mov	fp, r5
  317ae8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  317aea:	68a8      	ldr	r0, [r5, #8]
  317aec:	4930      	ldr	r1, [pc, #192]	(317bb0 <_ZN9Character3aimEb+0x374>)
  317aee:	f766 eeda 	blx	27e8a4 <_stack+0x1fe8a4>
  317af2:	686a      	ldr	r2, [r5, #4]
  317af4:	60a8      	str	r0, [r5, #8]
  317af6:	682f      	ldr	r7, [r5, #0]
  317af8:	4690      	mov	r8, r2
  317afa:	e6e3      	b.n	3178c4 <_ZN9Character3aimEb+0x88>
  317afc:	4923      	ldr	r1, [pc, #140]	(317b8c <_ZN9Character3aimEb+0x350>)
  317afe:	f767 eb46 	blx	27f18c <_stack+0x1ff18c>
  317b02:	1c01      	adds	r1, r0, #0
  317b04:	4822      	ldr	r0, [pc, #136]	(317b90 <_ZN9Character3aimEb+0x354>)
  317b06:	f766 eece 	blx	27e8a4 <_stack+0x1fe8a4>
  317b0a:	4921      	ldr	r1, [pc, #132]	(317b90 <_ZN9Character3aimEb+0x354>)
  317b0c:	f767 ead2 	blx	27f0b4 <_stack+0x1ff0b4>
  317b10:	491d      	ldr	r1, [pc, #116]	(317b88 <_ZN9Character3aimEb+0x34c>)
  317b12:	1c06      	adds	r6, r0, #0
  317b14:	f767 e864 	blx	27ebe0 <_stack+0x1febe0>
  317b18:	2800      	cmp	r0, #0
  317b1a:	d111      	bne.n	317b40 <_ZN9Character3aimEb+0x304>
  317b1c:	21fe      	movs	r1, #254
  317b1e:	1c30      	adds	r0, r6, #0
  317b20:	0589      	lsls	r1, r1, #22
  317b22:	f766 ee8a 	blx	27e838 <_stack+0x1fe838>
  317b26:	2800      	cmp	r0, #0
  317b28:	d10a      	bne.n	317b40 <_ZN9Character3aimEb+0x304>
  317b2a:	4918      	ldr	r1, [pc, #96]	(317b8c <_ZN9Character3aimEb+0x350>)
  317b2c:	1c38      	adds	r0, r7, #0
  317b2e:	f767 eb2e 	blx	27f18c <_stack+0x1ff18c>
  317b32:	4920      	ldr	r1, [pc, #128]	(317bb4 <_ZN9Character3aimEb+0x378>)
  317b34:	f766 ee80 	blx	27e838 <_stack+0x1fe838>
  317b38:	2600      	movs	r6, #0
  317b3a:	2800      	cmp	r0, #0
  317b3c:	d100      	bne.n	317b40 <_ZN9Character3aimEb+0x304>
  317b3e:	e786      	b.n	317a4e <_ZN9Character3aimEb+0x212>
  317b40:	465a      	mov	r2, fp
  317b42:	2601      	movs	r6, #1
  317b44:	2a00      	cmp	r2, #0
  317b46:	d100      	bne.n	317b4a <_ZN9Character3aimEb+0x30e>
  317b48:	e781      	b.n	317a4e <_ZN9Character3aimEb+0x212>
  317b4a:	4b1b      	ldr	r3, [pc, #108]	(317bb8 <_ZN9Character3aimEb+0x37c>)
  317b4c:	58e3      	ldr	r3, [r4, r3]
  317b4e:	4233      	tst	r3, r6
  317b50:	d100      	bne.n	317b54 <_ZN9Character3aimEb+0x318>
  317b52:	e10f      	b.n	317d74 <_ZN9Character3aimEb+0x538>
  317b54:	4b13      	ldr	r3, [pc, #76]	(317ba4 <_ZN9Character3aimEb+0x368>)
  317b56:	2201      	movs	r2, #1
  317b58:	1c20      	adds	r0, r4, #0
  317b5a:	5ce1      	ldrb	r1, [r4, r3]
  317b5c:	404a      	eors	r2, r1
  317b5e:	54e2      	strb	r2, [r4, r3]
  317b60:	22fe      	movs	r2, #254
  317b62:	0592      	lsls	r2, r2, #22
  317b64:	490e      	ldr	r1, [pc, #56]	(317ba0 <_ZN9Character3aimEb+0x364>)
  317b66:	f7fb ff35 	bl	3139d4 <_ZN9Character6rotateEff>
  317b6a:	2280      	movs	r2, #128
  317b6c:	0612      	lsls	r2, r2, #24
  317b6e:	1c13      	adds	r3, r2, #0
  317b70:	444b      	add	r3, r9
  317b72:	4699      	mov	r9, r3
  317b74:	23d0      	movs	r3, #208
  317b76:	00db      	lsls	r3, r3, #3
  317b78:	58e7      	ldr	r7, [r4, r3]
  317b7a:	2600      	movs	r6, #0
  317b7c:	2f00      	cmp	r7, #0
  317b7e:	d100      	bne.n	317b82 <_ZN9Character3aimEb+0x346>
  317b80:	e765      	b.n	317a4e <_ZN9Character3aimEb+0x212>
  317b82:	e73d      	b.n	317a00 <_ZN9Character3aimEb+0x1c4>
  317b84:	0000064c 	.word	0x0000064c
  317b88:	bf800000 	.word	0xbf800000
  317b8c:	42652ee0 	.word	0x42652ee0
  317b90:	42b40000 	.word	0x42b40000
  317b94:	000179bc 	.word	0x000179bc
  317b98:	0000067c 	.word	0x0000067c
  317b9c:	3eb851ec 	.word	0x3eb851ec
  317ba0:	43340000 	.word	0x43340000
  317ba4:	00000674 	.word	0x00000674
  317ba8:	42340000 	.word	0x42340000
  317bac:	00000677 	.word	0x00000677
  317bb0:	43fa0000 	.word	0x43fa0000
  317bb4:	42be0000 	.word	0x42be0000
  317bb8:	00000584 	.word	0x00000584
  317bbc:	4b82      	ldr	r3, [pc, #520]	(317dc8 <_ZN9Character3aimEb+0x58c>)
  317bbe:	ad14      	add	r5, sp, #80
  317bc0:	1c28      	adds	r0, r5, #0
  317bc2:	58e1      	ldr	r1, [r4, r3]
  317bc4:	af11      	add	r7, sp, #68
  317bc6:	680b      	ldr	r3, [r1, #0]
  317bc8:	6ddb      	ldr	r3, [r3, #92]
  317bca:	4798      	blx	r3
  317bcc:	6823      	ldr	r3, [r4, #0]
  317bce:	1c38      	adds	r0, r7, #0
  317bd0:	1c21      	adds	r1, r4, #0
  317bd2:	6ddb      	ldr	r3, [r3, #92]
  317bd4:	4798      	blx	r3
  317bd6:	6879      	ldr	r1, [r7, #4]
  317bd8:	6868      	ldr	r0, [r5, #4]
  317bda:	f766 ee64 	blx	27e8a4 <_stack+0x1fe8a4>
  317bde:	68b9      	ldr	r1, [r7, #8]
  317be0:	4680      	mov	r8, r0
  317be2:	68a8      	ldr	r0, [r5, #8]
  317be4:	f766 ee5e 	blx	27e8a4 <_stack+0x1fe8a4>
  317be8:	9911      	ldr	r1, [sp, #68]
  317bea:	1c07      	adds	r7, r0, #0
  317bec:	9814      	ldr	r0, [sp, #80]
  317bee:	f766 ee5a 	blx	27e8a4 <_stack+0x1fe8a4>
  317bf2:	ad0e      	add	r5, sp, #56
  317bf4:	4643      	mov	r3, r8
  317bf6:	900e      	str	r0, [sp, #56]
  317bf8:	606b      	str	r3, [r5, #4]
  317bfa:	60af      	str	r7, [r5, #8]
  317bfc:	1c28      	adds	r0, r5, #0
  317bfe:	f778 f93b 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  317c02:	6823      	ldr	r3, [r4, #0]
  317c04:	6842      	ldr	r2, [r0, #4]
  317c06:	6807      	ldr	r7, [r0, #0]
  317c08:	6880      	ldr	r0, [r0, #8]
  317c0a:	ad0b      	add	r5, sp, #44
  317c0c:	6e9b      	ldr	r3, [r3, #104]
  317c0e:	4681      	mov	r9, r0
  317c10:	1c21      	adds	r1, r4, #0
  317c12:	1c28      	adds	r0, r5, #0
  317c14:	4690      	mov	r8, r2
  317c16:	4798      	blx	r3
  317c18:	990b      	ldr	r1, [sp, #44]
  317c1a:	1c38      	adds	r0, r7, #0
  317c1c:	f767 eab6 	blx	27f18c <_stack+0x1ff18c>
  317c20:	6869      	ldr	r1, [r5, #4]
  317c22:	4682      	mov	sl, r0
  317c24:	4640      	mov	r0, r8
  317c26:	f767 eab2 	blx	27f18c <_stack+0x1ff18c>
  317c2a:	1c01      	adds	r1, r0, #0
  317c2c:	4650      	mov	r0, sl
  317c2e:	f767 e9d6 	blx	27efdc <_stack+0x1fefdc>
  317c32:	68a9      	ldr	r1, [r5, #8]
  317c34:	4682      	mov	sl, r0
  317c36:	4648      	mov	r0, r9
  317c38:	f767 eaa8 	blx	27f18c <_stack+0x1ff18c>
  317c3c:	1c01      	adds	r1, r0, #0
  317c3e:	4650      	mov	r0, sl
  317c40:	f767 e9cc 	blx	27efdc <_stack+0x1fefdc>
  317c44:	f766 ee46 	blx	27e8d4 <_stack+0x1fe8d4>
  317c48:	6823      	ldr	r3, [r4, #0]
  317c4a:	ad08      	add	r5, sp, #32
  317c4c:	4682      	mov	sl, r0
  317c4e:	6e9b      	ldr	r3, [r3, #104]
  317c50:	1c28      	adds	r0, r5, #0
  317c52:	1c21      	adds	r1, r4, #0
  317c54:	4798      	blx	r3
  317c56:	4650      	mov	r0, sl
  317c58:	495c      	ldr	r1, [pc, #368]	(317dcc <_ZN9Character3aimEb+0x590>)
  317c5a:	f767 ea98 	blx	27f18c <_stack+0x1ff18c>
  317c5e:	2380      	movs	r3, #128
  317c60:	061b      	lsls	r3, r3, #24
  317c62:	4682      	mov	sl, r0
  317c64:	6869      	ldr	r1, [r5, #4]
  317c66:	18f8      	adds	r0, r7, r3
  317c68:	f767 ea90 	blx	27f18c <_stack+0x1ff18c>
  317c6c:	9908      	ldr	r1, [sp, #32]
  317c6e:	1c05      	adds	r5, r0, #0
  317c70:	4640      	mov	r0, r8
  317c72:	f767 ea8c 	blx	27f18c <_stack+0x1ff18c>
  317c76:	1c01      	adds	r1, r0, #0
  317c78:	1c28      	adds	r0, r5, #0
  317c7a:	f767 e9b0 	blx	27efdc <_stack+0x1fefdc>
  317c7e:	4651      	mov	r1, sl
  317c80:	1c02      	adds	r2, r0, #0
  317c82:	1c20      	adds	r0, r4, #0
  317c84:	f7ff fd8c 	bl	3177a0 <_ZN9Character3aimEff>
  317c88:	e71d      	b.n	317ac6 <_ZN9Character3aimEb+0x28a>
  317c8a:	21fe      	movs	r1, #254
  317c8c:	1c30      	adds	r0, r6, #0
  317c8e:	0589      	lsls	r1, r1, #22
  317c90:	f766 efa6 	blx	27ebe0 <_stack+0x1febe0>
  317c94:	2800      	cmp	r0, #0
  317c96:	d000      	beq.n	317c9a <_ZN9Character3aimEb+0x45e>
  317c98:	e6a5      	b.n	3179e6 <_ZN9Character3aimEb+0x1aa>
  317c9a:	26fe      	movs	r6, #254
  317c9c:	05b6      	lsls	r6, r6, #22
  317c9e:	e6a2      	b.n	3179e6 <_ZN9Character3aimEb+0x1aa>
  317ca0:	21fe      	movs	r1, #254
  317ca2:	1c38      	adds	r0, r7, #0
  317ca4:	0589      	lsls	r1, r1, #22
  317ca6:	f766 ef9c 	blx	27ebe0 <_stack+0x1febe0>
  317caa:	2800      	cmp	r0, #0
  317cac:	d000      	beq.n	317cb0 <_ZN9Character3aimEb+0x474>
  317cae:	e673      	b.n	317998 <_ZN9Character3aimEb+0x15c>
  317cb0:	27fe      	movs	r7, #254
  317cb2:	05bf      	lsls	r7, r7, #22
  317cb4:	e670      	b.n	317998 <_ZN9Character3aimEb+0x15c>
  317cb6:	21fe      	movs	r1, #254
  317cb8:	1c38      	adds	r0, r7, #0
  317cba:	0589      	lsls	r1, r1, #22
  317cbc:	f766 ef90 	blx	27ebe0 <_stack+0x1febe0>
  317cc0:	2800      	cmp	r0, #0
  317cc2:	d000      	beq.n	317cc6 <_ZN9Character3aimEb+0x48a>
  317cc4:	e636      	b.n	317934 <_ZN9Character3aimEb+0xf8>
  317cc6:	27fe      	movs	r7, #254
  317cc8:	05bf      	lsls	r7, r7, #22
  317cca:	e633      	b.n	317934 <_ZN9Character3aimEb+0xf8>
  317ccc:	23cf      	movs	r3, #207
  317cce:	00db      	lsls	r3, r3, #3
  317cd0:	5ce3      	ldrb	r3, [r4, r3]
  317cd2:	2b00      	cmp	r3, #0
  317cd4:	d004      	beq.n	317ce0 <_ZN9Character3aimEb+0x4a4>
  317cd6:	2280      	movs	r2, #128
  317cd8:	0612      	lsls	r2, r2, #24
  317cda:	1c13      	adds	r3, r2, #0
  317cdc:	4443      	add	r3, r8
  317cde:	4698      	mov	r8, r3
  317ce0:	22fe      	movs	r2, #254
  317ce2:	1c20      	adds	r0, r4, #0
  317ce4:	4641      	mov	r1, r8
  317ce6:	0592      	lsls	r2, r2, #22
  317ce8:	f7fb fe74 	bl	3139d4 <_ZN9Character6rotateEff>
  317cec:	2600      	movs	r6, #0
  317cee:	e6ae      	b.n	317a4e <_ZN9Character3aimEb+0x212>
  317cf0:	1c20      	adds	r0, r4, #0
  317cf2:	f7f4 fbbd 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  317cf6:	2800      	cmp	r0, #0
  317cf8:	d100      	bne.n	317cfc <_ZN9Character3aimEb+0x4c0>
  317cfa:	e5e0      	b.n	3178be <_ZN9Character3aimEb+0x82>
  317cfc:	af2e      	add	r7, sp, #184
  317cfe:	607e      	str	r6, [r7, #4]
  317d00:	962e      	str	r6, [sp, #184]
  317d02:	f76a fb81 	bl	282408 <_ZN11Application11GetInstanceEv>
  317d06:	1c39      	adds	r1, r7, #0
  317d08:	f76b fd0a 	bl	283720 <_ZNK11Application15getScreenCenterERN6glitch4core10position2dIiEE>
  317d0c:	f76a fb7c 	bl	282408 <_ZN11Application11GetInstanceEv>
  317d10:	4b2f      	ldr	r3, [pc, #188]	(317dd0 <_ZN9Character3aimEb+0x594>)
  317d12:	aa2c      	add	r2, sp, #176
  317d14:	4690      	mov	r8, r2
  317d16:	58c3      	ldr	r3, [r0, r3]
  317d18:	69db      	ldr	r3, [r3, #28]
  317d1a:	6ade      	ldr	r6, [r3, #44]
  317d1c:	6833      	ldr	r3, [r6, #0]
  317d1e:	695b      	ldr	r3, [r3, #20]
  317d20:	4699      	mov	r9, r3
  317d22:	9b2e      	ldr	r3, [sp, #184]
  317d24:	932c      	str	r3, [sp, #176]
  317d26:	687b      	ldr	r3, [r7, #4]
  317d28:	6053      	str	r3, [r2, #4]
  317d2a:	f039 f89f 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  317d2e:	ab02      	add	r3, sp, #8
  317d30:	469a      	mov	sl, r3
  317d32:	4642      	mov	r2, r8
  317d34:	6803      	ldr	r3, [r0, #0]
  317d36:	1c31      	adds	r1, r6, #0
  317d38:	4650      	mov	r0, sl
  317d3a:	47c8      	blx	r9
  317d3c:	6823      	ldr	r3, [r4, #0]
  317d3e:	ae20      	add	r6, sp, #128
  317d40:	1c30      	adds	r0, r6, #0
  317d42:	6ddb      	ldr	r3, [r3, #92]
  317d44:	1c21      	adds	r1, r4, #0
  317d46:	4798      	blx	r3
  317d48:	4652      	mov	r2, sl
  317d4a:	68d0      	ldr	r0, [r2, #12]
  317d4c:	9920      	ldr	r1, [sp, #128]
  317d4e:	f766 edaa 	blx	27e8a4 <_stack+0x1fe8a4>
  317d52:	4653      	mov	r3, sl
  317d54:	6871      	ldr	r1, [r6, #4]
  317d56:	1c07      	adds	r7, r0, #0
  317d58:	6918      	ldr	r0, [r3, #16]
  317d5a:	f766 eda4 	blx	27e8a4 <_stack+0x1fe8a4>
  317d5e:	4652      	mov	r2, sl
  317d60:	4680      	mov	r8, r0
  317d62:	68b1      	ldr	r1, [r6, #8]
  317d64:	6950      	ldr	r0, [r2, #20]
  317d66:	f766 ed9e 	blx	27e8a4 <_stack+0x1fe8a4>
  317d6a:	4643      	mov	r3, r8
  317d6c:	602f      	str	r7, [r5, #0]
  317d6e:	606b      	str	r3, [r5, #4]
  317d70:	60a8      	str	r0, [r5, #8]
  317d72:	e5a7      	b.n	3178c4 <_ZN9Character3aimEb+0x88>
  317d74:	f76a fb48 	bl	282408 <_ZN11Application11GetInstanceEv>
  317d78:	4b15      	ldr	r3, [pc, #84]	(317dd0 <_ZN9Character3aimEb+0x594>)
  317d7a:	2600      	movs	r6, #0
  317d7c:	58c3      	ldr	r3, [r0, r3]
  317d7e:	6a18      	ldr	r0, [r3, #32]
  317d80:	6803      	ldr	r3, [r0, #0]
  317d82:	691b      	ldr	r3, [r3, #16]
  317d84:	4798      	blx	r3
  317d86:	23d0      	movs	r3, #208
  317d88:	00db      	lsls	r3, r3, #3
  317d8a:	1c07      	adds	r7, r0, #0
  317d8c:	50e0      	str	r0, [r4, r3]
  317d8e:	2100      	movs	r1, #0
  317d90:	4648      	mov	r0, r9
  317d92:	f766 ef26 	blx	27ebe0 <_stack+0x1febe0>
  317d96:	2800      	cmp	r0, #0
  317d98:	d000      	beq.n	317d9c <_ZN9Character3aimEb+0x560>
  317d9a:	2601      	movs	r6, #1
  317d9c:	23cf      	movs	r3, #207
  317d9e:	00db      	lsls	r3, r3, #3
  317da0:	54e6      	strb	r6, [r4, r3]
  317da2:	4b0c      	ldr	r3, [pc, #48]	(317dd4 <_ZN9Character3aimEb+0x598>)
  317da4:	2200      	movs	r2, #0
  317da6:	50e2      	str	r2, [r4, r3]
  317da8:	e6e7      	b.n	317b7a <_ZN9Character3aimEb+0x33e>
  317daa:	1c20      	adds	r0, r4, #0
  317dac:	f7f4 fb60 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  317db0:	2800      	cmp	r0, #0
  317db2:	d100      	bne.n	317db6 <_ZN9Character3aimEb+0x57a>
  317db4:	e67c      	b.n	317ab0 <_ZN9Character3aimEb+0x274>
  317db6:	1c29      	adds	r1, r5, #0
  317db8:	4807      	ldr	r0, [pc, #28]	(317dd8 <_ZN9Character3aimEb+0x59c>)
  317dba:	f766 ed74 	blx	27e8a4 <_stack+0x1fe8a4>
  317dbe:	4907      	ldr	r1, [pc, #28]	(317ddc <_ZN9Character3aimEb+0x5a0>)
  317dc0:	f767 e978 	blx	27f0b4 <_stack+0x1ff0b4>
  317dc4:	9001      	str	r0, [sp, #4]
  317dc6:	e673      	b.n	317ab0 <_ZN9Character3aimEb+0x274>
  317dc8:	0000064c 	.word	0x0000064c
  317dcc:	42652ee0 	.word	0x42652ee0
  317dd0:	000179bc 	.word	0x000179bc
  317dd4:	0000067c 	.word	0x0000067c
  317dd8:	42c40000 	.word	0x42c40000
  317ddc:	41b00000 	.word	0x41b00000
