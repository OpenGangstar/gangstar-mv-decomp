/* _ZN9GSFailure6updateEP12StateMachine
 * GSFailure::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51543
 * Address: 0x00299a8d  Size: 0x37c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: GSFailure.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51543
 * Status: analysis listing
 */

00299a8c <_ZN9GSFailure6updateEP12StateMachine>:
  299a8c:	b5f0      	push	{r4, r5, r6, r7, lr}
  299a8e:	4657      	mov	r7, sl
  299a90:	464e      	mov	r6, r9
  299a92:	4645      	mov	r5, r8
  299a94:	b4e0      	push	{r5, r6, r7}
  299a96:	4dcd      	ldr	r5, [pc, #820]	(299dcc <_ZN9GSFailure6updateEP12StateMachine+0x340>)
  299a98:	1c04      	adds	r4, r0, #0
  299a9a:	68c0      	ldr	r0, [r0, #12]
  299a9c:	447d      	add	r5, pc
  299a9e:	b084      	sub	sp, #16
  299aa0:	1c0e      	adds	r6, r1, #0
  299aa2:	2800      	cmp	r0, #0
  299aa4:	d003      	beq.n	299aae <_ZN9GSFailure6updateEP12StateMachine+0x22>
  299aa6:	6802      	ldr	r2, [r0, #0]
  299aa8:	23d0      	movs	r3, #208
  299aaa:	58d3      	ldr	r3, [r2, r3]
  299aac:	4798      	blx	r3
  299aae:	68a0      	ldr	r0, [r4, #8]
  299ab0:	f7e5 eb4e 	blx	27f150 <_stack+0x1ff150>
  299ab4:	9002      	str	r0, [sp, #8]
  299ab6:	9103      	str	r1, [sp, #12]
  299ab8:	1c30      	adds	r0, r6, #0
  299aba:	f7f4 faeb 	bl	28e094 <_ZNK12StateMachine12getTimeStampEv>
  299abe:	1c02      	adds	r2, r0, #0
  299ac0:	1c0b      	adds	r3, r1, #0
  299ac2:	9802      	ldr	r0, [sp, #8]
  299ac4:	9903      	ldr	r1, [sp, #12]
  299ac6:	f7e4 efa8 	blx	27ea18 <_stack+0x1fea18>
  299aca:	f7e5 e9bc 	blx	27ee44 <_stack+0x1fee44>
  299ace:	60a0      	str	r0, [r4, #8]
  299ad0:	1c30      	adds	r0, r6, #0
  299ad2:	6867      	ldr	r7, [r4, #4]
  299ad4:	f7f4 fade 	bl	28e094 <_ZNK12StateMachine12getTimeStampEv>
  299ad8:	f7e5 e864 	blx	27eba4 <_stack+0x1feba4>
  299adc:	1c01      	adds	r1, r0, #0
  299ade:	1c38      	adds	r0, r7, #0
  299ae0:	f0c9 fb2e 	bl	363140 <_ZN10AnimObject10IsAnimOverEf>
  299ae4:	2800      	cmp	r0, #0
  299ae6:	d008      	beq.n	299afa <_ZN9GSFailure6updateEP12StateMachine+0x6e>
  299ae8:	68a3      	ldr	r3, [r4, #8]
  299aea:	2b00      	cmp	r3, #0
  299aec:	dd14      	ble.n	299b18 <_ZN9GSFailure6updateEP12StateMachine+0x8c>
  299aee:	b004      	add	sp, #16
  299af0:	bc1c      	pop	{r2, r3, r4}
  299af2:	4690      	mov	r8, r2
  299af4:	4699      	mov	r9, r3
  299af6:	46a2      	mov	sl, r4
  299af8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  299afa:	6867      	ldr	r7, [r4, #4]
  299afc:	1c30      	adds	r0, r6, #0
  299afe:	683b      	ldr	r3, [r7, #0]
  299b00:	681b      	ldr	r3, [r3, #0]
  299b02:	4698      	mov	r8, r3
  299b04:	f7f4 fac6 	bl	28e094 <_ZNK12StateMachine12getTimeStampEv>
  299b08:	f7e5 e99c 	blx	27ee44 <_stack+0x1fee44>
  299b0c:	1c01      	adds	r1, r0, #0
  299b0e:	1c38      	adds	r0, r7, #0
  299b10:	47c0      	blx	r8
  299b12:	68a3      	ldr	r3, [r4, #8]
  299b14:	2b00      	cmp	r3, #0
  299b16:	dcea      	bgt.n	299aee <_ZN9GSFailure6updateEP12StateMachine+0x62>
  299b18:	f0b7 f9a8 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  299b1c:	4fac      	ldr	r7, [pc, #688]	(299dd0 <_ZN9GSFailure6updateEP12StateMachine+0x344>)
  299b1e:	4682      	mov	sl, r0
  299b20:	59eb      	ldr	r3, [r5, r7]
  299b22:	681c      	ldr	r4, [r3, #0]
  299b24:	1c20      	adds	r0, r4, #0
  299b26:	f01b fe85 	bl	2b5834 <_ZN11CHudManager14activateScreenEv>
  299b2a:	f06f f92d 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  299b2e:	f06e f82b 	bl	307b88 <_ZN13ScriptManager16checkScreenPressEv>
  299b32:	2800      	cmp	r0, #0
  299b34:	d0db      	beq.n	299aee <_ZN9GSFailure6updateEP12StateMachine+0x62>
  299b36:	f7eb fa31 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  299b3a:	f0d4 fe31 	bl	36e7a0 <_ZN12SoundManager11endCutsceneEv>
  299b3e:	f034 f90b 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  299b42:	6842      	ldr	r2, [r0, #4]
  299b44:	2320      	movs	r3, #32
  299b46:	5cd3      	ldrb	r3, [r2, r3]
  299b48:	2b00      	cmp	r3, #0
  299b4a:	d072      	beq.n	299c32 <_ZN9GSFailure6updateEP12StateMachine+0x1a6>
  299b4c:	4aa1      	ldr	r2, [pc, #644]	(299dd4 <_ZN9GSFailure6updateEP12StateMachine+0x348>)
  299b4e:	4690      	mov	r8, r2
  299b50:	4643      	mov	r3, r8
  299b52:	58ee      	ldr	r6, [r5, r3]
  299b54:	6833      	ldr	r3, [r6, #0]
  299b56:	685a      	ldr	r2, [r3, #4]
  299b58:	1d18      	adds	r0, r3, #4
  299b5a:	2388      	movs	r3, #136
  299b5c:	58d3      	ldr	r3, [r2, r3]
  299b5e:	4798      	blx	r3
  299b60:	2800      	cmp	r0, #0
  299b62:	d144      	bne.n	299bee <_ZN9GSFailure6updateEP12StateMachine+0x162>
  299b64:	6830      	ldr	r0, [r6, #0]
  299b66:	23ea      	movs	r3, #234
  299b68:	00db      	lsls	r3, r3, #3
  299b6a:	5cc3      	ldrb	r3, [r0, r3]
  299b6c:	2b00      	cmp	r3, #0
  299b6e:	d048      	beq.n	299c02 <_ZN9GSFailure6updateEP12StateMachine+0x176>
  299b70:	4b99      	ldr	r3, [pc, #612]	(299dd8 <_ZN9GSFailure6updateEP12StateMachine+0x34c>)
  299b72:	58eb      	ldr	r3, [r5, r3]
  299b74:	6818      	ldr	r0, [r3, #0]
  299b76:	f033 fcb1 	bl	2cd4dc <_ZN18AchievementManager15recordNbArrestsEv>
  299b7a:	f034 f8ed 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  299b7e:	6842      	ldr	r2, [r0, #4]
  299b80:	2320      	movs	r3, #32
  299b82:	5cd3      	ldrb	r3, [r2, r3]
  299b84:	2b00      	cmp	r3, #0
  299b86:	d100      	bne.n	299b8a <_ZN9GSFailure6updateEP12StateMachine+0xfe>
  299b88:	e0d2      	b.n	299d30 <_ZN9GSFailure6updateEP12StateMachine+0x2a4>
  299b8a:	4642      	mov	r2, r8
  299b8c:	58ab      	ldr	r3, [r5, r2]
  299b8e:	681b      	ldr	r3, [r3, #0]
  299b90:	685a      	ldr	r2, [r3, #4]
  299b92:	1d18      	adds	r0, r3, #4
  299b94:	2388      	movs	r3, #136
  299b96:	58d3      	ldr	r3, [r2, r3]
  299b98:	4798      	blx	r3
  299b9a:	2800      	cmp	r0, #0
  299b9c:	d000      	beq.n	299ba0 <_ZN9GSFailure6updateEP12StateMachine+0x114>
  299b9e:	e096      	b.n	299cce <_ZN9GSFailure6updateEP12StateMachine+0x242>
  299ba0:	4643      	mov	r3, r8
  299ba2:	58ea      	ldr	r2, [r5, r3]
  299ba4:	6810      	ldr	r0, [r2, #0]
  299ba6:	1c01      	adds	r1, r0, #0
  299ba8:	1e4e      	subs	r6, r1, #1
  299baa:	41b1      	sbcs	r1, r6
  299bac:	4249      	negs	r1, r1
  299bae:	1d03      	adds	r3, r0, #4
  299bb0:	400b      	ands	r3, r1
  299bb2:	219c      	movs	r1, #156
  299bb4:	5861      	ldr	r1, [r4, r1]
  299bb6:	2900      	cmp	r1, #0
  299bb8:	d001      	beq.n	299bbe <_ZN9GSFailure6updateEP12StateMachine+0x132>
  299bba:	664b      	str	r3, [r1, #100]
  299bbc:	6810      	ldr	r0, [r2, #0]
  299bbe:	f08f ff73 	bl	329aa8 <_ZN6Player7RespawnEv>
  299bc2:	4b86      	ldr	r3, [pc, #536]	(299ddc <_ZN9GSFailure6updateEP12StateMachine+0x350>)
  299bc4:	2100      	movs	r1, #0
  299bc6:	2680      	movs	r6, #128
  299bc8:	58eb      	ldr	r3, [r5, r3]
  299bca:	681f      	ldr	r7, [r3, #0]
  299bcc:	1c38      	adds	r0, r7, #0
  299bce:	f003 ff47 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  299bd2:	1c01      	adds	r1, r0, #0
  299bd4:	2800      	cmp	r0, #0
  299bd6:	d102      	bne.n	299bde <_ZN9GSFailure6updateEP12StateMachine+0x152>
  299bd8:	e010      	b.n	299bfc <_ZN9GSFailure6updateEP12StateMachine+0x170>
  299bda:	1e21      	subs	r1, r4, #0
  299bdc:	d00e      	beq.n	299bfc <_ZN9GSFailure6updateEP12StateMachine+0x170>
  299bde:	888b      	ldrh	r3, [r1, #4]
  299be0:	68cc      	ldr	r4, [r1, #12]
  299be2:	4233      	tst	r3, r6
  299be4:	d0f9      	beq.n	299bda <_ZN9GSFailure6updateEP12StateMachine+0x14e>
  299be6:	1c38      	adds	r0, r7, #0
  299be8:	f003 fec8 	bl	29d97c <_ZN17GameObjectManager7despawnEP11LevelObject>
  299bec:	e7f5      	b.n	299bda <_ZN9GSFailure6updateEP12StateMachine+0x14e>
  299bee:	6832      	ldr	r2, [r6, #0]
  299bf0:	23ea      	movs	r3, #234
  299bf2:	00db      	lsls	r3, r3, #3
  299bf4:	5cd3      	ldrb	r3, [r2, r3]
  299bf6:	2b00      	cmp	r3, #0
  299bf8:	d0c7      	beq.n	299b8a <_ZN9GSFailure6updateEP12StateMachine+0xfe>
  299bfa:	e7b9      	b.n	299b70 <_ZN9GSFailure6updateEP12StateMachine+0xe4>
  299bfc:	4642      	mov	r2, r8
  299bfe:	58ab      	ldr	r3, [r5, r2]
  299c00:	6818      	ldr	r0, [r3, #0]
  299c02:	3004      	adds	r0, #4
  299c04:	f7f4 fda4 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  299c08:	2800      	cmp	r0, #0
  299c0a:	d13f      	bne.n	299c8c <_ZN9GSFailure6updateEP12StateMachine+0x200>
  299c0c:	4642      	mov	r2, r8
  299c0e:	58ab      	ldr	r3, [r5, r2]
  299c10:	681b      	ldr	r3, [r3, #0]
  299c12:	9000      	str	r0, [sp, #0]
  299c14:	4650      	mov	r0, sl
  299c16:	1d1a      	adds	r2, r3, #4
  299c18:	1e59      	subs	r1, r3, #1
  299c1a:	418b      	sbcs	r3, r1
  299c1c:	425b      	negs	r3, r3
  299c1e:	401a      	ands	r2, r3
  299c20:	2100      	movs	r1, #0
  299c22:	2300      	movs	r3, #0
  299c24:	f0b6 fec0 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  299c28:	f7eb f9d6 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  299c2c:	f7f4 fb22 	bl	28e274 <_ZN12StateMachine8popStateEv>
  299c30:	e75d      	b.n	299aee <_ZN9GSFailure6updateEP12StateMachine+0x62>
  299c32:	f06f f8a9 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  299c36:	4b67      	ldr	r3, [pc, #412]	(299dd4 <_ZN9GSFailure6updateEP12StateMachine+0x348>)
  299c38:	2100      	movs	r1, #0
  299c3a:	58ee      	ldr	r6, [r5, r3]
  299c3c:	4698      	mov	r8, r3
  299c3e:	4b68      	ldr	r3, [pc, #416]	(299de0 <_ZN9GSFailure6updateEP12StateMachine+0x354>)
  299c40:	6832      	ldr	r2, [r6, #0]
  299c42:	58d2      	ldr	r2, [r2, r3]
  299c44:	2382      	movs	r3, #130
  299c46:	f06d ff57 	bl	307af8 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  299c4a:	4b66      	ldr	r3, [pc, #408]	(299de4 <_ZN9GSFailure6updateEP12StateMachine+0x358>)
  299c4c:	58eb      	ldr	r3, [r5, r3]
  299c4e:	4699      	mov	r9, r3
  299c50:	781b      	ldrb	r3, [r3, #0]
  299c52:	2b00      	cmp	r3, #0
  299c54:	d055      	beq.n	299d02 <_ZN9GSFailure6updateEP12StateMachine+0x276>
  299c56:	4b64      	ldr	r3, [pc, #400]	(299de8 <_ZN9GSFailure6updateEP12StateMachine+0x35c>)
  299c58:	58ee      	ldr	r6, [r5, r3]
  299c5a:	7833      	ldrb	r3, [r6, #0]
  299c5c:	2b00      	cmp	r3, #0
  299c5e:	d12c      	bne.n	299cba <_ZN9GSFailure6updateEP12StateMachine+0x22e>
  299c60:	4642      	mov	r2, r8
  299c62:	58ab      	ldr	r3, [r5, r2]
  299c64:	681a      	ldr	r2, [r3, #0]
  299c66:	23ea      	movs	r3, #234
  299c68:	00db      	lsls	r3, r3, #3
  299c6a:	5cd3      	ldrb	r3, [r2, r3]
  299c6c:	2b00      	cmp	r3, #0
  299c6e:	d024      	beq.n	299cba <_ZN9GSFailure6updateEP12StateMachine+0x22e>
  299c70:	f06f f88a 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  299c74:	216e      	movs	r1, #110
  299c76:	2200      	movs	r2, #0
  299c78:	f06d f854 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  299c7c:	2201      	movs	r2, #1
  299c7e:	2102      	movs	r1, #2
  299c80:	4252      	negs	r2, r2
  299c82:	f04d ff3d 	bl	2e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  299c86:	2301      	movs	r3, #1
  299c88:	7033      	strb	r3, [r6, #0]
  299c8a:	e761      	b.n	299b50 <_ZN9GSFailure6updateEP12StateMachine+0xc4>
  299c8c:	4643      	mov	r3, r8
  299c8e:	58ec      	ldr	r4, [r5, r3]
  299c90:	6820      	ldr	r0, [r4, #0]
  299c92:	6803      	ldr	r3, [r0, #0]
  299c94:	6c5b      	ldr	r3, [r3, #68]
  299c96:	4798      	blx	r3
  299c98:	f004 fc28 	bl	29e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>
  299c9c:	1e05      	subs	r5, r0, #0
  299c9e:	d024      	beq.n	299cea <_ZN9GSFailure6updateEP12StateMachine+0x25e>
  299ca0:	6820      	ldr	r0, [r4, #0]
  299ca2:	6803      	ldr	r3, [r0, #0]
  299ca4:	6c5b      	ldr	r3, [r3, #68]
  299ca6:	4798      	blx	r3
  299ca8:	2300      	movs	r3, #0
  299caa:	1c02      	adds	r2, r0, #0
  299cac:	9300      	str	r3, [sp, #0]
  299cae:	4650      	mov	r0, sl
  299cb0:	2102      	movs	r1, #2
  299cb2:	2300      	movs	r3, #0
  299cb4:	f0b6 fe78 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  299cb8:	e7b6      	b.n	299c28 <_ZN9GSFailure6updateEP12StateMachine+0x19c>
  299cba:	4b4c      	ldr	r3, [pc, #304]	(299dec <_ZN9GSFailure6updateEP12StateMachine+0x360>)
  299cbc:	58ee      	ldr	r6, [r5, r3]
  299cbe:	7833      	ldrb	r3, [r6, #0]
  299cc0:	2b00      	cmp	r3, #0
  299cc2:	d000      	beq.n	299cc6 <_ZN9GSFailure6updateEP12StateMachine+0x23a>
  299cc4:	e744      	b.n	299b50 <_ZN9GSFailure6updateEP12StateMachine+0xc4>
  299cc6:	f06f f85f 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  299cca:	2170      	movs	r1, #112
  299ccc:	e7d3      	b.n	299c76 <_ZN9GSFailure6updateEP12StateMachine+0x1ea>
  299cce:	f034 f843 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  299cd2:	6842      	ldr	r2, [r0, #4]
  299cd4:	2320      	movs	r3, #32
  299cd6:	5cd3      	ldrb	r3, [r2, r3]
  299cd8:	2b00      	cmp	r3, #0
  299cda:	d000      	beq.n	299cde <_ZN9GSFailure6updateEP12StateMachine+0x252>
  299cdc:	e760      	b.n	299ba0 <_ZN9GSFailure6updateEP12StateMachine+0x114>
  299cde:	4b44      	ldr	r3, [pc, #272]	(299df0 <_ZN9GSFailure6updateEP12StateMachine+0x364>)
  299ce0:	58ea      	ldr	r2, [r5, r3]
  299ce2:	23fa      	movs	r3, #250
  299ce4:	00db      	lsls	r3, r3, #3
  299ce6:	6013      	str	r3, [r2, #0]
  299ce8:	e75a      	b.n	299ba0 <_ZN9GSFailure6updateEP12StateMachine+0x114>
  299cea:	6820      	ldr	r0, [r4, #0]
  299cec:	6803      	ldr	r3, [r0, #0]
  299cee:	6c5b      	ldr	r3, [r3, #68]
  299cf0:	4798      	blx	r3
  299cf2:	2101      	movs	r1, #1
  299cf4:	1c02      	adds	r2, r0, #0
  299cf6:	2300      	movs	r3, #0
  299cf8:	4650      	mov	r0, sl
  299cfa:	9500      	str	r5, [sp, #0]
  299cfc:	f0b6 fe54 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  299d00:	e792      	b.n	299c28 <_ZN9GSFailure6updateEP12StateMachine+0x19c>
  299d02:	6833      	ldr	r3, [r6, #0]
  299d04:	685a      	ldr	r2, [r3, #4]
  299d06:	1d18      	adds	r0, r3, #4
  299d08:	2388      	movs	r3, #136
  299d0a:	58d3      	ldr	r3, [r2, r3]
  299d0c:	4798      	blx	r3
  299d0e:	2800      	cmp	r0, #0
  299d10:	d0a1      	beq.n	299c56 <_ZN9GSFailure6updateEP12StateMachine+0x1ca>
  299d12:	f06f f839 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  299d16:	216f      	movs	r1, #111
  299d18:	2200      	movs	r2, #0
  299d1a:	f06d f803 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  299d1e:	2201      	movs	r2, #1
  299d20:	4252      	negs	r2, r2
  299d22:	2102      	movs	r1, #2
  299d24:	f04d feec 	bl	2e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  299d28:	2301      	movs	r3, #1
  299d2a:	464a      	mov	r2, r9
  299d2c:	7013      	strb	r3, [r2, #0]
  299d2e:	e70f      	b.n	299b50 <_ZN9GSFailure6updateEP12StateMachine+0xc4>
  299d30:	4b30      	ldr	r3, [pc, #192]	(299df4 <_ZN9GSFailure6updateEP12StateMachine+0x368>)
  299d32:	22fa      	movs	r2, #250
  299d34:	00d2      	lsls	r2, r2, #3
  299d36:	58eb      	ldr	r3, [r5, r3]
  299d38:	4691      	mov	r9, r2
  299d3a:	601a      	str	r2, [r3, #0]
  299d3c:	4b2e      	ldr	r3, [pc, #184]	(299df8 <_ZN9GSFailure6updateEP12StateMachine+0x36c>)
  299d3e:	58eb      	ldr	r3, [r5, r3]
  299d40:	681b      	ldr	r3, [r3, #0]
  299d42:	9302      	str	r3, [sp, #8]
  299d44:	4643      	mov	r3, r8
  299d46:	58ee      	ldr	r6, [r5, r3]
  299d48:	2390      	movs	r3, #144
  299d4a:	6830      	ldr	r0, [r6, #0]
  299d4c:	6802      	ldr	r2, [r0, #0]
  299d4e:	58d3      	ldr	r3, [r2, r3]
  299d50:	4798      	blx	r3
  299d52:	1c01      	adds	r1, r0, #0
  299d54:	9802      	ldr	r0, [sp, #8]
  299d56:	f02d fe69 	bl	2c7a2c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos>
  299d5a:	2800      	cmp	r0, #0
  299d5c:	dd0f      	ble.n	299d7e <_ZN9GSFailure6updateEP12StateMachine+0x2f2>
  299d5e:	4b27      	ldr	r3, [pc, #156]	(299dfc <_ZN9GSFailure6updateEP12StateMachine+0x370>)
  299d60:	6832      	ldr	r2, [r6, #0]
  299d62:	58eb      	ldr	r3, [r5, r3]
  299d64:	681b      	ldr	r3, [r3, #0]
  299d66:	18c0      	adds	r0, r0, r3
  299d68:	4b25      	ldr	r3, [pc, #148]	(299e00 <_ZN9GSFailure6updateEP12StateMachine+0x374>)
  299d6a:	58d3      	ldr	r3, [r2, r3]
  299d6c:	4298      	cmp	r0, r3
  299d6e:	dc07      	bgt.n	299d80 <_ZN9GSFailure6updateEP12StateMachine+0x2f4>
  299d70:	f033 fff2 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  299d74:	4b23      	ldr	r3, [pc, #140]	(299e04 <_ZN9GSFailure6updateEP12StateMachine+0x378>)
  299d76:	464a      	mov	r2, r9
  299d78:	58eb      	ldr	r3, [r5, r3]
  299d7a:	601a      	str	r2, [r3, #0]
  299d7c:	e705      	b.n	299b8a <_ZN9GSFailure6updateEP12StateMachine+0xfe>
  299d7e:	6832      	ldr	r2, [r6, #0]
  299d80:	6813      	ldr	r3, [r2, #0]
  299d82:	2690      	movs	r6, #144
  299d84:	1c10      	adds	r0, r2, #0
  299d86:	599b      	ldr	r3, [r3, r6]
  299d88:	4798      	blx	r3
  299d8a:	1c01      	adds	r1, r0, #0
  299d8c:	9802      	ldr	r0, [sp, #8]
  299d8e:	f02e f96b 	bl	2c8068 <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos>
  299d92:	4643      	mov	r3, r8
  299d94:	58ec      	ldr	r4, [r5, r3]
  299d96:	6820      	ldr	r0, [r4, #0]
  299d98:	6803      	ldr	r3, [r0, #0]
  299d9a:	599b      	ldr	r3, [r3, r6]
  299d9c:	4798      	blx	r3
  299d9e:	2101      	movs	r1, #1
  299da0:	1c02      	adds	r2, r0, #0
  299da2:	2301      	movs	r3, #1
  299da4:	9802      	ldr	r0, [sp, #8]
  299da6:	f02e f8cf 	bl	2c7f48 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb>
  299daa:	6820      	ldr	r0, [r4, #0]
  299dac:	2101      	movs	r1, #1
  299dae:	6803      	ldr	r3, [r0, #0]
  299db0:	6f5b      	ldr	r3, [r3, #116]
  299db2:	4798      	blx	r3
  299db4:	6820      	ldr	r0, [r4, #0]
  299db6:	23b0      	movs	r3, #176
  299db8:	00db      	lsls	r3, r3, #3
  299dba:	2200      	movs	r2, #0
  299dbc:	50c2      	str	r2, [r0, r3]
  299dbe:	2100      	movs	r1, #0
  299dc0:	f08e fa64 	bl	32828c <_ZN6Player8addArmorEi>
  299dc4:	59eb      	ldr	r3, [r5, r7]
  299dc6:	681c      	ldr	r4, [r3, #0]
  299dc8:	e6df      	b.n	299b8a <_ZN9GSFailure6updateEP12StateMachine+0xfe>
  299dca:	46c0      	nop			(mov r8, r8)
  299dcc:	003da0e8 	.word	0x003da0e8
  299dd0:	000034a4 	.word	0x000034a4
  299dd4:	00002844 	.word	0x00002844
  299dd8:	00000950 	.word	0x00000950
  299ddc:	000021ac 	.word	0x000021ac
  299de0:	00000754 	.word	0x00000754
  299de4:	0000358c 	.word	0x0000358c
  299de8:	00003650 	.word	0x00003650
  299dec:	00003064 	.word	0x00003064
  299df0:	000015a0 	.word	0x000015a0
  299df4:	000008e0 	.word	0x000008e0
  299df8:	00001224 	.word	0x00001224
  299dfc:	000033dc 	.word	0x000033dc
  299e00:	0000074c 	.word	0x0000074c
  299e04:	00001d40 	.word	0x00001d40
