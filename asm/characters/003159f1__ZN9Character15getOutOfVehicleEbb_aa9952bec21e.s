/* _ZN9Character15getOutOfVehicleEbb
 * Character::getOutOfVehicle(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53298
 * Address: 0x003159f1  Size: 0x1f8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53298
 * Status: analysis listing
 */

003159f0 <_ZN9Character15getOutOfVehicleEbb>:
  3159f0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3159f2:	4657      	mov	r7, sl
  3159f4:	4646      	mov	r6, r8
  3159f6:	b4c0      	push	{r6, r7}
  3159f8:	23ab      	movs	r3, #171
  3159fa:	00db      	lsls	r3, r3, #3
  3159fc:	4d72      	ldr	r5, [pc, #456]	(315bc8 <_ZN9Character15getOutOfVehicleEbb+0x1d8>)
  3159fe:	1c04      	adds	r4, r0, #0
  315a00:	58c0      	ldr	r0, [r0, r3]
  315a02:	447d      	add	r5, pc
  315a04:	b085      	sub	sp, #20
  315a06:	4688      	mov	r8, r1
  315a08:	4692      	mov	sl, r2
  315a0a:	2800      	cmp	r0, #0
  315a0c:	d06d      	beq.n	315aea <_ZN9Character15getOutOfVehicleEbb+0xfa>
  315a0e:	6962      	ldr	r2, [r4, #20]
  315a10:	2a00      	cmp	r2, #0
  315a12:	d005      	beq.n	315a20 <_ZN9Character15getOutOfVehicleEbb+0x30>
  315a14:	238e      	movs	r3, #142
  315a16:	005b      	lsls	r3, r3, #1
  315a18:	58d3      	ldr	r3, [r2, r3]
  315a1a:	07da      	lsls	r2, r3, #31
  315a1c:	d500      	bpl.n	315a20 <_ZN9Character15getOutOfVehicleEbb+0x30>
  315a1e:	e075      	b.n	315b0c <_ZN9Character15getOutOfVehicleEbb+0x11c>
  315a20:	4e6a      	ldr	r6, [pc, #424]	(315bcc <_ZN9Character15getOutOfVehicleEbb+0x1dc>)
  315a22:	2380      	movs	r3, #128
  315a24:	025b      	lsls	r3, r3, #9
  315a26:	59a2      	ldr	r2, [r4, r6]
  315a28:	27ab      	movs	r7, #171
  315a2a:	00ff      	lsls	r7, r7, #3
  315a2c:	4313      	orrs	r3, r2
  315a2e:	51a3      	str	r3, [r4, r6]
  315a30:	59e0      	ldr	r0, [r4, r7]
  315a32:	f032 f993 	bl	347d5c <_ZN7Vehicle10immobilizeEv>
  315a36:	4b66      	ldr	r3, [pc, #408]	(315bd0 <_ZN9Character15getOutOfVehicleEbb+0x1e0>)
  315a38:	2201      	movs	r2, #1
  315a3a:	54e2      	strb	r2, [r4, r3]
  315a3c:	59a3      	ldr	r3, [r4, r6]
  315a3e:	019a      	lsls	r2, r3, #6
  315a40:	d500      	bpl.n	315a44 <_ZN9Character15getOutOfVehicleEbb+0x54>
  315a42:	e0b7      	b.n	315bb4 <_ZN9Character15getOutOfVehicleEbb+0x1c4>
  315a44:	4a63      	ldr	r2, [pc, #396]	(315bd4 <_ZN9Character15getOutOfVehicleEbb+0x1e4>)
  315a46:	1c20      	adds	r0, r4, #0
  315a48:	4013      	ands	r3, r2
  315a4a:	4a60      	ldr	r2, [pc, #384]	(315bcc <_ZN9Character15getOutOfVehicleEbb+0x1dc>)
  315a4c:	50a3      	str	r3, [r4, r2]
  315a4e:	f7f6 fd0f 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  315a52:	2800      	cmp	r0, #0
  315a54:	d000      	beq.n	315a58 <_ZN9Character15getOutOfVehicleEbb+0x68>
  315a56:	e082      	b.n	315b5e <_ZN9Character15getOutOfVehicleEbb+0x16e>
  315a58:	23ab      	movs	r3, #171
  315a5a:	00db      	lsls	r3, r3, #3
  315a5c:	58e3      	ldr	r3, [r4, r3]
  315a5e:	6999      	ldr	r1, [r3, #24]
  315a60:	2900      	cmp	r1, #0
  315a62:	d004      	beq.n	315a6e <_ZN9Character15getOutOfVehicleEbb+0x7e>
  315a64:	69a0      	ldr	r0, [r4, #24]
  315a66:	2200      	movs	r2, #0
  315a68:	2300      	movs	r3, #0
  315a6a:	f797 fd29 	bl	2ad4c0 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  315a6e:	6822      	ldr	r2, [r4, #0]
  315a70:	23ae      	movs	r3, #174
  315a72:	005b      	lsls	r3, r3, #1
  315a74:	58d3      	ldr	r3, [r2, r3]
  315a76:	1c20      	adds	r0, r4, #0
  315a78:	2100      	movs	r1, #0
  315a7a:	4798      	blx	r3
  315a7c:	1c20      	adds	r0, r4, #0
  315a7e:	2100      	movs	r1, #0
  315a80:	f7f6 ff4a 	bl	30c918 <_ZN9Character18removeSubAnimationEi>
  315a84:	4643      	mov	r3, r8
  315a86:	2b00      	cmp	r3, #0
  315a88:	d134      	bne.n	315af4 <_ZN9Character15getOutOfVehicleEbb+0x104>
  315a8a:	25ab      	movs	r5, #171
  315a8c:	00ed      	lsls	r5, r5, #3
  315a8e:	5960      	ldr	r0, [r4, r5]
  315a90:	2384      	movs	r3, #132
  315a92:	005b      	lsls	r3, r3, #1
  315a94:	6802      	ldr	r2, [r0, #0]
  315a96:	58d3      	ldr	r3, [r2, r3]
  315a98:	4798      	blx	r3
  315a9a:	5962      	ldr	r2, [r4, r5]
  315a9c:	1c06      	adds	r6, r0, #0
  315a9e:	23aa      	movs	r3, #170
  315aa0:	005b      	lsls	r3, r3, #1
  315aa2:	58d1      	ldr	r1, [r2, r3]
  315aa4:	1c20      	adds	r0, r4, #0
  315aa6:	6922      	ldr	r2, [r4, #16]
  315aa8:	f7ff ff02 	bl	3158b0 <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeES3_>
  315aac:	4652      	mov	r2, sl
  315aae:	2a00      	cmp	r2, #0
  315ab0:	d031      	beq.n	315b16 <_ZN9Character15getOutOfVehicleEbb+0x126>
  315ab2:	1c73      	adds	r3, r6, #1
  315ab4:	d02f      	beq.n	315b16 <_ZN9Character15getOutOfVehicleEbb+0x126>
  315ab6:	22ab      	movs	r2, #171
  315ab8:	00d2      	lsls	r2, r2, #3
  315aba:	58a1      	ldr	r1, [r4, r2]
  315abc:	22a6      	movs	r2, #166
  315abe:	6820      	ldr	r0, [r4, #0]
  315ac0:	0052      	lsls	r2, r2, #1
  315ac2:	588a      	ldr	r2, [r1, r2]
  315ac4:	23c4      	movs	r3, #196
  315ac6:	2100      	movs	r1, #0
  315ac8:	005b      	lsls	r3, r3, #1
  315aca:	9100      	str	r1, [sp, #0]
  315acc:	9101      	str	r1, [sp, #4]
  315ace:	9102      	str	r1, [sp, #8]
  315ad0:	58c5      	ldr	r5, [r0, r3]
  315ad2:	1c31      	adds	r1, r6, #0
  315ad4:	1c20      	adds	r0, r4, #0
  315ad6:	2300      	movs	r3, #0
  315ad8:	47a8      	blx	r5
  315ada:	25ab      	movs	r5, #171
  315adc:	00ed      	lsls	r5, r5, #3
  315ade:	5960      	ldr	r0, [r4, r5]
  315ae0:	23a0      	movs	r3, #160
  315ae2:	009b      	lsls	r3, r3, #2
  315ae4:	58c3      	ldr	r3, [r0, r3]
  315ae6:	429c      	cmp	r4, r3
  315ae8:	d05b      	beq.n	315ba2 <_ZN9Character15getOutOfVehicleEbb+0x1b2>
  315aea:	b005      	add	sp, #20
  315aec:	bc0c      	pop	{r2, r3}
  315aee:	4690      	mov	r8, r2
  315af0:	469a      	mov	sl, r3
  315af2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  315af4:	25ab      	movs	r5, #171
  315af6:	00ed      	lsls	r5, r5, #3
  315af8:	5960      	ldr	r0, [r4, r5]
  315afa:	2382      	movs	r3, #130
  315afc:	005b      	lsls	r3, r3, #1
  315afe:	6802      	ldr	r2, [r0, #0]
  315b00:	58d3      	ldr	r3, [r2, r3]
  315b02:	4798      	blx	r3
  315b04:	5962      	ldr	r2, [r4, r5]
  315b06:	1c06      	adds	r6, r0, #0
  315b08:	23a8      	movs	r3, #168
  315b0a:	e7c9      	b.n	315aa0 <_ZN9Character15getOutOfVehicleEbb+0xb0>
  315b0c:	2101      	movs	r1, #1
  315b0e:	4249      	negs	r1, r1
  315b10:	f78c f8de 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  315b14:	e784      	b.n	315a20 <_ZN9Character15getOutOfVehicleEbb+0x30>
  315b16:	1c20      	adds	r0, r4, #0
  315b18:	f7ff fb84 	bl	315224 <_ZN9Character15reparentToWorldEv>
  315b1c:	4b2e      	ldr	r3, [pc, #184]	(315bd8 <_ZN9Character15getOutOfVehicleEbb+0x1e8>)
  315b1e:	2600      	movs	r6, #0
  315b20:	2706      	movs	r7, #6
  315b22:	54e6      	strb	r6, [r4, r3]
  315b24:	6823      	ldr	r3, [r4, #0]
  315b26:	227d      	movs	r2, #125
  315b28:	25c4      	movs	r5, #196
  315b2a:	9201      	str	r2, [sp, #4]
  315b2c:	9700      	str	r7, [sp, #0]
  315b2e:	9602      	str	r6, [sp, #8]
  315b30:	006d      	lsls	r5, r5, #1
  315b32:	595b      	ldr	r3, [r3, r5]
  315b34:	4690      	mov	r8, r2
  315b36:	22fe      	movs	r2, #254
  315b38:	469c      	mov	ip, r3
  315b3a:	1c20      	adds	r0, r4, #0
  315b3c:	2153      	movs	r1, #83
  315b3e:	0592      	lsls	r2, r2, #22
  315b40:	2300      	movs	r3, #0
  315b42:	47e0      	blx	ip
  315b44:	6823      	ldr	r3, [r4, #0]
  315b46:	4642      	mov	r2, r8
  315b48:	9201      	str	r2, [sp, #4]
  315b4a:	9700      	str	r7, [sp, #0]
  315b4c:	9602      	str	r6, [sp, #8]
  315b4e:	22fe      	movs	r2, #254
  315b50:	595d      	ldr	r5, [r3, r5]
  315b52:	1c20      	adds	r0, r4, #0
  315b54:	215b      	movs	r1, #91
  315b56:	0592      	lsls	r2, r2, #22
  315b58:	2300      	movs	r3, #0
  315b5a:	47a8      	blx	r5
  315b5c:	e7bd      	b.n	315ada <_ZN9Character15getOutOfVehicleEbb+0xea>
  315b5e:	6823      	ldr	r3, [r4, #0]
  315b60:	2686      	movs	r6, #134
  315b62:	0076      	lsls	r6, r6, #1
  315b64:	599b      	ldr	r3, [r3, r6]
  315b66:	1c20      	adds	r0, r4, #0
  315b68:	4798      	blx	r3
  315b6a:	2800      	cmp	r0, #0
  315b6c:	d100      	bne.n	315b70 <_ZN9Character15getOutOfVehicleEbb+0x180>
  315b6e:	e773      	b.n	315a58 <_ZN9Character15getOutOfVehicleEbb+0x68>
  315b70:	6823      	ldr	r3, [r4, #0]
  315b72:	1c20      	adds	r0, r4, #0
  315b74:	599b      	ldr	r3, [r3, r6]
  315b76:	4798      	blx	r3
  315b78:	f78c f892 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  315b7c:	283e      	cmp	r0, #62
  315b7e:	d000      	beq.n	315b82 <_ZN9Character15getOutOfVehicleEbb+0x192>
  315b80:	e76a      	b.n	315a58 <_ZN9Character15getOutOfVehicleEbb+0x68>
  315b82:	4b16      	ldr	r3, [pc, #88]	(315bdc <_ZN9Character15getOutOfVehicleEbb+0x1ec>)
  315b84:	58eb      	ldr	r3, [r5, r3]
  315b86:	681e      	ldr	r6, [r3, #0]
  315b88:	4b15      	ldr	r3, [pc, #84]	(315be0 <_ZN9Character15getOutOfVehicleEbb+0x1f0>)
  315b8a:	58eb      	ldr	r3, [r5, r3]
  315b8c:	6818      	ldr	r0, [r3, #0]
  315b8e:	2390      	movs	r3, #144
  315b90:	6802      	ldr	r2, [r0, #0]
  315b92:	58d3      	ldr	r3, [r2, r3]
  315b94:	4798      	blx	r3
  315b96:	2104      	movs	r1, #4
  315b98:	1c02      	adds	r2, r0, #0
  315b9a:	1c30      	adds	r0, r6, #0
  315b9c:	f7b2 fa46 	bl	2c802c <_ZN13WeaponManager10lockWeaponEiR11WeaponInfos>
  315ba0:	e75a      	b.n	315a58 <_ZN9Character15getOutOfVehicleEbb+0x68>
  315ba2:	6802      	ldr	r2, [r0, #0]
  315ba4:	23f4      	movs	r3, #244
  315ba6:	58d3      	ldr	r3, [r2, r3]
  315ba8:	4798      	blx	r3
  315baa:	5960      	ldr	r0, [r4, r5]
  315bac:	2100      	movs	r1, #0
  315bae:	f030 fd73 	bl	346698 <_ZN7Vehicle9setDriverEP9Character>
  315bb2:	e79a      	b.n	315aea <_ZN9Character15getOutOfVehicleEbb+0xfa>
  315bb4:	59e0      	ldr	r0, [r4, r7]
  315bb6:	1c21      	adds	r1, r4, #0
  315bb8:	f02f ffac 	bl	345b14 <_ZN7Vehicle15removePassengerEP9Character>
  315bbc:	59a3      	ldr	r3, [r4, r6]
  315bbe:	4a09      	ldr	r2, [pc, #36]	(315be4 <_ZN9Character15getOutOfVehicleEbb+0x1f4>)
  315bc0:	4013      	ands	r3, r2
  315bc2:	51a3      	str	r3, [r4, r6]
  315bc4:	e73e      	b.n	315a44 <_ZN9Character15getOutOfVehicleEbb+0x54>
  315bc6:	46c0      	nop			(mov r8, r8)
  315bc8:	0035e182 	.word	0x0035e182
  315bcc:	00000584 	.word	0x00000584
  315bd0:	00000649 	.word	0x00000649
  315bd4:	fffffbff 	.word	0xfffffbff
  315bd8:	00000453 	.word	0x00000453
  315bdc:	00001224 	.word	0x00001224
  315be0:	00002844 	.word	0x00002844
  315be4:	fdffffff 	.word	0xfdffffff
