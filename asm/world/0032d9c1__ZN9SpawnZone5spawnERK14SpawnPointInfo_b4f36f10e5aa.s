/* _ZN9SpawnZone5spawnERK14SpawnPointInfo
 * SpawnZone::spawn(SpawnPointInfo const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65426
 * Address: 0x0032d9c1  Size: 0x38c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65426
 * Status: analysis listing
 */

0032d9c0 <_ZN9SpawnZone5spawnERK14SpawnPointInfo>:
  32d9c0:	b5f0      	push	{r4, r5, r6, r7, lr}
  32d9c2:	465f      	mov	r7, fp
  32d9c4:	4656      	mov	r6, sl
  32d9c6:	464d      	mov	r5, r9
  32d9c8:	4644      	mov	r4, r8
  32d9ca:	b4f0      	push	{r4, r5, r6, r7}
  32d9cc:	4a7e      	ldr	r2, [pc, #504]	(32dbc8 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x208>)
  32d9ce:	4b7f      	ldr	r3, [pc, #508]	(32dbcc <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x20c>)
  32d9d0:	b0a5      	sub	sp, #148
  32d9d2:	4690      	mov	r8, r2
  32d9d4:	44f8      	add	r8, pc
  32d9d6:	1c06      	adds	r6, r0, #0
  32d9d8:	4640      	mov	r0, r8
  32d9da:	9305      	str	r3, [sp, #20]
  32d9dc:	58c3      	ldr	r3, [r0, r3]
  32d9de:	9106      	str	r1, [sp, #24]
  32d9e0:	497b      	ldr	r1, [pc, #492]	(32dbd0 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x210>)
  32d9e2:	681b      	ldr	r3, [r3, #0]
  32d9e4:	6ab2      	ldr	r2, [r6, #40]
  32d9e6:	9107      	str	r1, [sp, #28]
  32d9e8:	9323      	str	r3, [sp, #140]
  32d9ea:	5843      	ldr	r3, [r0, r1]
  32d9ec:	1c11      	adds	r1, r2, #0
  32d9ee:	3910      	subs	r1, #16
  32d9f0:	681b      	ldr	r3, [r3, #0]
  32d9f2:	9309      	str	r3, [sp, #36]
  32d9f4:	232c      	movs	r3, #44
  32d9f6:	5cf3      	ldrb	r3, [r6, r3]
  32d9f8:	2901      	cmp	r1, #1
  32d9fa:	d800      	bhi.n	32d9fe <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x3e>
  32d9fc:	e088      	b.n	32db10 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x150>
  32d9fe:	2a05      	cmp	r2, #5
  32da00:	d100      	bne.n	32da04 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x44>
  32da02:	e085      	b.n	32db10 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x150>
  32da04:	4a73      	ldr	r2, [pc, #460]	(32dbd4 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x214>)
  32da06:	4640      	mov	r0, r8
  32da08:	5882      	ldr	r2, [r0, r2]
  32da0a:	5cd2      	ldrb	r2, [r2, r3]
  32da0c:	2a40      	cmp	r2, #64
  32da0e:	d800      	bhi.n	32da12 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x52>
  32da10:	e089      	b.n	32db26 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x166>
  32da12:	2140      	movs	r1, #64
  32da14:	a813      	add	r0, sp, #76
  32da16:	ac23      	add	r4, sp, #140
  32da18:	4689      	mov	r9, r1
  32da1a:	2240      	movs	r2, #64
  32da1c:	4682      	mov	sl, r0
  32da1e:	496e      	ldr	r1, [pc, #440]	(32dbd8 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x218>)
  32da20:	4640      	mov	r0, r8
  32da22:	009b      	lsls	r3, r3, #2
  32da24:	5841      	ldr	r1, [r0, r1]
  32da26:	4650      	mov	r0, sl
  32da28:	5859      	ldr	r1, [r3, r1]
  32da2a:	f751 e940 	blx	27ecac <_stack+0x1fecac>
  32da2e:	1c21      	adds	r1, r4, #0
  32da30:	4650      	mov	r0, sl
  32da32:	f7fe fdeb 	bl	32c60c <_ZSt14random_shuffleIPhEvT_S1_>
  32da36:	4b69      	ldr	r3, [pc, #420]	(32dbdc <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x21c>)
  32da38:	4641      	mov	r1, r8
  32da3a:	58cb      	ldr	r3, [r1, r3]
  32da3c:	681c      	ldr	r4, [r3, #0]
  32da3e:	6823      	ldr	r3, [r4, #0]
  32da40:	1c20      	adds	r0, r4, #0
  32da42:	6c5b      	ldr	r3, [r3, #68]
  32da44:	4798      	blx	r3
  32da46:	2800      	cmp	r0, #0
  32da48:	d100      	bne.n	32da4c <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x8c>
  32da4a:	e0b2      	b.n	32dbb2 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x1f2>
  32da4c:	f774 f928 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  32da50:	4683      	mov	fp, r0
  32da52:	4648      	mov	r0, r9
  32da54:	2800      	cmp	r0, #0
  32da56:	d04c      	beq.n	32daf2 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x132>
  32da58:	4b61      	ldr	r3, [pc, #388]	(32dbe0 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x220>)
  32da5a:	4641      	mov	r1, r8
  32da5c:	4a61      	ldr	r2, [pc, #388]	(32dbe4 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x224>)
  32da5e:	58cb      	ldr	r3, [r1, r3]
  32da60:	2400      	movs	r4, #0
  32da62:	9204      	str	r2, [sp, #16]
  32da64:	681b      	ldr	r3, [r3, #0]
  32da66:	9308      	str	r3, [sp, #32]
  32da68:	4b5f      	ldr	r3, [pc, #380]	(32dbe8 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x228>)
  32da6a:	9303      	str	r3, [sp, #12]
  32da6c:	e018      	b.n	32daa0 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xe0>
  32da6e:	2f03      	cmp	r7, #3
  32da70:	dc6c      	bgt.n	32db4c <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x18c>
  32da72:	1c2b      	adds	r3, r5, #0
  32da74:	3b5b      	subs	r3, #91
  32da76:	2b01      	cmp	r3, #1
  32da78:	d90f      	bls.n	32da9a <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xda>
  32da7a:	1c2b      	adds	r3, r5, #0
  32da7c:	3bbe      	subs	r3, #190
  32da7e:	2b01      	cmp	r3, #1
  32da80:	d90b      	bls.n	32da9a <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xda>
  32da82:	6ab3      	ldr	r3, [r6, #40]
  32da84:	2b11      	cmp	r3, #17
  32da86:	d066      	beq.n	32db56 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x196>
  32da88:	2f00      	cmp	r7, #0
  32da8a:	d100      	bne.n	32da8e <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xce>
  32da8c:	e06e      	b.n	32db6c <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x1ac>
  32da8e:	1c28      	adds	r0, r5, #0
  32da90:	f7ff faa4 	bl	32cfdc <_ZN10SpawnPoint14getSpawnObjectEi>
  32da94:	2800      	cmp	r0, #0
  32da96:	d000      	beq.n	32da9a <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xda>
  32da98:	e0a8      	b.n	32dbec <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x22c>
  32da9a:	3401      	adds	r4, #1
  32da9c:	454c      	cmp	r4, r9
  32da9e:	d228      	bcs.n	32daf2 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x132>
  32daa0:	4651      	mov	r1, sl
  32daa2:	5d08      	ldrb	r0, [r1, r4]
  32daa4:	f7fe fa22 	bl	32beec <_Z11GetMetatypei>
  32daa8:	6ab3      	ldr	r3, [r6, #40]
  32daaa:	1c05      	adds	r5, r0, #0
  32daac:	2b10      	cmp	r3, #16
  32daae:	d100      	bne.n	32dab2 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xf2>
  32dab0:	e072      	b.n	32db98 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x1d8>
  32dab2:	4583      	cmp	fp, r0
  32dab4:	d0f1      	beq.n	32da9a <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xda>
  32dab6:	f75a fdb1 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  32daba:	6847      	ldr	r7, [r0, #4]
  32dabc:	9804      	ldr	r0, [sp, #16]
  32dabe:	4642      	mov	r2, r8
  32dac0:	212c      	movs	r1, #44
  32dac2:	5813      	ldr	r3, [r2, r0]
  32dac4:	5c72      	ldrb	r2, [r6, r1]
  32dac6:	9903      	ldr	r1, [sp, #12]
  32dac8:	4640      	mov	r0, r8
  32daca:	0092      	lsls	r2, r2, #2
  32dacc:	58d3      	ldr	r3, [r2, r3]
  32dace:	5842      	ldr	r2, [r0, r1]
  32dad0:	681b      	ldr	r3, [r3, #0]
  32dad2:	7812      	ldrb	r2, [r2, #0]
  32dad4:	42ba      	cmp	r2, r7
  32dad6:	da05      	bge.n	32dae4 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x124>
  32dad8:	2b03      	cmp	r3, #3
  32dada:	d02c      	beq.n	32db36 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x176>
  32dadc:	2b08      	cmp	r3, #8
  32dade:	d02a      	beq.n	32db36 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x176>
  32dae0:	2b05      	cmp	r3, #5
  32dae2:	d028      	beq.n	32db36 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x176>
  32dae4:	2d3d      	cmp	r5, #61
  32dae6:	d1c2      	bne.n	32da6e <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xae>
  32dae8:	2f02      	cmp	r7, #2
  32daea:	dcc0      	bgt.n	32da6e <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xae>
  32daec:	3401      	adds	r4, #1
  32daee:	454c      	cmp	r4, r9
  32daf0:	d3d6      	bcc.n	32daa0 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xe0>
  32daf2:	9a05      	ldr	r2, [sp, #20]
  32daf4:	4641      	mov	r1, r8
  32daf6:	588b      	ldr	r3, [r1, r2]
  32daf8:	9a23      	ldr	r2, [sp, #140]
  32dafa:	681b      	ldr	r3, [r3, #0]
  32dafc:	429a      	cmp	r2, r3
  32dafe:	d000      	beq.n	32db02 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x142>
  32db00:	e122      	b.n	32dd48 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x388>
  32db02:	b025      	add	sp, #148
  32db04:	bc3c      	pop	{r2, r3, r4, r5}
  32db06:	4690      	mov	r8, r2
  32db08:	4699      	mov	r9, r3
  32db0a:	46a2      	mov	sl, r4
  32db0c:	46ab      	mov	fp, r5
  32db0e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32db10:	9b06      	ldr	r3, [sp, #24]
  32db12:	4640      	mov	r0, r8
  32db14:	6a5a      	ldr	r2, [r3, #36]
  32db16:	232c      	movs	r3, #44
  32db18:	5cd3      	ldrb	r3, [r2, r3]
  32db1a:	4a2e      	ldr	r2, [pc, #184]	(32dbd4 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x214>)
  32db1c:	5882      	ldr	r2, [r0, r2]
  32db1e:	5cd2      	ldrb	r2, [r2, r3]
  32db20:	2a40      	cmp	r2, #64
  32db22:	d900      	bls.n	32db26 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x166>
  32db24:	e775      	b.n	32da12 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x52>
  32db26:	2a40      	cmp	r2, #64
  32db28:	d100      	bne.n	32db2c <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x16c>
  32db2a:	e107      	b.n	32dd3c <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x37c>
  32db2c:	a913      	add	r1, sp, #76
  32db2e:	468a      	mov	sl, r1
  32db30:	188c      	adds	r4, r1, r2
  32db32:	4691      	mov	r9, r2
  32db34:	e773      	b.n	32da1e <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x5e>
  32db36:	2201      	movs	r2, #1
  32db38:	4214      	tst	r4, r2
  32db3a:	d0d3      	beq.n	32dae4 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x124>
  32db3c:	1c30      	adds	r0, r6, #0
  32db3e:	1c39      	adds	r1, r7, #0
  32db40:	f7fe fd12 	bl	32c568 <_ZNK10SpawnPoint15_getCopMetatypeEi>
  32db44:	2800      	cmp	r0, #0
  32db46:	dbcd      	blt.n	32dae4 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x124>
  32db48:	1c05      	adds	r5, r0, #0
  32db4a:	e7cb      	b.n	32dae4 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x124>
  32db4c:	2f04      	cmp	r7, #4
  32db4e:	d094      	beq.n	32da7a <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xba>
  32db50:	6ab3      	ldr	r3, [r6, #40]
  32db52:	2b11      	cmp	r3, #17
  32db54:	d198      	bne.n	32da88 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xc8>
  32db56:	2d40      	cmp	r5, #64
  32db58:	d024      	beq.n	32dba4 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x1e4>
  32db5a:	2dc1      	cmp	r5, #193
  32db5c:	d194      	bne.n	32da88 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xc8>
  32db5e:	9808      	ldr	r0, [sp, #32]
  32db60:	2119      	movs	r1, #25
  32db62:	f79f f8cb 	bl	2cccfc <_ZN18AchievementManager22IsAchievementCompletedEi>
  32db66:	2800      	cmp	r0, #0
  32db68:	d0c3      	beq.n	32daf2 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x132>
  32db6a:	e78d      	b.n	32da88 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xc8>
  32db6c:	1c28      	adds	r0, r5, #0
  32db6e:	f76f fe1b 	bl	29d7a8 <_ZN17GameObjectManager5isCopEi>
  32db72:	2800      	cmp	r0, #0
  32db74:	d100      	bne.n	32db78 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x1b8>
  32db76:	e78a      	b.n	32da8e <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xce>
  32db78:	9903      	ldr	r1, [sp, #12]
  32db7a:	4640      	mov	r0, r8
  32db7c:	5843      	ldr	r3, [r0, r1]
  32db7e:	781b      	ldrb	r3, [r3, #0]
  32db80:	2b00      	cmp	r3, #0
  32db82:	d000      	beq.n	32db86 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x1c6>
  32db84:	e789      	b.n	32da9a <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xda>
  32db86:	f751 eb20 	blx	27f1c8 <_stack+0x1ff1c8>
  32db8a:	2164      	movs	r1, #100
  32db8c:	f751 e8d0 	blx	27ed30 <_stack+0x1fed30>
  32db90:	2931      	cmp	r1, #49
  32db92:	dd00      	ble.n	32db96 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x1d6>
  32db94:	e781      	b.n	32da9a <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xda>
  32db96:	e77a      	b.n	32da8e <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xce>
  32db98:	1c30      	adds	r0, r6, #0
  32db9a:	9906      	ldr	r1, [sp, #24]
  32db9c:	1c2a      	adds	r2, r5, #0
  32db9e:	f7ff fe6f 	bl	32d880 <_ZN9SpawnZone14_initRoadBlockERK14SpawnPointInfoi>
  32dba2:	e7a6      	b.n	32daf2 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x132>
  32dba4:	9808      	ldr	r0, [sp, #32]
  32dba6:	2118      	movs	r1, #24
  32dba8:	f79f f8a8 	bl	2cccfc <_ZN18AchievementManager22IsAchievementCompletedEi>
  32dbac:	2800      	cmp	r0, #0
  32dbae:	d0a0      	beq.n	32daf2 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x132>
  32dbb0:	e76a      	b.n	32da88 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0xc8>
  32dbb2:	23e1      	movs	r3, #225
  32dbb4:	00db      	lsls	r3, r3, #3
  32dbb6:	58e0      	ldr	r0, [r4, r3]
  32dbb8:	2800      	cmp	r0, #0
  32dbba:	d000      	beq.n	32dbbe <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x1fe>
  32dbbc:	e746      	b.n	32da4c <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x8c>
  32dbbe:	2201      	movs	r2, #1
  32dbc0:	4253      	negs	r3, r2
  32dbc2:	469b      	mov	fp, r3
  32dbc4:	e745      	b.n	32da52 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x92>
  32dbc6:	46c0      	nop			(mov r8, r8)
  32dbc8:	003461b0 	.word	0x003461b0
  32dbcc:	00002ec8 	.word	0x00002ec8
  32dbd0:	000021ac 	.word	0x000021ac
  32dbd4:	000035c0 	.word	0x000035c0
  32dbd8:	00001850 	.word	0x00001850
  32dbdc:	00002844 	.word	0x00002844
  32dbe0:	00000950 	.word	0x00000950
  32dbe4:	000009c0 	.word	0x000009c0
  32dbe8:	000030c4 	.word	0x000030c4
  32dbec:	1c05      	adds	r5, r0, #0
  32dbee:	6ab1      	ldr	r1, [r6, #40]
  32dbf0:	9809      	ldr	r0, [sp, #36]
  32dbf2:	f76f fe59 	bl	29d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>
  32dbf6:	682b      	ldr	r3, [r5, #0]
  32dbf8:	6ab1      	ldr	r1, [r6, #40]
  32dbfa:	1c28      	adds	r0, r5, #0
  32dbfc:	6cdb      	ldr	r3, [r3, #76]
  32dbfe:	4798      	blx	r3
  32dc00:	9a06      	ldr	r2, [sp, #24]
  32dc02:	ac10      	add	r4, sp, #64
  32dc04:	6893      	ldr	r3, [r2, #8]
  32dc06:	9310      	str	r3, [sp, #64]
  32dc08:	68d3      	ldr	r3, [r2, #12]
  32dc0a:	6063      	str	r3, [r4, #4]
  32dc0c:	6913      	ldr	r3, [r2, #16]
  32dc0e:	60a3      	str	r3, [r4, #8]
  32dc10:	6ab3      	ldr	r3, [r6, #40]
  32dc12:	2b03      	cmp	r3, #3
  32dc14:	d120      	bne.n	32dc58 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x298>
  32dc16:	f175 f991 	bl	4a2f3c <_ZN6glitch2os10Randomizer4randEv>
  32dc1a:	4682      	mov	sl, r0
  32dc1c:	f175 f98e 	bl	4a2f3c <_ZN6glitch2os10Randomizer4randEv>
  32dc20:	2164      	movs	r1, #100
  32dc22:	4681      	mov	r9, r0
  32dc24:	4650      	mov	r0, sl
  32dc26:	f751 e884 	blx	27ed30 <_stack+0x1fed30>
  32dc2a:	1c08      	adds	r0, r1, #0
  32dc2c:	f751 e8b0 	blx	27ed90 <_stack+0x1fed90>
  32dc30:	9b06      	ldr	r3, [sp, #24]
  32dc32:	4682      	mov	sl, r0
  32dc34:	4648      	mov	r0, r9
  32dc36:	7859      	ldrb	r1, [r3, #1]
  32dc38:	f751 e87a 	blx	27ed30 <_stack+0x1fed30>
  32dc3c:	af0d      	add	r7, sp, #52
  32dc3e:	9100      	str	r1, [sp, #0]
  32dc40:	4653      	mov	r3, sl
  32dc42:	1c38      	adds	r0, r7, #0
  32dc44:	1c31      	adds	r1, r6, #0
  32dc46:	9a06      	ldr	r2, [sp, #24]
  32dc48:	f7fe fbf6 	bl	32c438 <_ZN9SpawnZone15GetMovingCarPosERK14SpawnPointInfofi>
  32dc4c:	9b0d      	ldr	r3, [sp, #52]
  32dc4e:	9310      	str	r3, [sp, #64]
  32dc50:	687b      	ldr	r3, [r7, #4]
  32dc52:	6063      	str	r3, [r4, #4]
  32dc54:	68bb      	ldr	r3, [r7, #8]
  32dc56:	60a3      	str	r3, [r4, #8]
  32dc58:	9f06      	ldr	r7, [sp, #24]
  32dc5a:	682b      	ldr	r3, [r5, #0]
  32dc5c:	1c28      	adds	r0, r5, #0
  32dc5e:	3714      	adds	r7, #20
  32dc60:	6f5b      	ldr	r3, [r3, #116]
  32dc62:	1c39      	adds	r1, r7, #0
  32dc64:	4798      	blx	r3
  32dc66:	682b      	ldr	r3, [r5, #0]
  32dc68:	1c21      	adds	r1, r4, #0
  32dc6a:	1c28      	adds	r0, r5, #0
  32dc6c:	6edb      	ldr	r3, [r3, #108]
  32dc6e:	4798      	blx	r3
  32dc70:	682b      	ldr	r3, [r5, #0]
  32dc72:	1c28      	adds	r0, r5, #0
  32dc74:	6c5b      	ldr	r3, [r3, #68]
  32dc76:	4798      	blx	r3
  32dc78:	682b      	ldr	r3, [r5, #0]
  32dc7a:	1c28      	adds	r0, r5, #0
  32dc7c:	1c39      	adds	r1, r7, #0
  32dc7e:	6f5b      	ldr	r3, [r3, #116]
  32dc80:	4798      	blx	r3
  32dc82:	682b      	ldr	r3, [r5, #0]
  32dc84:	1c28      	adds	r0, r5, #0
  32dc86:	1c21      	adds	r1, r4, #0
  32dc88:	6edb      	ldr	r3, [r3, #108]
  32dc8a:	4798      	blx	r3
  32dc8c:	9906      	ldr	r1, [sp, #24]
  32dc8e:	9a06      	ldr	r2, [sp, #24]
  32dc90:	69a8      	ldr	r0, [r5, #24]
  32dc92:	7809      	ldrb	r1, [r1, #0]
  32dc94:	ab0a      	add	r3, sp, #40
  32dc96:	469a      	mov	sl, r3
  32dc98:	9103      	str	r1, [sp, #12]
  32dc9a:	8852      	ldrh	r2, [r2, #2]
  32dc9c:	682b      	ldr	r3, [r5, #0]
  32dc9e:	4683      	mov	fp, r0
  32dca0:	4691      	mov	r9, r2
  32dca2:	6ddb      	ldr	r3, [r3, #92]
  32dca4:	4650      	mov	r0, sl
  32dca6:	1c29      	adds	r1, r5, #0
  32dca8:	4798      	blx	r3
  32dcaa:	4658      	mov	r0, fp
  32dcac:	9903      	ldr	r1, [sp, #12]
  32dcae:	464a      	mov	r2, r9
  32dcb0:	4653      	mov	r3, sl
  32dcb2:	f781 ff37 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  32dcb6:	682b      	ldr	r3, [r5, #0]
  32dcb8:	1c28      	adds	r0, r5, #0
  32dcba:	1c21      	adds	r1, r4, #0
  32dcbc:	6edb      	ldr	r3, [r3, #108]
  32dcbe:	4798      	blx	r3
  32dcc0:	1c28      	adds	r0, r5, #0
  32dcc2:	f76f fd57 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  32dcc6:	2800      	cmp	r0, #0
  32dcc8:	d02d      	beq.n	32dd26 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x366>
  32dcca:	209c      	movs	r0, #156
  32dccc:	0081      	lsls	r1, r0, #2
  32dcce:	5868      	ldr	r0, [r5, r1]
  32dcd0:	468a      	mov	sl, r1
  32dcd2:	2800      	cmp	r0, #0
  32dcd4:	d00b      	beq.n	32dcee <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x32e>
  32dcd6:	6802      	ldr	r2, [r0, #0]
  32dcd8:	239c      	movs	r3, #156
  32dcda:	1c39      	adds	r1, r7, #0
  32dcdc:	58d3      	ldr	r3, [r2, r3]
  32dcde:	4798      	blx	r3
  32dce0:	4652      	mov	r2, sl
  32dce2:	58a8      	ldr	r0, [r5, r2]
  32dce4:	23a4      	movs	r3, #164
  32dce6:	1c21      	adds	r1, r4, #0
  32dce8:	6802      	ldr	r2, [r0, #0]
  32dcea:	58d3      	ldr	r3, [r2, r3]
  32dcec:	4798      	blx	r3
  32dcee:	9904      	ldr	r1, [sp, #16]
  32dcf0:	222c      	movs	r2, #44
  32dcf2:	4640      	mov	r0, r8
  32dcf4:	5cb2      	ldrb	r2, [r6, r2]
  32dcf6:	5843      	ldr	r3, [r0, r1]
  32dcf8:	0092      	lsls	r2, r2, #2
  32dcfa:	58d3      	ldr	r3, [r2, r3]
  32dcfc:	681b      	ldr	r3, [r3, #0]
  32dcfe:	2b11      	cmp	r3, #17
  32dd00:	d011      	beq.n	32dd26 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x366>
  32dd02:	1c28      	adds	r0, r5, #0
  32dd04:	f019 fe40 	bl	347988 <_ZN7Vehicle8setSpeedEv>
  32dd08:	6928      	ldr	r0, [r5, #16]
  32dd0a:	23b8      	movs	r3, #184
  32dd0c:	2101      	movs	r1, #1
  32dd0e:	6802      	ldr	r2, [r0, #0]
  32dd10:	58d3      	ldr	r3, [r2, r3]
  32dd12:	4798      	blx	r3
  32dd14:	9807      	ldr	r0, [sp, #28]
  32dd16:	4642      	mov	r2, r8
  32dd18:	1c29      	adds	r1, r5, #0
  32dd1a:	5813      	ldr	r3, [r2, r0]
  32dd1c:	2201      	movs	r2, #1
  32dd1e:	4252      	negs	r2, r2
  32dd20:	6818      	ldr	r0, [r3, #0]
  32dd22:	f771 fab3 	bl	29f28c <_ZN17GameObjectManager17spawnNPCInVehicleEP7Vehiclei>
  32dd26:	1c28      	adds	r0, r5, #0
  32dd28:	f773 ffba 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  32dd2c:	69e8      	ldr	r0, [r5, #28]
  32dd2e:	2800      	cmp	r0, #0
  32dd30:	d001      	beq.n	32dd36 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x376>
  32dd32:	f753 fb71 	bl	281418 <_ZdaPv>
  32dd36:	2300      	movs	r3, #0
  32dd38:	61eb      	str	r3, [r5, #28]
  32dd3a:	e6da      	b.n	32daf2 <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x132>
  32dd3c:	2140      	movs	r1, #64
  32dd3e:	a813      	add	r0, sp, #76
  32dd40:	4689      	mov	r9, r1
  32dd42:	ac23      	add	r4, sp, #140
  32dd44:	4682      	mov	sl, r0
  32dd46:	e66a      	b.n	32da1e <_ZN9SpawnZone5spawnERK14SpawnPointInfo+0x5e>
  32dd48:	f750 ed82 	blx	27e850 <_stack+0x1fe850>
