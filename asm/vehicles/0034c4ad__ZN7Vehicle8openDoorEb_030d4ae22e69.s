/* _ZN7Vehicle8openDoorEb
 * Vehicle::openDoor(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49912
 * Address: 0x0034c4ad  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49912
 * Status: analysis listing
 */

0034c4ac <_ZN7Vehicle8openDoorEb>:
  34c4ac:	b5f0      	push	{r4, r5, r6, r7, lr}
  34c4ae:	1c04      	adds	r4, r0, #0
  34c4b0:	b087      	sub	sp, #28
  34c4b2:	1c0d      	adds	r5, r1, #0
  34c4b4:	2101      	movs	r1, #1
  34c4b6:	f7f9 fe85 	bl	3461c4 <_ZN7Vehicle14toggleInteriorEb>
  34c4ba:	4e1e      	ldr	r6, [pc, #120]	(34c534 <_ZN7Vehicle8openDoorEb+0x88>)
  34c4bc:	1c20      	adds	r0, r4, #0
  34c4be:	2101      	movs	r1, #1
  34c4c0:	f7fb ff66 	bl	348390 <_ZN7Vehicle14enableSkinningEb>
  34c4c4:	491c      	ldr	r1, [pc, #112]	(34c538 <_ZN7Vehicle8openDoorEb+0x8c>)
  34c4c6:	447e      	add	r6, pc
  34c4c8:	1c20      	adds	r0, r4, #0
  34c4ca:	1871      	adds	r1, r6, r1
  34c4cc:	1c2a      	adds	r2, r5, #0
  34c4ce:	f7f9 ff69 	bl	3463a4 <_ZN7Vehicle11setDoorAnimEPKcb>
  34c4d2:	236c      	movs	r3, #108
  34c4d4:	5ce3      	ldrb	r3, [r4, r3]
  34c4d6:	2b00      	cmp	r3, #0
  34c4d8:	d116      	bne.n	34c508 <_ZN7Vehicle8openDoorEb+0x5c>
  34c4da:	2d00      	cmp	r5, #0
  34c4dc:	d010      	beq.n	34c500 <_ZN7Vehicle8openDoorEb+0x54>
  34c4de:	23fe      	movs	r3, #254
  34c4e0:	009b      	lsls	r3, r3, #2
  34c4e2:	2201      	movs	r2, #1
  34c4e4:	54e2      	strb	r2, [r4, r3]
  34c4e6:	6822      	ldr	r2, [r4, #0]
  34c4e8:	239a      	movs	r3, #154
  34c4ea:	005b      	lsls	r3, r3, #1
  34c4ec:	58d3      	ldr	r3, [r2, r3]
  34c4ee:	1c20      	adds	r0, r4, #0
  34c4f0:	4798      	blx	r3
  34c4f2:	2800      	cmp	r0, #0
  34c4f4:	d002      	beq.n	34c4fc <_ZN7Vehicle8openDoorEb+0x50>
  34c4f6:	1c20      	adds	r0, r4, #0
  34c4f8:	f7f9 fe70 	bl	3461dc <_ZN7Vehicle13showOccupantsEv>
  34c4fc:	b007      	add	sp, #28
  34c4fe:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34c500:	4b0e      	ldr	r3, [pc, #56]	(34c53c <_ZN7Vehicle8openDoorEb+0x90>)
  34c502:	2201      	movs	r2, #1
  34c504:	54e2      	strb	r2, [r4, r3]
  34c506:	e7ee      	b.n	34c4e6 <_ZN7Vehicle8openDoorEb+0x3a>
  34c508:	f738 fd48 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c50c:	1c2b      	adds	r3, r5, #0
  34c50e:	1e5a      	subs	r2, r3, #1
  34c510:	4193      	sbcs	r3, r2
  34c512:	ae03      	add	r6, sp, #12
  34c514:	2202      	movs	r2, #2
  34c516:	1c07      	adds	r7, r0, #0
  34c518:	1ad2      	subs	r2, r2, r3
  34c51a:	1c30      	adds	r0, r6, #0
  34c51c:	1c21      	adds	r1, r4, #0
  34c51e:	f7fa fb7b 	bl	346c18 <_ZNK7Vehicle15getDoorPositionEi>
  34c522:	2300      	movs	r3, #0
  34c524:	1c38      	adds	r0, r7, #0
  34c526:	4906      	ldr	r1, [pc, #24]	(34c540 <_ZN7Vehicle8openDoorEb+0x94>)
  34c528:	1c32      	adds	r2, r6, #0
  34c52a:	9300      	str	r3, [sp, #0]
  34c52c:	f022 f9fe 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  34c530:	e7d3      	b.n	34c4da <_ZN7Vehicle8openDoorEb+0x2e>
  34c532:	46c0      	nop			(mov r8, r8)
  34c534:	003276be 	.word	0x003276be
  34c538:	fff4ed94 	.word	0xfff4ed94
  34c53c:	000003f9 	.word	0x000003f9
  34c540:	0000011d 	.word	0x0000011d
