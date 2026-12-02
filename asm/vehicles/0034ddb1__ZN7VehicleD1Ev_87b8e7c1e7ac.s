/* _ZN7VehicleD1Ev
 * Vehicle::~Vehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67881
 * Address: 0x0034ddb1  Size: 0x298
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67881
 * Status: analysis listing
 */

0034ddb0 <_ZN7VehicleD1Ev>:
  34ddb0:	b5f0      	push	{r4, r5, r6, r7, lr}
  34ddb2:	4647      	mov	r7, r8
  34ddb4:	b480      	push	{r7}
  34ddb6:	4d99      	ldr	r5, [pc, #612]	(34e01c <_ZN7VehicleD1Ev+0x26c>)
  34ddb8:	4b99      	ldr	r3, [pc, #612]	(34e020 <_ZN7VehicleD1Ev+0x270>)
  34ddba:	4f9a      	ldr	r7, [pc, #616]	(34e024 <_ZN7VehicleD1Ev+0x274>)
  34ddbc:	447d      	add	r5, pc
  34ddbe:	58eb      	ldr	r3, [r5, r3]
  34ddc0:	1c04      	adds	r4, r0, #0
  34ddc2:	2101      	movs	r1, #1
  34ddc4:	1c1a      	adds	r2, r3, #0
  34ddc6:	33a5      	adds	r3, #165
  34ddc8:	33ff      	adds	r3, #255
  34ddca:	3208      	adds	r2, #8
  34ddcc:	62c3      	str	r3, [r0, #44]
  34ddce:	6002      	str	r2, [r0, #0]
  34ddd0:	b084      	sub	sp, #16
  34ddd2:	f7fe f93d 	bl	34c050 <_ZN7Vehicle14_cleanupSoundsEb>
  34ddd6:	1c20      	adds	r0, r4, #0
  34ddd8:	f7fe fa4e 	bl	34c278 <_ZN7Vehicle9stopSirenEv>
  34dddc:	59ee      	ldr	r6, [r5, r7]
  34ddde:	23c0      	movs	r3, #192
  34dde0:	005b      	lsls	r3, r3, #1
  34dde2:	6831      	ldr	r1, [r6, #0]
  34dde4:	58e3      	ldr	r3, [r4, r3]
  34dde6:	4688      	mov	r8, r1
  34dde8:	1c08      	adds	r0, r1, #0
  34ddea:	03da      	lsls	r2, r3, #15
  34ddec:	d500      	bpl.n	34ddf0 <_ZN7VehicleD1Ev+0x40>
  34ddee:	e0d9      	b.n	34dfa4 <_ZN7VehicleD1Ev+0x1f4>
  34ddf0:	2800      	cmp	r0, #0
  34ddf2:	d00d      	beq.n	34de10 <_ZN7VehicleD1Ev+0x60>
  34ddf4:	6803      	ldr	r3, [r0, #0]
  34ddf6:	6c5b      	ldr	r3, [r3, #68]
  34ddf8:	4798      	blx	r3
  34ddfa:	4284      	cmp	r4, r0
  34ddfc:	d100      	bne.n	34de00 <_ZN7VehicleD1Ev+0x50>
  34ddfe:	e0ef      	b.n	34dfe0 <_ZN7VehicleD1Ev+0x230>
  34de00:	59eb      	ldr	r3, [r5, r7]
  34de02:	681a      	ldr	r2, [r3, #0]
  34de04:	23e2      	movs	r3, #226
  34de06:	00db      	lsls	r3, r3, #3
  34de08:	58d3      	ldr	r3, [r2, r3]
  34de0a:	429c      	cmp	r4, r3
  34de0c:	d100      	bne.n	34de10 <_ZN7VehicleD1Ev+0x60>
  34de0e:	e0fa      	b.n	34e006 <_ZN7VehicleD1Ev+0x256>
  34de10:	2794      	movs	r7, #148
  34de12:	00bf      	lsls	r7, r7, #2
  34de14:	59e3      	ldr	r3, [r4, r7]
  34de16:	2b00      	cmp	r3, #0
  34de18:	d01c      	beq.n	34de54 <_ZN7VehicleD1Ev+0xa4>
  34de1a:	1c20      	adds	r0, r4, #0
  34de1c:	f7f7 fe4e 	bl	345abc <_ZN7Vehicle13DestroyWheelsEv>
  34de20:	59e1      	ldr	r1, [r4, r7]
  34de22:	2390      	movs	r3, #144
  34de24:	4698      	mov	r8, r3
  34de26:	58ce      	ldr	r6, [r1, r3]
  34de28:	2e00      	cmp	r6, #0
  34de2a:	d00a      	beq.n	34de42 <_ZN7VehicleD1Ev+0x92>
  34de2c:	1c30      	adds	r0, r6, #0
  34de2e:	f740 fcb1 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  34de32:	1c30      	adds	r0, r6, #0
  34de34:	f741 fbc0 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  34de38:	59e3      	ldr	r3, [r4, r7]
  34de3a:	4641      	mov	r1, r8
  34de3c:	2200      	movs	r2, #0
  34de3e:	505a      	str	r2, [r3, r1]
  34de40:	59e1      	ldr	r1, [r4, r7]
  34de42:	4b79      	ldr	r3, [pc, #484]	(34e028 <_ZN7VehicleD1Ev+0x278>)
  34de44:	58eb      	ldr	r3, [r5, r3]
  34de46:	6818      	ldr	r0, [r3, #0]
  34de48:	f21e fe8a 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  34de4c:	2394      	movs	r3, #148
  34de4e:	009b      	lsls	r3, r3, #2
  34de50:	2200      	movs	r2, #0
  34de52:	50e2      	str	r2, [r4, r3]
  34de54:	69a6      	ldr	r6, [r4, #24]
  34de56:	2e00      	cmp	r6, #0
  34de58:	d005      	beq.n	34de66 <_ZN7VehicleD1Ev+0xb6>
  34de5a:	1c30      	adds	r0, r6, #0
  34de5c:	f75e fa4e 	bl	2ac2fc <_ZN16PhysicAttributesD1Ev>
  34de60:	1c30      	adds	r0, r6, #0
  34de62:	f733 fadf 	bl	281424 <_ZdlPv>
  34de66:	2300      	movs	r3, #0
  34de68:	61a3      	str	r3, [r4, #24]
  34de6a:	4b70      	ldr	r3, [pc, #448]	(34e02c <_ZN7VehicleD1Ev+0x27c>)
  34de6c:	a901      	add	r1, sp, #4
  34de6e:	608c      	str	r4, [r1, #8]
  34de70:	58eb      	ldr	r3, [r5, r3]
  34de72:	6818      	ldr	r0, [r3, #0]
  34de74:	2315      	movs	r3, #21
  34de76:	604b      	str	r3, [r1, #4]
  34de78:	4b6d      	ldr	r3, [pc, #436]	(34e030 <_ZN7VehicleD1Ev+0x280>)
  34de7a:	58eb      	ldr	r3, [r5, r3]
  34de7c:	3308      	adds	r3, #8
  34de7e:	9301      	str	r3, [sp, #4]
  34de80:	f023 f8bc 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  34de84:	4b6b      	ldr	r3, [pc, #428]	(34e034 <_ZN7VehicleD1Ev+0x284>)
  34de86:	58eb      	ldr	r3, [r5, r3]
  34de88:	3308      	adds	r3, #8
  34de8a:	9301      	str	r3, [sp, #4]
  34de8c:	23e8      	movs	r3, #232
  34de8e:	005b      	lsls	r3, r3, #1
  34de90:	58e6      	ldr	r6, [r4, r3]
  34de92:	2e00      	cmp	r6, #0
  34de94:	d005      	beq.n	34dea2 <_ZN7VehicleD1Ev+0xf2>
  34de96:	1c30      	adds	r0, r6, #0
  34de98:	f01d fdb6 	bl	36ba08 <_ZN9CarSoundsD1Ev>
  34de9c:	1c30      	adds	r0, r6, #0
  34de9e:	f733 fac1 	bl	281424 <_ZdlPv>
  34dea2:	23ea      	movs	r3, #234
  34dea4:	005b      	lsls	r3, r3, #1
  34dea6:	58e6      	ldr	r6, [r4, r3]
  34dea8:	2e00      	cmp	r6, #0
  34deaa:	d005      	beq.n	34deb8 <_ZN7VehicleD1Ev+0x108>
  34deac:	1c30      	adds	r0, r6, #0
  34deae:	f01c f981 	bl	36a1b4 <_ZN18CarSoundParametersD1Ev>
  34deb2:	1c30      	adds	r0, r6, #0
  34deb4:	f733 fab6 	bl	281424 <_ZdlPv>
  34deb8:	23a5      	movs	r3, #165
  34deba:	009b      	lsls	r3, r3, #2
  34debc:	58e0      	ldr	r0, [r4, r3]
  34debe:	2800      	cmp	r0, #0
  34dec0:	d001      	beq.n	34dec6 <_ZN7VehicleD1Ev+0x116>
  34dec2:	f733 faa9 	bl	281418 <_ZdaPv>
  34dec6:	23a5      	movs	r3, #165
  34dec8:	009b      	lsls	r3, r3, #2
  34deca:	2200      	movs	r2, #0
  34decc:	50e2      	str	r2, [r4, r3]
  34dece:	23a6      	movs	r3, #166
  34ded0:	009b      	lsls	r3, r3, #2
  34ded2:	58e0      	ldr	r0, [r4, r3]
  34ded4:	2800      	cmp	r0, #0
  34ded6:	d001      	beq.n	34dedc <_ZN7VehicleD1Ev+0x12c>
  34ded8:	f733 fa9e 	bl	281418 <_ZdaPv>
  34dedc:	23a6      	movs	r3, #166
  34dede:	009b      	lsls	r3, r3, #2
  34dee0:	2200      	movs	r2, #0
  34dee2:	50e2      	str	r2, [r4, r3]
  34dee4:	23f1      	movs	r3, #241
  34dee6:	009b      	lsls	r3, r3, #2
  34dee8:	58e3      	ldr	r3, [r4, r3]
  34deea:	2b00      	cmp	r3, #0
  34deec:	d005      	beq.n	34defa <_ZN7VehicleD1Ev+0x14a>
  34deee:	681a      	ldr	r2, [r3, #0]
  34def0:	3a0c      	subs	r2, #12
  34def2:	6810      	ldr	r0, [r2, #0]
  34def4:	1818      	adds	r0, r3, r0
  34def6:	f734 f8f9 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34defa:	4b4f      	ldr	r3, [pc, #316]	(34e038 <_ZN7VehicleD1Ev+0x288>)
  34defc:	58ea      	ldr	r2, [r5, r3]
  34defe:	2324      	movs	r3, #36
  34df00:	5ce3      	ldrb	r3, [r4, r3]
  34df02:	5cd3      	ldrb	r3, [r2, r3]
  34df04:	2bff      	cmp	r3, #255
  34df06:	d059      	beq.n	34dfbc <_ZN7VehicleD1Ev+0x20c>
  34df08:	2384      	movs	r3, #132
  34df0a:	58e3      	ldr	r3, [r4, r3]
  34df0c:	2b00      	cmp	r3, #0
  34df0e:	dd08      	ble.n	34df22 <_ZN7VehicleD1Ev+0x172>
  34df10:	2388      	movs	r3, #136
  34df12:	58e0      	ldr	r0, [r4, r3]
  34df14:	2800      	cmp	r0, #0
  34df16:	d001      	beq.n	34df1c <_ZN7VehicleD1Ev+0x16c>
  34df18:	f733 fa7e 	bl	281418 <_ZdaPv>
  34df1c:	2200      	movs	r2, #0
  34df1e:	2388      	movs	r3, #136
  34df20:	50e2      	str	r2, [r4, r3]
  34df22:	23ce      	movs	r3, #206
  34df24:	009b      	lsls	r3, r3, #2
  34df26:	58e2      	ldr	r2, [r4, r3]
  34df28:	23cf      	movs	r3, #207
  34df2a:	009b      	lsls	r3, r3, #2
  34df2c:	58e1      	ldr	r1, [r4, r3]
  34df2e:	428a      	cmp	r2, r1
  34df30:	d000      	beq.n	34df34 <_ZN7VehicleD1Ev+0x184>
  34df32:	50e2      	str	r2, [r4, r3]
  34df34:	4a41      	ldr	r2, [pc, #260]	(34e03c <_ZN7VehicleD1Ev+0x28c>)
  34df36:	2382      	movs	r3, #130
  34df38:	00db      	lsls	r3, r3, #3
  34df3a:	58e3      	ldr	r3, [r4, r3]
  34df3c:	58a1      	ldr	r1, [r4, r2]
  34df3e:	428b      	cmp	r3, r1
  34df40:	d001      	beq.n	34df46 <_ZN7VehicleD1Ev+0x196>
  34df42:	50a3      	str	r3, [r4, r2]
  34df44:	1c19      	adds	r1, r3, #0
  34df46:	2900      	cmp	r1, #0
  34df48:	d009      	beq.n	34df5e <_ZN7VehicleD1Ev+0x1ae>
  34df4a:	2383      	movs	r3, #131
  34df4c:	2283      	movs	r2, #131
  34df4e:	00d2      	lsls	r2, r2, #3
  34df50:	00db      	lsls	r3, r3, #3
  34df52:	18a0      	adds	r0, r4, r2
  34df54:	58e2      	ldr	r2, [r4, r3]
  34df56:	1a52      	subs	r2, r2, r1
  34df58:	1092      	asrs	r2, r2, #2
  34df5a:	f7fa fcf7 	bl	34894c <_ZNSaIP9CharacterE10deallocateEPS0_j>
  34df5e:	23d2      	movs	r3, #210
  34df60:	009b      	lsls	r3, r3, #2
  34df62:	18e0      	adds	r0, r4, r3
  34df64:	f75a fe2c 	bl	2a8bc0 <_ZN13CollisionMeshD1Ev>
  34df68:	23ce      	movs	r3, #206
  34df6a:	009b      	lsls	r3, r3, #2
  34df6c:	58e0      	ldr	r0, [r4, r3]
  34df6e:	2800      	cmp	r0, #0
  34df70:	d002      	beq.n	34df78 <_ZN7VehicleD1Ev+0x1c8>
  34df72:	2100      	movs	r1, #0
  34df74:	f733 fa20 	bl	2813b8 <_Z10CustomFreePvi>
  34df78:	23e0      	movs	r3, #224
  34df7a:	005b      	lsls	r3, r3, #1
  34df7c:	58e0      	ldr	r0, [r4, r3]
  34df7e:	2800      	cmp	r0, #0
  34df80:	d001      	beq.n	34df86 <_ZN7VehicleD1Ev+0x1d6>
  34df82:	f734 f8b3 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34df86:	23de      	movs	r3, #222
  34df88:	005b      	lsls	r3, r3, #1
  34df8a:	58e0      	ldr	r0, [r4, r3]
  34df8c:	2800      	cmp	r0, #0
  34df8e:	d001      	beq.n	34df94 <_ZN7VehicleD1Ev+0x1e4>
  34df90:	f734 f8ac 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34df94:	1c20      	adds	r0, r4, #0
  34df96:	f754 f9c5 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  34df9a:	b004      	add	sp, #16
  34df9c:	1c20      	adds	r0, r4, #0
  34df9e:	bc04      	pop	{r2}
  34dfa0:	4690      	mov	r8, r2
  34dfa2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34dfa4:	2101      	movs	r1, #1
  34dfa6:	1c20      	adds	r0, r4, #0
  34dfa8:	4249      	negs	r1, r1
  34dfaa:	f753 fe91 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  34dfae:	1c20      	adds	r0, r4, #0
  34dfb0:	2100      	movs	r1, #0
  34dfb2:	2201      	movs	r2, #1
  34dfb4:	f768 fcc2 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  34dfb8:	6830      	ldr	r0, [r6, #0]
  34dfba:	e719      	b.n	34ddf0 <_ZN7VehicleD1Ev+0x40>
  34dfbc:	259c      	movs	r5, #156
  34dfbe:	00ad      	lsls	r5, r5, #2
  34dfc0:	5963      	ldr	r3, [r4, r5]
  34dfc2:	2b00      	cmp	r3, #0
  34dfc4:	d0a0      	beq.n	34df08 <_ZN7VehicleD1Ev+0x158>
  34dfc6:	f734 fa1f 	bl	282408 <_ZN11Application11GetInstanceEv>
  34dfca:	4b1d      	ldr	r3, [pc, #116]	(34e040 <_ZN7VehicleD1Ev+0x290>)
  34dfcc:	5961      	ldr	r1, [r4, r5]
  34dfce:	58c3      	ldr	r3, [r0, r3]
  34dfd0:	69db      	ldr	r3, [r3, #28]
  34dfd2:	6858      	ldr	r0, [r3, #4]
  34dfd4:	6803      	ldr	r3, [r0, #0]
  34dfd6:	6e1b      	ldr	r3, [r3, #96]
  34dfd8:	4798      	blx	r3
  34dfda:	2300      	movs	r3, #0
  34dfdc:	5163      	str	r3, [r4, r5]
  34dfde:	e793      	b.n	34df08 <_ZN7VehicleD1Ev+0x158>
  34dfe0:	4640      	mov	r0, r8
  34dfe2:	2101      	movs	r1, #1
  34dfe4:	f7db fa62 	bl	3294ac <_ZN6Player11stopDrivingEb>
  34dfe8:	4641      	mov	r1, r8
  34dfea:	680b      	ldr	r3, [r1, #0]
  34dfec:	4640      	mov	r0, r8
  34dfee:	2100      	movs	r1, #0
  34dff0:	6a5b      	ldr	r3, [r3, #36]
  34dff2:	4798      	blx	r3
  34dff4:	4b13      	ldr	r3, [pc, #76]	(34e044 <_ZN7VehicleD1Ev+0x294>)
  34dff6:	4641      	mov	r1, r8
  34dff8:	2200      	movs	r2, #0
  34dffa:	50ca      	str	r2, [r1, r3]
  34dffc:	4640      	mov	r0, r8
  34dffe:	2100      	movs	r1, #0
  34e000:	f7dc faf6 	bl	32a5f0 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  34e004:	e6fc      	b.n	34de00 <_ZN7VehicleD1Ev+0x50>
  34e006:	4640      	mov	r0, r8
  34e008:	2100      	movs	r1, #0
  34e00a:	f7d9 faf9 	bl	327600 <_ZN6Player10initMoveToEPK7Vehicle>
  34e00e:	4642      	mov	r2, r8
  34e010:	6813      	ldr	r3, [r2, #0]
  34e012:	4640      	mov	r0, r8
  34e014:	6a1b      	ldr	r3, [r3, #32]
  34e016:	4798      	blx	r3
  34e018:	e6fa      	b.n	34de10 <_ZN7VehicleD1Ev+0x60>
  34e01a:	46c0      	nop			(mov r8, r8)
  34e01c:	00325dc8 	.word	0x00325dc8
  34e020:	00001eb4 	.word	0x00001eb4
  34e024:	00002844 	.word	0x00002844
  34e028:	000012ac 	.word	0x000012ac
  34e02c:	00000504 	.word	0x00000504
  34e030:	000034c0 	.word	0x000034c0
  34e034:	0000092c 	.word	0x0000092c
  34e038:	00001e74 	.word	0x00001e74
  34e03c:	00000414 	.word	0x00000414
  34e040:	000179bc 	.word	0x000179bc
  34e044:	00000704 	.word	0x00000704
