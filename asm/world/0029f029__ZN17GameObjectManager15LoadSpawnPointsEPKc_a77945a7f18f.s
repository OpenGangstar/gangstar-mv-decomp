/* _ZN17GameObjectManager15LoadSpawnPointsEPKc
 * GameObjectManager::LoadSpawnPoints(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64682
 * Address: 0x0029f029  Size: 0xe0
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64682
 * Status: analysis listing
 */

0029f028 <_ZN17GameObjectManager15LoadSpawnPointsEPKc>:
  29f028:	b5f0      	push	{r4, r5, r6, r7, lr}
  29f02a:	465f      	mov	r7, fp
  29f02c:	4656      	mov	r6, sl
  29f02e:	464d      	mov	r5, r9
  29f030:	4644      	mov	r4, r8
  29f032:	b4f0      	push	{r4, r5, r6, r7}
  29f034:	4a2e      	ldr	r2, [pc, #184]	(29f0f0 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0xc8>)
  29f036:	4b2f      	ldr	r3, [pc, #188]	(29f0f4 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0xcc>)
  29f038:	4c2f      	ldr	r4, [pc, #188]	(29f0f8 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0xd0>)
  29f03a:	4690      	mov	r8, r2
  29f03c:	44f8      	add	r8, pc
  29f03e:	4699      	mov	r9, r3
  29f040:	4642      	mov	r2, r8
  29f042:	444a      	add	r2, r9
  29f044:	6813      	ldr	r3, [r2, #0]
  29f046:	4a2d      	ldr	r2, [pc, #180]	(29f0fc <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0xd4>)
  29f048:	44a5      	add	sp, r4
  29f04a:	681b      	ldr	r3, [r3, #0]
  29f04c:	446a      	add	r2, sp
  29f04e:	ac01      	add	r4, sp, #4
  29f050:	6013      	str	r3, [r2, #0]
  29f052:	ab05      	add	r3, sp, #20
  29f054:	469a      	mov	sl, r3
  29f056:	2201      	movs	r2, #1
  29f058:	4683      	mov	fp, r0
  29f05a:	1c18      	adds	r0, r3, #0
  29f05c:	f0ca ff4a 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  29f060:	1c20      	adds	r0, r4, #0
  29f062:	4651      	mov	r1, sl
  29f064:	2200      	movs	r2, #0
  29f066:	f0ca fc71 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  29f06a:	1c20      	adds	r0, r4, #0
  29f06c:	f0ca fafa 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29f070:	1e07      	subs	r7, r0, #0
  29f072:	dd21      	ble.n	29f0b8 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0x90>
  29f074:	2500      	movs	r5, #0
  29f076:	e00c      	b.n	29f092 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0x6a>
  29f078:	1c20      	adds	r0, r4, #0
  29f07a:	f0ca fac7 	bl	36960c <_ZNK10DataStream4TellEv>
  29f07e:	4286      	cmp	r6, r0
  29f080:	d004      	beq.n	29f08c <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0x64>
  29f082:	1c20      	adds	r0, r4, #0
  29f084:	1c31      	adds	r1, r6, #0
  29f086:	2200      	movs	r2, #0
  29f088:	f0ca faba 	bl	369600 <_ZN10DataStream4SeekEii>
  29f08c:	3501      	adds	r5, #1
  29f08e:	42af      	cmp	r7, r5
  29f090:	dd12      	ble.n	29f0b8 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0x90>
  29f092:	1c20      	adds	r0, r4, #0
  29f094:	f0ca fae6 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29f098:	1c06      	adds	r6, r0, #0
  29f09a:	1c20      	adds	r0, r4, #0
  29f09c:	f0ca fab6 	bl	36960c <_ZNK10DataStream4TellEv>
  29f0a0:	1986      	adds	r6, r0, r6
  29f0a2:	1c20      	adds	r0, r4, #0
  29f0a4:	f0ca fbb8 	bl	369818 <_ZN10DataStream5Peek4Ev>
  29f0a8:	380c      	subs	r0, #12
  29f0aa:	2801      	cmp	r0, #1
  29f0ac:	d8e4      	bhi.n	29f078 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0x50>
  29f0ae:	4658      	mov	r0, fp
  29f0b0:	1c21      	adds	r1, r4, #0
  29f0b2:	f7ff fbd5 	bl	29e860 <_ZN17GameObjectManager14LoadGameObjectER10DataStream>
  29f0b6:	e7df      	b.n	29f078 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0x50>
  29f0b8:	4b11      	ldr	r3, [pc, #68]	(29f100 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0xd8>)
  29f0ba:	4641      	mov	r1, r8
  29f0bc:	4650      	mov	r0, sl
  29f0be:	58cb      	ldr	r3, [r1, r3]
  29f0c0:	3308      	adds	r3, #8
  29f0c2:	9301      	str	r3, [sp, #4]
  29f0c4:	f0ca ff7c 	bl	369fc0 <_ZN9ResStreamD1Ev>
  29f0c8:	4642      	mov	r2, r8
  29f0ca:	444a      	add	r2, r9
  29f0cc:	490b      	ldr	r1, [pc, #44]	(29f0fc <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0xd4>)
  29f0ce:	6813      	ldr	r3, [r2, #0]
  29f0d0:	4469      	add	r1, sp
  29f0d2:	680a      	ldr	r2, [r1, #0]
  29f0d4:	681b      	ldr	r3, [r3, #0]
  29f0d6:	429a      	cmp	r2, r3
  29f0d8:	d107      	bne.n	29f0ea <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0xc2>
  29f0da:	4b0a      	ldr	r3, [pc, #40]	(29f104 <_ZN17GameObjectManager15LoadSpawnPointsEPKc+0xdc>)
  29f0dc:	449d      	add	sp, r3
  29f0de:	bc3c      	pop	{r2, r3, r4, r5}
  29f0e0:	4690      	mov	r8, r2
  29f0e2:	4699      	mov	r9, r3
  29f0e4:	46a2      	mov	sl, r4
  29f0e6:	46ab      	mov	fp, r5
  29f0e8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29f0ea:	f7df ebb2 	blx	27e850 <_stack+0x1fe850>
  29f0ee:	46c0      	nop			(mov r8, r8)
  29f0f0:	003d4b48 	.word	0x003d4b48
  29f0f4:	00002ec8 	.word	0x00002ec8
  29f0f8:	fffffbc4 	.word	0xfffffbc4
  29f0fc:	00000434 	.word	0x00000434
  29f100:	00002348 	.word	0x00002348
  29f104:	0000043c 	.word	0x0000043c
