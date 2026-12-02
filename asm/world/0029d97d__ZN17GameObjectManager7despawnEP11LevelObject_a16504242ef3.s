/* _ZN17GameObjectManager7despawnEP11LevelObject
 * GameObjectManager::despawn(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50008
 * Address: 0x0029d97d  Size: 0x88
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50008
 * Status: analysis listing
 */

0029d97c <_ZN17GameObjectManager7despawnEP11LevelObject>:
  29d97c:	b570      	push	{r4, r5, r6, lr}
  29d97e:	1c06      	adds	r6, r0, #0
  29d980:	1c0c      	adds	r4, r1, #0
  29d982:	f085 fe3f 	bl	323604 <_ZN4Lock11getInstanceEv>
  29d986:	4d1d      	ldr	r5, [pc, #116]	(29d9fc <_ZN17GameObjectManager7despawnEP11LevelObject+0x80>)
  29d988:	6843      	ldr	r3, [r0, #4]
  29d98a:	447d      	add	r5, pc
  29d98c:	429c      	cmp	r4, r3
  29d98e:	d02e      	beq.n	29d9ee <_ZN17GameObjectManager7despawnEP11LevelObject+0x72>
  29d990:	69e3      	ldr	r3, [r4, #28]
  29d992:	2b00      	cmp	r3, #0
  29d994:	d007      	beq.n	29d9a6 <_ZN17GameObjectManager7despawnEP11LevelObject+0x2a>
  29d996:	6822      	ldr	r2, [r4, #0]
  29d998:	23ac      	movs	r3, #172
  29d99a:	1c20      	adds	r0, r4, #0
  29d99c:	58d3      	ldr	r3, [r2, r3]
  29d99e:	68e5      	ldr	r5, [r4, #12]
  29d9a0:	4798      	blx	r3
  29d9a2:	1c28      	adds	r0, r5, #0
  29d9a4:	bd70      	pop	{r4, r5, r6, pc}
  29d9a6:	6823      	ldr	r3, [r4, #0]
  29d9a8:	1c20      	adds	r0, r4, #0
  29d9aa:	6c9b      	ldr	r3, [r3, #72]
  29d9ac:	4798      	blx	r3
  29d9ae:	88a3      	ldrh	r3, [r4, #4]
  29d9b0:	05da      	lsls	r2, r3, #23
  29d9b2:	d515      	bpl.n	29d9e0 <_ZN17GameObjectManager7despawnEP11LevelObject+0x64>
  29d9b4:	4b12      	ldr	r3, [pc, #72]	(29da00 <_ZN17GameObjectManager7despawnEP11LevelObject+0x84>)
  29d9b6:	58ea      	ldr	r2, [r5, r3]
  29d9b8:	2324      	movs	r3, #36
  29d9ba:	5ce3      	ldrb	r3, [r4, r3]
  29d9bc:	56d3      	ldrsb	r3, [r2, r3]
  29d9be:	2b08      	cmp	r3, #8
  29d9c0:	d109      	bne.n	29d9d6 <_ZN17GameObjectManager7despawnEP11LevelObject+0x5a>
  29d9c2:	1c20      	adds	r0, r4, #0
  29d9c4:	f08f fad4 	bl	32cf70 <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject>
  29d9c8:	6833      	ldr	r3, [r6, #0]
  29d9ca:	1c30      	adds	r0, r6, #0
  29d9cc:	1c21      	adds	r1, r4, #0
  29d9ce:	689b      	ldr	r3, [r3, #8]
  29d9d0:	4798      	blx	r3
  29d9d2:	1c05      	adds	r5, r0, #0
  29d9d4:	e7e5      	b.n	29d9a2 <_ZN17GameObjectManager7despawnEP11LevelObject+0x26>
  29d9d6:	1c20      	adds	r0, r4, #0
  29d9d8:	f7ff fecc 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  29d9dc:	2800      	cmp	r0, #0
  29d9de:	d1f0      	bne.n	29d9c2 <_ZN17GameObjectManager7despawnEP11LevelObject+0x46>
  29d9e0:	6833      	ldr	r3, [r6, #0]
  29d9e2:	1c30      	adds	r0, r6, #0
  29d9e4:	1c21      	adds	r1, r4, #0
  29d9e6:	68db      	ldr	r3, [r3, #12]
  29d9e8:	4798      	blx	r3
  29d9ea:	1c05      	adds	r5, r0, #0
  29d9ec:	e7d9      	b.n	29d9a2 <_ZN17GameObjectManager7despawnEP11LevelObject+0x26>
  29d9ee:	f085 fe09 	bl	323604 <_ZN4Lock11getInstanceEv>
  29d9f2:	2100      	movs	r1, #0
  29d9f4:	f085 fba2 	bl	32313c <_ZN4Lock9setTargetEP11LevelObject>
  29d9f8:	e7ca      	b.n	29d990 <_ZN17GameObjectManager7despawnEP11LevelObject+0x14>
  29d9fa:	46c0      	nop			(mov r8, r8)
  29d9fc:	003d61fa 	.word	0x003d61fa
  29da00:	000005a4 	.word	0x000005a4
