/* _ZN7Vehicle7OnSpawnEv
 * Vehicle::OnSpawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53905
 * Address: 0x0034e2c5  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53905
 * Status: analysis listing
 */

0034e2c4 <_ZN7Vehicle7OnSpawnEv>:
  34e2c4:	b510      	push	{r4, lr}
  34e2c6:	4b24      	ldr	r3, [pc, #144]	(34e358 <_ZN7Vehicle7OnSpawnEv+0x94>)
  34e2c8:	4a24      	ldr	r2, [pc, #144]	(34e35c <_ZN7Vehicle7OnSpawnEv+0x98>)
  34e2ca:	1c04      	adds	r4, r0, #0
  34e2cc:	447b      	add	r3, pc
  34e2ce:	589a      	ldr	r2, [r3, r2]
  34e2d0:	2324      	movs	r3, #36
  34e2d2:	5cc3      	ldrb	r3, [r0, r3]
  34e2d4:	5cd3      	ldrb	r3, [r2, r3]
  34e2d6:	2bff      	cmp	r3, #255
  34e2d8:	d002      	beq.n	34e2e0 <_ZN7Vehicle7OnSpawnEv+0x1c>
  34e2da:	6903      	ldr	r3, [r0, #16]
  34e2dc:	2b00      	cmp	r3, #0
  34e2de:	d035      	beq.n	34e34c <_ZN7Vehicle7OnSpawnEv+0x88>
  34e2e0:	2387      	movs	r3, #135
  34e2e2:	009b      	lsls	r3, r3, #2
  34e2e4:	2200      	movs	r2, #0
  34e2e6:	54e2      	strb	r2, [r4, r3]
  34e2e8:	88a2      	ldrh	r2, [r4, #4]
  34e2ea:	2302      	movs	r3, #2
  34e2ec:	1c20      	adds	r0, r4, #0
  34e2ee:	4313      	orrs	r3, r2
  34e2f0:	80a3      	strh	r3, [r4, #4]
  34e2f2:	f751 f9b9 	bl	29f668 <_ZN11LevelObject7OnSpawnEv>
  34e2f6:	6822      	ldr	r2, [r4, #0]
  34e2f8:	23b0      	movs	r3, #176
  34e2fa:	1c20      	adds	r0, r4, #0
  34e2fc:	58d3      	ldr	r3, [r2, r3]
  34e2fe:	4798      	blx	r3
  34e300:	6920      	ldr	r0, [r4, #16]
  34e302:	2101      	movs	r1, #1
  34e304:	6803      	ldr	r3, [r0, #0]
  34e306:	6c9b      	ldr	r3, [r3, #72]
  34e308:	4798      	blx	r3
  34e30a:	6822      	ldr	r2, [r4, #0]
  34e30c:	2394      	movs	r3, #148
  34e30e:	005b      	lsls	r3, r3, #1
  34e310:	58d3      	ldr	r3, [r2, r3]
  34e312:	1c20      	adds	r0, r4, #0
  34e314:	4798      	blx	r3
  34e316:	239c      	movs	r3, #156
  34e318:	009b      	lsls	r3, r3, #2
  34e31a:	58e0      	ldr	r0, [r4, r3]
  34e31c:	2800      	cmp	r0, #0
  34e31e:	d003      	beq.n	34e328 <_ZN7Vehicle7OnSpawnEv+0x64>
  34e320:	6803      	ldr	r3, [r0, #0]
  34e322:	2101      	movs	r1, #1
  34e324:	6c9b      	ldr	r3, [r3, #72]
  34e326:	4798      	blx	r3
  34e328:	88a2      	ldrh	r2, [r4, #4]
  34e32a:	2304      	movs	r3, #4
  34e32c:	1c20      	adds	r0, r4, #0
  34e32e:	4313      	orrs	r3, r2
  34e330:	80a3      	strh	r3, [r4, #4]
  34e332:	2101      	movs	r1, #1
  34e334:	f7ff fee0 	bl	34e0f8 <_ZN7Vehicle5SetUvEb>
  34e338:	1c20      	adds	r0, r4, #0
  34e33a:	f7f8 fb63 	bl	346a04 <_ZN7Vehicle12_resetLightsEv>
  34e33e:	23c0      	movs	r3, #192
  34e340:	005b      	lsls	r3, r3, #1
  34e342:	58e2      	ldr	r2, [r4, r3]
  34e344:	2102      	movs	r1, #2
  34e346:	438a      	bics	r2, r1
  34e348:	50e2      	str	r2, [r4, r3]
  34e34a:	bd10      	pop	{r4, pc}
  34e34c:	6803      	ldr	r3, [r0, #0]
  34e34e:	2100      	movs	r1, #0
  34e350:	2200      	movs	r2, #0
  34e352:	681b      	ldr	r3, [r3, #0]
  34e354:	4798      	blx	r3
  34e356:	e7c3      	b.n	34e2e0 <_ZN7Vehicle7OnSpawnEv+0x1c>
  34e358:	003258b8 	.word	0x003258b8
  34e35c:	00001e74 	.word	0x00001e74
