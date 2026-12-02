/* _ZN4Moto10spinWheelsEf
 * Moto::spinWheels(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52924
 * Address: 0x0034541d  Size: 0x454
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52924
 * Status: analysis listing
 */

0034541c <_ZN4Moto10spinWheelsEf>:
  34541c:	b5f0      	push	{r4, r5, r6, r7, lr}
  34541e:	465f      	mov	r7, fp
  345420:	4656      	mov	r6, sl
  345422:	464d      	mov	r5, r9
  345424:	4644      	mov	r4, r8
  345426:	b4f0      	push	{r4, r5, r6, r7}
  345428:	4ab6      	ldr	r2, [pc, #728]	(345704 <_ZN4Moto10spinWheelsEf+0x2e8>)
  34542a:	b0a3      	sub	sp, #140
  34542c:	239a      	movs	r3, #154
  34542e:	447a      	add	r2, pc
  345430:	9201      	str	r2, [sp, #4]
  345432:	9102      	str	r1, [sp, #8]
  345434:	005b      	lsls	r3, r3, #1
  345436:	58c1      	ldr	r1, [r0, r3]
  345438:	239c      	movs	r3, #156
  34543a:	005b      	lsls	r3, r3, #1
  34543c:	58c6      	ldr	r6, [r0, r3]
  34543e:	239e      	movs	r3, #158
  345440:	005b      	lsls	r3, r3, #1
  345442:	58c7      	ldr	r7, [r0, r3]
  345444:	1c04      	adds	r4, r0, #0
  345446:	1c08      	adds	r0, r1, #0
  345448:	f739 eea0 	blx	27f18c <_stack+0x1ff18c>
  34544c:	4680      	mov	r8, r0
  34544e:	1c31      	adds	r1, r6, #0
  345450:	1c30      	adds	r0, r6, #0
  345452:	f739 ee9c 	blx	27f18c <_stack+0x1ff18c>
  345456:	1c01      	adds	r1, r0, #0
  345458:	4640      	mov	r0, r8
  34545a:	f739 edc0 	blx	27efdc <_stack+0x1fefdc>
  34545e:	1c39      	adds	r1, r7, #0
  345460:	1c06      	adds	r6, r0, #0
  345462:	1c38      	adds	r0, r7, #0
  345464:	f739 ee92 	blx	27f18c <_stack+0x1ff18c>
  345468:	1c01      	adds	r1, r0, #0
  34546a:	1c30      	adds	r0, r6, #0
  34546c:	f739 edb6 	blx	27efdc <_stack+0x1fefdc>
  345470:	25a1      	movs	r5, #161
  345472:	4680      	mov	r8, r0
  345474:	00ad      	lsls	r5, r5, #2
  345476:	5960      	ldr	r0, [r4, r5]
  345478:	4641      	mov	r1, r8
  34547a:	f739 edb0 	blx	27efdc <_stack+0x1fefdc>
  34547e:	2394      	movs	r3, #148
  345480:	005b      	lsls	r3, r3, #1
  345482:	58e1      	ldr	r1, [r4, r3]
  345484:	2396      	movs	r3, #150
  345486:	005b      	lsls	r3, r3, #1
  345488:	58e6      	ldr	r6, [r4, r3]
  34548a:	2398      	movs	r3, #152
  34548c:	005b      	lsls	r3, r3, #1
  34548e:	5160      	str	r0, [r4, r5]
  345490:	1c08      	adds	r0, r1, #0
  345492:	58e7      	ldr	r7, [r4, r3]
  345494:	f739 ee7a 	blx	27f18c <_stack+0x1ff18c>
  345498:	1c31      	adds	r1, r6, #0
  34549a:	4682      	mov	sl, r0
  34549c:	1c30      	adds	r0, r6, #0
  34549e:	f739 ee76 	blx	27f18c <_stack+0x1ff18c>
  3454a2:	1c01      	adds	r1, r0, #0
  3454a4:	4650      	mov	r0, sl
  3454a6:	f739 ed9a 	blx	27efdc <_stack+0x1fefdc>
  3454aa:	1c39      	adds	r1, r7, #0
  3454ac:	1c06      	adds	r6, r0, #0
  3454ae:	1c38      	adds	r0, r7, #0
  3454b0:	f739 ee6c 	blx	27f18c <_stack+0x1ff18c>
  3454b4:	1c01      	adds	r1, r0, #0
  3454b6:	1c30      	adds	r0, r6, #0
  3454b8:	f739 ed90 	blx	27efdc <_stack+0x1fefdc>
  3454bc:	1c01      	adds	r1, r0, #0
  3454be:	4640      	mov	r0, r8
  3454c0:	f739 e9f0 	blx	27e8a4 <_stack+0x1fe8a4>
  3454c4:	25a2      	movs	r5, #162
  3454c6:	00ad      	lsls	r5, r5, #2
  3454c8:	1c01      	adds	r1, r0, #0
  3454ca:	5960      	ldr	r0, [r4, r5]
  3454cc:	f739 ed86 	blx	27efdc <_stack+0x1fefdc>
  3454d0:	2600      	movs	r6, #0
  3454d2:	5160      	str	r0, [r4, r5]
  3454d4:	ad1f      	add	r5, sp, #124
  3454d6:	961f      	str	r6, [sp, #124]
  3454d8:	606e      	str	r6, [r5, #4]
  3454da:	60ae      	str	r6, [r5, #8]
  3454dc:	2788      	movs	r7, #136
  3454de:	59e3      	ldr	r3, [r4, r7]
  3454e0:	6c98      	ldr	r0, [r3, #72]
  3454e2:	2398      	movs	r3, #152
  3454e4:	6802      	ldr	r2, [r0, #0]
  3454e6:	58d3      	ldr	r3, [r2, r3]
  3454e8:	4798      	blx	r3
  3454ea:	1c29      	adds	r1, r5, #0
  3454ec:	f760 fb00 	bl	2a5af0 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  3454f0:	981f      	ldr	r0, [sp, #124]
  3454f2:	4985      	ldr	r1, [pc, #532]	(345708 <_ZN4Moto10spinWheelsEf+0x2ec>)
  3454f4:	f739 ee4a 	blx	27f18c <_stack+0x1ff18c>
  3454f8:	4983      	ldr	r1, [pc, #524]	(345708 <_ZN4Moto10spinWheelsEf+0x2ec>)
  3454fa:	901f      	str	r0, [sp, #124]
  3454fc:	4682      	mov	sl, r0
  3454fe:	6868      	ldr	r0, [r5, #4]
  345500:	f739 ee44 	blx	27f18c <_stack+0x1ff18c>
  345504:	4980      	ldr	r1, [pc, #512]	(345708 <_ZN4Moto10spinWheelsEf+0x2ec>)
  345506:	6068      	str	r0, [r5, #4]
  345508:	4681      	mov	r9, r0
  34550a:	68a8      	ldr	r0, [r5, #8]
  34550c:	f739 ee3e 	blx	27f18c <_stack+0x1ff18c>
  345510:	238a      	movs	r3, #138
  345512:	60a8      	str	r0, [r5, #8]
  345514:	00db      	lsls	r3, r3, #3
  345516:	5ce3      	ldrb	r3, [r4, r3]
  345518:	4680      	mov	r8, r0
  34551a:	2b00      	cmp	r3, #0
  34551c:	d100      	bne.n	345520 <_ZN4Moto10spinWheelsEf+0x104>
  34551e:	e101      	b.n	345724 <_ZN4Moto10spinWheelsEf+0x308>
  345520:	59e3      	ldr	r3, [r4, r7]
  345522:	9802      	ldr	r0, [sp, #8]
  345524:	4979      	ldr	r1, [pc, #484]	(34570c <_ZN4Moto10spinWheelsEf+0x2f0>)
  345526:	6c9d      	ldr	r5, [r3, #72]
  345528:	239c      	movs	r3, #156
  34552a:	af15      	add	r7, sp, #84
  34552c:	682a      	ldr	r2, [r5, #0]
  34552e:	58d3      	ldr	r3, [r2, r3]
  345530:	9303      	str	r3, [sp, #12]
  345532:	f739 ee2c 	blx	27f18c <_stack+0x1ff18c>
  345536:	4651      	mov	r1, sl
  345538:	f739 ed50 	blx	27efdc <_stack+0x1fefdc>
  34553c:	1c31      	adds	r1, r6, #0
  34553e:	4683      	mov	fp, r0
  345540:	4648      	mov	r0, r9
  345542:	f739 ed4c 	blx	27efdc <_stack+0x1fefdc>
  345546:	1c31      	adds	r1, r6, #0
  345548:	4682      	mov	sl, r0
  34554a:	4640      	mov	r0, r8
  34554c:	f739 ed46 	blx	27efdc <_stack+0x1fefdc>
  345550:	4659      	mov	r1, fp
  345552:	1c03      	adds	r3, r0, #0
  345554:	4652      	mov	r2, sl
  345556:	1c38      	adds	r0, r7, #0
  345558:	f75a f9e6 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  34555c:	9b03      	ldr	r3, [sp, #12]
  34555e:	1c28      	adds	r0, r5, #0
  345560:	1c39      	adds	r1, r7, #0
  345562:	4798      	blx	r3
  345564:	23f6      	movs	r3, #246
  345566:	009b      	lsls	r3, r3, #2
  345568:	58e3      	ldr	r3, [r4, r3]
  34556a:	469b      	mov	fp, r3
  34556c:	6e63      	ldr	r3, [r4, #100]
  34556e:	2b03      	cmp	r3, #3
  345570:	d100      	bne.n	345574 <_ZN4Moto10spinWheelsEf+0x158>
  345572:	e152      	b.n	34581a <_ZN4Moto10spinWheelsEf+0x3fe>
  345574:	4b66      	ldr	r3, [pc, #408]	(345710 <_ZN4Moto10spinWheelsEf+0x2f4>)
  345576:	469a      	mov	sl, r3
  345578:	2288      	movs	r2, #136
  34557a:	58a6      	ldr	r6, [r4, r2]
  34557c:	2394      	movs	r3, #148
  34557e:	009b      	lsls	r3, r3, #2
  345580:	68f0      	ldr	r0, [r6, #12]
  345582:	4964      	ldr	r1, [pc, #400]	(345714 <_ZN4Moto10spinWheelsEf+0x2f8>)
  345584:	58e5      	ldr	r5, [r4, r3]
  345586:	4691      	mov	r9, r2
  345588:	f739 ed94 	blx	27f0b4 <_stack+0x1ff0b4>
  34558c:	4961      	ldr	r1, [pc, #388]	(345714 <_ZN4Moto10spinWheelsEf+0x2f8>)
  34558e:	1c07      	adds	r7, r0, #0
  345590:	6930      	ldr	r0, [r6, #16]
  345592:	f739 ed90 	blx	27f0b4 <_stack+0x1ff0b4>
  345596:	6cab      	ldr	r3, [r5, #72]
  345598:	6ae9      	ldr	r1, [r5, #44]
  34559a:	1c06      	adds	r6, r0, #0
  34559c:	1c38      	adds	r0, r7, #0
  34559e:	4698      	mov	r8, r3
  3455a0:	f739 e980 	blx	27e8a4 <_stack+0x1fe8a4>
  3455a4:	6b29      	ldr	r1, [r5, #48]
  3455a6:	1c07      	adds	r7, r0, #0
  3455a8:	1c30      	adds	r0, r6, #0
  3455aa:	f739 e97c 	blx	27e8a4 <_stack+0x1fe8a4>
  3455ae:	2280      	movs	r2, #128
  3455b0:	0612      	lsls	r2, r2, #24
  3455b2:	1c11      	adds	r1, r2, #0
  3455b4:	4441      	add	r1, r8
  3455b6:	f739 edea 	blx	27f18c <_stack+0x1ff18c>
  3455ba:	1c39      	adds	r1, r7, #0
  3455bc:	1c06      	adds	r6, r0, #0
  3455be:	4640      	mov	r0, r8
  3455c0:	f739 ede4 	blx	27f18c <_stack+0x1ff18c>
  3455c4:	6c29      	ldr	r1, [r5, #64]
  3455c6:	1c07      	adds	r7, r0, #0
  3455c8:	1c30      	adds	r0, r6, #0
  3455ca:	f739 ed08 	blx	27efdc <_stack+0x1fefdc>
  3455ce:	6c69      	ldr	r1, [r5, #68]
  3455d0:	1c06      	adds	r6, r0, #0
  3455d2:	1c38      	adds	r0, r7, #0
  3455d4:	f739 ed02 	blx	27efdc <_stack+0x1fefdc>
  3455d8:	1c31      	adds	r1, r6, #0
  3455da:	1c05      	adds	r5, r0, #0
  3455dc:	1c30      	adds	r0, r6, #0
  3455de:	f739 edd6 	blx	27f18c <_stack+0x1ff18c>
  3455e2:	1c29      	adds	r1, r5, #0
  3455e4:	1c06      	adds	r6, r0, #0
  3455e6:	1c28      	adds	r0, r5, #0
  3455e8:	f739 edd0 	blx	27f18c <_stack+0x1ff18c>
  3455ec:	1c01      	adds	r1, r0, #0
  3455ee:	1c30      	adds	r0, r6, #0
  3455f0:	f739 ecf4 	blx	27efdc <_stack+0x1fefdc>
  3455f4:	f739 e860 	blx	27e6b8 <_stack+0x1fe6b8>
  3455f8:	23f6      	movs	r3, #246
  3455fa:	009a      	lsls	r2, r3, #2
  3455fc:	1c01      	adds	r1, r0, #0
  3455fe:	4650      	mov	r0, sl
  345600:	4690      	mov	r8, r2
  345602:	f739 edc4 	blx	27f18c <_stack+0x1ff18c>
  345606:	4944      	ldr	r1, [pc, #272]	(345718 <_ZN4Moto10spinWheelsEf+0x2fc>)
  345608:	f739 ed54 	blx	27f0b4 <_stack+0x1ff0b4>
  34560c:	9902      	ldr	r1, [sp, #8]
  34560e:	f739 edbe 	blx	27f18c <_stack+0x1ff18c>
  345612:	4942      	ldr	r1, [pc, #264]	(34571c <_ZN4Moto10spinWheelsEf+0x300>)
  345614:	f739 ed4e 	blx	27f0b4 <_stack+0x1ff0b4>
  345618:	1c01      	adds	r1, r0, #0
  34561a:	4658      	mov	r0, fp
  34561c:	f739 ecde 	blx	27efdc <_stack+0x1fefdc>
  345620:	4643      	mov	r3, r8
  345622:	22fe      	movs	r2, #254
  345624:	50e0      	str	r0, [r4, r3]
  345626:	2500      	movs	r5, #0
  345628:	af0d      	add	r7, sp, #52
  34562a:	0592      	lsls	r2, r2, #22
  34562c:	ae09      	add	r6, sp, #36
  34562e:	239a      	movs	r3, #154
  345630:	60fa      	str	r2, [r7, #12]
  345632:	60f2      	str	r2, [r6, #12]
  345634:	607d      	str	r5, [r7, #4]
  345636:	60bd      	str	r5, [r7, #8]
  345638:	6075      	str	r5, [r6, #4]
  34563a:	60b5      	str	r5, [r6, #8]
  34563c:	950d      	str	r5, [sp, #52]
  34563e:	9509      	str	r5, [sp, #36]
  345640:	009b      	lsls	r3, r3, #2
  345642:	58e1      	ldr	r1, [r4, r3]
  345644:	2380      	movs	r3, #128
  345646:	4692      	mov	sl, r2
  345648:	061b      	lsls	r3, r3, #24
  34564a:	aa1c      	add	r2, sp, #112
  34564c:	18c9      	adds	r1, r1, r3
  34564e:	4653      	mov	r3, sl
  345650:	6093      	str	r3, [r2, #8]
  345652:	6055      	str	r5, [r2, #4]
  345654:	1c38      	adds	r0, r7, #0
  345656:	951c      	str	r5, [sp, #112]
  345658:	f75f fd14 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  34565c:	4642      	mov	r2, r8
  34565e:	58a1      	ldr	r1, [r4, r2]
  345660:	aa19      	add	r2, sp, #100
  345662:	4653      	mov	r3, sl
  345664:	6055      	str	r5, [r2, #4]
  345666:	6095      	str	r5, [r2, #8]
  345668:	1c30      	adds	r0, r6, #0
  34566a:	9319      	str	r3, [sp, #100]
  34566c:	f75f fd0a 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  345670:	238a      	movs	r3, #138
  345672:	00db      	lsls	r3, r3, #3
  345674:	5ce3      	ldrb	r3, [r4, r3]
  345676:	2b00      	cmp	r3, #0
  345678:	d000      	beq.n	34567c <_ZN4Moto10spinWheelsEf+0x260>
  34567a:	e0d2      	b.n	345822 <_ZN4Moto10spinWheelsEf+0x406>
  34567c:	239a      	movs	r3, #154
  34567e:	005b      	lsls	r3, r3, #1
  345680:	58e1      	ldr	r1, [r4, r3]
  345682:	239c      	movs	r3, #156
  345684:	005b      	lsls	r3, r3, #1
  345686:	58e3      	ldr	r3, [r4, r3]
  345688:	1c08      	adds	r0, r1, #0
  34568a:	4698      	mov	r8, r3
  34568c:	239e      	movs	r3, #158
  34568e:	005b      	lsls	r3, r3, #1
  345690:	58e3      	ldr	r3, [r4, r3]
  345692:	469a      	mov	sl, r3
  345694:	f739 ed7a 	blx	27f18c <_stack+0x1ff18c>
  345698:	4641      	mov	r1, r8
  34569a:	4683      	mov	fp, r0
  34569c:	4640      	mov	r0, r8
  34569e:	f739 ed76 	blx	27f18c <_stack+0x1ff18c>
  3456a2:	1c01      	adds	r1, r0, #0
  3456a4:	4658      	mov	r0, fp
  3456a6:	f739 ec9a 	blx	27efdc <_stack+0x1fefdc>
  3456aa:	4651      	mov	r1, sl
  3456ac:	4680      	mov	r8, r0
  3456ae:	4650      	mov	r0, sl
  3456b0:	f739 ed6c 	blx	27f18c <_stack+0x1ff18c>
  3456b4:	1c01      	adds	r1, r0, #0
  3456b6:	4640      	mov	r0, r8
  3456b8:	f739 ec90 	blx	27efdc <_stack+0x1fefdc>
  3456bc:	1c29      	adds	r1, r5, #0
  3456be:	f739 e8bc 	blx	27e838 <_stack+0x1fe838>
  3456c2:	2800      	cmp	r0, #0
  3456c4:	d000      	beq.n	3456c8 <_ZN4Moto10spinWheelsEf+0x2ac>
  3456c6:	e0b5      	b.n	345834 <_ZN4Moto10spinWheelsEf+0x418>
  3456c8:	23a0      	movs	r3, #160
  3456ca:	009b      	lsls	r3, r3, #2
  3456cc:	9a01      	ldr	r2, [sp, #4]
  3456ce:	58e1      	ldr	r1, [r4, r3]
  3456d0:	4b13      	ldr	r3, [pc, #76]	(345720 <_ZN4Moto10spinWheelsEf+0x304>)
  3456d2:	58d3      	ldr	r3, [r2, r3]
  3456d4:	681a      	ldr	r2, [r3, #0]
  3456d6:	1d13      	adds	r3, r2, #4
  3456d8:	1e50      	subs	r0, r2, #1
  3456da:	4182      	sbcs	r2, r0
  3456dc:	4252      	negs	r2, r2
  3456de:	4013      	ands	r3, r2
  3456e0:	428b      	cmp	r3, r1
  3456e2:	d100      	bne.n	3456e6 <_ZN4Moto10spinWheelsEf+0x2ca>
  3456e4:	e0a6      	b.n	345834 <_ZN4Moto10spinWheelsEf+0x418>
  3456e6:	464a      	mov	r2, r9
  3456e8:	58a3      	ldr	r3, [r4, r2]
  3456ea:	1c31      	adds	r1, r6, #0
  3456ec:	6818      	ldr	r0, [r3, #0]
  3456ee:	239c      	movs	r3, #156
  3456f0:	6802      	ldr	r2, [r0, #0]
  3456f2:	58d3      	ldr	r3, [r2, r3]
  3456f4:	4798      	blx	r3
  3456f6:	b023      	add	sp, #140
  3456f8:	bc3c      	pop	{r2, r3, r4, r5}
  3456fa:	4690      	mov	r8, r2
  3456fc:	4699      	mov	r9, r3
  3456fe:	46a2      	mov	sl, r4
  345700:	46ab      	mov	fp, r5
  345702:	bdf0      	pop	{r4, r5, r6, r7, pc}
  345704:	0032e756 	.word	0x0032e756
  345708:	3c8efa35 	.word	0x3c8efa35
  34570c:	42480000 	.word	0x42480000
  345710:	bf800000 	.word	0xbf800000
  345714:	42c80000 	.word	0x42c80000
  345718:	41c80000 	.word	0x41c80000
  34571c:	41855555 	.word	0x41855555
  345720:	00002844 	.word	0x00002844
  345724:	59e3      	ldr	r3, [r4, r7]
  345726:	2248      	movs	r2, #72
  345728:	6c9f      	ldr	r7, [r3, #72]
  34572a:	18d2      	adds	r2, r2, r3
  34572c:	4690      	mov	r8, r2
  34572e:	683a      	ldr	r2, [r7, #0]
  345730:	239c      	movs	r3, #156
  345732:	58d3      	ldr	r3, [r2, r3]
  345734:	9303      	str	r3, [sp, #12]
  345736:	6e63      	ldr	r3, [r4, #100]
  345738:	2b03      	cmp	r3, #3
  34573a:	d100      	bne.n	34573e <_ZN4Moto10spinWheelsEf+0x322>
  34573c:	e08b      	b.n	345856 <_ZN4Moto10spinWheelsEf+0x43a>
  34573e:	4a48      	ldr	r2, [pc, #288]	(345860 <_ZN4Moto10spinWheelsEf+0x444>)
  345740:	4693      	mov	fp, r2
  345742:	2394      	movs	r3, #148
  345744:	009b      	lsls	r3, r3, #2
  345746:	58e6      	ldr	r6, [r4, r3]
  345748:	4643      	mov	r3, r8
  34574a:	68d8      	ldr	r0, [r3, #12]
  34574c:	4945      	ldr	r1, [pc, #276]	(345864 <_ZN4Moto10spinWheelsEf+0x448>)
  34574e:	f739 ecb2 	blx	27f0b4 <_stack+0x1ff0b4>
  345752:	4642      	mov	r2, r8
  345754:	4682      	mov	sl, r0
  345756:	4943      	ldr	r1, [pc, #268]	(345864 <_ZN4Moto10spinWheelsEf+0x448>)
  345758:	6910      	ldr	r0, [r2, #16]
  34575a:	f739 ecac 	blx	27f0b4 <_stack+0x1ff0b4>
  34575e:	6cb3      	ldr	r3, [r6, #72]
  345760:	6af1      	ldr	r1, [r6, #44]
  345762:	4680      	mov	r8, r0
  345764:	4650      	mov	r0, sl
  345766:	4699      	mov	r9, r3
  345768:	f739 e89c 	blx	27e8a4 <_stack+0x1fe8a4>
  34576c:	6b31      	ldr	r1, [r6, #48]
  34576e:	4682      	mov	sl, r0
  345770:	4640      	mov	r0, r8
  345772:	f739 e898 	blx	27e8a4 <_stack+0x1fe8a4>
  345776:	2280      	movs	r2, #128
  345778:	0612      	lsls	r2, r2, #24
  34577a:	1c11      	adds	r1, r2, #0
  34577c:	4449      	add	r1, r9
  34577e:	f739 ed06 	blx	27f18c <_stack+0x1ff18c>
  345782:	4651      	mov	r1, sl
  345784:	4680      	mov	r8, r0
  345786:	4648      	mov	r0, r9
  345788:	f739 ed00 	blx	27f18c <_stack+0x1ff18c>
  34578c:	6c31      	ldr	r1, [r6, #64]
  34578e:	4682      	mov	sl, r0
  345790:	4640      	mov	r0, r8
  345792:	f739 ec24 	blx	27efdc <_stack+0x1fefdc>
  345796:	6c71      	ldr	r1, [r6, #68]
  345798:	4680      	mov	r8, r0
  34579a:	4650      	mov	r0, sl
  34579c:	f739 ec1e 	blx	27efdc <_stack+0x1fefdc>
  3457a0:	4641      	mov	r1, r8
  3457a2:	1c06      	adds	r6, r0, #0
  3457a4:	4640      	mov	r0, r8
  3457a6:	f739 ecf2 	blx	27f18c <_stack+0x1ff18c>
  3457aa:	1c31      	adds	r1, r6, #0
  3457ac:	4680      	mov	r8, r0
  3457ae:	1c30      	adds	r0, r6, #0
  3457b0:	f739 ecec 	blx	27f18c <_stack+0x1ff18c>
  3457b4:	1c01      	adds	r1, r0, #0
  3457b6:	4640      	mov	r0, r8
  3457b8:	f739 ec10 	blx	27efdc <_stack+0x1fefdc>
  3457bc:	f738 ef7c 	blx	27e6b8 <_stack+0x1fe6b8>
  3457c0:	1c01      	adds	r1, r0, #0
  3457c2:	4658      	mov	r0, fp
  3457c4:	f739 ece2 	blx	27f18c <_stack+0x1ff18c>
  3457c8:	4927      	ldr	r1, [pc, #156]	(345868 <_ZN4Moto10spinWheelsEf+0x44c>)
  3457ca:	f739 ec74 	blx	27f0b4 <_stack+0x1ff0b4>
  3457ce:	9902      	ldr	r1, [sp, #8]
  3457d0:	f739 ecdc 	blx	27f18c <_stack+0x1ff18c>
  3457d4:	4925      	ldr	r1, [pc, #148]	(34586c <_ZN4Moto10spinWheelsEf+0x450>)
  3457d6:	f739 ec6e 	blx	27f0b4 <_stack+0x1ff0b4>
  3457da:	991f      	ldr	r1, [sp, #124]
  3457dc:	f739 ebfe 	blx	27efdc <_stack+0x1fefdc>
  3457e0:	2100      	movs	r1, #0
  3457e2:	4680      	mov	r8, r0
  3457e4:	6868      	ldr	r0, [r5, #4]
  3457e6:	f739 ebfa 	blx	27efdc <_stack+0x1fefdc>
  3457ea:	2100      	movs	r1, #0
  3457ec:	4682      	mov	sl, r0
  3457ee:	68a8      	ldr	r0, [r5, #8]
  3457f0:	f739 ebf4 	blx	27efdc <_stack+0x1fefdc>
  3457f4:	ae11      	add	r6, sp, #68
  3457f6:	1c03      	adds	r3, r0, #0
  3457f8:	4641      	mov	r1, r8
  3457fa:	4652      	mov	r2, sl
  3457fc:	1c30      	adds	r0, r6, #0
  3457fe:	f75a f893 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  345802:	9b03      	ldr	r3, [sp, #12]
  345804:	1c38      	adds	r0, r7, #0
  345806:	1c31      	adds	r1, r6, #0
  345808:	4798      	blx	r3
  34580a:	23f6      	movs	r3, #246
  34580c:	009b      	lsls	r3, r3, #2
  34580e:	58e3      	ldr	r3, [r4, r3]
  345810:	469b      	mov	fp, r3
  345812:	6e63      	ldr	r3, [r4, #100]
  345814:	2b03      	cmp	r3, #3
  345816:	d000      	beq.n	34581a <_ZN4Moto10spinWheelsEf+0x3fe>
  345818:	e6ac      	b.n	345574 <_ZN4Moto10spinWheelsEf+0x158>
  34581a:	22fe      	movs	r2, #254
  34581c:	0592      	lsls	r2, r2, #22
  34581e:	4692      	mov	sl, r2
  345820:	e6aa      	b.n	345578 <_ZN4Moto10spinWheelsEf+0x15c>
  345822:	464a      	mov	r2, r9
  345824:	58a3      	ldr	r3, [r4, r2]
  345826:	1c39      	adds	r1, r7, #0
  345828:	6818      	ldr	r0, [r3, #0]
  34582a:	239c      	movs	r3, #156
  34582c:	6802      	ldr	r2, [r0, #0]
  34582e:	58d3      	ldr	r3, [r2, r3]
  345830:	4798      	blx	r3
  345832:	e760      	b.n	3456f6 <_ZN4Moto10spinWheelsEf+0x2da>
  345834:	2388      	movs	r3, #136
  345836:	58e3      	ldr	r3, [r4, r3]
  345838:	ac05      	add	r4, sp, #20
  34583a:	1c20      	adds	r0, r4, #0
  34583c:	681d      	ldr	r5, [r3, #0]
  34583e:	239c      	movs	r3, #156
  345840:	1c39      	adds	r1, r7, #0
  345842:	682a      	ldr	r2, [r5, #0]
  345844:	58d3      	ldr	r3, [r2, r3]
  345846:	1c32      	adds	r2, r6, #0
  345848:	4698      	mov	r8, r3
  34584a:	f7c6 fae9 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  34584e:	1c28      	adds	r0, r5, #0
  345850:	1c21      	adds	r1, r4, #0
  345852:	47c0      	blx	r8
  345854:	e74f      	b.n	3456f6 <_ZN4Moto10spinWheelsEf+0x2da>
  345856:	23fe      	movs	r3, #254
  345858:	059b      	lsls	r3, r3, #22
  34585a:	469b      	mov	fp, r3
  34585c:	e771      	b.n	345742 <_ZN4Moto10spinWheelsEf+0x326>
  34585e:	46c0      	nop			(mov r8, r8)
  345860:	bf800000 	.word	0xbf800000
  345864:	42c80000 	.word	0x42c80000
  345868:	41c80000 	.word	0x41c80000
  34586c:	41855555 	.word	0x41855555
