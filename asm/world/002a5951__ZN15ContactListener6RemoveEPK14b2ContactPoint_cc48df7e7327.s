/* _ZN15ContactListener6RemoveEPK14b2ContactPoint
 * ContactListener::Remove(b2ContactPoint const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66609
 * Address: 0x002a5951  Size: 0x104
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ContactListener; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66609
 * Status: analysis listing
 */

002a5950 <_ZN15ContactListener6RemoveEPK14b2ContactPoint>:
  2a5950:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2a5952:	680b      	ldr	r3, [r1, #0]
  2a5954:	1c0c      	adds	r4, r1, #0
  2a5956:	2290      	movs	r2, #144
  2a5958:	68d9      	ldr	r1, [r3, #12]
  2a595a:	2500      	movs	r5, #0
  2a595c:	588a      	ldr	r2, [r1, r2]
  2a595e:	2a00      	cmp	r2, #0
  2a5960:	d000      	beq.n	2a5964 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x14>
  2a5962:	6815      	ldr	r5, [r2, #0]
  2a5964:	6862      	ldr	r2, [r4, #4]
  2a5966:	2190      	movs	r1, #144
  2a5968:	2600      	movs	r6, #0
  2a596a:	68d0      	ldr	r0, [r2, #12]
  2a596c:	5841      	ldr	r1, [r0, r1]
  2a596e:	2900      	cmp	r1, #0
  2a5970:	d000      	beq.n	2a5974 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x24>
  2a5972:	680e      	ldr	r6, [r1, #0]
  2a5974:	2728      	movs	r7, #40
  2a5976:	5dd9      	ldrb	r1, [r3, r7]
  2a5978:	2900      	cmp	r1, #0
  2a597a:	d002      	beq.n	2a5982 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x32>
  2a597c:	685b      	ldr	r3, [r3, #4]
  2a597e:	2b00      	cmp	r3, #0
  2a5980:	d04d      	beq.n	2a5a1e <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0xce>
  2a5982:	2728      	movs	r7, #40
  2a5984:	5dd3      	ldrb	r3, [r2, r7]
  2a5986:	2b00      	cmp	r3, #0
  2a5988:	d11c      	bne.n	2a59c4 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x74>
  2a598a:	6823      	ldr	r3, [r4, #0]
  2a598c:	2728      	movs	r7, #40
  2a598e:	5ddb      	ldrb	r3, [r3, r7]
  2a5990:	2b00      	cmp	r3, #0
  2a5992:	d027      	beq.n	2a59e4 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x94>
  2a5994:	2d00      	cmp	r5, #0
  2a5996:	d025      	beq.n	2a59e4 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x94>
  2a5998:	1c28      	adds	r0, r5, #0
  2a599a:	f7f7 feeb 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2a599e:	2800      	cmp	r0, #0
  2a59a0:	d020      	beq.n	2a59e4 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x94>
  2a59a2:	2e00      	cmp	r6, #0
  2a59a4:	d01e      	beq.n	2a59e4 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x94>
  2a59a6:	6863      	ldr	r3, [r4, #4]
  2a59a8:	5ddb      	ldrb	r3, [r3, r7]
  2a59aa:	2b00      	cmp	r3, #0
  2a59ac:	d109      	bne.n	2a59c2 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x72>
  2a59ae:	1c30      	adds	r0, r6, #0
  2a59b0:	f7f7 fee0 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2a59b4:	2800      	cmp	r0, #0
  2a59b6:	d041      	beq.n	2a5a3c <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0xec>
  2a59b8:	23a9      	movs	r3, #169
  2a59ba:	009b      	lsls	r3, r3, #2
  2a59bc:	58ea      	ldr	r2, [r5, r3]
  2a59be:	3a01      	subs	r2, #1
  2a59c0:	50ea      	str	r2, [r5, r3]
  2a59c2:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2a59c4:	6853      	ldr	r3, [r2, #4]
  2a59c6:	2b00      	cmp	r3, #0
  2a59c8:	d1df      	bne.n	2a598a <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x3a>
  2a59ca:	1c30      	adds	r0, r6, #0
  2a59cc:	f7f8 fd8e 	bl	29e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>
  2a59d0:	2800      	cmp	r0, #0
  2a59d2:	d0da      	beq.n	2a598a <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x3a>
  2a59d4:	6823      	ldr	r3, [r4, #0]
  2a59d6:	5ddb      	ldrb	r3, [r3, r7]
  2a59d8:	2b00      	cmp	r3, #0
  2a59da:	d1f2      	bne.n	2a59c2 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x72>
  2a59dc:	1c30      	adds	r0, r6, #0
  2a59de:	f098 fbb1 	bl	33e144 <_ZN10Helicopter21cleanupRotorCollisionEv>
  2a59e2:	e7ee      	b.n	2a59c2 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x72>
  2a59e4:	6863      	ldr	r3, [r4, #4]
  2a59e6:	2728      	movs	r7, #40
  2a59e8:	5ddb      	ldrb	r3, [r3, r7]
  2a59ea:	2b00      	cmp	r3, #0
  2a59ec:	d0e9      	beq.n	2a59c2 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x72>
  2a59ee:	2e00      	cmp	r6, #0
  2a59f0:	d0e7      	beq.n	2a59c2 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x72>
  2a59f2:	1c30      	adds	r0, r6, #0
  2a59f4:	f7f7 febe 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2a59f8:	2800      	cmp	r0, #0
  2a59fa:	d0e2      	beq.n	2a59c2 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x72>
  2a59fc:	2d00      	cmp	r5, #0
  2a59fe:	d0e0      	beq.n	2a59c2 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x72>
  2a5a00:	6823      	ldr	r3, [r4, #0]
  2a5a02:	5ddb      	ldrb	r3, [r3, r7]
  2a5a04:	2b00      	cmp	r3, #0
  2a5a06:	d1dc      	bne.n	2a59c2 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x72>
  2a5a08:	1c28      	adds	r0, r5, #0
  2a5a0a:	f7f7 feb3 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2a5a0e:	2800      	cmp	r0, #0
  2a5a10:	d01a      	beq.n	2a5a48 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0xf8>
  2a5a12:	23a9      	movs	r3, #169
  2a5a14:	009b      	lsls	r3, r3, #2
  2a5a16:	58f2      	ldr	r2, [r6, r3]
  2a5a18:	3a01      	subs	r2, #1
  2a5a1a:	50f2      	str	r2, [r6, r3]
  2a5a1c:	e7d1      	b.n	2a59c2 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x72>
  2a5a1e:	1c28      	adds	r0, r5, #0
  2a5a20:	f7f8 fd64 	bl	29e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>
  2a5a24:	2800      	cmp	r0, #0
  2a5a26:	d101      	bne.n	2a5a2c <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0xdc>
  2a5a28:	6862      	ldr	r2, [r4, #4]
  2a5a2a:	e7aa      	b.n	2a5982 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x32>
  2a5a2c:	6863      	ldr	r3, [r4, #4]
  2a5a2e:	5ddb      	ldrb	r3, [r3, r7]
  2a5a30:	2b00      	cmp	r3, #0
  2a5a32:	d1c6      	bne.n	2a59c2 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x72>
  2a5a34:	1c28      	adds	r0, r5, #0
  2a5a36:	f098 fb85 	bl	33e144 <_ZN10Helicopter21cleanupRotorCollisionEv>
  2a5a3a:	e7c2      	b.n	2a59c2 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x72>
  2a5a3c:	1c30      	adds	r0, r6, #0
  2a5a3e:	f7f7 feff 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2a5a42:	2800      	cmp	r0, #0
  2a5a44:	d0bd      	beq.n	2a59c2 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x72>
  2a5a46:	e7b7      	b.n	2a59b8 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x68>
  2a5a48:	1c28      	adds	r0, r5, #0
  2a5a4a:	f7f7 fef9 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2a5a4e:	2800      	cmp	r0, #0
  2a5a50:	d0b7      	beq.n	2a59c2 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0x72>
  2a5a52:	e7de      	b.n	2a5a12 <_ZN15ContactListener6RemoveEPK14b2ContactPoint+0xc2>
