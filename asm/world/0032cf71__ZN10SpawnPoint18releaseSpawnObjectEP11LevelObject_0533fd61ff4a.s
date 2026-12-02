/* _ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject
 * SpawnPoint::releaseSpawnObject(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72201
 * Address: 0x0032cf71  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72201
 * Status: analysis listing
 */

0032cf70 <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject>:
  32cf70:	b570      	push	{r4, r5, r6, lr}
  32cf72:	4c16      	ldr	r4, [pc, #88]	(32cfcc <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject+0x5c>)
  32cf74:	4b16      	ldr	r3, [pc, #88]	(32cfd0 <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject+0x60>)
  32cf76:	1c05      	adds	r5, r0, #0
  32cf78:	447c      	add	r4, pc
  32cf7a:	58e3      	ldr	r3, [r4, r3]
  32cf7c:	681e      	ldr	r6, [r3, #0]
  32cf7e:	6803      	ldr	r3, [r0, #0]
  32cf80:	6d1b      	ldr	r3, [r3, #80]
  32cf82:	4798      	blx	r3
  32cf84:	1c01      	adds	r1, r0, #0
  32cf86:	1c30      	adds	r0, r6, #0
  32cf88:	f770 fc98 	bl	29d8bc <_ZN17GameObjectManager22RemoveGameObjectOfTypeEi>
  32cf8c:	88ab      	ldrh	r3, [r5, #4]
  32cf8e:	2080      	movs	r0, #128
  32cf90:	0040      	lsls	r0, r0, #1
  32cf92:	4203      	tst	r3, r0
  32cf94:	d019      	beq.n	32cfca <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject+0x5a>
  32cf96:	4e0f      	ldr	r6, [pc, #60]	(32cfd4 <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject+0x64>)
  32cf98:	2200      	movs	r2, #0
  32cf9a:	59a3      	ldr	r3, [r4, r6]
  32cf9c:	e003      	b.n	32cfa6 <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject+0x36>
  32cf9e:	3201      	adds	r2, #1
  32cfa0:	3304      	adds	r3, #4
  32cfa2:	4282      	cmp	r2, r0
  32cfa4:	d011      	beq.n	32cfca <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject+0x5a>
  32cfa6:	6819      	ldr	r1, [r3, #0]
  32cfa8:	2900      	cmp	r1, #0
  32cfaa:	d1f8      	bne.n	32cf9e <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject+0x2e>
  32cfac:	59a3      	ldr	r3, [r4, r6]
  32cfae:	0092      	lsls	r2, r2, #2
  32cfb0:	1c28      	adds	r0, r5, #0
  32cfb2:	50d5      	str	r5, [r2, r3]
  32cfb4:	f771 fae4 	bl	29e580 <_ZN17GameObjectManager5isCopEP11LevelObject>
  32cfb8:	2800      	cmp	r0, #0
  32cfba:	d006      	beq.n	32cfca <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject+0x5a>
  32cfbc:	4b06      	ldr	r3, [pc, #24]	(32cfd8 <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject+0x68>)
  32cfbe:	58e3      	ldr	r3, [r4, r3]
  32cfc0:	781a      	ldrb	r2, [r3, #0]
  32cfc2:	2a00      	cmp	r2, #0
  32cfc4:	d001      	beq.n	32cfca <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject+0x5a>
  32cfc6:	3a01      	subs	r2, #1
  32cfc8:	701a      	strb	r2, [r3, #0]
  32cfca:	bd70      	pop	{r4, r5, r6, pc}
  32cfcc:	00346c0c 	.word	0x00346c0c
  32cfd0:	000021ac 	.word	0x000021ac
  32cfd4:	00002070 	.word	0x00002070
  32cfd8:	000030c4 	.word	0x000030c4
