/* _ZN3Car21loadExtraNodeElementsEv
 * Car::loadExtraNodeElements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69464
 * Address: 0x0033a469  Size: 0x114
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69464
 * Status: analysis listing
 */

0033a468 <_ZN3Car21loadExtraNodeElementsEv>:
  33a468:	b5f0      	push	{r4, r5, r6, r7, lr}
  33a46a:	465f      	mov	r7, fp
  33a46c:	4656      	mov	r6, sl
  33a46e:	464d      	mov	r5, r9
  33a470:	4644      	mov	r4, r8
  33a472:	b4f0      	push	{r4, r5, r6, r7}
  33a474:	4a38      	ldr	r2, [pc, #224]	(33a558 <_ZN3Car21loadExtraNodeElementsEv+0xf0>)
  33a476:	b083      	sub	sp, #12
  33a478:	1c04      	adds	r4, r0, #0
  33a47a:	4693      	mov	fp, r2
  33a47c:	f747 ffc4 	bl	282408 <_ZN11Application11GetInstanceEv>
  33a480:	4936      	ldr	r1, [pc, #216]	(33a55c <_ZN3Car21loadExtraNodeElementsEv+0xf4>)
  33a482:	44fb      	add	fp, pc
  33a484:	2588      	movs	r5, #136
  33a486:	4459      	add	r1, fp
  33a488:	6920      	ldr	r0, [r4, #16]
  33a48a:	5966      	ldr	r6, [r4, r5]
  33a48c:	f0b0 f932 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a490:	4933      	ldr	r1, [pc, #204]	(33a560 <_ZN3Car21loadExtraNodeElementsEv+0xf8>)
  33a492:	6030      	str	r0, [r6, #0]
  33a494:	6920      	ldr	r0, [r4, #16]
  33a496:	4459      	add	r1, fp
  33a498:	5966      	ldr	r6, [r4, r5]
  33a49a:	f0b0 f92b 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a49e:	4931      	ldr	r1, [pc, #196]	(33a564 <_ZN3Car21loadExtraNodeElementsEv+0xfc>)
  33a4a0:	64b0      	str	r0, [r6, #72]
  33a4a2:	6920      	ldr	r0, [r4, #16]
  33a4a4:	4459      	add	r1, fp
  33a4a6:	5966      	ldr	r6, [r4, r5]
  33a4a8:	f0b0 f924 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a4ac:	492e      	ldr	r1, [pc, #184]	(33a568 <_ZN3Car21loadExtraNodeElementsEv+0x100>)
  33a4ae:	3690      	adds	r6, #144
  33a4b0:	6030      	str	r0, [r6, #0]
  33a4b2:	6920      	ldr	r0, [r4, #16]
  33a4b4:	4459      	add	r1, fp
  33a4b6:	5965      	ldr	r5, [r4, r5]
  33a4b8:	f0b0 f91c 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a4bc:	4b2b      	ldr	r3, [pc, #172]	(33a56c <_ZN3Car21loadExtraNodeElementsEv+0x104>)
  33a4be:	35d8      	adds	r5, #216
  33a4c0:	6028      	str	r0, [r5, #0]
  33a4c2:	58e2      	ldr	r2, [r4, r3]
  33a4c4:	2a00      	cmp	r2, #0
  33a4c6:	db24      	blt.n	33a512 <_ZN3Car21loadExtraNodeElementsEv+0xaa>
  33a4c8:	2284      	movs	r2, #132
  33a4ca:	58a2      	ldr	r2, [r4, r2]
  33a4cc:	2a00      	cmp	r2, #0
  33a4ce:	dd20      	ble.n	33a512 <_ZN3Car21loadExtraNodeElementsEv+0xaa>
  33a4d0:	469a      	mov	sl, r3
  33a4d2:	2384      	movs	r3, #132
  33a4d4:	2500      	movs	r5, #0
  33a4d6:	2700      	movs	r7, #0
  33a4d8:	2688      	movs	r6, #136
  33a4da:	4699      	mov	r9, r3
  33a4dc:	59a3      	ldr	r3, [r4, r6]
  33a4de:	3701      	adds	r7, #1
  33a4e0:	195b      	adds	r3, r3, r5
  33a4e2:	4698      	mov	r8, r3
  33a4e4:	f779 fa20 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  33a4e8:	4652      	mov	r2, sl
  33a4ea:	58a1      	ldr	r1, [r4, r2]
  33a4ec:	2300      	movs	r3, #0
  33a4ee:	2200      	movs	r2, #0
  33a4f0:	9300      	str	r3, [sp, #0]
  33a4f2:	f779 fd35 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  33a4f6:	4642      	mov	r2, r8
  33a4f8:	6050      	str	r0, [r2, #4]
  33a4fa:	59a3      	ldr	r3, [r4, r6]
  33a4fc:	2100      	movs	r1, #0
  33a4fe:	195b      	adds	r3, r3, r5
  33a500:	6858      	ldr	r0, [r3, #4]
  33a502:	3548      	adds	r5, #72
  33a504:	6803      	ldr	r3, [r0, #0]
  33a506:	6c9b      	ldr	r3, [r3, #72]
  33a508:	4798      	blx	r3
  33a50a:	464a      	mov	r2, r9
  33a50c:	58a3      	ldr	r3, [r4, r2]
  33a50e:	42bb      	cmp	r3, r7
  33a510:	dce4      	bgt.n	33a4dc <_ZN3Car21loadExtraNodeElementsEv+0x74>
  33a512:	4917      	ldr	r1, [pc, #92]	(33a570 <_ZN3Car21loadExtraNodeElementsEv+0x108>)
  33a514:	6920      	ldr	r0, [r4, #16]
  33a516:	4459      	add	r1, fp
  33a518:	f0b0 f8ec 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a51c:	4915      	ldr	r1, [pc, #84]	(33a574 <_ZN3Car21loadExtraNodeElementsEv+0x10c>)
  33a51e:	23b2      	movs	r3, #178
  33a520:	005b      	lsls	r3, r3, #1
  33a522:	50e0      	str	r0, [r4, r3]
  33a524:	4459      	add	r1, fp
  33a526:	6920      	ldr	r0, [r4, #16]
  33a528:	f0b0 f8e4 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a52c:	4912      	ldr	r1, [pc, #72]	(33a578 <_ZN3Car21loadExtraNodeElementsEv+0x110>)
  33a52e:	239e      	movs	r3, #158
  33a530:	009b      	lsls	r3, r3, #2
  33a532:	50e0      	str	r0, [r4, r3]
  33a534:	4459      	add	r1, fp
  33a536:	6920      	ldr	r0, [r4, #16]
  33a538:	f0b0 f8dc 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a53c:	23b0      	movs	r3, #176
  33a53e:	005b      	lsls	r3, r3, #1
  33a540:	50e0      	str	r0, [r4, r3]
  33a542:	2100      	movs	r1, #0
  33a544:	1c20      	adds	r0, r4, #0
  33a546:	f00b fe3d 	bl	3461c4 <_ZN7Vehicle14toggleInteriorEb>
  33a54a:	b003      	add	sp, #12
  33a54c:	bc3c      	pop	{r2, r3, r4, r5}
  33a54e:	4690      	mov	r8, r2
  33a550:	4699      	mov	r9, r3
  33a552:	46a2      	mov	sl, r4
  33a554:	46ab      	mov	fp, r5
  33a556:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33a558:	00339702 	.word	0x00339702
  33a55c:	fff4e2cc 	.word	0xfff4e2cc
  33a560:	fff4e2e4 	.word	0xfff4e2e4
  33a564:	fff4e2fc 	.word	0xfff4e2fc
  33a568:	fff4e314 	.word	0xfff4e314
  33a56c:	0000041c 	.word	0x0000041c
  33a570:	fff4e32c 	.word	0xfff4e32c
  33a574:	fff4995c 	.word	0xfff4995c
  33a578:	fff4e33c 	.word	0xfff4e33c
