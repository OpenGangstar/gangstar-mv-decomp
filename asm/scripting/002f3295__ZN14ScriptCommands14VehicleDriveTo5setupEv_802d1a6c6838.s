/* _ZN14ScriptCommands14VehicleDriveTo5setupEv
 * ScriptCommands::VehicleDriveTo::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72422
 * Address: 0x002f3295  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72422
 * Status: analysis listing
 */

002f3294 <_ZN14ScriptCommands14VehicleDriveTo5setupEv>:
  2f3294:	b5f0      	push	{r4, r5, r6, r7, lr}
  2f3296:	1c04      	adds	r4, r0, #0
  2f3298:	6a21      	ldr	r1, [r4, #32]
  2f329a:	b08b      	sub	sp, #44
  2f329c:	6840      	ldr	r0, [r0, #4]
  2f329e:	f7f4 fdeb 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f32a2:	6863      	ldr	r3, [r4, #4]
  2f32a4:	1c07      	adds	r7, r0, #0
  2f32a6:	4d22      	ldr	r5, [pc, #136]	(2f3330 <_ZN14ScriptCommands14VehicleDriveTo5setupEv+0x9c>)
  2f32a8:	6158      	str	r0, [r3, #20]
  2f32aa:	6860      	ldr	r0, [r4, #4]
  2f32ac:	6961      	ldr	r1, [r4, #20]
  2f32ae:	f7f4 fde3 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f32b2:	23a0      	movs	r3, #160
  2f32b4:	009b      	lsls	r3, r3, #2
  2f32b6:	58fc      	ldr	r4, [r7, r3]
  2f32b8:	447d      	add	r5, pc
  2f32ba:	1c06      	adds	r6, r0, #0
  2f32bc:	2c00      	cmp	r4, #0
  2f32be:	d022      	beq.n	2f3306 <_ZN14ScriptCommands14VehicleDriveTo5setupEv+0x72>
  2f32c0:	4b1c      	ldr	r3, [pc, #112]	(2f3334 <_ZN14ScriptCommands14VehicleDriveTo5setupEv+0xa0>)
  2f32c2:	58eb      	ldr	r3, [r5, r3]
  2f32c4:	781b      	ldrb	r3, [r3, #0]
  2f32c6:	2b00      	cmp	r3, #0
  2f32c8:	d00e      	beq.n	2f32e8 <_ZN14ScriptCommands14VehicleDriveTo5setupEv+0x54>
  2f32ca:	6833      	ldr	r3, [r6, #0]
  2f32cc:	a807      	add	r0, sp, #28
  2f32ce:	1c31      	adds	r1, r6, #0
  2f32d0:	6ddb      	ldr	r3, [r3, #92]
  2f32d2:	4798      	blx	r3
  2f32d4:	6833      	ldr	r3, [r6, #0]
  2f32d6:	a804      	add	r0, sp, #16
  2f32d8:	1c31      	adds	r1, r6, #0
  2f32da:	6ddb      	ldr	r3, [r3, #92]
  2f32dc:	4798      	blx	r3
  2f32de:	6833      	ldr	r3, [r6, #0]
  2f32e0:	a801      	add	r0, sp, #4
  2f32e2:	1c31      	adds	r1, r6, #0
  2f32e4:	6ddb      	ldr	r3, [r3, #92]
  2f32e6:	4798      	blx	r3
  2f32e8:	6823      	ldr	r3, [r4, #0]
  2f32ea:	1c31      	adds	r1, r6, #0
  2f32ec:	1c20      	adds	r0, r4, #0
  2f32ee:	69db      	ldr	r3, [r3, #28]
  2f32f0:	4798      	blx	r3
  2f32f2:	4a11      	ldr	r2, [pc, #68]	(2f3338 <_ZN14ScriptCommands14VehicleDriveTo5setupEv+0xa4>)
  2f32f4:	4911      	ldr	r1, [pc, #68]	(2f333c <_ZN14ScriptCommands14VehicleDriveTo5setupEv+0xa8>)
  2f32f6:	b00b      	add	sp, #44
  2f32f8:	58a3      	ldr	r3, [r4, r2]
  2f32fa:	4019      	ands	r1, r3
  2f32fc:	2380      	movs	r3, #128
  2f32fe:	041b      	lsls	r3, r3, #16
  2f3300:	430b      	orrs	r3, r1
  2f3302:	50a3      	str	r3, [r4, r2]
  2f3304:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2f3306:	4b0e      	ldr	r3, [pc, #56]	(2f3340 <_ZN14ScriptCommands14VehicleDriveTo5setupEv+0xac>)
  2f3308:	2201      	movs	r2, #1
  2f330a:	1c39      	adds	r1, r7, #0
  2f330c:	58eb      	ldr	r3, [r5, r3]
  2f330e:	4252      	negs	r2, r2
  2f3310:	6818      	ldr	r0, [r3, #0]
  2f3312:	f7ab ffbb 	bl	29f28c <_ZN17GameObjectManager17spawnNPCInVehicleEP7Vehiclei>
  2f3316:	6802      	ldr	r2, [r0, #0]
  2f3318:	23b6      	movs	r3, #182
  2f331a:	005b      	lsls	r3, r3, #1
  2f331c:	58d3      	ldr	r3, [r2, r3]
  2f331e:	1c04      	adds	r4, r0, #0
  2f3320:	4798      	blx	r3
  2f3322:	4b08      	ldr	r3, [pc, #32]	(2f3344 <_ZN14ScriptCommands14VehicleDriveTo5setupEv+0xb0>)
  2f3324:	58eb      	ldr	r3, [r5, r3]
  2f3326:	6819      	ldr	r1, [r3, #0]
  2f3328:	f7d4 ff20 	bl	2c816c <_ZN12AIController11setBehaviorEPK8Behavior>
  2f332c:	e7c8      	b.n	2f32c0 <_ZN14ScriptCommands14VehicleDriveTo5setupEv+0x2c>
  2f332e:	46c0      	nop			(mov r8, r8)
  2f3330:	003808cc 	.word	0x003808cc
  2f3334:	000031dc 	.word	0x000031dc
  2f3338:	00000584 	.word	0x00000584
  2f333c:	ff9fffff 	.word	0xff9fffff
  2f3340:	000021ac 	.word	0x000021ac
  2f3344:	000021e4 	.word	0x000021e4
