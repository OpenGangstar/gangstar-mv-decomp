/* _ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb
 * SpawnZone::GetClosestSpawnPoint(glitch::core::vector3d<float> const&, int, LevelObject const*, bool, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69330
 * Address: 0x0032ea0d  Size: 0x258
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69330
 * Status: analysis listing
 */

0032ea0c <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb>:
  32ea0c:	b5f0      	push	{r4, r5, r6, r7, lr}
  32ea0e:	465f      	mov	r7, fp
  32ea10:	4656      	mov	r6, sl
  32ea12:	464d      	mov	r5, r9
  32ea14:	4644      	mov	r4, r8
  32ea16:	b4f0      	push	{r4, r5, r6, r7}
  32ea18:	b097      	sub	sp, #92
  32ea1a:	9102      	str	r1, [sp, #8]
  32ea1c:	920c      	str	r2, [sp, #48]
  32ea1e:	ab20      	add	r3, sp, #128
  32ea20:	781b      	ldrb	r3, [r3, #0]
  32ea22:	af13      	add	r7, sp, #76
  32ea24:	1c04      	adds	r4, r0, #0
  32ea26:	930e      	str	r3, [sp, #56]
  32ea28:	ab21      	add	r3, sp, #132
  32ea2a:	781b      	ldrb	r3, [r3, #0]
  32ea2c:	1c38      	adds	r0, r7, #0
  32ea2e:	930f      	str	r3, [sp, #60]
  32ea30:	2300      	movs	r3, #0
  32ea32:	607b      	str	r3, [r7, #4]
  32ea34:	60bb      	str	r3, [r7, #8]
  32ea36:	9313      	str	r3, [sp, #76]
  32ea38:	f7ff ffc0 	bl	32e9bc <_ZN9SpawnZone16GetAllSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE>
  32ea3c:	6820      	ldr	r0, [r4, #0]
  32ea3e:	9a0c      	ldr	r2, [sp, #48]
  32ea40:	a910      	add	r1, sp, #64
  32ea42:	9009      	str	r0, [sp, #36]
  32ea44:	6864      	ldr	r4, [r4, #4]
  32ea46:	4689      	mov	r9, r1
  32ea48:	1c08      	adds	r0, r1, #0
  32ea4a:	940a      	str	r4, [sp, #40]
  32ea4c:	6813      	ldr	r3, [r2, #0]
  32ea4e:	1c11      	adds	r1, r2, #0
  32ea50:	6ddb      	ldr	r3, [r3, #92]
  32ea52:	4798      	blx	r3
  32ea54:	2200      	movs	r2, #0
  32ea56:	464b      	mov	r3, r9
  32ea58:	609a      	str	r2, [r3, #8]
  32ea5a:	6879      	ldr	r1, [r7, #4]
  32ea5c:	9b13      	ldr	r3, [sp, #76]
  32ea5e:	2200      	movs	r2, #0
  32ea60:	9203      	str	r2, [sp, #12]
  32ea62:	1ac9      	subs	r1, r1, r3
  32ea64:	1089      	asrs	r1, r1, #2
  32ea66:	910d      	str	r1, [sp, #52]
  32ea68:	2900      	cmp	r1, #0
  32ea6a:	d100      	bne.n	32ea6e <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x62>
  32ea6c:	e0c9      	b.n	32ec02 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x1f6>
  32ea6e:	9201      	str	r2, [sp, #4]
  32ea70:	9204      	str	r2, [sp, #16]
  32ea72:	46ba      	mov	sl, r7
  32ea74:	e008      	b.n	32ea88 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x7c>
  32ea76:	9b01      	ldr	r3, [sp, #4]
  32ea78:	980d      	ldr	r0, [sp, #52]
  32ea7a:	3301      	adds	r3, #1
  32ea7c:	9301      	str	r3, [sp, #4]
  32ea7e:	4283      	cmp	r3, r0
  32ea80:	d300      	bcc.n	32ea84 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x78>
  32ea82:	e0be      	b.n	32ec02 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x1f6>
  32ea84:	4651      	mov	r1, sl
  32ea86:	680b      	ldr	r3, [r1, #0]
  32ea88:	9801      	ldr	r0, [sp, #4]
  32ea8a:	9902      	ldr	r1, [sp, #8]
  32ea8c:	0080      	lsls	r0, r0, #2
  32ea8e:	9006      	str	r0, [sp, #24]
  32ea90:	581e      	ldr	r6, [r3, r0]
  32ea92:	6ab3      	ldr	r3, [r6, #40]
  32ea94:	4299      	cmp	r1, r3
  32ea96:	d1ee      	bne.n	32ea76 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x6a>
  32ea98:	6f31      	ldr	r1, [r6, #112]
  32ea9a:	6f73      	ldr	r3, [r6, #116]
  32ea9c:	486f      	ldr	r0, [pc, #444]	(32ec5c <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x250>)
  32ea9e:	1a5b      	subs	r3, r3, r1
  32eaa0:	109b      	asrs	r3, r3, #2
  32eaa2:	1c02      	adds	r2, r0, #0
  32eaa4:	435a      	muls	r2, r3
  32eaa6:	9205      	str	r2, [sp, #20]
  32eaa8:	2a00      	cmp	r2, #0
  32eaaa:	d0e4      	beq.n	32ea76 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x6a>
  32eaac:	2700      	movs	r7, #0
  32eaae:	1c3b      	adds	r3, r7, #0
  32eab0:	2400      	movs	r4, #0
  32eab2:	1c37      	adds	r7, r6, #0
  32eab4:	464e      	mov	r6, r9
  32eab6:	46d1      	mov	r9, sl
  32eab8:	e06f      	b.n	32eb9a <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x18e>
  32eaba:	686a      	ldr	r2, [r5, #4]
  32eabc:	9809      	ldr	r0, [sp, #36]
  32eabe:	9200      	str	r2, [sp, #0]
  32eac0:	68ab      	ldr	r3, [r5, #8]
  32eac2:	1c11      	adds	r1, r2, #0
  32eac4:	469b      	mov	fp, r3
  32eac6:	f74f eeee 	blx	27e8a4 <_stack+0x1fe8a4>
  32eaca:	4659      	mov	r1, fp
  32eacc:	4680      	mov	r8, r0
  32eace:	980a      	ldr	r0, [sp, #40]
  32ead0:	f74f eee8 	blx	27e8a4 <_stack+0x1fe8a4>
  32ead4:	4641      	mov	r1, r8
  32ead6:	4682      	mov	sl, r0
  32ead8:	4640      	mov	r0, r8
  32eada:	f750 eb58 	blx	27f18c <_stack+0x1ff18c>
  32eade:	4651      	mov	r1, sl
  32eae0:	4680      	mov	r8, r0
  32eae2:	4650      	mov	r0, sl
  32eae4:	f750 eb52 	blx	27f18c <_stack+0x1ff18c>
  32eae8:	1c01      	adds	r1, r0, #0
  32eaea:	4640      	mov	r0, r8
  32eaec:	f750 ea76 	blx	27efdc <_stack+0x1fefdc>
  32eaf0:	2100      	movs	r1, #0
  32eaf2:	f750 ea74 	blx	27efdc <_stack+0x1fefdc>
  32eaf6:	6871      	ldr	r1, [r6, #4]
  32eaf8:	4680      	mov	r8, r0
  32eafa:	68b2      	ldr	r2, [r6, #8]
  32eafc:	6830      	ldr	r0, [r6, #0]
  32eafe:	9b03      	ldr	r3, [sp, #12]
  32eb00:	9108      	str	r1, [sp, #32]
  32eb02:	9007      	str	r0, [sp, #28]
  32eb04:	4692      	mov	sl, r2
  32eb06:	2b00      	cmp	r3, #0
  32eb08:	d005      	beq.n	32eb16 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x10a>
  32eb0a:	9804      	ldr	r0, [sp, #16]
  32eb0c:	4641      	mov	r1, r8
  32eb0e:	f74f ee94 	blx	27e838 <_stack+0x1fe838>
  32eb12:	2800      	cmp	r0, #0
  32eb14:	d03b      	beq.n	32eb8e <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x182>
  32eb16:	1c28      	adds	r0, r5, #0
  32eb18:	990c      	ldr	r1, [sp, #48]
  32eb1a:	f7fe f8cb 	bl	32ccb4 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject>
  32eb1e:	2800      	cmp	r0, #0
  32eb20:	d032      	beq.n	32eb88 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x17c>
  32eb22:	4651      	mov	r1, sl
  32eb24:	2000      	movs	r0, #0
  32eb26:	f74f eebe 	blx	27e8a4 <_stack+0x1fe8a4>
  32eb2a:	9908      	ldr	r1, [sp, #32]
  32eb2c:	900b      	str	r0, [sp, #44]
  32eb2e:	4658      	mov	r0, fp
  32eb30:	f74f eeb8 	blx	27e8a4 <_stack+0x1fe8a4>
  32eb34:	9907      	ldr	r1, [sp, #28]
  32eb36:	4682      	mov	sl, r0
  32eb38:	9800      	ldr	r0, [sp, #0]
  32eb3a:	f74f eeb4 	blx	27e8a4 <_stack+0x1fe8a4>
  32eb3e:	1c01      	adds	r1, r0, #0
  32eb40:	f750 eb24 	blx	27f18c <_stack+0x1ff18c>
  32eb44:	4651      	mov	r1, sl
  32eb46:	4683      	mov	fp, r0
  32eb48:	4650      	mov	r0, sl
  32eb4a:	f750 eb20 	blx	27f18c <_stack+0x1ff18c>
  32eb4e:	1c01      	adds	r1, r0, #0
  32eb50:	4658      	mov	r0, fp
  32eb52:	f750 ea44 	blx	27efdc <_stack+0x1fefdc>
  32eb56:	4682      	mov	sl, r0
  32eb58:	980b      	ldr	r0, [sp, #44]
  32eb5a:	1c01      	adds	r1, r0, #0
  32eb5c:	f750 eb16 	blx	27f18c <_stack+0x1ff18c>
  32eb60:	1c01      	adds	r1, r0, #0
  32eb62:	4650      	mov	r0, sl
  32eb64:	f750 ea3a 	blx	27efdc <_stack+0x1fefdc>
  32eb68:	f74f ef14 	blx	27e994 <_stack+0x1fe994>
  32eb6c:	f750 e910 	blx	27ed90 <_stack+0x1fed90>
  32eb70:	493b      	ldr	r1, [pc, #236]	(32ec60 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x254>)
  32eb72:	4682      	mov	sl, r0
  32eb74:	f750 e834 	blx	27ebe0 <_stack+0x1febe0>
  32eb78:	2800      	cmp	r0, #0
  32eb7a:	d008      	beq.n	32eb8e <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x182>
  32eb7c:	4650      	mov	r0, sl
  32eb7e:	2100      	movs	r1, #0
  32eb80:	f74f ee5a 	blx	27e838 <_stack+0x1fe838>
  32eb84:	2800      	cmp	r0, #0
  32eb86:	d002      	beq.n	32eb8e <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x182>
  32eb88:	4641      	mov	r1, r8
  32eb8a:	9104      	str	r1, [sp, #16]
  32eb8c:	9503      	str	r5, [sp, #12]
  32eb8e:	9a05      	ldr	r2, [sp, #20]
  32eb90:	3401      	adds	r4, #1
  32eb92:	1c23      	adds	r3, r4, #0
  32eb94:	42a2      	cmp	r2, r4
  32eb96:	d92b      	bls.n	32ebf0 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x1e4>
  32eb98:	6f39      	ldr	r1, [r7, #112]
  32eb9a:	202c      	movs	r0, #44
  32eb9c:	1c02      	adds	r2, r0, #0
  32eb9e:	435a      	muls	r2, r3
  32eba0:	4690      	mov	r8, r2
  32eba2:	9a02      	ldr	r2, [sp, #8]
  32eba4:	4441      	add	r1, r8
  32eba6:	6a4d      	ldr	r5, [r1, #36]
  32eba8:	2a11      	cmp	r2, #17
  32ebaa:	d186      	bne.n	32eaba <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0xae>
  32ebac:	9b0e      	ldr	r3, [sp, #56]
  32ebae:	2b00      	cmp	r3, #0
  32ebb0:	d139      	bne.n	32ec26 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x21a>
  32ebb2:	4648      	mov	r0, r9
  32ebb4:	6803      	ldr	r3, [r0, #0]
  32ebb6:	9a06      	ldr	r2, [sp, #24]
  32ebb8:	5898      	ldr	r0, [r3, r2]
  32ebba:	f7fd fc5b 	bl	32c474 <_ZNK9SpawnZone19peekSpawnedMetatypeERK14SpawnPointInfo>
  32ebbe:	f76e fe17 	bl	29d7f0 <_ZN17GameObjectManager6isBoatEi>
  32ebc2:	2800      	cmp	r0, #0
  32ebc4:	d1e3      	bne.n	32eb8e <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x182>
  32ebc6:	9a0f      	ldr	r2, [sp, #60]
  32ebc8:	2a00      	cmp	r2, #0
  32ebca:	d139      	bne.n	32ec40 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x234>
  32ebcc:	464a      	mov	r2, r9
  32ebce:	6813      	ldr	r3, [r2, #0]
  32ebd0:	9906      	ldr	r1, [sp, #24]
  32ebd2:	5858      	ldr	r0, [r3, r1]
  32ebd4:	6f39      	ldr	r1, [r7, #112]
  32ebd6:	4441      	add	r1, r8
  32ebd8:	f7fd fc4c 	bl	32c474 <_ZNK9SpawnZone19peekSpawnedMetatypeERK14SpawnPointInfo>
  32ebdc:	f76e fe26 	bl	29d82c <_ZN17GameObjectManager12isHelicopterEi>
  32ebe0:	2800      	cmp	r0, #0
  32ebe2:	d100      	bne.n	32ebe6 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x1da>
  32ebe4:	e769      	b.n	32eaba <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0xae>
  32ebe6:	9a05      	ldr	r2, [sp, #20]
  32ebe8:	3401      	adds	r4, #1
  32ebea:	1c23      	adds	r3, r4, #0
  32ebec:	42a2      	cmp	r2, r4
  32ebee:	d8d3      	bhi.n	32eb98 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x18c>
  32ebf0:	9b01      	ldr	r3, [sp, #4]
  32ebf2:	980d      	ldr	r0, [sp, #52]
  32ebf4:	46ca      	mov	sl, r9
  32ebf6:	3301      	adds	r3, #1
  32ebf8:	46b1      	mov	r9, r6
  32ebfa:	9301      	str	r3, [sp, #4]
  32ebfc:	4283      	cmp	r3, r0
  32ebfe:	d200      	bcs.n	32ec02 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x1f6>
  32ec00:	e740      	b.n	32ea84 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x78>
  32ec02:	9803      	ldr	r0, [sp, #12]
  32ec04:	990c      	ldr	r1, [sp, #48]
  32ec06:	f7fe f855 	bl	32ccb4 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject>
  32ec0a:	9813      	ldr	r0, [sp, #76]
  32ec0c:	2800      	cmp	r0, #0
  32ec0e:	d002      	beq.n	32ec16 <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x20a>
  32ec10:	2100      	movs	r1, #0
  32ec12:	f752 fbd1 	bl	2813b8 <_Z10CustomFreePvi>
  32ec16:	9803      	ldr	r0, [sp, #12]
  32ec18:	b017      	add	sp, #92
  32ec1a:	bc3c      	pop	{r2, r3, r4, r5}
  32ec1c:	4690      	mov	r8, r2
  32ec1e:	4699      	mov	r9, r3
  32ec20:	46a2      	mov	sl, r4
  32ec22:	46ab      	mov	fp, r5
  32ec24:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32ec26:	4648      	mov	r0, r9
  32ec28:	6803      	ldr	r3, [r0, #0]
  32ec2a:	9a06      	ldr	r2, [sp, #24]
  32ec2c:	5898      	ldr	r0, [r3, r2]
  32ec2e:	f7fd fc21 	bl	32c474 <_ZNK9SpawnZone19peekSpawnedMetatypeERK14SpawnPointInfo>
  32ec32:	f76e fddd 	bl	29d7f0 <_ZN17GameObjectManager6isBoatEi>
  32ec36:	2800      	cmp	r0, #0
  32ec38:	d0a9      	beq.n	32eb8e <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x182>
  32ec3a:	9a0f      	ldr	r2, [sp, #60]
  32ec3c:	2a00      	cmp	r2, #0
  32ec3e:	d0c5      	beq.n	32ebcc <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x1c0>
  32ec40:	4648      	mov	r0, r9
  32ec42:	6803      	ldr	r3, [r0, #0]
  32ec44:	9906      	ldr	r1, [sp, #24]
  32ec46:	5858      	ldr	r0, [r3, r1]
  32ec48:	6f39      	ldr	r1, [r7, #112]
  32ec4a:	4441      	add	r1, r8
  32ec4c:	f7fd fc12 	bl	32c474 <_ZNK9SpawnZone19peekSpawnedMetatypeERK14SpawnPointInfo>
  32ec50:	f76e fdec 	bl	29d82c <_ZN17GameObjectManager12isHelicopterEi>
  32ec54:	2800      	cmp	r0, #0
  32ec56:	d09a      	beq.n	32eb8e <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0x182>
  32ec58:	e72f      	b.n	32eaba <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb+0xae>
  32ec5a:	46c0      	nop			(mov r8, r8)
  32ec5c:	ba2e8ba3 	.word	0xba2e8ba3
  32ec60:	461c4000 	.word	0x461c4000
