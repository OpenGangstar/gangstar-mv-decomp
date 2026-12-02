/* _ZN15CControlManager12enterVehicleEP9CharacterP7Vehicleb
 * CControlManager::enterVehicle(Character*, Vehicle*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54838
 * Address: 0x002c131d  Size: 0xd4
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54838
 * Status: analysis listing
 */

002c131c <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehicleb>:
  2c131c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c131e:	4657      	mov	r7, sl
  2c1320:	464e      	mov	r6, r9
  2c1322:	4645      	mov	r5, r8
  2c1324:	b4e0      	push	{r5, r6, r7}
  2c1326:	1c0d      	adds	r5, r1, #0
  2c1328:	1c06      	adds	r6, r0, #0
  2c132a:	2101      	movs	r1, #1
  2c132c:	7683      	strb	r3, [r0, #26]
  2c132e:	76f1      	strb	r1, [r6, #27]
  2c1330:	4691      	mov	r9, r2
  2c1332:	682a      	ldr	r2, [r5, #0]
  2c1334:	23a8      	movs	r3, #168
  2c1336:	005b      	lsls	r3, r3, #1
  2c1338:	58d3      	ldr	r3, [r2, r3]
  2c133a:	1c28      	adds	r0, r5, #0
  2c133c:	4c28      	ldr	r4, [pc, #160]	(2c13e0 <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehicleb+0xc4>)
  2c133e:	4688      	mov	r8, r1
  2c1340:	4798      	blx	r3
  2c1342:	4b28      	ldr	r3, [pc, #160]	(2c13e4 <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehicleb+0xc8>)
  2c1344:	447c      	add	r4, pc
  2c1346:	682a      	ldr	r2, [r5, #0]
  2c1348:	469a      	mov	sl, r3
  2c134a:	58e3      	ldr	r3, [r4, r3]
  2c134c:	1c28      	adds	r0, r5, #0
  2c134e:	681f      	ldr	r7, [r3, #0]
  2c1350:	2386      	movs	r3, #134
  2c1352:	005b      	lsls	r3, r3, #1
  2c1354:	58d3      	ldr	r3, [r2, r3]
  2c1356:	4798      	blx	r3
  2c1358:	4b23      	ldr	r3, [pc, #140]	(2c13e8 <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehicleb+0xcc>)
  2c135a:	58e3      	ldr	r3, [r4, r3]
  2c135c:	781b      	ldrb	r3, [r3, #0]
  2c135e:	2b00      	cmp	r3, #0
  2c1360:	d02c      	beq.n	2c13bc <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehicleb+0xa0>
  2c1362:	6f7a      	ldr	r2, [r7, #116]
  2c1364:	2360      	movs	r3, #96
  2c1366:	4641      	mov	r1, r8
  2c1368:	54d1      	strb	r1, [r2, r3]
  2c136a:	6fbb      	ldr	r3, [r7, #120]
  2c136c:	4641      	mov	r1, r8
  2c136e:	6f5a      	ldr	r2, [r3, #116]
  2c1370:	438a      	bics	r2, r1
  2c1372:	675a      	str	r2, [r3, #116]
  2c1374:	4652      	mov	r2, sl
  2c1376:	58a3      	ldr	r3, [r4, r2]
  2c1378:	682a      	ldr	r2, [r5, #0]
  2c137a:	1c28      	adds	r0, r5, #0
  2c137c:	681f      	ldr	r7, [r3, #0]
  2c137e:	2386      	movs	r3, #134
  2c1380:	005b      	lsls	r3, r3, #1
  2c1382:	58d3      	ldr	r3, [r2, r3]
  2c1384:	4798      	blx	r3
  2c1386:	239c      	movs	r3, #156
  2c1388:	58fb      	ldr	r3, [r7, r3]
  2c138a:	2b00      	cmp	r3, #0
  2c138c:	d000      	beq.n	2c1390 <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehicleb+0x74>
  2c138e:	6658      	str	r0, [r3, #100]
  2c1390:	4b16      	ldr	r3, [pc, #88]	(2c13ec <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehicleb+0xd0>)
  2c1392:	4649      	mov	r1, r9
  2c1394:	58e2      	ldr	r2, [r4, r3]
  2c1396:	2324      	movs	r3, #36
  2c1398:	5ccb      	ldrb	r3, [r1, r3]
  2c139a:	5cd3      	ldrb	r3, [r2, r3]
  2c139c:	2b06      	cmp	r3, #6
  2c139e:	d016      	beq.n	2c13ce <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehicleb+0xb2>
  2c13a0:	68b0      	ldr	r0, [r6, #8]
  2c13a2:	4649      	mov	r1, r9
  2c13a4:	6803      	ldr	r3, [r0, #0]
  2c13a6:	6a5b      	ldr	r3, [r3, #36]
  2c13a8:	4798      	blx	r3
  2c13aa:	1c30      	adds	r0, r6, #0
  2c13ac:	2101      	movs	r1, #1
  2c13ae:	f7ff ff4f 	bl	2c1250 <_ZN15CControlManager5enterEi>
  2c13b2:	bc1c      	pop	{r2, r3, r4}
  2c13b4:	4690      	mov	r8, r2
  2c13b6:	4699      	mov	r9, r3
  2c13b8:	46a2      	mov	sl, r4
  2c13ba:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c13bc:	6f79      	ldr	r1, [r7, #116]
  2c13be:	2260      	movs	r2, #96
  2c13c0:	548b      	strb	r3, [r1, r2]
  2c13c2:	6fbb      	ldr	r3, [r7, #120]
  2c13c4:	4641      	mov	r1, r8
  2c13c6:	6f5a      	ldr	r2, [r3, #116]
  2c13c8:	430a      	orrs	r2, r1
  2c13ca:	675a      	str	r2, [r3, #116]
  2c13cc:	e7d2      	b.n	2c1374 <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehicleb+0x58>
  2c13ce:	68f0      	ldr	r0, [r6, #12]
  2c13d0:	6803      	ldr	r3, [r0, #0]
  2c13d2:	6a5b      	ldr	r3, [r3, #36]
  2c13d4:	4798      	blx	r3
  2c13d6:	1c30      	adds	r0, r6, #0
  2c13d8:	2102      	movs	r1, #2
  2c13da:	f7ff ff39 	bl	2c1250 <_ZN15CControlManager5enterEi>
  2c13de:	e7e8      	b.n	2c13b2 <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehicleb+0x96>
  2c13e0:	003b2840 	.word	0x003b2840
  2c13e4:	000034a4 	.word	0x000034a4
  2c13e8:	000004dc 	.word	0x000004dc
  2c13ec:	000005a4 	.word	0x000005a4
