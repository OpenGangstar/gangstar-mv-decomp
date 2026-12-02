/* _ZN9Character24finishThrownOutOfVehicleEv
 * Character::finishThrownOutOfVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49017
 * Address: 0x0030f2d5  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49017
 * Status: analysis listing
 */

0030f2d4 <_ZN9Character24finishThrownOutOfVehicleEv>:
  30f2d4:	b570      	push	{r4, r5, r6, lr}
  30f2d6:	4b2d      	ldr	r3, [pc, #180]	(30f38c <_ZN9Character24finishThrownOutOfVehicleEv+0xb8>)
  30f2d8:	2200      	movs	r2, #0
  30f2da:	4d2d      	ldr	r5, [pc, #180]	(30f390 <_ZN9Character24finishThrownOutOfVehicleEv+0xbc>)
  30f2dc:	54c2      	strb	r2, [r0, r3]
  30f2de:	3332      	adds	r3, #50
  30f2e0:	33ff      	adds	r3, #255
  30f2e2:	58c1      	ldr	r1, [r0, r3]
  30f2e4:	4a2b      	ldr	r2, [pc, #172]	(30f394 <_ZN9Character24finishThrownOutOfVehicleEv+0xc0>)
  30f2e6:	447d      	add	r5, pc
  30f2e8:	1c04      	adds	r4, r0, #0
  30f2ea:	400a      	ands	r2, r1
  30f2ec:	50c2      	str	r2, [r0, r3]
  30f2ee:	f7fd f8bf 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  30f2f2:	2800      	cmp	r0, #0
  30f2f4:	d126      	bne.n	30f344 <_ZN9Character24finishThrownOutOfVehicleEv+0x70>
  30f2f6:	4b28      	ldr	r3, [pc, #160]	(30f398 <_ZN9Character24finishThrownOutOfVehicleEv+0xc4>)
  30f2f8:	2201      	movs	r2, #1
  30f2fa:	54e2      	strb	r2, [r4, r3]
  30f2fc:	3393      	adds	r3, #147
  30f2fe:	58e3      	ldr	r3, [r4, r3]
  30f300:	2b00      	cmp	r3, #0
  30f302:	d03f      	beq.n	30f384 <_ZN9Character24finishThrownOutOfVehicleEv+0xb0>
  30f304:	1c20      	adds	r0, r4, #0
  30f306:	f7fe f9bd 	bl	30d684 <_ZN9Character8fallDownEv>
  30f30a:	6823      	ldr	r3, [r4, #0]
  30f30c:	1c20      	adds	r0, r4, #0
  30f30e:	6a9b      	ldr	r3, [r3, #40]
  30f310:	4798      	blx	r3
  30f312:	2800      	cmp	r0, #0
  30f314:	d00a      	beq.n	30f32c <_ZN9Character24finishThrownOutOfVehicleEv+0x58>
  30f316:	6823      	ldr	r3, [r4, #0]
  30f318:	1c20      	adds	r0, r4, #0
  30f31a:	6a9b      	ldr	r3, [r3, #40]
  30f31c:	4798      	blx	r3
  30f31e:	4b1f      	ldr	r3, [pc, #124]	(30f39c <_ZN9Character24finishThrownOutOfVehicleEv+0xc8>)
  30f320:	2100      	movs	r1, #0
  30f322:	50e0      	str	r0, [r4, r3]
  30f324:	6823      	ldr	r3, [r4, #0]
  30f326:	1c20      	adds	r0, r4, #0
  30f328:	6a5b      	ldr	r3, [r3, #36]
  30f32a:	4798      	blx	r3
  30f32c:	1c20      	adds	r0, r4, #0
  30f32e:	f7fd f89f 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  30f332:	2800      	cmp	r0, #0
  30f334:	d005      	beq.n	30f342 <_ZN9Character24finishThrownOutOfVehicleEv+0x6e>
  30f336:	23ac      	movs	r3, #172
  30f338:	00db      	lsls	r3, r3, #3
  30f33a:	2200      	movs	r2, #0
  30f33c:	50e2      	str	r2, [r4, r3]
  30f33e:	4b18      	ldr	r3, [pc, #96]	(30f3a0 <_ZN9Character24finishThrownOutOfVehicleEv+0xcc>)
  30f340:	54e2      	strb	r2, [r4, r3]
  30f342:	bd70      	pop	{r4, r5, r6, pc}
  30f344:	6823      	ldr	r3, [r4, #0]
  30f346:	2686      	movs	r6, #134
  30f348:	0076      	lsls	r6, r6, #1
  30f34a:	599b      	ldr	r3, [r3, r6]
  30f34c:	1c20      	adds	r0, r4, #0
  30f34e:	4798      	blx	r3
  30f350:	2800      	cmp	r0, #0
  30f352:	d0d0      	beq.n	30f2f6 <_ZN9Character24finishThrownOutOfVehicleEv+0x22>
  30f354:	6823      	ldr	r3, [r4, #0]
  30f356:	1c20      	adds	r0, r4, #0
  30f358:	599b      	ldr	r3, [r3, r6]
  30f35a:	4798      	blx	r3
  30f35c:	f792 fca0 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  30f360:	283e      	cmp	r0, #62
  30f362:	d1c8      	bne.n	30f2f6 <_ZN9Character24finishThrownOutOfVehicleEv+0x22>
  30f364:	4b0f      	ldr	r3, [pc, #60]	(30f3a4 <_ZN9Character24finishThrownOutOfVehicleEv+0xd0>)
  30f366:	58eb      	ldr	r3, [r5, r3]
  30f368:	681e      	ldr	r6, [r3, #0]
  30f36a:	4b0f      	ldr	r3, [pc, #60]	(30f3a8 <_ZN9Character24finishThrownOutOfVehicleEv+0xd4>)
  30f36c:	58eb      	ldr	r3, [r5, r3]
  30f36e:	6818      	ldr	r0, [r3, #0]
  30f370:	2390      	movs	r3, #144
  30f372:	6802      	ldr	r2, [r0, #0]
  30f374:	58d3      	ldr	r3, [r2, r3]
  30f376:	4798      	blx	r3
  30f378:	2104      	movs	r1, #4
  30f37a:	1c02      	adds	r2, r0, #0
  30f37c:	1c30      	adds	r0, r6, #0
  30f37e:	f7b8 fe55 	bl	2c802c <_ZN13WeaponManager10lockWeaponEiR11WeaponInfos>
  30f382:	e7b8      	b.n	30f2f6 <_ZN9Character24finishThrownOutOfVehicleEv+0x22>
  30f384:	1c20      	adds	r0, r4, #0
  30f386:	f7fc ff1d 	bl	30c1c4 <_ZN9Character15clearFollowPathEv>
  30f38a:	e7bb      	b.n	30f304 <_ZN9Character24finishThrownOutOfVehicleEv+0x30>
  30f38c:	00000453 	.word	0x00000453
  30f390:	0036489e 	.word	0x0036489e
  30f394:	ff7ffbff 	.word	0xff7ffbff
  30f398:	00000451 	.word	0x00000451
  30f39c:	0000064c 	.word	0x0000064c
  30f3a0:	000005a6 	.word	0x000005a6
  30f3a4:	00001224 	.word	0x00001224
  30f3a8:	00002844 	.word	0x00002844
