/* _ZN17GameObjectManager17spawnNPCInVehicleEP7Vehiclei
 * GameObjectManager::spawnNPCInVehicle(Vehicle*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71803
 * Address: 0x0029f28d  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71803
 * Status: analysis listing
 */

0029f28c <_ZN17GameObjectManager17spawnNPCInVehicleEP7Vehiclei>:
  29f28c:	b5f0      	push	{r4, r5, r6, r7, lr}
  29f28e:	4657      	mov	r7, sl
  29f290:	4646      	mov	r6, r8
  29f292:	b4c0      	push	{r6, r7}
  29f294:	4e28      	ldr	r6, [pc, #160]	(29f338 <_ZN17GameObjectManager17spawnNPCInVehicleEP7Vehiclei+0xac>)
  29f296:	b087      	sub	sp, #28
  29f298:	4680      	mov	r8, r0
  29f29a:	447e      	add	r6, pc
  29f29c:	1c0d      	adds	r5, r1, #0
  29f29e:	1c53      	adds	r3, r2, #1
  29f2a0:	d03b      	beq.n	29f31a <_ZN17GameObjectManager17spawnNPCInVehicleEP7Vehiclei+0x8e>
  29f2a2:	1c11      	adds	r1, r2, #0
  29f2a4:	4640      	mov	r0, r8
  29f2a6:	f7ff fdd3 	bl	29ee50 <_ZN17GameObjectManager15SpawnGameObjectEi>
  29f2aa:	1c04      	adds	r4, r0, #0
  29f2ac:	1c21      	adds	r1, r4, #0
  29f2ae:	1c28      	adds	r0, r5, #0
  29f2b0:	f0a7 f9f2 	bl	346698 <_ZN7Vehicle9setDriverEP9Character>
  29f2b4:	6823      	ldr	r3, [r4, #0]
  29f2b6:	af03      	add	r7, sp, #12
  29f2b8:	1c38      	adds	r0, r7, #0
  29f2ba:	6edb      	ldr	r3, [r3, #108]
  29f2bc:	1c29      	adds	r1, r5, #0
  29f2be:	469a      	mov	sl, r3
  29f2c0:	682b      	ldr	r3, [r5, #0]
  29f2c2:	6ddb      	ldr	r3, [r3, #92]
  29f2c4:	4798      	blx	r3
  29f2c6:	1c39      	adds	r1, r7, #0
  29f2c8:	1c20      	adds	r0, r4, #0
  29f2ca:	47d0      	blx	sl
  29f2cc:	6823      	ldr	r3, [r4, #0]
  29f2ce:	1c20      	adds	r0, r4, #0
  29f2d0:	6c5b      	ldr	r3, [r3, #68]
  29f2d2:	4798      	blx	r3
  29f2d4:	6823      	ldr	r3, [r4, #0]
  29f2d6:	1c29      	adds	r1, r5, #0
  29f2d8:	4668      	mov	r0, sp
  29f2da:	6edb      	ldr	r3, [r3, #108]
  29f2dc:	469a      	mov	sl, r3
  29f2de:	682b      	ldr	r3, [r5, #0]
  29f2e0:	6ddb      	ldr	r3, [r3, #92]
  29f2e2:	4798      	blx	r3
  29f2e4:	4669      	mov	r1, sp
  29f2e6:	1c20      	adds	r0, r4, #0
  29f2e8:	47d0      	blx	sl
  29f2ea:	f7ff ffaf 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  29f2ee:	1c2a      	adds	r2, r5, #0
  29f2f0:	1c21      	adds	r1, r4, #0
  29f2f2:	f090 fe45 	bl	32ff80 <_ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle>
  29f2f6:	1c29      	adds	r1, r5, #0
  29f2f8:	1c20      	adds	r0, r4, #0
  29f2fa:	f071 fce9 	bl	310cd0 <_ZN9Character13initInVehicleEP7Vehicle>
  29f2fe:	4b0f      	ldr	r3, [pc, #60]	(29f33c <_ZN17GameObjectManager17spawnNPCInVehicleEP7Vehiclei+0xb0>)
  29f300:	4640      	mov	r0, r8
  29f302:	58f2      	ldr	r2, [r6, r3]
  29f304:	2324      	movs	r3, #36
  29f306:	5ce3      	ldrb	r3, [r4, r3]
  29f308:	56d1      	ldrsb	r1, [r2, r3]
  29f30a:	f7fe facd 	bl	29d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>
  29f30e:	b007      	add	sp, #28
  29f310:	1c20      	adds	r0, r4, #0
  29f312:	bc0c      	pop	{r2, r3}
  29f314:	4690      	mov	r8, r2
  29f316:	469a      	mov	sl, r3
  29f318:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29f31a:	f7df ef56 	blx	27f1c8 <_stack+0x1ff1c8>
  29f31e:	23ce      	movs	r3, #206
  29f320:	009b      	lsls	r3, r3, #2
  29f322:	58ec      	ldr	r4, [r5, r3]
  29f324:	23cf      	movs	r3, #207
  29f326:	009b      	lsls	r3, r3, #2
  29f328:	58e9      	ldr	r1, [r5, r3]
  29f32a:	1b09      	subs	r1, r1, r4
  29f32c:	1089      	asrs	r1, r1, #2
  29f32e:	f7df ee0e 	blx	27ef4c <_stack+0x1fef4c>
  29f332:	0089      	lsls	r1, r1, #2
  29f334:	590a      	ldr	r2, [r1, r4]
  29f336:	e7b4      	b.n	29f2a2 <_ZN17GameObjectManager17spawnNPCInVehicleEP7Vehiclei+0x16>
  29f338:	003d48ea 	.word	0x003d48ea
  29f33c:	000005a4 	.word	0x000005a4
