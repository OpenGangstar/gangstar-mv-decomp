/* _ZN7Vehicle6repairEb
 * Vehicle::repair(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56294
 * Address: 0x0034e361  Size: 0x1e4
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56294
 * Status: analysis listing
 */

0034e360 <_ZN7Vehicle6repairEb>:
  34e360:	b5f0      	push	{r4, r5, r6, r7, lr}
  34e362:	4a76      	ldr	r2, [pc, #472]	(34e53c <_ZN7Vehicle6repairEb+0x1dc>)
  34e364:	23f3      	movs	r3, #243
  34e366:	009b      	lsls	r3, r3, #2
  34e368:	50c2      	str	r2, [r0, r3]
  34e36a:	239c      	movs	r3, #156
  34e36c:	009b      	lsls	r3, r3, #2
  34e36e:	1c04      	adds	r4, r0, #0
  34e370:	58c0      	ldr	r0, [r0, r3]
  34e372:	b085      	sub	sp, #20
  34e374:	1c0d      	adds	r5, r1, #0
  34e376:	2800      	cmp	r0, #0
  34e378:	d003      	beq.n	34e382 <_ZN7Vehicle6repairEb+0x22>
  34e37a:	21ff      	movs	r1, #255
  34e37c:	2200      	movs	r2, #0
  34e37e:	f740 fa7d 	bl	28e87c <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeEhNS_10eColorTypeE>
  34e382:	6920      	ldr	r0, [r4, #16]
  34e384:	2800      	cmp	r0, #0
  34e386:	d003      	beq.n	34e390 <_ZN7Vehicle6repairEb+0x30>
  34e388:	21ff      	movs	r1, #255
  34e38a:	2200      	movs	r2, #0
  34e38c:	f740 fa76 	bl	28e87c <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeEhNS_10eColorTypeE>
  34e390:	23af      	movs	r3, #175
  34e392:	009b      	lsls	r3, r3, #2
  34e394:	58e0      	ldr	r0, [r4, r3]
  34e396:	2800      	cmp	r0, #0
  34e398:	d003      	beq.n	34e3a2 <_ZN7Vehicle6repairEb+0x42>
  34e39a:	6803      	ldr	r3, [r0, #0]
  34e39c:	2100      	movs	r1, #0
  34e39e:	6c9b      	ldr	r3, [r3, #72]
  34e3a0:	4798      	blx	r3
  34e3a2:	23b2      	movs	r3, #178
  34e3a4:	009b      	lsls	r3, r3, #2
  34e3a6:	58e0      	ldr	r0, [r4, r3]
  34e3a8:	2800      	cmp	r0, #0
  34e3aa:	d003      	beq.n	34e3b4 <_ZN7Vehicle6repairEb+0x54>
  34e3ac:	6803      	ldr	r3, [r0, #0]
  34e3ae:	2100      	movs	r1, #0
  34e3b0:	6c9b      	ldr	r3, [r3, #72]
  34e3b2:	4798      	blx	r3
  34e3b4:	23f2      	movs	r3, #242
  34e3b6:	009b      	lsls	r3, r3, #2
  34e3b8:	58e3      	ldr	r3, [r4, r3]
  34e3ba:	2b00      	cmp	r3, #0
  34e3bc:	d00e      	beq.n	34e3dc <_ZN7Vehicle6repairEb+0x7c>
  34e3be:	1c20      	adds	r0, r4, #0
  34e3c0:	2100      	movs	r1, #0
  34e3c2:	f7f9 ffe5 	bl	348390 <_ZN7Vehicle14enableSkinningEb>
  34e3c6:	1c20      	adds	r0, r4, #0
  34e3c8:	2100      	movs	r1, #0
  34e3ca:	f7f7 fefb 	bl	3461c4 <_ZN7Vehicle14toggleInteriorEb>
  34e3ce:	6920      	ldr	r0, [r4, #16]
  34e3d0:	23f1      	movs	r3, #241
  34e3d2:	009b      	lsls	r3, r3, #2
  34e3d4:	6802      	ldr	r2, [r0, #0]
  34e3d6:	58e1      	ldr	r1, [r4, r3]
  34e3d8:	6f13      	ldr	r3, [r2, #112]
  34e3da:	4798      	blx	r3
  34e3dc:	22e1      	movs	r2, #225
  34e3de:	2300      	movs	r3, #0
  34e3e0:	0092      	lsls	r2, r2, #2
  34e3e2:	54a3      	strb	r3, [r4, r2]
  34e3e4:	4a56      	ldr	r2, [pc, #344]	(34e540 <_ZN7Vehicle6repairEb+0x1e0>)
  34e3e6:	54a3      	strb	r3, [r4, r2]
  34e3e8:	3abd      	subs	r2, #189
  34e3ea:	3aff      	subs	r2, #255
  34e3ec:	54a3      	strb	r3, [r4, r2]
  34e3ee:	2d00      	cmp	r5, #0
  34e3f0:	d005      	beq.n	34e3fe <_ZN7Vehicle6repairEb+0x9e>
  34e3f2:	23e7      	movs	r3, #231
  34e3f4:	009b      	lsls	r3, r3, #2
  34e3f6:	220a      	movs	r2, #10
  34e3f8:	50e2      	str	r2, [r4, r3]
  34e3fa:	b005      	add	sp, #20
  34e3fc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34e3fe:	6822      	ldr	r2, [r4, #0]
  34e400:	2380      	movs	r3, #128
  34e402:	1c20      	adds	r0, r4, #0
  34e404:	58d3      	ldr	r3, [r2, r3]
  34e406:	4798      	blx	r3
  34e408:	26e3      	movs	r6, #227
  34e40a:	23e7      	movs	r3, #231
  34e40c:	009b      	lsls	r3, r3, #2
  34e40e:	00b6      	lsls	r6, r6, #2
  34e410:	50e0      	str	r0, [r4, r3]
  34e412:	2100      	movs	r1, #0
  34e414:	59a0      	ldr	r0, [r4, r6]
  34e416:	f78b ff51 	bl	2da2bc <_ZN16CCarMorphingMesh14setFrontWeightEf>
  34e41a:	59a0      	ldr	r0, [r4, r6]
  34e41c:	2100      	movs	r1, #0
  34e41e:	f78b ff69 	bl	2da2f4 <_ZN16CCarMorphingMesh13setBackWeightEf>
  34e422:	23e4      	movs	r3, #228
  34e424:	005b      	lsls	r3, r3, #1
  34e426:	5ce3      	ldrb	r3, [r4, r3]
  34e428:	2b00      	cmp	r3, #0
  34e42a:	d02c      	beq.n	34e486 <_ZN7Vehicle6repairEb+0x126>
  34e42c:	23e2      	movs	r3, #226
  34e42e:	005b      	lsls	r3, r3, #1
  34e430:	58e1      	ldr	r1, [r4, r3]
  34e432:	ae03      	add	r6, sp, #12
  34e434:	9503      	str	r5, [sp, #12]
  34e436:	2900      	cmp	r1, #0
  34e438:	d06d      	beq.n	34e516 <_ZN7Vehicle6repairEb+0x1b6>
  34e43a:	680a      	ldr	r2, [r1, #0]
  34e43c:	ad02      	add	r5, sp, #8
  34e43e:	2384      	movs	r3, #132
  34e440:	58d3      	ldr	r3, [r2, r3]
  34e442:	1c28      	adds	r0, r5, #0
  34e444:	2200      	movs	r2, #0
  34e446:	4798      	blx	r3
  34e448:	9b02      	ldr	r3, [sp, #8]
  34e44a:	2200      	movs	r2, #0
  34e44c:	9300      	str	r3, [sp, #0]
  34e44e:	2b00      	cmp	r3, #0
  34e450:	d003      	beq.n	34e45a <_ZN7Vehicle6repairEb+0xfa>
  34e452:	681a      	ldr	r2, [r3, #0]
  34e454:	3201      	adds	r2, #1
  34e456:	601a      	str	r2, [r3, #0]
  34e458:	9a00      	ldr	r2, [sp, #0]
  34e45a:	9b03      	ldr	r3, [sp, #12]
  34e45c:	4668      	mov	r0, sp
  34e45e:	9203      	str	r2, [sp, #12]
  34e460:	9300      	str	r3, [sp, #0]
  34e462:	f735 fbaf 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34e466:	1c28      	adds	r0, r5, #0
  34e468:	f735 fbac 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34e46c:	23de      	movs	r3, #222
  34e46e:	005b      	lsls	r3, r3, #1
  34e470:	18e1      	adds	r1, r4, r3
  34e472:	1c30      	adds	r0, r6, #0
  34e474:	f742 fae0 	bl	290a38 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE>
  34e478:	23e4      	movs	r3, #228
  34e47a:	005b      	lsls	r3, r3, #1
  34e47c:	2200      	movs	r2, #0
  34e47e:	54e2      	strb	r2, [r4, r3]
  34e480:	1c30      	adds	r0, r6, #0
  34e482:	f735 fb9f 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34e486:	1c20      	adds	r0, r4, #0
  34e488:	f7f8 fabc 	bl	346a04 <_ZN7Vehicle12_resetLightsEv>
  34e48c:	1c20      	adds	r0, r4, #0
  34e48e:	f7f9 fccb 	bl	347e28 <_ZN7Vehicle10showWheelsEv>
  34e492:	23e2      	movs	r3, #226
  34e494:	2202      	movs	r2, #2
  34e496:	009b      	lsls	r3, r3, #2
  34e498:	25a3      	movs	r5, #163
  34e49a:	50e2      	str	r2, [r4, r3]
  34e49c:	2101      	movs	r1, #1
  34e49e:	00ad      	lsls	r5, r5, #2
  34e4a0:	1c20      	adds	r0, r4, #0
  34e4a2:	f7f7 ffb1 	bl	346408 <_ZN7Vehicle9closeDoorEb>
  34e4a6:	5960      	ldr	r0, [r4, r5]
  34e4a8:	6803      	ldr	r3, [r0, #0]
  34e4aa:	6c5b      	ldr	r3, [r3, #68]
  34e4ac:	4798      	blx	r3
  34e4ae:	6803      	ldr	r3, [r0, #0]
  34e4b0:	1c06      	adds	r6, r0, #0
  34e4b2:	5960      	ldr	r0, [r4, r5]
  34e4b4:	68df      	ldr	r7, [r3, #12]
  34e4b6:	25a4      	movs	r5, #164
  34e4b8:	6803      	ldr	r3, [r0, #0]
  34e4ba:	00ad      	lsls	r5, r5, #2
  34e4bc:	6c5b      	ldr	r3, [r3, #68]
  34e4be:	4798      	blx	r3
  34e4c0:	6941      	ldr	r1, [r0, #20]
  34e4c2:	1c30      	adds	r0, r6, #0
  34e4c4:	47b8      	blx	r7
  34e4c6:	2100      	movs	r1, #0
  34e4c8:	1c20      	adds	r0, r4, #0
  34e4ca:	f7f7 ff9d 	bl	346408 <_ZN7Vehicle9closeDoorEb>
  34e4ce:	5960      	ldr	r0, [r4, r5]
  34e4d0:	6803      	ldr	r3, [r0, #0]
  34e4d2:	6c5b      	ldr	r3, [r3, #68]
  34e4d4:	4798      	blx	r3
  34e4d6:	6803      	ldr	r3, [r0, #0]
  34e4d8:	1c06      	adds	r6, r0, #0
  34e4da:	5960      	ldr	r0, [r4, r5]
  34e4dc:	68df      	ldr	r7, [r3, #12]
  34e4de:	25e0      	movs	r5, #224
  34e4e0:	6803      	ldr	r3, [r0, #0]
  34e4e2:	6c5b      	ldr	r3, [r3, #68]
  34e4e4:	4798      	blx	r3
  34e4e6:	6941      	ldr	r1, [r0, #20]
  34e4e8:	1c30      	adds	r0, r6, #0
  34e4ea:	47b8      	blx	r7
  34e4ec:	6920      	ldr	r0, [r4, #16]
  34e4ee:	2101      	movs	r1, #1
  34e4f0:	6803      	ldr	r3, [r0, #0]
  34e4f2:	595b      	ldr	r3, [r3, r5]
  34e4f4:	4798      	blx	r3
  34e4f6:	23b0      	movs	r3, #176
  34e4f8:	005b      	lsls	r3, r3, #1
  34e4fa:	58e0      	ldr	r0, [r4, r3]
  34e4fc:	2800      	cmp	r0, #0
  34e4fe:	d003      	beq.n	34e508 <_ZN7Vehicle6repairEb+0x1a8>
  34e500:	6803      	ldr	r3, [r0, #0]
  34e502:	2101      	movs	r1, #1
  34e504:	595b      	ldr	r3, [r3, r5]
  34e506:	4798      	blx	r3
  34e508:	6822      	ldr	r2, [r4, #0]
  34e50a:	2394      	movs	r3, #148
  34e50c:	005b      	lsls	r3, r3, #1
  34e50e:	58d3      	ldr	r3, [r2, r3]
  34e510:	1c20      	adds	r0, r4, #0
  34e512:	4798      	blx	r3
  34e514:	e771      	b.n	34e3fa <_ZN7Vehicle6repairEb+0x9a>
  34e516:	239e      	movs	r3, #158
  34e518:	009b      	lsls	r3, r3, #2
  34e51a:	58e1      	ldr	r1, [r4, r3]
  34e51c:	ad01      	add	r5, sp, #4
  34e51e:	2384      	movs	r3, #132
  34e520:	680a      	ldr	r2, [r1, #0]
  34e522:	1c28      	adds	r0, r5, #0
  34e524:	58d3      	ldr	r3, [r2, r3]
  34e526:	2200      	movs	r2, #0
  34e528:	4798      	blx	r3
  34e52a:	1c30      	adds	r0, r6, #0
  34e52c:	1c29      	adds	r1, r5, #0
  34e52e:	f7f8 fb3d 	bl	346bac <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEEaSERKS4_>
  34e532:	1c28      	adds	r0, r5, #0
  34e534:	f735 fb46 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34e538:	e798      	b.n	34e46c <_ZN7Vehicle6repairEb+0x10c>
  34e53a:	46c0      	nop			(mov r8, r8)
  34e53c:	ffffec78 	.word	0xffffec78
  34e540:	00000385 	.word	0x00000385
