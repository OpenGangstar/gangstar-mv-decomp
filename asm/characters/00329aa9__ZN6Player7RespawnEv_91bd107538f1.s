/* _ZN6Player7RespawnEv
 * Player::Respawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60876
 * Address: 0x00329aa9  Size: 0x2d8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60876
 * Status: analysis listing
 */

00329aa8 <_ZN6Player7RespawnEv>:
  329aa8:	b5f0      	push	{r4, r5, r6, r7, lr}
  329aaa:	465f      	mov	r7, fp
  329aac:	4656      	mov	r6, sl
  329aae:	464d      	mov	r5, r9
  329ab0:	4644      	mov	r4, r8
  329ab2:	b4f0      	push	{r4, r5, r6, r7}
  329ab4:	1d06      	adds	r6, r0, #4
  329ab6:	b091      	sub	sp, #68
  329ab8:	1c05      	adds	r5, r0, #0
  329aba:	1c30      	adds	r0, r6, #0
  329abc:	f7e6 fc14 	bl	3102e8 <_ZN9Character4initEv>
  329ac0:	686a      	ldr	r2, [r5, #4]
  329ac2:	23b6      	movs	r3, #182
  329ac4:	005b      	lsls	r3, r3, #1
  329ac6:	58d3      	ldr	r3, [r2, r3]
  329ac8:	4fa1      	ldr	r7, [pc, #644]	(329d50 <_ZN6Player7RespawnEv+0x2a8>)
  329aca:	1c30      	adds	r0, r6, #0
  329acc:	4798      	blx	r3
  329ace:	4ba1      	ldr	r3, [pc, #644]	(329d54 <_ZN6Player7RespawnEv+0x2ac>)
  329ad0:	447f      	add	r7, pc
  329ad2:	2400      	movs	r4, #0
  329ad4:	58fb      	ldr	r3, [r7, r3]
  329ad6:	6819      	ldr	r1, [r3, #0]
  329ad8:	f79e fb48 	bl	2c816c <_ZN12AIController11setBehaviorEPK8Behavior>
  329adc:	22c4      	movs	r2, #196
  329ade:	0052      	lsls	r2, r2, #1
  329ae0:	4690      	mov	r8, r2
  329ae2:	686b      	ldr	r3, [r5, #4]
  329ae4:	2206      	movs	r2, #6
  329ae6:	9200      	str	r2, [sp, #0]
  329ae8:	227d      	movs	r2, #125
  329aea:	9201      	str	r2, [sp, #4]
  329aec:	9402      	str	r4, [sp, #8]
  329aee:	4642      	mov	r2, r8
  329af0:	589b      	ldr	r3, [r3, r2]
  329af2:	22fe      	movs	r2, #254
  329af4:	2153      	movs	r1, #83
  329af6:	469c      	mov	ip, r3
  329af8:	0592      	lsls	r2, r2, #22
  329afa:	2300      	movs	r3, #0
  329afc:	1c30      	adds	r0, r6, #0
  329afe:	47e0      	blx	ip
  329b00:	686b      	ldr	r3, [r5, #4]
  329b02:	9400      	str	r4, [sp, #0]
  329b04:	9401      	str	r4, [sp, #4]
  329b06:	9402      	str	r4, [sp, #8]
  329b08:	4642      	mov	r2, r8
  329b0a:	589b      	ldr	r3, [r3, r2]
  329b0c:	22fe      	movs	r2, #254
  329b0e:	215b      	movs	r1, #91
  329b10:	469c      	mov	ip, r3
  329b12:	0592      	lsls	r2, r2, #22
  329b14:	2300      	movs	r3, #0
  329b16:	1c30      	adds	r0, r6, #0
  329b18:	47e0      	blx	ip
  329b1a:	4a8f      	ldr	r2, [pc, #572]	(329d58 <_ZN6Player7RespawnEv+0x2b0>)
  329b1c:	2301      	movs	r3, #1
  329b1e:	425b      	negs	r3, r3
  329b20:	50ab      	str	r3, [r5, r2]
  329b22:	f758 fc71 	bl	282408 <_ZN11Application11GetInstanceEv>
  329b26:	4b8d      	ldr	r3, [pc, #564]	(329d5c <_ZN6Player7RespawnEv+0x2b4>)
  329b28:	58c3      	ldr	r3, [r0, r3]
  329b2a:	9307      	str	r3, [sp, #28]
  329b2c:	23b1      	movs	r3, #177
  329b2e:	00db      	lsls	r3, r3, #3
  329b30:	50ec      	str	r4, [r5, r3]
  329b32:	4b8b      	ldr	r3, [pc, #556]	(329d60 <_ZN6Player7RespawnEv+0x2b8>)
  329b34:	5ceb      	ldrb	r3, [r5, r3]
  329b36:	2b00      	cmp	r3, #0
  329b38:	d000      	beq.n	329b3c <_ZN6Player7RespawnEv+0x94>
  329b3a:	e0e9      	b.n	329d10 <_ZN6Player7RespawnEv+0x268>
  329b3c:	22ea      	movs	r2, #234
  329b3e:	00d2      	lsls	r2, r2, #3
  329b40:	54ab      	strb	r3, [r5, r2]
  329b42:	2100      	movs	r1, #0
  329b44:	1c28      	adds	r0, r5, #0
  329b46:	2200      	movs	r2, #0
  329b48:	f7ff ff72 	bl	329a30 <_ZN6Player10_SetTargetEP11LevelObjectb>
  329b4c:	4b85      	ldr	r3, [pc, #532]	(329d64 <_ZN6Player7RespawnEv+0x2bc>)
  329b4e:	2200      	movs	r2, #0
  329b50:	54ea      	strb	r2, [r5, r3]
  329b52:	f75e fd63 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  329b56:	2100      	movs	r1, #0
  329b58:	f7a0 f9a0 	bl	2c9e9c <_ZN18WantedLevelManager16forceWantedLevelEi>
  329b5c:	686a      	ldr	r2, [r5, #4]
  329b5e:	2380      	movs	r3, #128
  329b60:	1c30      	adds	r0, r6, #0
  329b62:	58d3      	ldr	r3, [r2, r3]
  329b64:	4798      	blx	r3
  329b66:	4b80      	ldr	r3, [pc, #512]	(329d68 <_ZN6Player7RespawnEv+0x2c0>)
  329b68:	50e8      	str	r0, [r5, r3]
  329b6a:	1c30      	adds	r0, r6, #0
  329b6c:	f7eb fb5a 	bl	315224 <_ZN9Character15reparentToWorldEv>
  329b70:	4b7e      	ldr	r3, [pc, #504]	(329d6c <_ZN6Player7RespawnEv+0x2c4>)
  329b72:	58eb      	ldr	r3, [r5, r3]
  329b74:	2b00      	cmp	r3, #0
  329b76:	d100      	bne.n	329b7a <_ZN6Player7RespawnEv+0xd2>
  329b78:	e0ce      	b.n	329d18 <_ZN6Player7RespawnEv+0x270>
  329b7a:	9807      	ldr	r0, [sp, #28]
  329b7c:	2101      	movs	r1, #1
  329b7e:	f797 fbaf 	bl	2c12e0 <_ZN15CControlManager11exitVehicleEb>
  329b82:	4a7b      	ldr	r2, [pc, #492]	(329d70 <_ZN6Player7RespawnEv+0x2c8>)
  329b84:	58bb      	ldr	r3, [r7, r2]
  329b86:	9208      	str	r2, [sp, #32]
  329b88:	681a      	ldr	r2, [r3, #0]
  329b8a:	239c      	movs	r3, #156
  329b8c:	58d3      	ldr	r3, [r2, r3]
  329b8e:	2b00      	cmp	r3, #0
  329b90:	d000      	beq.n	329b94 <_ZN6Player7RespawnEv+0xec>
  329b92:	665e      	str	r6, [r3, #100]
  329b94:	4b75      	ldr	r3, [pc, #468]	(329d6c <_ZN6Player7RespawnEv+0x2c4>)
  329b96:	2100      	movs	r1, #0
  329b98:	58e8      	ldr	r0, [r5, r3]
  329b9a:	f01c fd7d 	bl	346698 <_ZN7Vehicle9setDriverEP9Character>
  329b9e:	682b      	ldr	r3, [r5, #0]
  329ba0:	1c28      	adds	r0, r5, #0
  329ba2:	2100      	movs	r1, #0
  329ba4:	6a5b      	ldr	r3, [r3, #36]
  329ba6:	4798      	blx	r3
  329ba8:	23e1      	movs	r3, #225
  329baa:	00db      	lsls	r3, r3, #3
  329bac:	2200      	movs	r2, #0
  329bae:	50ea      	str	r2, [r5, r3]
  329bb0:	2100      	movs	r1, #0
  329bb2:	1c28      	adds	r0, r5, #0
  329bb4:	f7fe fede 	bl	328974 <_ZN6Player15ResetPlayerTestEb>
  329bb8:	f7f7 f8e8 	bl	320d8c <_ZN10EnvZoneMgr3GetEv>
  329bbc:	f7f7 fa64 	bl	321088 <_ZN10EnvZoneMgr17StartAmbientSoundEv>
  329bc0:	f75b f9ec 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  329bc4:	f044 ff0e 	bl	36e9e4 <_ZN12SoundManager9stopRadioEv>
  329bc8:	4b6a      	ldr	r3, [pc, #424]	(329d74 <_ZN6Player7RespawnEv+0x2cc>)
  329bca:	2102      	movs	r1, #2
  329bcc:	58fb      	ldr	r3, [r7, r3]
  329bce:	6818      	ldr	r0, [r3, #0]
  329bd0:	f773 fea2 	bl	29d918 <_ZN17GameObjectManager13getObjectListEi>
  329bd4:	f773 fc7a 	bl	29d4cc <_ZNK14GameObjectList8GetFirstEv>
  329bd8:	1e04      	subs	r4, r0, #0
  329bda:	d020      	beq.n	329c1e <_ZN6Player7RespawnEv+0x176>
  329bdc:	69e3      	ldr	r3, [r4, #28]
  329bde:	2b00      	cmp	r3, #0
  329be0:	d01d      	beq.n	329c1e <_ZN6Player7RespawnEv+0x176>
  329be2:	4a65      	ldr	r2, [pc, #404]	(329d78 <_ZN6Player7RespawnEv+0x2d0>)
  329be4:	2300      	movs	r3, #0
  329be6:	4699      	mov	r9, r3
  329be8:	9205      	str	r2, [sp, #20]
  329bea:	ab0d      	add	r3, sp, #52
  329bec:	aa0a      	add	r2, sp, #40
  329bee:	9609      	str	r6, [sp, #36]
  329bf0:	4698      	mov	r8, r3
  329bf2:	4692      	mov	sl, r2
  329bf4:	464e      	mov	r6, r9
  329bf6:	e002      	b.n	329bfe <_ZN6Player7RespawnEv+0x156>
  329bf8:	69e3      	ldr	r3, [r4, #28]
  329bfa:	2b00      	cmp	r3, #0
  329bfc:	d007      	beq.n	329c0e <_ZN6Player7RespawnEv+0x166>
  329bfe:	1c20      	adds	r0, r4, #0
  329c00:	f778 f84e 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  329c04:	28b7      	cmp	r0, #183
  329c06:	d040      	beq.n	329c8a <_ZN6Player7RespawnEv+0x1e2>
  329c08:	68e4      	ldr	r4, [r4, #12]
  329c0a:	2c00      	cmp	r4, #0
  329c0c:	d1f4      	bne.n	329bf8 <_ZN6Player7RespawnEv+0x150>
  329c0e:	46b1      	mov	r9, r6
  329c10:	2e00      	cmp	r6, #0
  329c12:	d004      	beq.n	329c1e <_ZN6Player7RespawnEv+0x176>
  329c14:	682b      	ldr	r3, [r5, #0]
  329c16:	1c28      	adds	r0, r5, #0
  329c18:	4649      	mov	r1, r9
  329c1a:	6d1b      	ldr	r3, [r3, #80]
  329c1c:	4798      	blx	r3
  329c1e:	682b      	ldr	r3, [r5, #0]
  329c20:	1c28      	adds	r0, r5, #0
  329c22:	6c9b      	ldr	r3, [r3, #72]
  329c24:	4798      	blx	r3
  329c26:	f79b fcf3 	bl	2c5610 <_ZN6Weapon4showEv>
  329c2a:	9807      	ldr	r0, [sp, #28]
  329c2c:	f797 fa7c 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  329c30:	1c28      	adds	r0, r5, #0
  329c32:	f7fe fa35 	bl	3280a0 <_ZN6Player17clearPhotoTargetsEv>
  329c36:	4b51      	ldr	r3, [pc, #324]	(329d7c <_ZN6Player7RespawnEv+0x2d4>)
  329c38:	2201      	movs	r2, #1
  329c3a:	54ea      	strb	r2, [r5, r3]
  329c3c:	2399      	movs	r3, #153
  329c3e:	00db      	lsls	r3, r3, #3
  329c40:	58e8      	ldr	r0, [r5, r3]
  329c42:	2800      	cmp	r0, #0
  329c44:	d003      	beq.n	329c4e <_ZN6Player7RespawnEv+0x1a6>
  329c46:	6803      	ldr	r3, [r0, #0]
  329c48:	2100      	movs	r1, #0
  329c4a:	6c9b      	ldr	r3, [r3, #72]
  329c4c:	4798      	blx	r3
  329c4e:	9a08      	ldr	r2, [sp, #32]
  329c50:	58bb      	ldr	r3, [r7, r2]
  329c52:	681c      	ldr	r4, [r3, #0]
  329c54:	1c20      	adds	r0, r4, #0
  329c56:	f78b fded 	bl	2b5834 <_ZN11CHudManager14activateScreenEv>
  329c5a:	f027 f907 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  329c5e:	2100      	movs	r1, #0
  329c60:	f026 ffa8 	bl	350bb4 <_ZN13CameraManager14updateUpVectorEf>
  329c64:	1c20      	adds	r0, r4, #0
  329c66:	f78b fdcd 	bl	2b5804 <_ZNK11CHudManager12isInDriveHudEv>
  329c6a:	2800      	cmp	r0, #0
  329c6c:	d057      	beq.n	329d1e <_ZN6Player7RespawnEv+0x276>
  329c6e:	f758 fbcb 	bl	282408 <_ZN11Application11GetInstanceEv>
  329c72:	4b3a      	ldr	r3, [pc, #232]	(329d5c <_ZN6Player7RespawnEv+0x2b4>)
  329c74:	2100      	movs	r1, #0
  329c76:	58c0      	ldr	r0, [r0, r3]
  329c78:	f797 fb32 	bl	2c12e0 <_ZN15CControlManager11exitVehicleEb>
  329c7c:	b011      	add	sp, #68
  329c7e:	bc3c      	pop	{r2, r3, r4, r5}
  329c80:	4690      	mov	r8, r2
  329c82:	4699      	mov	r9, r3
  329c84:	46a2      	mov	sl, r4
  329c86:	46ab      	mov	fp, r5
  329c88:	bdf0      	pop	{r4, r5, r6, r7, pc}
  329c8a:	686b      	ldr	r3, [r5, #4]
  329c8c:	4640      	mov	r0, r8
  329c8e:	9909      	ldr	r1, [sp, #36]
  329c90:	6ddb      	ldr	r3, [r3, #92]
  329c92:	4798      	blx	r3
  329c94:	6823      	ldr	r3, [r4, #0]
  329c96:	4650      	mov	r0, sl
  329c98:	1c21      	adds	r1, r4, #0
  329c9a:	6ddb      	ldr	r3, [r3, #92]
  329c9c:	4798      	blx	r3
  329c9e:	4643      	mov	r3, r8
  329ca0:	4652      	mov	r2, sl
  329ca2:	6811      	ldr	r1, [r2, #0]
  329ca4:	6818      	ldr	r0, [r3, #0]
  329ca6:	f754 edfe 	blx	27e8a4 <_stack+0x1fe8a4>
  329caa:	4643      	mov	r3, r8
  329cac:	4652      	mov	r2, sl
  329cae:	4681      	mov	r9, r0
  329cb0:	6851      	ldr	r1, [r2, #4]
  329cb2:	6858      	ldr	r0, [r3, #4]
  329cb4:	f754 edf6 	blx	27e8a4 <_stack+0x1fe8a4>
  329cb8:	4643      	mov	r3, r8
  329cba:	4652      	mov	r2, sl
  329cbc:	6891      	ldr	r1, [r2, #8]
  329cbe:	4683      	mov	fp, r0
  329cc0:	6898      	ldr	r0, [r3, #8]
  329cc2:	f754 edf0 	blx	27e8a4 <_stack+0x1fe8a4>
  329cc6:	4649      	mov	r1, r9
  329cc8:	9006      	str	r0, [sp, #24]
  329cca:	4648      	mov	r0, r9
  329ccc:	f755 ea5e 	blx	27f18c <_stack+0x1ff18c>
  329cd0:	4659      	mov	r1, fp
  329cd2:	4681      	mov	r9, r0
  329cd4:	4658      	mov	r0, fp
  329cd6:	f755 ea5a 	blx	27f18c <_stack+0x1ff18c>
  329cda:	1c01      	adds	r1, r0, #0
  329cdc:	4648      	mov	r0, r9
  329cde:	f755 e97e 	blx	27efdc <_stack+0x1fefdc>
  329ce2:	4681      	mov	r9, r0
  329ce4:	9806      	ldr	r0, [sp, #24]
  329ce6:	1c01      	adds	r1, r0, #0
  329ce8:	f755 ea50 	blx	27f18c <_stack+0x1ff18c>
  329cec:	1c01      	adds	r1, r0, #0
  329cee:	4648      	mov	r0, r9
  329cf0:	f755 e974 	blx	27efdc <_stack+0x1fefdc>
  329cf4:	4681      	mov	r9, r0
  329cf6:	2e00      	cmp	r6, #0
  329cf8:	d006      	beq.n	329d08 <_ZN6Player7RespawnEv+0x260>
  329cfa:	9805      	ldr	r0, [sp, #20]
  329cfc:	4649      	mov	r1, r9
  329cfe:	f754 ed9c 	blx	27e838 <_stack+0x1fe838>
  329d02:	2800      	cmp	r0, #0
  329d04:	d100      	bne.n	329d08 <_ZN6Player7RespawnEv+0x260>
  329d06:	e77f      	b.n	329c08 <_ZN6Player7RespawnEv+0x160>
  329d08:	464a      	mov	r2, r9
  329d0a:	1c26      	adds	r6, r4, #0
  329d0c:	9205      	str	r2, [sp, #20]
  329d0e:	e77b      	b.n	329c08 <_ZN6Player7RespawnEv+0x160>
  329d10:	23ea      	movs	r3, #234
  329d12:	00db      	lsls	r3, r3, #3
  329d14:	54ec      	strb	r4, [r5, r3]
  329d16:	e714      	b.n	329b42 <_ZN6Player7RespawnEv+0x9a>
  329d18:	4b15      	ldr	r3, [pc, #84]	(329d70 <_ZN6Player7RespawnEv+0x2c8>)
  329d1a:	9308      	str	r3, [sp, #32]
  329d1c:	e750      	b.n	329bc0 <_ZN6Player7RespawnEv+0x118>
  329d1e:	1c20      	adds	r0, r4, #0
  329d20:	f78b fd76 	bl	2b5810 <_ZNK11CHudManager10isInFlyHudEv>
  329d24:	2800      	cmp	r0, #0
  329d26:	d1a2      	bne.n	329c6e <_ZN6Player7RespawnEv+0x1c6>
  329d28:	1c20      	adds	r0, r4, #0
  329d2a:	f78b fd77 	bl	2b581c <_ZNK11CHudManager13isInSniperHudEv>
  329d2e:	2800      	cmp	r0, #0
  329d30:	d008      	beq.n	329d44 <_ZN6Player7RespawnEv+0x29c>
  329d32:	f758 fb69 	bl	282408 <_ZN11Application11GetInstanceEv>
  329d36:	4b09      	ldr	r3, [pc, #36]	(329d5c <_ZN6Player7RespawnEv+0x2b4>)
  329d38:	2100      	movs	r1, #0
  329d3a:	2201      	movs	r2, #1
  329d3c:	58c0      	ldr	r0, [r0, r3]
  329d3e:	f797 fa99 	bl	2c1274 <_ZN15CControlManager11exitSnipingEbb>
  329d42:	e79b      	b.n	329c7c <_ZN6Player7RespawnEv+0x1d4>
  329d44:	1c20      	adds	r0, r4, #0
  329d46:	f78b fd6f 	bl	2b5828 <_ZNK11CHudManager13isInCameraHudEv>
  329d4a:	2800      	cmp	r0, #0
  329d4c:	d096      	beq.n	329c7c <_ZN6Player7RespawnEv+0x1d4>
  329d4e:	e7f0      	b.n	329d32 <_ZN6Player7RespawnEv+0x28a>
  329d50:	0034a0b4 	.word	0x0034a0b4
  329d54:	000020c8 	.word	0x000020c8
  329d58:	000006e4 	.word	0x000006e4
  329d5c:	000179e4 	.word	0x000179e4
  329d60:	00000749 	.word	0x00000749
  329d64:	000005aa 	.word	0x000005aa
  329d68:	0000057c 	.word	0x0000057c
  329d6c:	0000055c 	.word	0x0000055c
  329d70:	000034a4 	.word	0x000034a4
  329d74:	000021ac 	.word	0x000021ac
  329d78:	bf800000 	.word	0xbf800000
  329d7c:	00000481 	.word	0x00000481
