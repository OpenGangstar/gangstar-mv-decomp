/* _ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b
 * Molotov::launch(glitch::core::vector3d<float>, glitch::core::vector3d<float>, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60461
 * Address: 0x002c49bd  Size: 0x494
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Molotov
 * Source file candidate: Molotov.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60461
 * Status: analysis listing
 */

002c49bc <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b>:
  2c49bc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c49be:	465f      	mov	r7, fp
  2c49c0:	4656      	mov	r6, sl
  2c49c2:	464d      	mov	r5, r9
  2c49c4:	4644      	mov	r4, r8
  2c49c6:	b4f0      	push	{r4, r5, r6, r7}
  2c49c8:	b0c7      	sub	sp, #284
  2c49ca:	9307      	str	r3, [sp, #28]
  2c49cc:	680b      	ldr	r3, [r1, #0]
  2c49ce:	4cc3      	ldr	r4, [pc, #780]	(2c4cdc <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x320>)
  2c49d0:	1c0f      	adds	r7, r1, #0
  2c49d2:	6683      	str	r3, [r0, #104]
  2c49d4:	684b      	ldr	r3, [r1, #4]
  2c49d6:	46a2      	mov	sl, r4
  2c49d8:	1c04      	adds	r4, r0, #0
  2c49da:	66c3      	str	r3, [r0, #108]
  2c49dc:	688b      	ldr	r3, [r1, #8]
  2c49de:	4691      	mov	r9, r2
  2c49e0:	2200      	movs	r2, #0
  2c49e2:	6703      	str	r3, [r0, #112]
  2c49e4:	6b63      	ldr	r3, [r4, #52]
  2c49e6:	6980      	ldr	r0, [r0, #24]
  2c49e8:	2500      	movs	r5, #0
  2c49ea:	6999      	ldr	r1, [r3, #24]
  2c49ec:	2300      	movs	r3, #0
  2c49ee:	f7e8 fd67 	bl	2ad4c0 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  2c49f2:	4648      	mov	r0, r9
  2c49f4:	6801      	ldr	r1, [r0, #0]
  2c49f6:	6842      	ldr	r2, [r0, #4]
  2c49f8:	2380      	movs	r3, #128
  2c49fa:	50e1      	str	r1, [r4, r3]
  2c49fc:	2384      	movs	r3, #132
  2c49fe:	50e2      	str	r2, [r4, r3]
  2c4a00:	6883      	ldr	r3, [r0, #8]
  2c4a02:	2088      	movs	r0, #136
  2c4a04:	67a2      	str	r2, [r4, #120]
  2c4a06:	5023      	str	r3, [r4, r0]
  2c4a08:	6920      	ldr	r0, [r4, #16]
  2c4a0a:	67e3      	str	r3, [r4, #124]
  2c4a0c:	2201      	movs	r2, #1
  2c4a0e:	2365      	movs	r3, #101
  2c4a10:	6761      	str	r1, [r4, #116]
  2c4a12:	54e2      	strb	r2, [r4, r3]
  2c4a14:	6525      	str	r5, [r4, #80]
  2c4a16:	6565      	str	r5, [r4, #84]
  2c4a18:	6803      	ldr	r3, [r0, #0]
  2c4a1a:	ae09      	add	r6, sp, #36
  2c4a1c:	44fa      	add	sl, pc
  2c4a1e:	6b9b      	ldr	r3, [r3, #56]
  2c4a20:	4798      	blx	r3
  2c4a22:	2340      	movs	r3, #64
  2c4a24:	54f5      	strb	r5, [r6, r3]
  2c4a26:	2241      	movs	r2, #65
  2c4a28:	1c01      	adds	r1, r0, #0
  2c4a2a:	1c30      	adds	r0, r6, #0
  2c4a2c:	f7ba e93e 	blx	27ecac <_stack+0x1fecac>
  2c4a30:	f7bd fcea 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c4a34:	4baa      	ldr	r3, [pc, #680]	(2c4ce0 <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x324>)
  2c4a36:	6921      	ldr	r1, [r4, #16]
  2c4a38:	58c3      	ldr	r3, [r0, r3]
  2c4a3a:	69db      	ldr	r3, [r3, #28]
  2c4a3c:	6858      	ldr	r0, [r3, #4]
  2c4a3e:	6803      	ldr	r3, [r0, #0]
  2c4a40:	6ddb      	ldr	r3, [r3, #92]
  2c4a42:	4798      	blx	r3
  2c4a44:	6920      	ldr	r0, [r4, #16]
  2c4a46:	1c31      	adds	r1, r6, #0
  2c4a48:	6803      	ldr	r3, [r0, #0]
  2c4a4a:	6c5b      	ldr	r3, [r3, #68]
  2c4a4c:	4798      	blx	r3
  2c4a4e:	6839      	ldr	r1, [r7, #0]
  2c4a50:	68ba      	ldr	r2, [r7, #8]
  2c4a52:	687d      	ldr	r5, [r7, #4]
  2c4a54:	1c08      	adds	r0, r1, #0
  2c4a56:	4690      	mov	r8, r2
  2c4a58:	f7ba eb98 	blx	27f18c <_stack+0x1ff18c>
  2c4a5c:	1c29      	adds	r1, r5, #0
  2c4a5e:	1c06      	adds	r6, r0, #0
  2c4a60:	1c28      	adds	r0, r5, #0
  2c4a62:	f7ba eb94 	blx	27f18c <_stack+0x1ff18c>
  2c4a66:	1c01      	adds	r1, r0, #0
  2c4a68:	1c30      	adds	r0, r6, #0
  2c4a6a:	f7ba eab8 	blx	27efdc <_stack+0x1fefdc>
  2c4a6e:	4641      	mov	r1, r8
  2c4a70:	1c05      	adds	r5, r0, #0
  2c4a72:	4640      	mov	r0, r8
  2c4a74:	f7ba eb8a 	blx	27f18c <_stack+0x1ff18c>
  2c4a78:	1c01      	adds	r1, r0, #0
  2c4a7a:	1c28      	adds	r0, r5, #0
  2c4a7c:	2500      	movs	r5, #0
  2c4a7e:	f7ba eaae 	blx	27efdc <_stack+0x1fefdc>
  2c4a82:	1c29      	adds	r1, r5, #0
  2c4a84:	f7b9 ed7c 	blx	27e580 <_stack+0x1fe580>
  2c4a88:	2800      	cmp	r0, #0
  2c4a8a:	d000      	beq.n	2c4a8e <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0xd2>
  2c4a8c:	e111      	b.n	2c4cb2 <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x2f6>
  2c4a8e:	23fe      	movs	r3, #254
  2c4a90:	ae30      	add	r6, sp, #192
  2c4a92:	059b      	lsls	r3, r3, #22
  2c4a94:	aa40      	add	r2, sp, #256
  2c4a96:	60f3      	str	r3, [r6, #12]
  2c4a98:	6075      	str	r5, [r6, #4]
  2c4a9a:	60b5      	str	r5, [r6, #8]
  2c4a9c:	9530      	str	r5, [sp, #192]
  2c4a9e:	1c39      	adds	r1, r7, #0
  2c4aa0:	6055      	str	r5, [r2, #4]
  2c4aa2:	6095      	str	r5, [r2, #8]
  2c4aa4:	1c30      	adds	r0, r6, #0
  2c4aa6:	9340      	str	r3, [sp, #256]
  2c4aa8:	f7e3 ff66 	bl	2a8978 <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  2c4aac:	6920      	ldr	r0, [r4, #16]
  2c4aae:	239c      	movs	r3, #156
  2c4ab0:	1c31      	adds	r1, r6, #0
  2c4ab2:	6802      	ldr	r2, [r0, #0]
  2c4ab4:	58d3      	ldr	r3, [r2, r3]
  2c4ab6:	4798      	blx	r3
  2c4ab8:	6920      	ldr	r0, [r4, #16]
  2c4aba:	23b8      	movs	r3, #184
  2c4abc:	2100      	movs	r1, #0
  2c4abe:	6802      	ldr	r2, [r0, #0]
  2c4ac0:	ae25      	add	r6, sp, #148
  2c4ac2:	2500      	movs	r5, #0
  2c4ac4:	58d3      	ldr	r3, [r2, r3]
  2c4ac6:	4798      	blx	r3
  2c4ac8:	6920      	ldr	r0, [r4, #16]
  2c4aca:	2101      	movs	r1, #1
  2c4acc:	6803      	ldr	r3, [r0, #0]
  2c4ace:	6c9b      	ldr	r3, [r3, #72]
  2c4ad0:	4798      	blx	r3
  2c4ad2:	6075      	str	r5, [r6, #4]
  2c4ad4:	60b5      	str	r5, [r6, #8]
  2c4ad6:	60f5      	str	r5, [r6, #12]
  2c4ad8:	9525      	str	r5, [sp, #148]
  2c4ada:	2329      	movs	r3, #41
  2c4adc:	2500      	movs	r5, #0
  2c4ade:	54f5      	strb	r5, [r6, r3]
  2c4ae0:	232a      	movs	r3, #42
  2c4ae2:	2201      	movs	r2, #1
  2c4ae4:	54f5      	strb	r5, [r6, r3]
  2c4ae6:	2128      	movs	r1, #40
  2c4ae8:	232b      	movs	r3, #43
  2c4aea:	5472      	strb	r2, [r6, r1]
  2c4aec:	6135      	str	r5, [r6, #16]
  2c4aee:	6175      	str	r5, [r6, #20]
  2c4af0:	61b5      	str	r5, [r6, #24]
  2c4af2:	61f5      	str	r5, [r6, #28]
  2c4af4:	6235      	str	r5, [r6, #32]
  2c4af6:	6275      	str	r5, [r6, #36]
  2c4af8:	54f5      	strb	r5, [r6, r3]
  2c4afa:	6823      	ldr	r3, [r4, #0]
  2c4afc:	a83d      	add	r0, sp, #244
  2c4afe:	1c21      	adds	r1, r4, #0
  2c4b00:	6ddb      	ldr	r3, [r3, #92]
  2c4b02:	4798      	blx	r3
  2c4b04:	983d      	ldr	r0, [sp, #244]
  2c4b06:	4977      	ldr	r1, [pc, #476]	(2c4ce4 <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x328>)
  2c4b08:	f7ba ead4 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4b0c:	9006      	str	r0, [sp, #24]
  2c4b0e:	6823      	ldr	r3, [r4, #0]
  2c4b10:	a93a      	add	r1, sp, #232
  2c4b12:	468b      	mov	fp, r1
  2c4b14:	6ddb      	ldr	r3, [r3, #92]
  2c4b16:	1c08      	adds	r0, r1, #0
  2c4b18:	1c21      	adds	r1, r4, #0
  2c4b1a:	4798      	blx	r3
  2c4b1c:	465a      	mov	r2, fp
  2c4b1e:	6850      	ldr	r0, [r2, #4]
  2c4b20:	4970      	ldr	r1, [pc, #448]	(2c4ce4 <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x328>)
  2c4b22:	f7ba eac8 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4b26:	9b06      	ldr	r3, [sp, #24]
  2c4b28:	4652      	mov	r2, sl
  2c4b2a:	61b0      	str	r0, [r6, #24]
  2c4b2c:	6173      	str	r3, [r6, #20]
  2c4b2e:	4b6e      	ldr	r3, [pc, #440]	(2c4ce8 <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x32c>)
  2c4b30:	2101      	movs	r1, #1
  2c4b32:	2028      	movs	r0, #40
  2c4b34:	58d3      	ldr	r3, [r2, r3]
  2c4b36:	5431      	strb	r1, [r6, r0]
  2c4b38:	1c31      	adds	r1, r6, #0
  2c4b3a:	6818      	ldr	r0, [r3, #0]
  2c4b3c:	f2a8 f876 	bl	56cc2c <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  2c4b40:	4b6a      	ldr	r3, [pc, #424]	(2c4cec <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x330>)
  2c4b42:	9006      	str	r0, [sp, #24]
  2c4b44:	62e0      	str	r0, [r4, #44]
  2c4b46:	2001      	movs	r0, #1
  2c4b48:	4241      	negs	r1, r0
  2c4b4a:	4650      	mov	r0, sl
  2c4b4c:	58c3      	ldr	r3, [r0, r3]
  2c4b4e:	ae1a      	add	r6, sp, #104
  2c4b50:	83b1      	strh	r1, [r6, #28]
  2c4b52:	3308      	adds	r3, #8
  2c4b54:	931a      	str	r3, [sp, #104]
  2c4b56:	60b5      	str	r5, [r6, #8]
  2c4b58:	6135      	str	r5, [r6, #16]
  2c4b5a:	83f5      	strh	r5, [r6, #30]
  2c4b5c:	7635      	strb	r5, [r6, #24]
  2c4b5e:	6075      	str	r5, [r6, #4]
  2c4b60:	6235      	str	r5, [r6, #32]
  2c4b62:	6275      	str	r5, [r6, #36]
  2c4b64:	6c60      	ldr	r0, [r4, #68]
  2c4b66:	468b      	mov	fp, r1
  2c4b68:	f7ba e912 	blx	27ed90 <_stack+0x1fed90>
  2c4b6c:	495d      	ldr	r1, [pc, #372]	(2c4ce4 <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x328>)
  2c4b6e:	f7ba eaa2 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4b72:	23fe      	movs	r3, #254
  2c4b74:	059b      	lsls	r3, r3, #22
  2c4b76:	6173      	str	r3, [r6, #20]
  2c4b78:	4b5d      	ldr	r3, [pc, #372]	(2c4cf0 <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x334>)
  2c4b7a:	62b0      	str	r0, [r6, #40]
  2c4b7c:	1c31      	adds	r1, r6, #0
  2c4b7e:	60f3      	str	r3, [r6, #12]
  2c4b80:	2302      	movs	r3, #2
  2c4b82:	8373      	strh	r3, [r6, #26]
  2c4b84:	69a3      	ldr	r3, [r4, #24]
  2c4b86:	9806      	ldr	r0, [sp, #24]
  2c4b88:	681b      	ldr	r3, [r3, #0]
  2c4b8a:	3301      	adds	r3, #1
  2c4b8c:	83f3      	strh	r3, [r6, #30]
  2c4b8e:	2301      	movs	r3, #1
  2c4b90:	7633      	strb	r3, [r6, #24]
  2c4b92:	f2a2 ff49 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  2c4b96:	6ae2      	ldr	r2, [r4, #44]
  2c4b98:	4956      	ldr	r1, [pc, #344]	(2c4cf4 <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x338>)
  2c4b9a:	2300      	movs	r3, #0
  2c4b9c:	9206      	str	r2, [sp, #24]
  2c4b9e:	4451      	add	r1, sl
  2c4ba0:	22c3      	movs	r2, #195
  2c4ba2:	2024      	movs	r0, #36
  2c4ba4:	f7bc fcbc 	bl	281520 <_Z11CustomAllocjPKcii>
  2c4ba8:	1c06      	adds	r6, r0, #0
  2c4baa:	4658      	mov	r0, fp
  2c4bac:	1c2a      	adds	r2, r5, #0
  2c4bae:	9003      	str	r0, [sp, #12]
  2c4bb0:	1c21      	adds	r1, r4, #0
  2c4bb2:	1c30      	adds	r0, r6, #0
  2c4bb4:	1c2b      	adds	r3, r5, #0
  2c4bb6:	9500      	str	r5, [sp, #0]
  2c4bb8:	9501      	str	r5, [sp, #4]
  2c4bba:	9502      	str	r5, [sp, #8]
  2c4bbc:	9504      	str	r5, [sp, #16]
  2c4bbe:	9505      	str	r5, [sp, #20]
  2c4bc0:	f7c9 fdfc 	bl	28e7bc <_ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff>
  2c4bc4:	9906      	ldr	r1, [sp, #24]
  2c4bc6:	2390      	movs	r3, #144
  2c4bc8:	50ce      	str	r6, [r1, r3]
  2c4bca:	6ae0      	ldr	r0, [r4, #44]
  2c4bcc:	f2a2 fd60 	bl	567690 <_ZN6b2Body17SetMassFromShapesEv>
  2c4bd0:	4b49      	ldr	r3, [pc, #292]	(2c4cf8 <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x33c>)
  2c4bd2:	4652      	mov	r2, sl
  2c4bd4:	1c21      	adds	r1, r4, #0
  2c4bd6:	58d3      	ldr	r3, [r2, r3]
  2c4bd8:	2200      	movs	r2, #0
  2c4bda:	6818      	ldr	r0, [r3, #0]
  2c4bdc:	f7d8 ff58 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  2c4be0:	6ae3      	ldr	r3, [r4, #44]
  2c4be2:	6c20      	ldr	r0, [r4, #64]
  2c4be4:	4698      	mov	r8, r3
  2c4be6:	f7ba e8d4 	blx	27ed90 <_stack+0x1fed90>
  2c4bea:	6839      	ldr	r1, [r7, #0]
  2c4bec:	1c06      	adds	r6, r0, #0
  2c4bee:	f7ba eace 	blx	27f18c <_stack+0x1ff18c>
  2c4bf2:	6879      	ldr	r1, [r7, #4]
  2c4bf4:	4682      	mov	sl, r0
  2c4bf6:	1c30      	adds	r0, r6, #0
  2c4bf8:	f7ba eac8 	blx	27f18c <_stack+0x1ff18c>
  2c4bfc:	4641      	mov	r1, r8
  2c4bfe:	4652      	mov	r2, sl
  2c4c00:	6448      	str	r0, [r1, #68]
  2c4c02:	640a      	str	r2, [r1, #64]
  2c4c04:	6ae3      	ldr	r3, [r4, #44]
  2c4c06:	2108      	movs	r1, #8
  2c4c08:	881a      	ldrh	r2, [r3, #0]
  2c4c0a:	438a      	bics	r2, r1
  2c4c0c:	801a      	strh	r2, [r3, #0]
  2c4c0e:	228c      	movs	r2, #140
  2c4c10:	509d      	str	r5, [r3, r2]
  2c4c12:	69a0      	ldr	r0, [r4, #24]
  2c4c14:	2100      	movs	r1, #0
  2c4c16:	2200      	movs	r2, #0
  2c4c18:	f7de fe12 	bl	2a3840 <_ZN16PhysicAttributes13SetIsOnGroundEib>
  2c4c1c:	9b07      	ldr	r3, [sp, #28]
  2c4c1e:	2b00      	cmp	r3, #0
  2c4c20:	d000      	beq.n	2c4c24 <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x268>
  2c4c22:	e0d5      	b.n	2c4dd0 <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x414>
  2c4c24:	6b20      	ldr	r0, [r4, #48]
  2c4c26:	f000 fc87 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  2c4c2a:	f7ba e8b2 	blx	27ed90 <_stack+0x1fed90>
  2c4c2e:	1c05      	adds	r5, r0, #0
  2c4c30:	6da0      	ldr	r0, [r4, #88]
  2c4c32:	f7b9 edf6 	blx	27e820 <_stack+0x1fe820>
  2c4c36:	1c29      	adds	r1, r5, #0
  2c4c38:	f7b9 edfe 	blx	27e838 <_stack+0x1fe838>
  2c4c3c:	2800      	cmp	r0, #0
  2c4c3e:	d003      	beq.n	2c4c48 <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x28c>
  2c4c40:	1c28      	adds	r0, r5, #0
  2c4c42:	f0b2 e8f4 	blx	376e2c <__aeabi_f2uiz>
  2c4c46:	65a0      	str	r0, [r4, #88]
  2c4c48:	2566      	movs	r5, #102
  2c4c4a:	5d63      	ldrb	r3, [r4, r5]
  2c4c4c:	2b00      	cmp	r3, #0
  2c4c4e:	d157      	bne.n	2c4d00 <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x344>
  2c4c50:	6da0      	ldr	r0, [r4, #88]
  2c4c52:	f7b9 ede6 	blx	27e820 <_stack+0x1fe820>
  2c4c56:	23a4      	movs	r3, #164
  2c4c58:	1c05      	adds	r5, r0, #0
  2c4c5a:	50e0      	str	r0, [r4, r3]
  2c4c5c:	6c20      	ldr	r0, [r4, #64]
  2c4c5e:	0040      	lsls	r0, r0, #1
  2c4c60:	f7ba e896 	blx	27ed90 <_stack+0x1fed90>
  2c4c64:	1c01      	adds	r1, r0, #0
  2c4c66:	1c28      	adds	r0, r5, #0
  2c4c68:	f7ba ea24 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4c6c:	4923      	ldr	r1, [pc, #140]	(2c4cfc <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x340>)
  2c4c6e:	f7ba ea8e 	blx	27f18c <_stack+0x1ff18c>
  2c4c72:	23b0      	movs	r3, #176
  2c4c74:	50e0      	str	r0, [r4, r3]
  2c4c76:	23c0      	movs	r3, #192
  2c4c78:	58e1      	ldr	r1, [r4, r3]
  2c4c7a:	f7ba ea1c 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4c7e:	23b8      	movs	r3, #184
  2c4c80:	50e0      	str	r0, [r4, r3]
  2c4c82:	4648      	mov	r0, r9
  2c4c84:	6882      	ldr	r2, [r0, #8]
  2c4c86:	23bc      	movs	r3, #188
  2c4c88:	50e2      	str	r2, [r4, r3]
  2c4c8a:	6920      	ldr	r0, [r4, #16]
  2c4c8c:	2300      	movs	r3, #0
  2c4c8e:	6723      	str	r3, [r4, #112]
  2c4c90:	6802      	ldr	r2, [r0, #0]
  2c4c92:	2394      	movs	r3, #148
  2c4c94:	a934      	add	r1, sp, #208
  2c4c96:	58d3      	ldr	r3, [r2, r3]
  2c4c98:	22fe      	movs	r2, #254
  2c4c9a:	0592      	lsls	r2, r2, #22
  2c4c9c:	9234      	str	r2, [sp, #208]
  2c4c9e:	604a      	str	r2, [r1, #4]
  2c4ca0:	608a      	str	r2, [r1, #8]
  2c4ca2:	4798      	blx	r3
  2c4ca4:	b047      	add	sp, #284
  2c4ca6:	bc3c      	pop	{r2, r3, r4, r5}
  2c4ca8:	4690      	mov	r8, r2
  2c4caa:	4699      	mov	r9, r3
  2c4cac:	46a2      	mov	sl, r4
  2c4cae:	46ab      	mov	fp, r5
  2c4cb0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c4cb2:	6823      	ldr	r3, [r4, #0]
  2c4cb4:	ad43      	add	r5, sp, #268
  2c4cb6:	1c28      	adds	r0, r5, #0
  2c4cb8:	6e5b      	ldr	r3, [r3, #100]
  2c4cba:	1c21      	adds	r1, r4, #0
  2c4cbc:	4798      	blx	r3
  2c4cbe:	686a      	ldr	r2, [r5, #4]
  2c4cc0:	2380      	movs	r3, #128
  2c4cc2:	061b      	lsls	r3, r3, #24
  2c4cc4:	18d2      	adds	r2, r2, r3
  2c4cc6:	9943      	ldr	r1, [sp, #268]
  2c4cc8:	68ab      	ldr	r3, [r5, #8]
  2c4cca:	2080      	movs	r0, #128
  2c4ccc:	0600      	lsls	r0, r0, #24
  2c4cce:	181b      	adds	r3, r3, r0
  2c4cd0:	1809      	adds	r1, r1, r0
  2c4cd2:	6039      	str	r1, [r7, #0]
  2c4cd4:	607a      	str	r2, [r7, #4]
  2c4cd6:	60bb      	str	r3, [r7, #8]
  2c4cd8:	e6ee      	b.n	2c4ab8 <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0xfc>
  2c4cda:	46c0      	nop			(mov r8, r8)
  2c4cdc:	003af168 	.word	0x003af168
  2c4ce0:	000179bc 	.word	0x000179bc
  2c4ce4:	42c80000 	.word	0x42c80000
  2c4ce8:	000012ac 	.word	0x000012ac
  2c4cec:	00002cec 	.word	0x00002cec
  2c4cf0:	3e99999a 	.word	0x3e99999a
  2c4cf4:	fff46840 	.word	0xfff46840
  2c4cf8:	000021ac 	.word	0x000021ac
  2c4cfc:	41200000 	.word	0x41200000
  2c4d00:	6b61      	ldr	r1, [r4, #52]
  2c4d02:	ae37      	add	r6, sp, #220
  2c4d04:	1c30      	adds	r0, r6, #0
  2c4d06:	680b      	ldr	r3, [r1, #0]
  2c4d08:	6ddb      	ldr	r3, [r3, #92]
  2c4d0a:	4798      	blx	r3
  2c4d0c:	2390      	movs	r3, #144
  2c4d0e:	58e1      	ldr	r1, [r4, r3]
  2c4d10:	6870      	ldr	r0, [r6, #4]
  2c4d12:	f7b9 edc8 	blx	27e8a4 <_stack+0x1fe8a4>
  2c4d16:	2394      	movs	r3, #148
  2c4d18:	58e3      	ldr	r3, [r4, r3]
  2c4d1a:	1c07      	adds	r7, r0, #0
  2c4d1c:	9837      	ldr	r0, [sp, #220]
  2c4d1e:	469a      	mov	sl, r3
  2c4d20:	238c      	movs	r3, #140
  2c4d22:	58e1      	ldr	r1, [r4, r3]
  2c4d24:	f7b9 edbe 	blx	27e8a4 <_stack+0x1fe8a4>
  2c4d28:	1c01      	adds	r1, r0, #0
  2c4d2a:	f7ba ea30 	blx	27f18c <_stack+0x1ff18c>
  2c4d2e:	68b6      	ldr	r6, [r6, #8]
  2c4d30:	1c39      	adds	r1, r7, #0
  2c4d32:	46b0      	mov	r8, r6
  2c4d34:	1c06      	adds	r6, r0, #0
  2c4d36:	1c38      	adds	r0, r7, #0
  2c4d38:	f7ba ea28 	blx	27f18c <_stack+0x1ff18c>
  2c4d3c:	1c01      	adds	r1, r0, #0
  2c4d3e:	1c30      	adds	r0, r6, #0
  2c4d40:	f7ba e94c 	blx	27efdc <_stack+0x1fefdc>
  2c4d44:	f7b9 ecb8 	blx	27e6b8 <_stack+0x1fe6b8>
  2c4d48:	1c07      	adds	r7, r0, #0
  2c4d4a:	6da0      	ldr	r0, [r4, #88]
  2c4d4c:	f7b9 ed68 	blx	27e820 <_stack+0x1fe820>
  2c4d50:	1c39      	adds	r1, r7, #0
  2c4d52:	1c06      	adds	r6, r0, #0
  2c4d54:	f7b9 ef44 	blx	27ebe0 <_stack+0x1febe0>
  2c4d58:	2800      	cmp	r0, #0
  2c4d5a:	d13e      	bne.n	2c4dda <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x41e>
  2c4d5c:	4651      	mov	r1, sl
  2c4d5e:	4640      	mov	r0, r8
  2c4d60:	f7b9 eda0 	blx	27e8a4 <_stack+0x1fe8a4>
  2c4d64:	2100      	movs	r1, #0
  2c4d66:	1c05      	adds	r5, r0, #0
  2c4d68:	f7b9 ed66 	blx	27e838 <_stack+0x1fe838>
  2c4d6c:	2800      	cmp	r0, #0
  2c4d6e:	d03d      	beq.n	2c4dec <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x430>
  2c4d70:	6c20      	ldr	r0, [r4, #64]
  2c4d72:	0040      	lsls	r0, r0, #1
  2c4d74:	f7ba e80c 	blx	27ed90 <_stack+0x1fed90>
  2c4d78:	1c01      	adds	r1, r0, #0
  2c4d7a:	1c38      	adds	r0, r7, #0
  2c4d7c:	f7ba e99a 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4d80:	4932      	ldr	r1, [pc, #200]	(2c4e4c <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x490>)
  2c4d82:	f7ba ea04 	blx	27f18c <_stack+0x1ff18c>
  2c4d86:	23b0      	movs	r3, #176
  2c4d88:	50e0      	str	r0, [r4, r3]
  2c4d8a:	23c0      	movs	r3, #192
  2c4d8c:	58e7      	ldr	r7, [r4, r3]
  2c4d8e:	1c06      	adds	r6, r0, #0
  2c4d90:	1c39      	adds	r1, r7, #0
  2c4d92:	f7ba e990 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4d96:	1c39      	adds	r1, r7, #0
  2c4d98:	4680      	mov	r8, r0
  2c4d9a:	1c28      	adds	r0, r5, #0
  2c4d9c:	f7ba e98a 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4da0:	21c0      	movs	r1, #192
  2c4da2:	1c05      	adds	r5, r0, #0
  2c4da4:	0609      	lsls	r1, r1, #24
  2c4da6:	1c30      	adds	r0, r6, #0
  2c4da8:	f7ba e9f0 	blx	27f18c <_stack+0x1ff18c>
  2c4dac:	1c39      	adds	r1, r7, #0
  2c4dae:	f7ba e982 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4db2:	1c01      	adds	r1, r0, #0
  2c4db4:	1c28      	adds	r0, r5, #0
  2c4db6:	f7ba e97e 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4dba:	1c01      	adds	r1, r0, #0
  2c4dbc:	4640      	mov	r0, r8
  2c4dbe:	f7ba e90e 	blx	27efdc <_stack+0x1fefdc>
  2c4dc2:	23b8      	movs	r3, #184
  2c4dc4:	50e0      	str	r0, [r4, r3]
  2c4dc6:	4649      	mov	r1, r9
  2c4dc8:	688a      	ldr	r2, [r1, #8]
  2c4dca:	23bc      	movs	r3, #188
  2c4dcc:	50e2      	str	r2, [r4, r3]
  2c4dce:	e75c      	b.n	2c4c8a <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x2ce>
  2c4dd0:	1c20      	adds	r0, r4, #0
  2c4dd2:	2101      	movs	r1, #1
  2c4dd4:	f7ff fb8a 	bl	2c44ec <_ZN7Molotov7explodeEb>
  2c4dd8:	e724      	b.n	2c4c24 <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x268>
  2c4dda:	6c20      	ldr	r0, [r4, #64]
  2c4ddc:	2300      	movs	r3, #0
  2c4dde:	5563      	strb	r3, [r4, r5]
  2c4de0:	0040      	lsls	r0, r0, #1
  2c4de2:	f7b9 efd6 	blx	27ed90 <_stack+0x1fed90>
  2c4de6:	1c01      	adds	r1, r0, #0
  2c4de8:	1c30      	adds	r0, r6, #0
  2c4dea:	e73d      	b.n	2c4c68 <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x2ac>
  2c4dec:	6c20      	ldr	r0, [r4, #64]
  2c4dee:	0040      	lsls	r0, r0, #1
  2c4df0:	f7b9 efce 	blx	27ed90 <_stack+0x1fed90>
  2c4df4:	1c01      	adds	r1, r0, #0
  2c4df6:	1c38      	adds	r0, r7, #0
  2c4df8:	f7ba e95c 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4dfc:	4913      	ldr	r1, [pc, #76]	(2c4e4c <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x490>)
  2c4dfe:	f7ba e9c6 	blx	27f18c <_stack+0x1ff18c>
  2c4e02:	23b0      	movs	r3, #176
  2c4e04:	50e0      	str	r0, [r4, r3]
  2c4e06:	23c0      	movs	r3, #192
  2c4e08:	58e7      	ldr	r7, [r4, r3]
  2c4e0a:	1c06      	adds	r6, r0, #0
  2c4e0c:	1c39      	adds	r1, r7, #0
  2c4e0e:	f7ba e952 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4e12:	1c39      	adds	r1, r7, #0
  2c4e14:	4680      	mov	r8, r0
  2c4e16:	1c28      	adds	r0, r5, #0
  2c4e18:	f7ba e94c 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4e1c:	21c0      	movs	r1, #192
  2c4e1e:	1c05      	adds	r5, r0, #0
  2c4e20:	0609      	lsls	r1, r1, #24
  2c4e22:	1c30      	adds	r0, r6, #0
  2c4e24:	f7ba e9b2 	blx	27f18c <_stack+0x1ff18c>
  2c4e28:	1c39      	adds	r1, r7, #0
  2c4e2a:	f7ba e944 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4e2e:	1c01      	adds	r1, r0, #0
  2c4e30:	1c28      	adds	r0, r5, #0
  2c4e32:	f7ba e940 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4e36:	1c01      	adds	r1, r0, #0
  2c4e38:	4640      	mov	r0, r8
  2c4e3a:	f7ba e8d0 	blx	27efdc <_stack+0x1fefdc>
  2c4e3e:	23b8      	movs	r3, #184
  2c4e40:	50e0      	str	r0, [r4, r3]
  2c4e42:	464b      	mov	r3, r9
  2c4e44:	689a      	ldr	r2, [r3, #8]
  2c4e46:	23bc      	movs	r3, #188
  2c4e48:	50e2      	str	r2, [r4, r3]
  2c4e4a:	e71e      	b.n	2c4c8a <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b+0x2ce>
  2c4e4c:	41200000 	.word	0x41200000
