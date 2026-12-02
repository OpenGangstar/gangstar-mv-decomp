/* _ZN25CCustomBatchGridSceneNode17buildMaterialListEv
 * CCustomBatchGridSceneNode::buildMaterialList()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67319
 * Address: 0x002d4415  Size: 0x348
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67319
 * Status: analysis listing
 */

002d4414 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv>:
  2d4414:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d4416:	465f      	mov	r7, fp
  2d4418:	4656      	mov	r6, sl
  2d441a:	464d      	mov	r5, r9
  2d441c:	4644      	mov	r4, r8
  2d441e:	b4f0      	push	{r4, r5, r6, r7}
  2d4420:	2296      	movs	r2, #150
  2d4422:	0052      	lsls	r2, r2, #1
  2d4424:	4bc9      	ldr	r3, [pc, #804]	(2d474c <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x338>)
  2d4426:	5885      	ldr	r5, [r0, r2]
  2d4428:	b09f      	sub	sp, #124
  2d442a:	447b      	add	r3, pc
  2d442c:	4681      	mov	r9, r0
  2d442e:	2d00      	cmp	r5, #0
  2d4430:	d002      	beq.n	2d4438 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x24>
  2d4432:	686a      	ldr	r2, [r5, #4]
  2d4434:	3201      	adds	r2, #1
  2d4436:	606a      	str	r2, [r5, #4]
  2d4438:	22b0      	movs	r2, #176
  2d443a:	0052      	lsls	r2, r2, #1
  2d443c:	4648      	mov	r0, r9
  2d443e:	5882      	ldr	r2, [r0, r2]
  2d4440:	2a00      	cmp	r2, #0
  2d4442:	d100      	bne.n	2d4446 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x32>
  2d4444:	e122      	b.n	2d468c <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x278>
  2d4446:	22ae      	movs	r2, #174
  2d4448:	0052      	lsls	r2, r2, #1
  2d444a:	9208      	str	r2, [sp, #32]
  2d444c:	4ac0      	ldr	r2, [pc, #768]	(2d4750 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x33c>)
  2d444e:	30e5      	adds	r0, #229
  2d4450:	466c      	mov	r4, sp
  2d4452:	30ff      	adds	r0, #255
  2d4454:	2100      	movs	r1, #0
  2d4456:	3470      	adds	r4, #112
  2d4458:	189a      	adds	r2, r3, r2
  2d445a:	900a      	str	r0, [sp, #40]
  2d445c:	9107      	str	r1, [sp, #28]
  2d445e:	9404      	str	r4, [sp, #16]
  2d4460:	920d      	str	r2, [sp, #52]
  2d4462:	9908      	ldr	r1, [sp, #32]
  2d4464:	4648      	mov	r0, r9
  2d4466:	5843      	ldr	r3, [r0, r1]
  2d4468:	2b00      	cmp	r3, #0
  2d446a:	d100      	bne.n	2d446e <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x5a>
  2d446c:	e104      	b.n	2d4678 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x264>
  2d446e:	2000      	movs	r0, #0
  2d4470:	a914      	add	r1, sp, #80
  2d4472:	ac0e      	add	r4, sp, #56
  2d4474:	4683      	mov	fp, r0
  2d4476:	4688      	mov	r8, r1
  2d4478:	4682      	mov	sl, r0
  2d447a:	1c26      	adds	r6, r4, #0
  2d447c:	4652      	mov	r2, sl
  2d447e:	4643      	mov	r3, r8
  2d4480:	601a      	str	r2, [r3, #0]
  2d4482:	605a      	str	r2, [r3, #4]
  2d4484:	609a      	str	r2, [r3, #8]
  2d4486:	980a      	ldr	r0, [sp, #40]
  2d4488:	4641      	mov	r1, r8
  2d448a:	f7ff ff9b 	bl	2d43c4 <_ZNSt6vectorIS_ISt4pairIiN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEESaIS7_EESaIS9_EE9push_backERKS9_>
  2d448e:	4654      	mov	r4, sl
  2d4490:	22b0      	movs	r2, #176
  2d4492:	6074      	str	r4, [r6, #4]
  2d4494:	7034      	strb	r4, [r6, #0]
  2d4496:	6134      	str	r4, [r6, #16]
  2d4498:	60b6      	str	r6, [r6, #8]
  2d449a:	60f6      	str	r6, [r6, #12]
  2d449c:	4648      	mov	r0, r9
  2d449e:	0052      	lsls	r2, r2, #1
  2d44a0:	5882      	ldr	r2, [r0, r2]
  2d44a2:	9c07      	ldr	r4, [sp, #28]
  2d44a4:	23c0      	movs	r3, #192
  2d44a6:	1c11      	adds	r1, r2, #0
  2d44a8:	465a      	mov	r2, fp
  2d44aa:	434a      	muls	r2, r1
  2d44ac:	005b      	lsls	r3, r3, #1
  2d44ae:	1912      	adds	r2, r2, r4
  2d44b0:	0051      	lsls	r1, r2, #1
  2d44b2:	58c3      	ldr	r3, [r0, r3]
  2d44b4:	188a      	adds	r2, r1, r2
  2d44b6:	0092      	lsls	r2, r2, #2
  2d44b8:	189b      	adds	r3, r3, r2
  2d44ba:	681c      	ldr	r4, [r3, #0]
  2d44bc:	685f      	ldr	r7, [r3, #4]
  2d44be:	42bc      	cmp	r4, r7
  2d44c0:	d100      	bne.n	2d44c4 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0xb0>
  2d44c2:	e0ce      	b.n	2d4662 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x24e>
  2d44c4:	4668      	mov	r0, sp
  2d44c6:	21f2      	movs	r1, #242
  2d44c8:	22f4      	movs	r2, #244
  2d44ca:	306c      	adds	r0, #108
  2d44cc:	0049      	lsls	r1, r1, #1
  2d44ce:	0052      	lsls	r2, r2, #1
  2d44d0:	2300      	movs	r3, #0
  2d44d2:	9006      	str	r0, [sp, #24]
  2d44d4:	9102      	str	r1, [sp, #8]
  2d44d6:	9203      	str	r2, [sp, #12]
  2d44d8:	6822      	ldr	r2, [r4, #0]
  2d44da:	6969      	ldr	r1, [r5, #20]
  2d44dc:	6852      	ldr	r2, [r2, #4]
  2d44de:	00d2      	lsls	r2, r2, #3
  2d44e0:	188a      	adds	r2, r1, r2
  2d44e2:	6811      	ldr	r1, [r2, #0]
  2d44e4:	6852      	ldr	r2, [r2, #4]
  2d44e6:	0088      	lsls	r0, r1, #2
  2d44e8:	4684      	mov	ip, r0
  2d44ea:	6a28      	ldr	r0, [r5, #32]
  2d44ec:	4461      	add	r1, ip
  2d44ee:	0089      	lsls	r1, r1, #2
  2d44f0:	1841      	adds	r1, r0, r1
  2d44f2:	8989      	ldrh	r1, [r1, #12]
  2d44f4:	188a      	adds	r2, r1, r2
  2d44f6:	6f29      	ldr	r1, [r5, #112]
  2d44f8:	434a      	muls	r2, r1
  2d44fa:	68a9      	ldr	r1, [r5, #8]
  2d44fc:	188a      	adds	r2, r1, r2
  2d44fe:	6811      	ldr	r1, [r2, #0]
  2d4500:	6852      	ldr	r2, [r2, #4]
  2d4502:	6809      	ldr	r1, [r1, #0]
  2d4504:	00d2      	lsls	r2, r2, #3
  2d4506:	5852      	ldr	r2, [r2, r1]
  2d4508:	921d      	str	r2, [sp, #116]
  2d450a:	2b00      	cmp	r3, #0
  2d450c:	d01a      	beq.n	2d4544 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x130>
  2d450e:	1c30      	adds	r0, r6, #0
  2d4510:	e004      	b.n	2d451c <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x108>
  2d4512:	6899      	ldr	r1, [r3, #8]
  2d4514:	2900      	cmp	r1, #0
  2d4516:	d008      	beq.n	2d452a <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x116>
  2d4518:	1c18      	adds	r0, r3, #0
  2d451a:	1c0b      	adds	r3, r1, #0
  2d451c:	6919      	ldr	r1, [r3, #16]
  2d451e:	428a      	cmp	r2, r1
  2d4520:	ddf7      	ble.n	2d4512 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0xfe>
  2d4522:	68d9      	ldr	r1, [r3, #12]
  2d4524:	1c03      	adds	r3, r0, #0
  2d4526:	2900      	cmp	r1, #0
  2d4528:	d1f6      	bne.n	2d4518 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x104>
  2d452a:	42b3      	cmp	r3, r6
  2d452c:	d00a      	beq.n	2d4544 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x130>
  2d452e:	6919      	ldr	r1, [r3, #16]
  2d4530:	428a      	cmp	r2, r1
  2d4532:	db07      	blt.n	2d4544 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x130>
  2d4534:	42b3      	cmp	r3, r6
  2d4536:	d008      	beq.n	2d454a <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x136>
  2d4538:	3404      	adds	r4, #4
  2d453a:	42bc      	cmp	r4, r7
  2d453c:	d100      	bne.n	2d4540 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x12c>
  2d453e:	e08d      	b.n	2d465c <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x248>
  2d4540:	6873      	ldr	r3, [r6, #4]
  2d4542:	e7c9      	b.n	2d44d8 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0xc4>
  2d4544:	1c33      	adds	r3, r6, #0
  2d4546:	42b3      	cmp	r3, r6
  2d4548:	d1f6      	bne.n	2d4538 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x124>
  2d454a:	682b      	ldr	r3, [r5, #0]
  2d454c:	1c29      	adds	r1, r5, #0
  2d454e:	9804      	ldr	r0, [sp, #16]
  2d4550:	699b      	ldr	r3, [r3, #24]
  2d4552:	4798      	blx	r3
  2d4554:	9904      	ldr	r1, [sp, #16]
  2d4556:	680b      	ldr	r3, [r1, #0]
  2d4558:	2b00      	cmp	r3, #0
  2d455a:	d078      	beq.n	2d464e <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x23a>
  2d455c:	2200      	movs	r2, #0
  2d455e:	6858      	ldr	r0, [r3, #4]
  2d4560:	2102      	movs	r1, #2
  2d4562:	f164 fed9 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2d4566:	4a7b      	ldr	r2, [pc, #492]	(2d4754 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x340>)
  2d4568:	4290      	cmp	r0, r2
  2d456a:	d070      	beq.n	2d464e <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x23a>
  2d456c:	9904      	ldr	r1, [sp, #16]
  2d456e:	9806      	ldr	r0, [sp, #24]
  2d4570:	4653      	mov	r3, sl
  2d4572:	6809      	ldr	r1, [r1, #0]
  2d4574:	6003      	str	r3, [r0, #0]
  2d4576:	2200      	movs	r2, #0
  2d4578:	9105      	str	r1, [sp, #20]
  2d457a:	6848      	ldr	r0, [r1, #4]
  2d457c:	2102      	movs	r1, #2
  2d457e:	f164 fecb 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2d4582:	2200      	movs	r2, #0
  2d4584:	1c01      	adds	r1, r0, #0
  2d4586:	9b06      	ldr	r3, [sp, #24]
  2d4588:	9805      	ldr	r0, [sp, #20]
  2d458a:	f163 fca9 	bl	437ee0 <_ZNK6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12getParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRSE_>
  2d458e:	9a06      	ldr	r2, [sp, #24]
  2d4590:	6813      	ldr	r3, [r2, #0]
  2d4592:	2b00      	cmp	r3, #0
  2d4594:	d05b      	beq.n	2d464e <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x23a>
  2d4596:	6a19      	ldr	r1, [r3, #32]
  2d4598:	1c1a      	adds	r2, r3, #0
  2d459a:	1c18      	adds	r0, r3, #0
  2d459c:	321c      	adds	r2, #28
  2d459e:	300c      	adds	r0, #12
  2d45a0:	4291      	cmp	r1, r2
  2d45a2:	d000      	beq.n	2d45a6 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x192>
  2d45a4:	68d8      	ldr	r0, [r3, #12]
  2d45a6:	990d      	ldr	r1, [sp, #52]
  2d45a8:	f7aa ed30 	blx	27f00c <_stack+0x1ff00c>
  2d45ac:	2800      	cmp	r0, #0
  2d45ae:	d100      	bne.n	2d45b2 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x19e>
  2d45b0:	e082      	b.n	2d46b8 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x2a4>
  2d45b2:	9902      	ldr	r1, [sp, #8]
  2d45b4:	4648      	mov	r0, r9
  2d45b6:	5843      	ldr	r3, [r0, r1]
  2d45b8:	9903      	ldr	r1, [sp, #12]
  2d45ba:	5842      	ldr	r2, [r0, r1]
  2d45bc:	4966      	ldr	r1, [pc, #408]	(2d4758 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x344>)
  2d45be:	9804      	ldr	r0, [sp, #16]
  2d45c0:	1ad2      	subs	r2, r2, r3
  2d45c2:	1092      	asrs	r2, r2, #2
  2d45c4:	434a      	muls	r2, r1
  2d45c6:	3a01      	subs	r2, #1
  2d45c8:	0051      	lsls	r1, r2, #1
  2d45ca:	188a      	adds	r2, r1, r2
  2d45cc:	0092      	lsls	r2, r2, #2
  2d45ce:	189a      	adds	r2, r3, r2
  2d45d0:	9b1d      	ldr	r3, [sp, #116]
  2d45d2:	9205      	str	r2, [sp, #20]
  2d45d4:	466a      	mov	r2, sp
  2d45d6:	9317      	str	r3, [sp, #92]
  2d45d8:	6803      	ldr	r3, [r0, #0]
  2d45da:	325c      	adds	r2, #92
  2d45dc:	920b      	str	r2, [sp, #44]
  2d45de:	6053      	str	r3, [r2, #4]
  2d45e0:	2b00      	cmp	r3, #0
  2d45e2:	d002      	beq.n	2d45ea <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x1d6>
  2d45e4:	681a      	ldr	r2, [r3, #0]
  2d45e6:	3201      	adds	r2, #1
  2d45e8:	601a      	str	r2, [r3, #0]
  2d45ea:	9905      	ldr	r1, [sp, #20]
  2d45ec:	9a05      	ldr	r2, [sp, #20]
  2d45ee:	6849      	ldr	r1, [r1, #4]
  2d45f0:	9109      	str	r1, [sp, #36]
  2d45f2:	6893      	ldr	r3, [r2, #8]
  2d45f4:	4299      	cmp	r1, r3
  2d45f6:	d062      	beq.n	2d46be <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x2aa>
  2d45f8:	980b      	ldr	r0, [sp, #44]
  2d45fa:	6803      	ldr	r3, [r0, #0]
  2d45fc:	600b      	str	r3, [r1, #0]
  2d45fe:	6843      	ldr	r3, [r0, #4]
  2d4600:	604b      	str	r3, [r1, #4]
  2d4602:	2b00      	cmp	r3, #0
  2d4604:	d002      	beq.n	2d460c <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x1f8>
  2d4606:	681a      	ldr	r2, [r3, #0]
  2d4608:	3201      	adds	r2, #1
  2d460a:	601a      	str	r2, [r3, #0]
  2d460c:	9905      	ldr	r1, [sp, #20]
  2d460e:	684b      	ldr	r3, [r1, #4]
  2d4610:	3308      	adds	r3, #8
  2d4612:	604b      	str	r3, [r1, #4]
  2d4614:	a818      	add	r0, sp, #96
  2d4616:	f7af fad5 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2d461a:	a91d      	add	r1, sp, #116
  2d461c:	1c30      	adds	r0, r6, #0
  2d461e:	f7ff f9b1 	bl	2d3984 <_ZNSt3mapIiN5boost13intrusive_ptrIN6glitch5video9CMaterialEEESt4lessIiESaISt4pairIKiS5_EEEixIiEERS5_RKT_>
  2d4622:	9904      	ldr	r1, [sp, #16]
  2d4624:	aa1a      	add	r2, sp, #104
  2d4626:	680b      	ldr	r3, [r1, #0]
  2d4628:	931a      	str	r3, [sp, #104]
  2d462a:	2b00      	cmp	r3, #0
  2d462c:	d002      	beq.n	2d4634 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x220>
  2d462e:	6819      	ldr	r1, [r3, #0]
  2d4630:	3101      	adds	r1, #1
  2d4632:	6019      	str	r1, [r3, #0]
  2d4634:	6813      	ldr	r3, [r2, #0]
  2d4636:	6801      	ldr	r1, [r0, #0]
  2d4638:	6011      	str	r1, [r2, #0]
  2d463a:	6003      	str	r3, [r0, #0]
  2d463c:	1c10      	adds	r0, r2, #0
  2d463e:	f7af fac1 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2d4642:	9a06      	ldr	r2, [sp, #24]
  2d4644:	6810      	ldr	r0, [r2, #0]
  2d4646:	2800      	cmp	r0, #0
  2d4648:	d001      	beq.n	2d464e <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x23a>
  2d464a:	f7ad fd4f 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2d464e:	9804      	ldr	r0, [sp, #16]
  2d4650:	3404      	adds	r4, #4
  2d4652:	f7af fab7 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2d4656:	42bc      	cmp	r4, r7
  2d4658:	d000      	beq.n	2d465c <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x248>
  2d465a:	e771      	b.n	2d4540 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x12c>
  2d465c:	6933      	ldr	r3, [r6, #16]
  2d465e:	2b00      	cmp	r3, #0
  2d4660:	d120      	bne.n	2d46a4 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x290>
  2d4662:	4640      	mov	r0, r8
  2d4664:	f7ff fe90 	bl	2d4388 <_ZNSt6vectorISt4pairIiN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEESaIS7_EED1Ev>
  2d4668:	9908      	ldr	r1, [sp, #32]
  2d466a:	4648      	mov	r0, r9
  2d466c:	2401      	movs	r4, #1
  2d466e:	5843      	ldr	r3, [r0, r1]
  2d4670:	44a3      	add	fp, r4
  2d4672:	455b      	cmp	r3, fp
  2d4674:	d900      	bls.n	2d4678 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x264>
  2d4676:	e701      	b.n	2d447c <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x68>
  2d4678:	9a07      	ldr	r2, [sp, #28]
  2d467a:	23b0      	movs	r3, #176
  2d467c:	005b      	lsls	r3, r3, #1
  2d467e:	3201      	adds	r2, #1
  2d4680:	9207      	str	r2, [sp, #28]
  2d4682:	464c      	mov	r4, r9
  2d4684:	58e3      	ldr	r3, [r4, r3]
  2d4686:	4293      	cmp	r3, r2
  2d4688:	d900      	bls.n	2d468c <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x278>
  2d468a:	e6ea      	b.n	2d4462 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x4e>
  2d468c:	2d00      	cmp	r5, #0
  2d468e:	d002      	beq.n	2d4696 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x282>
  2d4690:	1c28      	adds	r0, r5, #0
  2d4692:	f7ad fd2b 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2d4696:	b01f      	add	sp, #124
  2d4698:	bc3c      	pop	{r2, r3, r4, r5}
  2d469a:	4690      	mov	r8, r2
  2d469c:	4699      	mov	r9, r3
  2d469e:	46a2      	mov	sl, r4
  2d46a0:	46ab      	mov	fp, r5
  2d46a2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d46a4:	6871      	ldr	r1, [r6, #4]
  2d46a6:	1c30      	adds	r0, r6, #0
  2d46a8:	f7ff f9a0 	bl	2d39ec <_ZN9stlp_priv8_Rb_treeIiSt4lessIiESt4pairIKiN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEENS_10_Select1stISB_EENS_11_MapTraitsTISB_EESaISB_EE8_M_eraseEPNS_18_Rb_tree_node_baseE>
  2d46ac:	4653      	mov	r3, sl
  2d46ae:	60b6      	str	r6, [r6, #8]
  2d46b0:	6073      	str	r3, [r6, #4]
  2d46b2:	60f6      	str	r6, [r6, #12]
  2d46b4:	6133      	str	r3, [r6, #16]
  2d46b6:	e7d4      	b.n	2d4662 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x24e>
  2d46b8:	9a06      	ldr	r2, [sp, #24]
  2d46ba:	6810      	ldr	r0, [r2, #0]
  2d46bc:	e7c5      	b.n	2d464a <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x236>
  2d46be:	9a05      	ldr	r2, [sp, #20]
  2d46c0:	9809      	ldr	r0, [sp, #36]
  2d46c2:	2101      	movs	r1, #1
  2d46c4:	6813      	ldr	r3, [r2, #0]
  2d46c6:	1ac3      	subs	r3, r0, r3
  2d46c8:	10db      	asrs	r3, r3, #3
  2d46ca:	2b00      	cmp	r3, #0
  2d46cc:	d000      	beq.n	2d46d0 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x2bc>
  2d46ce:	1c19      	adds	r1, r3, #0
  2d46d0:	9805      	ldr	r0, [sp, #20]
  2d46d2:	18c9      	adds	r1, r1, r3
  2d46d4:	aa19      	add	r2, sp, #100
  2d46d6:	3008      	adds	r0, #8
  2d46d8:	9119      	str	r1, [sp, #100]
  2d46da:	f7fe febf 	bl	2d345c <_ZNSaISt4pairIiN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEEE8allocateEjRj>
  2d46de:	9905      	ldr	r1, [sp, #20]
  2d46e0:	900c      	str	r0, [sp, #48]
  2d46e2:	9a09      	ldr	r2, [sp, #36]
  2d46e4:	680b      	ldr	r3, [r1, #0]
  2d46e6:	990c      	ldr	r1, [sp, #48]
  2d46e8:	9401      	str	r4, [sp, #4]
  2d46ea:	1ad0      	subs	r0, r2, r3
  2d46ec:	10c0      	asrs	r0, r0, #3
  2d46ee:	9109      	str	r1, [sp, #36]
  2d46f0:	e00e      	b.n	2d4710 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x2fc>
  2d46f2:	681a      	ldr	r2, [r3, #0]
  2d46f4:	600a      	str	r2, [r1, #0]
  2d46f6:	685a      	ldr	r2, [r3, #4]
  2d46f8:	604a      	str	r2, [r1, #4]
  2d46fa:	2a00      	cmp	r2, #0
  2d46fc:	d005      	beq.n	2d470a <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x2f6>
  2d46fe:	6814      	ldr	r4, [r2, #0]
  2d4700:	46a4      	mov	ip, r4
  2d4702:	2401      	movs	r4, #1
  2d4704:	44a4      	add	ip, r4
  2d4706:	4664      	mov	r4, ip
  2d4708:	6014      	str	r4, [r2, #0]
  2d470a:	3308      	adds	r3, #8
  2d470c:	3108      	adds	r1, #8
  2d470e:	3801      	subs	r0, #1
  2d4710:	2800      	cmp	r0, #0
  2d4712:	dcee      	bgt.n	2d46f2 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x2de>
  2d4714:	980b      	ldr	r0, [sp, #44]
  2d4716:	9109      	str	r1, [sp, #36]
  2d4718:	9c01      	ldr	r4, [sp, #4]
  2d471a:	6803      	ldr	r3, [r0, #0]
  2d471c:	600b      	str	r3, [r1, #0]
  2d471e:	6843      	ldr	r3, [r0, #4]
  2d4720:	604b      	str	r3, [r1, #4]
  2d4722:	2b00      	cmp	r3, #0
  2d4724:	d002      	beq.n	2d472c <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x318>
  2d4726:	681a      	ldr	r2, [r3, #0]
  2d4728:	3201      	adds	r2, #1
  2d472a:	601a      	str	r2, [r3, #0]
  2d472c:	9805      	ldr	r0, [sp, #20]
  2d472e:	f7ff fbb1 	bl	2d3e94 <_ZNSt6vectorISt4pairIiN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEESaIS7_EE19_M_clear_after_moveEv>
  2d4732:	990c      	ldr	r1, [sp, #48]
  2d4734:	9a05      	ldr	r2, [sp, #20]
  2d4736:	9b19      	ldr	r3, [sp, #100]
  2d4738:	6011      	str	r1, [r2, #0]
  2d473a:	9a09      	ldr	r2, [sp, #36]
  2d473c:	9805      	ldr	r0, [sp, #20]
  2d473e:	00db      	lsls	r3, r3, #3
  2d4740:	18cb      	adds	r3, r1, r3
  2d4742:	3208      	adds	r2, #8
  2d4744:	6042      	str	r2, [r0, #4]
  2d4746:	6083      	str	r3, [r0, #8]
  2d4748:	e764      	b.n	2d4614 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv+0x200>
  2d474a:	46c0      	nop			(mov r8, r8)
  2d474c:	0039f75a 	.word	0x0039f75a
  2d4750:	fff474c4 	.word	0xfff474c4
  2d4754:	0000ffff 	.word	0x0000ffff
  2d4758:	aaaaaaab 	.word	0xaaaaaaab
