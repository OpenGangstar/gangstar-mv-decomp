/* _ZN7DayTimeC2Ev
 * DayTime::DayTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59175
 * Address: 0x0031e439  Size: 0xaf4
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59175
 * Status: analysis listing
 */

0031e438 <_ZN7DayTimeC2Ev>:
  31e438:	b5f0      	push	{r4, r5, r6, r7, lr}
  31e43a:	465f      	mov	r7, fp
  31e43c:	4656      	mov	r6, sl
  31e43e:	464d      	mov	r5, r9
  31e440:	4644      	mov	r4, r8
  31e442:	b4f0      	push	{r4, r5, r6, r7}
  31e444:	4bfa      	ldr	r3, [pc, #1000]	(31e830 <_ZN7DayTimeC2Ev+0x3f8>)
  31e446:	4afb      	ldr	r2, [pc, #1004]	(31e834 <_ZN7DayTimeC2Ev+0x3fc>)
  31e448:	4cfb      	ldr	r4, [pc, #1004]	(31e838 <_ZN7DayTimeC2Ev+0x400>)
  31e44a:	447b      	add	r3, pc
  31e44c:	589a      	ldr	r2, [r3, r2]
  31e44e:	218c      	movs	r1, #140
  31e450:	44a5      	add	sp, r4
  31e452:	3208      	adds	r2, #8
  31e454:	1c04      	adds	r4, r0, #0
  31e456:	6002      	str	r2, [r0, #0]
  31e458:	0049      	lsls	r1, r1, #1
  31e45a:	2200      	movs	r2, #0
  31e45c:	5062      	str	r2, [r4, r1]
  31e45e:	218e      	movs	r1, #142
  31e460:	0049      	lsls	r1, r1, #1
  31e462:	5062      	str	r2, [r4, r1]
  31e464:	2190      	movs	r1, #144
  31e466:	0049      	lsls	r1, r1, #1
  31e468:	5062      	str	r2, [r4, r1]
  31e46a:	6342      	str	r2, [r0, #52]
  31e46c:	6382      	str	r2, [r0, #56]
  31e46e:	63c2      	str	r2, [r0, #60]
  31e470:	2192      	movs	r1, #146
  31e472:	20fe      	movs	r0, #254
  31e474:	0580      	lsls	r0, r0, #22
  31e476:	0049      	lsls	r1, r1, #1
  31e478:	4682      	mov	sl, r0
  31e47a:	6420      	str	r0, [r4, #64]
  31e47c:	6560      	str	r0, [r4, #84]
  31e47e:	6660      	str	r0, [r4, #100]
  31e480:	5060      	str	r0, [r4, r1]
  31e482:	49e8      	ldr	r1, [pc, #928]	(31e824 <_ZN7DayTimeC2Ev+0x3ec>)
  31e484:	48e6      	ldr	r0, [pc, #920]	(31e820 <_ZN7DayTimeC2Ev+0x3e8>)
  31e486:	60a0      	str	r0, [r4, #8]
  31e488:	60e1      	str	r1, [r4, #12]
  31e48a:	48e7      	ldr	r0, [pc, #924]	(31e828 <_ZN7DayTimeC2Ev+0x3f0>)
  31e48c:	49e7      	ldr	r1, [pc, #924]	(31e82c <_ZN7DayTimeC2Ev+0x3f4>)
  31e48e:	6120      	str	r0, [r4, #16]
  31e490:	6161      	str	r1, [r4, #20]
  31e492:	208a      	movs	r0, #138
  31e494:	2100      	movs	r1, #0
  31e496:	0040      	lsls	r0, r0, #1
  31e498:	5021      	str	r1, [r4, r0]
  31e49a:	2088      	movs	r0, #136
  31e49c:	0040      	lsls	r0, r0, #1
  31e49e:	5021      	str	r1, [r4, r0]
  31e4a0:	64a2      	str	r2, [r4, #72]
  31e4a2:	64e2      	str	r2, [r4, #76]
  31e4a4:	6522      	str	r2, [r4, #80]
  31e4a6:	65a2      	str	r2, [r4, #88]
  31e4a8:	65e2      	str	r2, [r4, #92]
  31e4aa:	6622      	str	r2, [r4, #96]
  31e4ac:	62e2      	str	r2, [r4, #44]
  31e4ae:	4650      	mov	r0, sl
  31e4b0:	2228      	movs	r2, #40
  31e4b2:	54a1      	strb	r1, [r4, r2]
  31e4b4:	61a0      	str	r0, [r4, #24]
  31e4b6:	2244      	movs	r2, #68
  31e4b8:	2030      	movs	r0, #48
  31e4ba:	5421      	strb	r1, [r4, r0]
  31e4bc:	54a1      	strb	r1, [r4, r2]
  31e4be:	2068      	movs	r0, #104
  31e4c0:	2201      	movs	r2, #1
  31e4c2:	5422      	strb	r2, [r4, r0]
  31e4c4:	2069      	movs	r0, #105
  31e4c6:	5422      	strb	r2, [r4, r0]
  31e4c8:	4adc      	ldr	r2, [pc, #880]	(31e83c <_ZN7DayTimeC2Ev+0x404>)
  31e4ca:	7721      	strb	r1, [r4, #28]
  31e4cc:	48dc      	ldr	r0, [pc, #880]	(31e840 <_ZN7DayTimeC2Ev+0x408>)
  31e4ce:	589a      	ldr	r2, [r3, r2]
  31e4d0:	466d      	mov	r5, sp
  31e4d2:	466f      	mov	r7, sp
  31e4d4:	6011      	str	r1, [r2, #0]
  31e4d6:	6051      	str	r1, [r2, #4]
  31e4d8:	6091      	str	r1, [r2, #8]
  31e4da:	60d1      	str	r1, [r2, #12]
  31e4dc:	4ad9      	ldr	r2, [pc, #868]	(31e844 <_ZN7DayTimeC2Ev+0x40c>)
  31e4de:	35aa      	adds	r5, #170
  31e4e0:	ae6a      	add	r6, sp, #424
  31e4e2:	589a      	ldr	r2, [r3, r2]
  31e4e4:	35ff      	adds	r5, #255
  31e4e6:	37ab      	adds	r7, #171
  31e4e8:	6011      	str	r1, [r2, #0]
  31e4ea:	4ad7      	ldr	r2, [pc, #860]	(31e848 <_ZN7DayTimeC2Ev+0x410>)
  31e4ec:	37ff      	adds	r7, #255
  31e4ee:	589b      	ldr	r3, [r3, r2]
  31e4f0:	4ad6      	ldr	r2, [pc, #856]	(31e84c <_ZN7DayTimeC2Ev+0x414>)
  31e4f2:	601a      	str	r2, [r3, #0]
  31e4f4:	4bd6      	ldr	r3, [pc, #856]	(31e850 <_ZN7DayTimeC2Ev+0x418>)
  31e4f6:	66e3      	str	r3, [r4, #108]
  31e4f8:	f7ff ff88 	bl	31e40c <_Z8FromHexaj>
  31e4fc:	49d5      	ldr	r1, [pc, #852]	(31e854 <_ZN7DayTimeC2Ev+0x41c>)
  31e4fe:	0a03      	lsrs	r3, r0, #8
  31e500:	7030      	strb	r0, [r6, #0]
  31e502:	4469      	add	r1, sp
  31e504:	702b      	strb	r3, [r5, #0]
  31e506:	0c03      	lsrs	r3, r0, #16
  31e508:	0e00      	lsrs	r0, r0, #24
  31e50a:	703b      	strb	r3, [r7, #0]
  31e50c:	7008      	strb	r0, [r1, #0]
  31e50e:	9b6a      	ldr	r3, [sp, #424]
  31e510:	2287      	movs	r2, #135
  31e512:	0092      	lsls	r2, r2, #2
  31e514:	446a      	add	r2, sp
  31e516:	48d0      	ldr	r0, [pc, #832]	(31e858 <_ZN7DayTimeC2Ev+0x420>)
  31e518:	4688      	mov	r8, r1
  31e51a:	4691      	mov	r9, r2
  31e51c:	9387      	str	r3, [sp, #540]
  31e51e:	f7ff ff75 	bl	31e40c <_Z8FromHexaj>
  31e522:	0a03      	lsrs	r3, r0, #8
  31e524:	7030      	strb	r0, [r6, #0]
  31e526:	702b      	strb	r3, [r5, #0]
  31e528:	0c03      	lsrs	r3, r0, #16
  31e52a:	703b      	strb	r3, [r7, #0]
  31e52c:	0e00      	lsrs	r0, r0, #24
  31e52e:	4643      	mov	r3, r8
  31e530:	7018      	strb	r0, [r3, #0]
  31e532:	2086      	movs	r0, #134
  31e534:	9b6a      	ldr	r3, [sp, #424]
  31e536:	0080      	lsls	r0, r0, #2
  31e538:	4468      	add	r0, sp
  31e53a:	4683      	mov	fp, r0
  31e53c:	48c7      	ldr	r0, [pc, #796]	(31e85c <_ZN7DayTimeC2Ev+0x424>)
  31e53e:	9386      	str	r3, [sp, #536]
  31e540:	f7ff ff64 	bl	31e40c <_Z8FromHexaj>
  31e544:	0a03      	lsrs	r3, r0, #8
  31e546:	7030      	strb	r0, [r6, #0]
  31e548:	4641      	mov	r1, r8
  31e54a:	702b      	strb	r3, [r5, #0]
  31e54c:	0c03      	lsrs	r3, r0, #16
  31e54e:	0e00      	lsrs	r0, r0, #24
  31e550:	703b      	strb	r3, [r7, #0]
  31e552:	7008      	strb	r0, [r1, #0]
  31e554:	9b6a      	ldr	r3, [sp, #424]
  31e556:	2285      	movs	r2, #133
  31e558:	0092      	lsls	r2, r2, #2
  31e55a:	446a      	add	r2, sp
  31e55c:	48c0      	ldr	r0, [pc, #768]	(31e860 <_ZN7DayTimeC2Ev+0x428>)
  31e55e:	9205      	str	r2, [sp, #20]
  31e560:	9385      	str	r3, [sp, #532]
  31e562:	f7ff ff53 	bl	31e40c <_Z8FromHexaj>
  31e566:	0a03      	lsrs	r3, r0, #8
  31e568:	7030      	strb	r0, [r6, #0]
  31e56a:	702b      	strb	r3, [r5, #0]
  31e56c:	0c03      	lsrs	r3, r0, #16
  31e56e:	703b      	strb	r3, [r7, #0]
  31e570:	0e00      	lsrs	r0, r0, #24
  31e572:	4643      	mov	r3, r8
  31e574:	7018      	strb	r0, [r3, #0]
  31e576:	2084      	movs	r0, #132
  31e578:	9b6a      	ldr	r3, [sp, #424]
  31e57a:	0080      	lsls	r0, r0, #2
  31e57c:	4468      	add	r0, sp
  31e57e:	9002      	str	r0, [sp, #8]
  31e580:	2000      	movs	r0, #0
  31e582:	9384      	str	r3, [sp, #528]
  31e584:	f7ff ff42 	bl	31e40c <_Z8FromHexaj>
  31e588:	0a03      	lsrs	r3, r0, #8
  31e58a:	7030      	strb	r0, [r6, #0]
  31e58c:	4641      	mov	r1, r8
  31e58e:	702b      	strb	r3, [r5, #0]
  31e590:	0c03      	lsrs	r3, r0, #16
  31e592:	0e00      	lsrs	r0, r0, #24
  31e594:	703b      	strb	r3, [r7, #0]
  31e596:	7008      	strb	r0, [r1, #0]
  31e598:	9b6a      	ldr	r3, [sp, #424]
  31e59a:	2283      	movs	r2, #131
  31e59c:	0092      	lsls	r2, r2, #2
  31e59e:	446a      	add	r2, sp
  31e5a0:	48b0      	ldr	r0, [pc, #704]	(31e864 <_ZN7DayTimeC2Ev+0x42c>)
  31e5a2:	9203      	str	r2, [sp, #12]
  31e5a4:	9383      	str	r3, [sp, #524]
  31e5a6:	f7ff ff31 	bl	31e40c <_Z8FromHexaj>
  31e5aa:	0a03      	lsrs	r3, r0, #8
  31e5ac:	7030      	strb	r0, [r6, #0]
  31e5ae:	702b      	strb	r3, [r5, #0]
  31e5b0:	0c03      	lsrs	r3, r0, #16
  31e5b2:	703b      	strb	r3, [r7, #0]
  31e5b4:	0e00      	lsrs	r0, r0, #24
  31e5b6:	4643      	mov	r3, r8
  31e5b8:	7018      	strb	r0, [r3, #0]
  31e5ba:	2082      	movs	r0, #130
  31e5bc:	9b6a      	ldr	r3, [sp, #424]
  31e5be:	0080      	lsls	r0, r0, #2
  31e5c0:	4468      	add	r0, sp
  31e5c2:	9004      	str	r0, [sp, #16]
  31e5c4:	48a8      	ldr	r0, [pc, #672]	(31e868 <_ZN7DayTimeC2Ev+0x430>)
  31e5c6:	9382      	str	r3, [sp, #520]
  31e5c8:	f7ff ff20 	bl	31e40c <_Z8FromHexaj>
  31e5cc:	0a03      	lsrs	r3, r0, #8
  31e5ce:	7030      	strb	r0, [r6, #0]
  31e5d0:	4641      	mov	r1, r8
  31e5d2:	702b      	strb	r3, [r5, #0]
  31e5d4:	0c03      	lsrs	r3, r0, #16
  31e5d6:	0e00      	lsrs	r0, r0, #24
  31e5d8:	703b      	strb	r3, [r7, #0]
  31e5da:	7008      	strb	r0, [r1, #0]
  31e5dc:	9a6a      	ldr	r2, [sp, #424]
  31e5de:	4648      	mov	r0, r9
  31e5e0:	4649      	mov	r1, r9
  31e5e2:	9281      	str	r2, [sp, #516]
  31e5e4:	464a      	mov	r2, r9
  31e5e6:	78d2      	ldrb	r2, [r2, #3]
  31e5e8:	ab81      	add	r3, sp, #516
  31e5ea:	9206      	str	r2, [sp, #24]
  31e5ec:	7880      	ldrb	r0, [r0, #2]
  31e5ee:	464a      	mov	r2, r9
  31e5f0:	9007      	str	r0, [sp, #28]
  31e5f2:	7849      	ldrb	r1, [r1, #1]
  31e5f4:	4658      	mov	r0, fp
  31e5f6:	9108      	str	r1, [sp, #32]
  31e5f8:	7812      	ldrb	r2, [r2, #0]
  31e5fa:	4659      	mov	r1, fp
  31e5fc:	9209      	str	r2, [sp, #36]
  31e5fe:	78c0      	ldrb	r0, [r0, #3]
  31e600:	465a      	mov	r2, fp
  31e602:	900a      	str	r0, [sp, #40]
  31e604:	7889      	ldrb	r1, [r1, #2]
  31e606:	4658      	mov	r0, fp
  31e608:	910b      	str	r1, [sp, #44]
  31e60a:	7852      	ldrb	r2, [r2, #1]
  31e60c:	9905      	ldr	r1, [sp, #20]
  31e60e:	920c      	str	r2, [sp, #48]
  31e610:	7800      	ldrb	r0, [r0, #0]
  31e612:	9a05      	ldr	r2, [sp, #20]
  31e614:	900d      	str	r0, [sp, #52]
  31e616:	78c9      	ldrb	r1, [r1, #3]
  31e618:	9805      	ldr	r0, [sp, #20]
  31e61a:	910e      	str	r1, [sp, #56]
  31e61c:	7892      	ldrb	r2, [r2, #2]
  31e61e:	9905      	ldr	r1, [sp, #20]
  31e620:	920f      	str	r2, [sp, #60]
  31e622:	7840      	ldrb	r0, [r0, #1]
  31e624:	9010      	str	r0, [sp, #64]
  31e626:	7809      	ldrb	r1, [r1, #0]
  31e628:	9111      	str	r1, [sp, #68]
  31e62a:	9a02      	ldr	r2, [sp, #8]
  31e62c:	9802      	ldr	r0, [sp, #8]
  31e62e:	9902      	ldr	r1, [sp, #8]
  31e630:	78d2      	ldrb	r2, [r2, #3]
  31e632:	9212      	str	r2, [sp, #72]
  31e634:	7880      	ldrb	r0, [r0, #2]
  31e636:	9a02      	ldr	r2, [sp, #8]
  31e638:	9013      	str	r0, [sp, #76]
  31e63a:	7849      	ldrb	r1, [r1, #1]
  31e63c:	9803      	ldr	r0, [sp, #12]
  31e63e:	9114      	str	r1, [sp, #80]
  31e640:	7812      	ldrb	r2, [r2, #0]
  31e642:	9903      	ldr	r1, [sp, #12]
  31e644:	9215      	str	r2, [sp, #84]
  31e646:	78c0      	ldrb	r0, [r0, #3]
  31e648:	9a03      	ldr	r2, [sp, #12]
  31e64a:	9016      	str	r0, [sp, #88]
  31e64c:	7889      	ldrb	r1, [r1, #2]
  31e64e:	9803      	ldr	r0, [sp, #12]
  31e650:	9117      	str	r1, [sp, #92]
  31e652:	7852      	ldrb	r2, [r2, #1]
  31e654:	9904      	ldr	r1, [sp, #16]
  31e656:	9218      	str	r2, [sp, #96]
  31e658:	7800      	ldrb	r0, [r0, #0]
  31e65a:	9a04      	ldr	r2, [sp, #16]
  31e65c:	9019      	str	r0, [sp, #100]
  31e65e:	78c9      	ldrb	r1, [r1, #3]
  31e660:	9804      	ldr	r0, [sp, #16]
  31e662:	911a      	str	r1, [sp, #104]
  31e664:	7892      	ldrb	r2, [r2, #2]
  31e666:	9904      	ldr	r1, [sp, #16]
  31e668:	921b      	str	r2, [sp, #108]
  31e66a:	7840      	ldrb	r0, [r0, #1]
  31e66c:	901c      	str	r0, [sp, #112]
  31e66e:	7809      	ldrb	r1, [r1, #0]
  31e670:	911d      	str	r1, [sp, #116]
  31e672:	78da      	ldrb	r2, [r3, #3]
  31e674:	921e      	str	r2, [sp, #120]
  31e676:	7898      	ldrb	r0, [r3, #2]
  31e678:	901f      	str	r0, [sp, #124]
  31e67a:	7859      	ldrb	r1, [r3, #1]
  31e67c:	487b      	ldr	r0, [pc, #492]	(31e86c <_ZN7DayTimeC2Ev+0x434>)
  31e67e:	9120      	str	r1, [sp, #128]
  31e680:	781b      	ldrb	r3, [r3, #0]
  31e682:	9321      	str	r3, [sp, #132]
  31e684:	f7ff fec2 	bl	31e40c <_Z8FromHexaj>
  31e688:	0a03      	lsrs	r3, r0, #8
  31e68a:	7030      	strb	r0, [r6, #0]
  31e68c:	702b      	strb	r3, [r5, #0]
  31e68e:	0c03      	lsrs	r3, r0, #16
  31e690:	703b      	strb	r3, [r7, #0]
  31e692:	2380      	movs	r3, #128
  31e694:	4642      	mov	r2, r8
  31e696:	0e00      	lsrs	r0, r0, #24
  31e698:	009b      	lsls	r3, r3, #2
  31e69a:	7010      	strb	r0, [r2, #0]
  31e69c:	446b      	add	r3, sp
  31e69e:	4699      	mov	r9, r3
  31e6a0:	9b6a      	ldr	r3, [sp, #424]
  31e6a2:	4873      	ldr	r0, [pc, #460]	(31e870 <_ZN7DayTimeC2Ev+0x438>)
  31e6a4:	9380      	str	r3, [sp, #512]
  31e6a6:	f7ff feb1 	bl	31e40c <_Z8FromHexaj>
  31e6aa:	0a03      	lsrs	r3, r0, #8
  31e6ac:	7030      	strb	r0, [r6, #0]
  31e6ae:	4641      	mov	r1, r8
  31e6b0:	702b      	strb	r3, [r5, #0]
  31e6b2:	0c03      	lsrs	r3, r0, #16
  31e6b4:	0e00      	lsrs	r0, r0, #24
  31e6b6:	703b      	strb	r3, [r7, #0]
  31e6b8:	7008      	strb	r0, [r1, #0]
  31e6ba:	9b6a      	ldr	r3, [sp, #424]
  31e6bc:	22fe      	movs	r2, #254
  31e6be:	0052      	lsls	r2, r2, #1
  31e6c0:	446a      	add	r2, sp
  31e6c2:	486c      	ldr	r0, [pc, #432]	(31e874 <_ZN7DayTimeC2Ev+0x43c>)
  31e6c4:	4693      	mov	fp, r2
  31e6c6:	937f      	str	r3, [sp, #508]
  31e6c8:	f7ff fea0 	bl	31e40c <_Z8FromHexaj>
  31e6cc:	0a03      	lsrs	r3, r0, #8
  31e6ce:	7030      	strb	r0, [r6, #0]
  31e6d0:	702b      	strb	r3, [r5, #0]
  31e6d2:	0c03      	lsrs	r3, r0, #16
  31e6d4:	703b      	strb	r3, [r7, #0]
  31e6d6:	0e00      	lsrs	r0, r0, #24
  31e6d8:	4643      	mov	r3, r8
  31e6da:	7018      	strb	r0, [r3, #0]
  31e6dc:	4668      	mov	r0, sp
  31e6de:	9b6a      	ldr	r3, [sp, #424]
  31e6e0:	30f9      	adds	r0, #249
  31e6e2:	30ff      	adds	r0, #255
  31e6e4:	9005      	str	r0, [sp, #20]
  31e6e6:	4864      	ldr	r0, [pc, #400]	(31e878 <_ZN7DayTimeC2Ev+0x440>)
  31e6e8:	937e      	str	r3, [sp, #504]
  31e6ea:	f7ff fe8f 	bl	31e40c <_Z8FromHexaj>
  31e6ee:	0a03      	lsrs	r3, r0, #8
  31e6f0:	7030      	strb	r0, [r6, #0]
  31e6f2:	4641      	mov	r1, r8
  31e6f4:	702b      	strb	r3, [r5, #0]
  31e6f6:	0c03      	lsrs	r3, r0, #16
  31e6f8:	0e00      	lsrs	r0, r0, #24
  31e6fa:	703b      	strb	r3, [r7, #0]
  31e6fc:	7008      	strb	r0, [r1, #0]
  31e6fe:	9b6a      	ldr	r3, [sp, #424]
  31e700:	466a      	mov	r2, sp
  31e702:	32f5      	adds	r2, #245
  31e704:	32ff      	adds	r2, #255
  31e706:	2000      	movs	r0, #0
  31e708:	9202      	str	r2, [sp, #8]
  31e70a:	937d      	str	r3, [sp, #500]
  31e70c:	f7ff fe7e 	bl	31e40c <_Z8FromHexaj>
  31e710:	0a03      	lsrs	r3, r0, #8
  31e712:	7030      	strb	r0, [r6, #0]
  31e714:	702b      	strb	r3, [r5, #0]
  31e716:	0c03      	lsrs	r3, r0, #16
  31e718:	703b      	strb	r3, [r7, #0]
  31e71a:	0e00      	lsrs	r0, r0, #24
  31e71c:	4643      	mov	r3, r8
  31e71e:	7018      	strb	r0, [r3, #0]
  31e720:	4668      	mov	r0, sp
  31e722:	30f1      	adds	r0, #241
  31e724:	9b6a      	ldr	r3, [sp, #424]
  31e726:	30ff      	adds	r0, #255
  31e728:	9003      	str	r0, [sp, #12]
  31e72a:	2001      	movs	r0, #1
  31e72c:	4240      	negs	r0, r0
  31e72e:	937c      	str	r3, [sp, #496]
  31e730:	f7ff fe6c 	bl	31e40c <_Z8FromHexaj>
  31e734:	0a03      	lsrs	r3, r0, #8
  31e736:	7030      	strb	r0, [r6, #0]
  31e738:	4641      	mov	r1, r8
  31e73a:	702b      	strb	r3, [r5, #0]
  31e73c:	0c03      	lsrs	r3, r0, #16
  31e73e:	0e00      	lsrs	r0, r0, #24
  31e740:	703b      	strb	r3, [r7, #0]
  31e742:	7008      	strb	r0, [r1, #0]
  31e744:	9b6a      	ldr	r3, [sp, #424]
  31e746:	466a      	mov	r2, sp
  31e748:	32ed      	adds	r2, #237
  31e74a:	32ff      	adds	r2, #255
  31e74c:	484b      	ldr	r0, [pc, #300]	(31e87c <_ZN7DayTimeC2Ev+0x444>)
  31e74e:	9204      	str	r2, [sp, #16]
  31e750:	937b      	str	r3, [sp, #492]
  31e752:	f7ff fe5b 	bl	31e40c <_Z8FromHexaj>
  31e756:	0a03      	lsrs	r3, r0, #8
  31e758:	7030      	strb	r0, [r6, #0]
  31e75a:	702b      	strb	r3, [r5, #0]
  31e75c:	0c03      	lsrs	r3, r0, #16
  31e75e:	703b      	strb	r3, [r7, #0]
  31e760:	0e00      	lsrs	r0, r0, #24
  31e762:	4643      	mov	r3, r8
  31e764:	7018      	strb	r0, [r3, #0]
  31e766:	9a6a      	ldr	r2, [sp, #424]
  31e768:	4648      	mov	r0, r9
  31e76a:	4649      	mov	r1, r9
  31e76c:	927a      	str	r2, [sp, #488]
  31e76e:	78c0      	ldrb	r0, [r0, #3]
  31e770:	464a      	mov	r2, r9
  31e772:	ab7a      	add	r3, sp, #488
  31e774:	9022      	str	r0, [sp, #136]
  31e776:	7889      	ldrb	r1, [r1, #2]
  31e778:	4648      	mov	r0, r9
  31e77a:	9123      	str	r1, [sp, #140]
  31e77c:	7852      	ldrb	r2, [r2, #1]
  31e77e:	4659      	mov	r1, fp
  31e780:	9224      	str	r2, [sp, #144]
  31e782:	7800      	ldrb	r0, [r0, #0]
  31e784:	465a      	mov	r2, fp
  31e786:	9025      	str	r0, [sp, #148]
  31e788:	78c9      	ldrb	r1, [r1, #3]
  31e78a:	4658      	mov	r0, fp
  31e78c:	9126      	str	r1, [sp, #152]
  31e78e:	7892      	ldrb	r2, [r2, #2]
  31e790:	4659      	mov	r1, fp
  31e792:	9227      	str	r2, [sp, #156]
  31e794:	7840      	ldrb	r0, [r0, #1]
  31e796:	9a05      	ldr	r2, [sp, #20]
  31e798:	9028      	str	r0, [sp, #160]
  31e79a:	7809      	ldrb	r1, [r1, #0]
  31e79c:	9805      	ldr	r0, [sp, #20]
  31e79e:	9129      	str	r1, [sp, #164]
  31e7a0:	78d2      	ldrb	r2, [r2, #3]
  31e7a2:	9905      	ldr	r1, [sp, #20]
  31e7a4:	922a      	str	r2, [sp, #168]
  31e7a6:	7880      	ldrb	r0, [r0, #2]
  31e7a8:	9a05      	ldr	r2, [sp, #20]
  31e7aa:	902b      	str	r0, [sp, #172]
  31e7ac:	7849      	ldrb	r1, [r1, #1]
  31e7ae:	912c      	str	r1, [sp, #176]
  31e7b0:	7812      	ldrb	r2, [r2, #0]
  31e7b2:	922d      	str	r2, [sp, #180]
  31e7b4:	9802      	ldr	r0, [sp, #8]
  31e7b6:	9902      	ldr	r1, [sp, #8]
  31e7b8:	9a02      	ldr	r2, [sp, #8]
  31e7ba:	78c0      	ldrb	r0, [r0, #3]
  31e7bc:	902e      	str	r0, [sp, #184]
  31e7be:	7889      	ldrb	r1, [r1, #2]
  31e7c0:	9802      	ldr	r0, [sp, #8]
  31e7c2:	912f      	str	r1, [sp, #188]
  31e7c4:	7852      	ldrb	r2, [r2, #1]
  31e7c6:	9903      	ldr	r1, [sp, #12]
  31e7c8:	9230      	str	r2, [sp, #192]
  31e7ca:	7800      	ldrb	r0, [r0, #0]
  31e7cc:	9a03      	ldr	r2, [sp, #12]
  31e7ce:	9031      	str	r0, [sp, #196]
  31e7d0:	78c9      	ldrb	r1, [r1, #3]
  31e7d2:	9803      	ldr	r0, [sp, #12]
  31e7d4:	9132      	str	r1, [sp, #200]
  31e7d6:	7892      	ldrb	r2, [r2, #2]
  31e7d8:	9903      	ldr	r1, [sp, #12]
  31e7da:	9233      	str	r2, [sp, #204]
  31e7dc:	7840      	ldrb	r0, [r0, #1]
  31e7de:	9a04      	ldr	r2, [sp, #16]
  31e7e0:	9034      	str	r0, [sp, #208]
  31e7e2:	7809      	ldrb	r1, [r1, #0]
  31e7e4:	9804      	ldr	r0, [sp, #16]
  31e7e6:	9135      	str	r1, [sp, #212]
  31e7e8:	78d2      	ldrb	r2, [r2, #3]
  31e7ea:	9904      	ldr	r1, [sp, #16]
  31e7ec:	9236      	str	r2, [sp, #216]
  31e7ee:	7880      	ldrb	r0, [r0, #2]
  31e7f0:	9a04      	ldr	r2, [sp, #16]
  31e7f2:	9037      	str	r0, [sp, #220]
  31e7f4:	7849      	ldrb	r1, [r1, #1]
  31e7f6:	9138      	str	r1, [sp, #224]
  31e7f8:	7812      	ldrb	r2, [r2, #0]
  31e7fa:	9239      	str	r2, [sp, #228]
  31e7fc:	78d8      	ldrb	r0, [r3, #3]
  31e7fe:	903a      	str	r0, [sp, #232]
  31e800:	7899      	ldrb	r1, [r3, #2]
  31e802:	481f      	ldr	r0, [pc, #124]	(31e880 <_ZN7DayTimeC2Ev+0x448>)
  31e804:	913b      	str	r1, [sp, #236]
  31e806:	785a      	ldrb	r2, [r3, #1]
  31e808:	923c      	str	r2, [sp, #240]
  31e80a:	781b      	ldrb	r3, [r3, #0]
  31e80c:	933d      	str	r3, [sp, #244]
  31e80e:	f7ff fdfd 	bl	31e40c <_Z8FromHexaj>
  31e812:	0a03      	lsrs	r3, r0, #8
  31e814:	7030      	strb	r0, [r6, #0]
  31e816:	702b      	strb	r3, [r5, #0]
  31e818:	0c03      	lsrs	r3, r0, #16
  31e81a:	703b      	strb	r3, [r7, #0]
  31e81c:	e032      	b.n	31e884 <_ZN7DayTimeC2Ev+0x44c>
  31e81e:	46c0      	nop			(mov r8, r8)
  31e820:	02932e00 	.word	0x02932e00
  31e824:	00000000 	.word	0x00000000
  31e828:	02932dff 	.word	0x02932dff
  31e82c:	00000000 	.word	0x00000000
  31e830:	0035573a 	.word	0x0035573a
  31e834:	00000abc 	.word	0x00000abc
  31e838:	fffffddc 	.word	0xfffffddc
  31e83c:	000033b4 	.word	0x000033b4
  31e840:	ffa581be 	.word	0xffa581be
  31e844:	000026e0 	.word	0x000026e0
  31e848:	000005dc 	.word	0x000005dc
  31e84c:	40400000 	.word	0x40400000
  31e850:	c2dc0000 	.word	0xc2dc0000
  31e854:	000001ab 	.word	0x000001ab
  31e858:	ffb08787 	.word	0xffb08787
  31e85c:	fff9cbaf 	.word	0xfff9cbaf
  31e860:	fff2e6b6 	.word	0xfff2e6b6
  31e864:	ffbd9fa2 	.word	0xffbd9fa2
  31e868:	fff5bcbc 	.word	0xfff5bcbc
  31e86c:	ff3b4fa3 	.word	0xff3b4fa3
  31e870:	ff8ac5dd 	.word	0xff8ac5dd
  31e874:	92fadfcd 	.word	0x92fadfcd
  31e878:	96f6e7e7 	.word	0x96f6e7e7
  31e87c:	ffedffff 	.word	0xffedffff
  31e880:	ff544769 	.word	0xff544769
  31e884:	0e00      	lsrs	r0, r0, #24
  31e886:	4643      	mov	r3, r8
  31e888:	7018      	strb	r0, [r3, #0]
  31e88a:	20f2      	movs	r0, #242
  31e88c:	9b6a      	ldr	r3, [sp, #424]
  31e88e:	0040      	lsls	r0, r0, #1
  31e890:	4468      	add	r0, sp
  31e892:	4681      	mov	r9, r0
  31e894:	48fd      	ldr	r0, [pc, #1012]	(31ec8c <_ZN7DayTimeC2Ev+0x854>)
  31e896:	9379      	str	r3, [sp, #484]
  31e898:	f7ff fdb8 	bl	31e40c <_Z8FromHexaj>
  31e89c:	0a03      	lsrs	r3, r0, #8
  31e89e:	7030      	strb	r0, [r6, #0]
  31e8a0:	4641      	mov	r1, r8
  31e8a2:	702b      	strb	r3, [r5, #0]
  31e8a4:	0c03      	lsrs	r3, r0, #16
  31e8a6:	0e00      	lsrs	r0, r0, #24
  31e8a8:	703b      	strb	r3, [r7, #0]
  31e8aa:	7008      	strb	r0, [r1, #0]
  31e8ac:	9b6a      	ldr	r3, [sp, #424]
  31e8ae:	22f0      	movs	r2, #240
  31e8b0:	0052      	lsls	r2, r2, #1
  31e8b2:	446a      	add	r2, sp
  31e8b4:	48f6      	ldr	r0, [pc, #984]	(31ec90 <_ZN7DayTimeC2Ev+0x858>)
  31e8b6:	4693      	mov	fp, r2
  31e8b8:	9378      	str	r3, [sp, #480]
  31e8ba:	f7ff fda7 	bl	31e40c <_Z8FromHexaj>
  31e8be:	0a03      	lsrs	r3, r0, #8
  31e8c0:	7030      	strb	r0, [r6, #0]
  31e8c2:	702b      	strb	r3, [r5, #0]
  31e8c4:	0c03      	lsrs	r3, r0, #16
  31e8c6:	703b      	strb	r3, [r7, #0]
  31e8c8:	0e00      	lsrs	r0, r0, #24
  31e8ca:	4643      	mov	r3, r8
  31e8cc:	7018      	strb	r0, [r3, #0]
  31e8ce:	4668      	mov	r0, sp
  31e8d0:	9b6a      	ldr	r3, [sp, #424]
  31e8d2:	30dd      	adds	r0, #221
  31e8d4:	30ff      	adds	r0, #255
  31e8d6:	9005      	str	r0, [sp, #20]
  31e8d8:	48ee      	ldr	r0, [pc, #952]	(31ec94 <_ZN7DayTimeC2Ev+0x85c>)
  31e8da:	9377      	str	r3, [sp, #476]
  31e8dc:	f7ff fd96 	bl	31e40c <_Z8FromHexaj>
  31e8e0:	0a03      	lsrs	r3, r0, #8
  31e8e2:	7030      	strb	r0, [r6, #0]
  31e8e4:	4641      	mov	r1, r8
  31e8e6:	702b      	strb	r3, [r5, #0]
  31e8e8:	0c03      	lsrs	r3, r0, #16
  31e8ea:	0e00      	lsrs	r0, r0, #24
  31e8ec:	703b      	strb	r3, [r7, #0]
  31e8ee:	7008      	strb	r0, [r1, #0]
  31e8f0:	9b6a      	ldr	r3, [sp, #424]
  31e8f2:	466a      	mov	r2, sp
  31e8f4:	32d9      	adds	r2, #217
  31e8f6:	32ff      	adds	r2, #255
  31e8f8:	2000      	movs	r0, #0
  31e8fa:	9202      	str	r2, [sp, #8]
  31e8fc:	9376      	str	r3, [sp, #472]
  31e8fe:	f7ff fd85 	bl	31e40c <_Z8FromHexaj>
  31e902:	0a03      	lsrs	r3, r0, #8
  31e904:	7030      	strb	r0, [r6, #0]
  31e906:	702b      	strb	r3, [r5, #0]
  31e908:	0c03      	lsrs	r3, r0, #16
  31e90a:	703b      	strb	r3, [r7, #0]
  31e90c:	0e00      	lsrs	r0, r0, #24
  31e90e:	4643      	mov	r3, r8
  31e910:	7018      	strb	r0, [r3, #0]
  31e912:	4668      	mov	r0, sp
  31e914:	9b6a      	ldr	r3, [sp, #424]
  31e916:	30d5      	adds	r0, #213
  31e918:	30ff      	adds	r0, #255
  31e91a:	9003      	str	r0, [sp, #12]
  31e91c:	48de      	ldr	r0, [pc, #888]	(31ec98 <_ZN7DayTimeC2Ev+0x860>)
  31e91e:	9375      	str	r3, [sp, #468]
  31e920:	f7ff fd74 	bl	31e40c <_Z8FromHexaj>
  31e924:	0a03      	lsrs	r3, r0, #8
  31e926:	7030      	strb	r0, [r6, #0]
  31e928:	4641      	mov	r1, r8
  31e92a:	702b      	strb	r3, [r5, #0]
  31e92c:	0c03      	lsrs	r3, r0, #16
  31e92e:	0e00      	lsrs	r0, r0, #24
  31e930:	703b      	strb	r3, [r7, #0]
  31e932:	7008      	strb	r0, [r1, #0]
  31e934:	9b6a      	ldr	r3, [sp, #424]
  31e936:	466a      	mov	r2, sp
  31e938:	32d1      	adds	r2, #209
  31e93a:	32ff      	adds	r2, #255
  31e93c:	48d7      	ldr	r0, [pc, #860]	(31ec9c <_ZN7DayTimeC2Ev+0x864>)
  31e93e:	9204      	str	r2, [sp, #16]
  31e940:	9374      	str	r3, [sp, #464]
  31e942:	f7ff fd63 	bl	31e40c <_Z8FromHexaj>
  31e946:	0a03      	lsrs	r3, r0, #8
  31e948:	7030      	strb	r0, [r6, #0]
  31e94a:	702b      	strb	r3, [r5, #0]
  31e94c:	0c03      	lsrs	r3, r0, #16
  31e94e:	703b      	strb	r3, [r7, #0]
  31e950:	0e00      	lsrs	r0, r0, #24
  31e952:	4643      	mov	r3, r8
  31e954:	7018      	strb	r0, [r3, #0]
  31e956:	9a6a      	ldr	r2, [sp, #424]
  31e958:	4648      	mov	r0, r9
  31e95a:	4649      	mov	r1, r9
  31e95c:	9273      	str	r2, [sp, #460]
  31e95e:	78c0      	ldrb	r0, [r0, #3]
  31e960:	464a      	mov	r2, r9
  31e962:	ab73      	add	r3, sp, #460
  31e964:	903e      	str	r0, [sp, #248]
  31e966:	7889      	ldrb	r1, [r1, #2]
  31e968:	4648      	mov	r0, r9
  31e96a:	913f      	str	r1, [sp, #252]
  31e96c:	7852      	ldrb	r2, [r2, #1]
  31e96e:	4659      	mov	r1, fp
  31e970:	9240      	str	r2, [sp, #256]
  31e972:	7800      	ldrb	r0, [r0, #0]
  31e974:	465a      	mov	r2, fp
  31e976:	9041      	str	r0, [sp, #260]
  31e978:	78c9      	ldrb	r1, [r1, #3]
  31e97a:	4658      	mov	r0, fp
  31e97c:	9142      	str	r1, [sp, #264]
  31e97e:	7892      	ldrb	r2, [r2, #2]
  31e980:	4659      	mov	r1, fp
  31e982:	9243      	str	r2, [sp, #268]
  31e984:	7840      	ldrb	r0, [r0, #1]
  31e986:	9a05      	ldr	r2, [sp, #20]
  31e988:	9044      	str	r0, [sp, #272]
  31e98a:	7809      	ldrb	r1, [r1, #0]
  31e98c:	9805      	ldr	r0, [sp, #20]
  31e98e:	9145      	str	r1, [sp, #276]
  31e990:	78d2      	ldrb	r2, [r2, #3]
  31e992:	9905      	ldr	r1, [sp, #20]
  31e994:	9246      	str	r2, [sp, #280]
  31e996:	7880      	ldrb	r0, [r0, #2]
  31e998:	9a05      	ldr	r2, [sp, #20]
  31e99a:	9047      	str	r0, [sp, #284]
  31e99c:	7849      	ldrb	r1, [r1, #1]
  31e99e:	9148      	str	r1, [sp, #288]
  31e9a0:	7812      	ldrb	r2, [r2, #0]
  31e9a2:	9249      	str	r2, [sp, #292]
  31e9a4:	9802      	ldr	r0, [sp, #8]
  31e9a6:	9902      	ldr	r1, [sp, #8]
  31e9a8:	9a02      	ldr	r2, [sp, #8]
  31e9aa:	78c0      	ldrb	r0, [r0, #3]
  31e9ac:	904a      	str	r0, [sp, #296]
  31e9ae:	7889      	ldrb	r1, [r1, #2]
  31e9b0:	9802      	ldr	r0, [sp, #8]
  31e9b2:	914b      	str	r1, [sp, #300]
  31e9b4:	7852      	ldrb	r2, [r2, #1]
  31e9b6:	9903      	ldr	r1, [sp, #12]
  31e9b8:	924c      	str	r2, [sp, #304]
  31e9ba:	7800      	ldrb	r0, [r0, #0]
  31e9bc:	9a03      	ldr	r2, [sp, #12]
  31e9be:	904d      	str	r0, [sp, #308]
  31e9c0:	78c9      	ldrb	r1, [r1, #3]
  31e9c2:	9803      	ldr	r0, [sp, #12]
  31e9c4:	914e      	str	r1, [sp, #312]
  31e9c6:	7892      	ldrb	r2, [r2, #2]
  31e9c8:	9903      	ldr	r1, [sp, #12]
  31e9ca:	924f      	str	r2, [sp, #316]
  31e9cc:	7840      	ldrb	r0, [r0, #1]
  31e9ce:	9a04      	ldr	r2, [sp, #16]
  31e9d0:	9050      	str	r0, [sp, #320]
  31e9d2:	7809      	ldrb	r1, [r1, #0]
  31e9d4:	9804      	ldr	r0, [sp, #16]
  31e9d6:	9151      	str	r1, [sp, #324]
  31e9d8:	78d2      	ldrb	r2, [r2, #3]
  31e9da:	9904      	ldr	r1, [sp, #16]
  31e9dc:	9252      	str	r2, [sp, #328]
  31e9de:	7880      	ldrb	r0, [r0, #2]
  31e9e0:	9a04      	ldr	r2, [sp, #16]
  31e9e2:	9053      	str	r0, [sp, #332]
  31e9e4:	7849      	ldrb	r1, [r1, #1]
  31e9e6:	9154      	str	r1, [sp, #336]
  31e9e8:	7812      	ldrb	r2, [r2, #0]
  31e9ea:	9255      	str	r2, [sp, #340]
  31e9ec:	78d8      	ldrb	r0, [r3, #3]
  31e9ee:	9056      	str	r0, [sp, #344]
  31e9f0:	7899      	ldrb	r1, [r3, #2]
  31e9f2:	48ab      	ldr	r0, [pc, #684]	(31eca0 <_ZN7DayTimeC2Ev+0x868>)
  31e9f4:	9157      	str	r1, [sp, #348]
  31e9f6:	785a      	ldrb	r2, [r3, #1]
  31e9f8:	9258      	str	r2, [sp, #352]
  31e9fa:	781b      	ldrb	r3, [r3, #0]
  31e9fc:	9359      	str	r3, [sp, #356]
  31e9fe:	f7ff fd05 	bl	31e40c <_Z8FromHexaj>
  31ea02:	0a03      	lsrs	r3, r0, #8
  31ea04:	7030      	strb	r0, [r6, #0]
  31ea06:	702b      	strb	r3, [r5, #0]
  31ea08:	0c03      	lsrs	r3, r0, #16
  31ea0a:	703b      	strb	r3, [r7, #0]
  31ea0c:	0e00      	lsrs	r0, r0, #24
  31ea0e:	4643      	mov	r3, r8
  31ea10:	7018      	strb	r0, [r3, #0]
  31ea12:	4668      	mov	r0, sp
  31ea14:	9b6a      	ldr	r3, [sp, #424]
  31ea16:	30c9      	adds	r0, #201
  31ea18:	30ff      	adds	r0, #255
  31ea1a:	9005      	str	r0, [sp, #20]
  31ea1c:	48a1      	ldr	r0, [pc, #644]	(31eca4 <_ZN7DayTimeC2Ev+0x86c>)
  31ea1e:	9372      	str	r3, [sp, #456]
  31ea20:	f7ff fcf4 	bl	31e40c <_Z8FromHexaj>
  31ea24:	0a03      	lsrs	r3, r0, #8
  31ea26:	7030      	strb	r0, [r6, #0]
  31ea28:	4641      	mov	r1, r8
  31ea2a:	702b      	strb	r3, [r5, #0]
  31ea2c:	0c03      	lsrs	r3, r0, #16
  31ea2e:	0e00      	lsrs	r0, r0, #24
  31ea30:	703b      	strb	r3, [r7, #0]
  31ea32:	7008      	strb	r0, [r1, #0]
  31ea34:	9b6a      	ldr	r3, [sp, #424]
  31ea36:	22e2      	movs	r2, #226
  31ea38:	0052      	lsls	r2, r2, #1
  31ea3a:	446a      	add	r2, sp
  31ea3c:	489a      	ldr	r0, [pc, #616]	(31eca8 <_ZN7DayTimeC2Ev+0x870>)
  31ea3e:	4691      	mov	r9, r2
  31ea40:	9371      	str	r3, [sp, #452]
  31ea42:	f7ff fce3 	bl	31e40c <_Z8FromHexaj>
  31ea46:	0a03      	lsrs	r3, r0, #8
  31ea48:	7030      	strb	r0, [r6, #0]
  31ea4a:	702b      	strb	r3, [r5, #0]
  31ea4c:	0c03      	lsrs	r3, r0, #16
  31ea4e:	703b      	strb	r3, [r7, #0]
  31ea50:	0e00      	lsrs	r0, r0, #24
  31ea52:	4643      	mov	r3, r8
  31ea54:	7018      	strb	r0, [r3, #0]
  31ea56:	20e0      	movs	r0, #224
  31ea58:	9b6a      	ldr	r3, [sp, #424]
  31ea5a:	0040      	lsls	r0, r0, #1
  31ea5c:	4468      	add	r0, sp
  31ea5e:	4683      	mov	fp, r0
  31ea60:	4892      	ldr	r0, [pc, #584]	(31ecac <_ZN7DayTimeC2Ev+0x874>)
  31ea62:	9370      	str	r3, [sp, #448]
  31ea64:	f7ff fcd2 	bl	31e40c <_Z8FromHexaj>
  31ea68:	0a03      	lsrs	r3, r0, #8
  31ea6a:	7030      	strb	r0, [r6, #0]
  31ea6c:	4641      	mov	r1, r8
  31ea6e:	702b      	strb	r3, [r5, #0]
  31ea70:	0c03      	lsrs	r3, r0, #16
  31ea72:	0e00      	lsrs	r0, r0, #24
  31ea74:	703b      	strb	r3, [r7, #0]
  31ea76:	7008      	strb	r0, [r1, #0]
  31ea78:	9b6a      	ldr	r3, [sp, #424]
  31ea7a:	466a      	mov	r2, sp
  31ea7c:	32bd      	adds	r2, #189
  31ea7e:	32ff      	adds	r2, #255
  31ea80:	2000      	movs	r0, #0
  31ea82:	9202      	str	r2, [sp, #8]
  31ea84:	936f      	str	r3, [sp, #444]
  31ea86:	f7ff fcc1 	bl	31e40c <_Z8FromHexaj>
  31ea8a:	0a03      	lsrs	r3, r0, #8
  31ea8c:	7030      	strb	r0, [r6, #0]
  31ea8e:	702b      	strb	r3, [r5, #0]
  31ea90:	0c03      	lsrs	r3, r0, #16
  31ea92:	703b      	strb	r3, [r7, #0]
  31ea94:	0e00      	lsrs	r0, r0, #24
  31ea96:	4643      	mov	r3, r8
  31ea98:	7018      	strb	r0, [r3, #0]
  31ea9a:	4668      	mov	r0, sp
  31ea9c:	9b6a      	ldr	r3, [sp, #424]
  31ea9e:	30b9      	adds	r0, #185
  31eaa0:	30ff      	adds	r0, #255
  31eaa2:	9003      	str	r0, [sp, #12]
  31eaa4:	4882      	ldr	r0, [pc, #520]	(31ecb0 <_ZN7DayTimeC2Ev+0x878>)
  31eaa6:	936e      	str	r3, [sp, #440]
  31eaa8:	f7ff fcb0 	bl	31e40c <_Z8FromHexaj>
  31eaac:	0a03      	lsrs	r3, r0, #8
  31eaae:	7030      	strb	r0, [r6, #0]
  31eab0:	4641      	mov	r1, r8
  31eab2:	702b      	strb	r3, [r5, #0]
  31eab4:	0c03      	lsrs	r3, r0, #16
  31eab6:	0e00      	lsrs	r0, r0, #24
  31eab8:	703b      	strb	r3, [r7, #0]
  31eaba:	7008      	strb	r0, [r1, #0]
  31eabc:	9b6a      	ldr	r3, [sp, #424]
  31eabe:	466a      	mov	r2, sp
  31eac0:	32b5      	adds	r2, #181
  31eac2:	32ff      	adds	r2, #255
  31eac4:	487b      	ldr	r0, [pc, #492]	(31ecb4 <_ZN7DayTimeC2Ev+0x87c>)
  31eac6:	9204      	str	r2, [sp, #16]
  31eac8:	936d      	str	r3, [sp, #436]
  31eaca:	f7ff fc9f 	bl	31e40c <_Z8FromHexaj>
  31eace:	0a03      	lsrs	r3, r0, #8
  31ead0:	7030      	strb	r0, [r6, #0]
  31ead2:	702b      	strb	r3, [r5, #0]
  31ead4:	0c03      	lsrs	r3, r0, #16
  31ead6:	703b      	strb	r3, [r7, #0]
  31ead8:	0e00      	lsrs	r0, r0, #24
  31eada:	4643      	mov	r3, r8
  31eadc:	7018      	strb	r0, [r3, #0]
  31eade:	9a6a      	ldr	r2, [sp, #424]
  31eae0:	9805      	ldr	r0, [sp, #20]
  31eae2:	9905      	ldr	r1, [sp, #20]
  31eae4:	926c      	str	r2, [sp, #432]
  31eae6:	78c0      	ldrb	r0, [r0, #3]
  31eae8:	9a05      	ldr	r2, [sp, #20]
  31eaea:	ab6c      	add	r3, sp, #432
  31eaec:	905a      	str	r0, [sp, #360]
  31eaee:	7889      	ldrb	r1, [r1, #2]
  31eaf0:	4648      	mov	r0, r9
  31eaf2:	915b      	str	r1, [sp, #364]
  31eaf4:	7852      	ldrb	r2, [r2, #1]
  31eaf6:	4649      	mov	r1, r9
  31eaf8:	925c      	str	r2, [sp, #368]
  31eafa:	78c0      	ldrb	r0, [r0, #3]
  31eafc:	464a      	mov	r2, r9
  31eafe:	905d      	str	r0, [sp, #372]
  31eb00:	7889      	ldrb	r1, [r1, #2]
  31eb02:	4648      	mov	r0, r9
  31eb04:	915e      	str	r1, [sp, #376]
  31eb06:	7852      	ldrb	r2, [r2, #1]
  31eb08:	4659      	mov	r1, fp
  31eb0a:	925f      	str	r2, [sp, #380]
  31eb0c:	7800      	ldrb	r0, [r0, #0]
  31eb0e:	465a      	mov	r2, fp
  31eb10:	9060      	str	r0, [sp, #384]
  31eb12:	78c9      	ldrb	r1, [r1, #3]
  31eb14:	4658      	mov	r0, fp
  31eb16:	9161      	str	r1, [sp, #388]
  31eb18:	7892      	ldrb	r2, [r2, #2]
  31eb1a:	4659      	mov	r1, fp
  31eb1c:	9262      	str	r2, [sp, #392]
  31eb1e:	7840      	ldrb	r0, [r0, #1]
  31eb20:	9a02      	ldr	r2, [sp, #8]
  31eb22:	9063      	str	r0, [sp, #396]
  31eb24:	78d2      	ldrb	r2, [r2, #3]
  31eb26:	9802      	ldr	r0, [sp, #8]
  31eb28:	780e      	ldrb	r6, [r1, #0]
  31eb2a:	9264      	str	r2, [sp, #400]
  31eb2c:	7880      	ldrb	r0, [r0, #2]
  31eb2e:	9065      	str	r0, [sp, #404]
  31eb30:	9902      	ldr	r1, [sp, #8]
  31eb32:	9803      	ldr	r0, [sp, #12]
  31eb34:	9a02      	ldr	r2, [sp, #8]
  31eb36:	7849      	ldrb	r1, [r1, #1]
  31eb38:	9166      	str	r1, [sp, #408]
  31eb3a:	78c0      	ldrb	r0, [r0, #3]
  31eb3c:	9903      	ldr	r1, [sp, #12]
  31eb3e:	7817      	ldrb	r7, [r2, #0]
  31eb40:	9002      	str	r0, [sp, #8]
  31eb42:	7889      	ldrb	r1, [r1, #2]
  31eb44:	9a03      	ldr	r2, [sp, #12]
  31eb46:	9167      	str	r1, [sp, #412]
  31eb48:	9904      	ldr	r1, [sp, #16]
  31eb4a:	7855      	ldrb	r5, [r2, #1]
  31eb4c:	7810      	ldrb	r0, [r2, #0]
  31eb4e:	78c9      	ldrb	r1, [r1, #3]
  31eb50:	9a04      	ldr	r2, [sp, #16]
  31eb52:	4684      	mov	ip, r0
  31eb54:	9103      	str	r1, [sp, #12]
  31eb56:	7892      	ldrb	r2, [r2, #2]
  31eb58:	9904      	ldr	r1, [sp, #16]
  31eb5a:	9268      	str	r2, [sp, #416]
  31eb5c:	7848      	ldrb	r0, [r1, #1]
  31eb5e:	780a      	ldrb	r2, [r1, #0]
  31eb60:	78d9      	ldrb	r1, [r3, #3]
  31eb62:	4690      	mov	r8, r2
  31eb64:	9104      	str	r1, [sp, #16]
  31eb66:	789a      	ldrb	r2, [r3, #2]
  31eb68:	9269      	str	r2, [sp, #420]
  31eb6a:	7859      	ldrb	r1, [r3, #1]
  31eb6c:	9a05      	ldr	r2, [sp, #20]
  31eb6e:	9101      	str	r1, [sp, #4]
  31eb70:	781b      	ldrb	r3, [r3, #0]
  31eb72:	2178      	movs	r1, #120
  31eb74:	9300      	str	r3, [sp, #0]
  31eb76:	7812      	ldrb	r2, [r2, #0]
  31eb78:	1c23      	adds	r3, r4, #0
  31eb7a:	3370      	adds	r3, #112
  31eb7c:	545a      	strb	r2, [r3, r1]
  31eb7e:	a95c      	add	r1, sp, #368
  31eb80:	7809      	ldrb	r1, [r1, #0]
  31eb82:	2279      	movs	r2, #121
  31eb84:	5499      	strb	r1, [r3, r2]
  31eb86:	a95b      	add	r1, sp, #364
  31eb88:	7809      	ldrb	r1, [r1, #0]
  31eb8a:	227a      	movs	r2, #122
  31eb8c:	5499      	strb	r1, [r3, r2]
  31eb8e:	a95a      	add	r1, sp, #360
  31eb90:	7809      	ldrb	r1, [r1, #0]
  31eb92:	227b      	movs	r2, #123
  31eb94:	5499      	strb	r1, [r3, r2]
  31eb96:	a960      	add	r1, sp, #384
  31eb98:	7809      	ldrb	r1, [r1, #0]
  31eb9a:	227c      	movs	r2, #124
  31eb9c:	5499      	strb	r1, [r3, r2]
  31eb9e:	a95f      	add	r1, sp, #380
  31eba0:	7809      	ldrb	r1, [r1, #0]
  31eba2:	227d      	movs	r2, #125
  31eba4:	5499      	strb	r1, [r3, r2]
  31eba6:	a95e      	add	r1, sp, #376
  31eba8:	7809      	ldrb	r1, [r1, #0]
  31ebaa:	227e      	movs	r2, #126
  31ebac:	5499      	strb	r1, [r3, r2]
  31ebae:	a95d      	add	r1, sp, #372
  31ebb0:	7809      	ldrb	r1, [r1, #0]
  31ebb2:	227f      	movs	r2, #127
  31ebb4:	5499      	strb	r1, [r3, r2]
  31ebb6:	2280      	movs	r2, #128
  31ebb8:	549e      	strb	r6, [r3, r2]
  31ebba:	a963      	add	r1, sp, #396
  31ebbc:	7809      	ldrb	r1, [r1, #0]
  31ebbe:	2681      	movs	r6, #129
  31ebc0:	aa62      	add	r2, sp, #392
  31ebc2:	5599      	strb	r1, [r3, r6]
  31ebc4:	7812      	ldrb	r2, [r2, #0]
  31ebc6:	2682      	movs	r6, #130
  31ebc8:	a961      	add	r1, sp, #388
  31ebca:	559a      	strb	r2, [r3, r6]
  31ebcc:	7809      	ldrb	r1, [r1, #0]
  31ebce:	2683      	movs	r6, #131
  31ebd0:	aa66      	add	r2, sp, #408
  31ebd2:	5599      	strb	r1, [r3, r6]
  31ebd4:	2684      	movs	r6, #132
  31ebd6:	559f      	strb	r7, [r3, r6]
  31ebd8:	7812      	ldrb	r2, [r2, #0]
  31ebda:	2685      	movs	r6, #133
  31ebdc:	a965      	add	r1, sp, #404
  31ebde:	559a      	strb	r2, [r3, r6]
  31ebe0:	7809      	ldrb	r1, [r1, #0]
  31ebe2:	2686      	movs	r6, #134
  31ebe4:	aa64      	add	r2, sp, #400
  31ebe6:	5599      	strb	r1, [r3, r6]
  31ebe8:	7812      	ldrb	r2, [r2, #0]
  31ebea:	2687      	movs	r6, #135
  31ebec:	4661      	mov	r1, ip
  31ebee:	559a      	strb	r2, [r3, r6]
  31ebf0:	2688      	movs	r6, #136
  31ebf2:	5599      	strb	r1, [r3, r6]
  31ebf4:	2689      	movs	r6, #137
  31ebf6:	559d      	strb	r5, [r3, r6]
  31ebf8:	aa67      	add	r2, sp, #412
  31ebfa:	7812      	ldrb	r2, [r2, #0]
  31ebfc:	258a      	movs	r5, #138
  31ebfe:	4669      	mov	r1, sp
  31ec00:	555a      	strb	r2, [r3, r5]
  31ec02:	2208      	movs	r2, #8
  31ec04:	5c51      	ldrb	r1, [r2, r1]
  31ec06:	258b      	movs	r5, #139
  31ec08:	4642      	mov	r2, r8
  31ec0a:	5559      	strb	r1, [r3, r5]
  31ec0c:	258c      	movs	r5, #140
  31ec0e:	555a      	strb	r2, [r3, r5]
  31ec10:	258d      	movs	r5, #141
  31ec12:	5558      	strb	r0, [r3, r5]
  31ec14:	a968      	add	r1, sp, #416
  31ec16:	7809      	ldrb	r1, [r1, #0]
  31ec18:	208e      	movs	r0, #142
  31ec1a:	466a      	mov	r2, sp
  31ec1c:	5419      	strb	r1, [r3, r0]
  31ec1e:	210c      	movs	r1, #12
  31ec20:	5c8a      	ldrb	r2, [r1, r2]
  31ec22:	208f      	movs	r0, #143
  31ec24:	4669      	mov	r1, sp
  31ec26:	541a      	strb	r2, [r3, r0]
  31ec28:	7809      	ldrb	r1, [r1, #0]
  31ec2a:	466a      	mov	r2, sp
  31ec2c:	2090      	movs	r0, #144
  31ec2e:	5419      	strb	r1, [r3, r0]
  31ec30:	1d10      	adds	r0, r2, #4
  31ec32:	7802      	ldrb	r2, [r0, #0]
  31ec34:	2191      	movs	r1, #145
  31ec36:	a869      	add	r0, sp, #420
  31ec38:	545a      	strb	r2, [r3, r1]
  31ec3a:	7800      	ldrb	r0, [r0, #0]
  31ec3c:	2292      	movs	r2, #146
  31ec3e:	4669      	mov	r1, sp
  31ec40:	5498      	strb	r0, [r3, r2]
  31ec42:	2010      	movs	r0, #16
  31ec44:	5c41      	ldrb	r1, [r0, r1]
  31ec46:	2293      	movs	r2, #147
  31ec48:	4650      	mov	r0, sl
  31ec4a:	5499      	strb	r1, [r3, r2]
  31ec4c:	2294      	movs	r2, #148
  31ec4e:	5098      	str	r0, [r3, r2]
  31ec50:	2298      	movs	r2, #152
  31ec52:	5098      	str	r0, [r3, r2]
  31ec54:	4a18      	ldr	r2, [pc, #96]	(31ecb8 <_ZN7DayTimeC2Ev+0x880>)
  31ec56:	219c      	movs	r1, #156
  31ec58:	a841      	add	r0, sp, #260
  31ec5a:	505a      	str	r2, [r3, r1]
  31ec5c:	7800      	ldrb	r0, [r0, #0]
  31ec5e:	2150      	movs	r1, #80
  31ec60:	5458      	strb	r0, [r3, r1]
  31ec62:	a840      	add	r0, sp, #256
  31ec64:	7800      	ldrb	r0, [r0, #0]
  31ec66:	2151      	movs	r1, #81
  31ec68:	5458      	strb	r0, [r3, r1]
  31ec6a:	a83f      	add	r0, sp, #252
  31ec6c:	7800      	ldrb	r0, [r0, #0]
  31ec6e:	2152      	movs	r1, #82
  31ec70:	5458      	strb	r0, [r3, r1]
  31ec72:	a83e      	add	r0, sp, #248
  31ec74:	7800      	ldrb	r0, [r0, #0]
  31ec76:	2153      	movs	r1, #83
  31ec78:	5458      	strb	r0, [r3, r1]
  31ec7a:	a845      	add	r0, sp, #276
  31ec7c:	7800      	ldrb	r0, [r0, #0]
  31ec7e:	2154      	movs	r1, #84
  31ec80:	5458      	strb	r0, [r3, r1]
  31ec82:	a844      	add	r0, sp, #272
  31ec84:	7800      	ldrb	r0, [r0, #0]
  31ec86:	2155      	movs	r1, #85
  31ec88:	5458      	strb	r0, [r3, r1]
  31ec8a:	e017      	b.n	31ecbc <_ZN7DayTimeC2Ev+0x884>
  31ec8c:	ffbc8269 	.word	0xffbc8269
  31ec90:	ffffde8a 	.word	0xffffde8a
  31ec94:	96ffffff 	.word	0x96ffffff
  31ec98:	ffddc09a 	.word	0xffddc09a
  31ec9c:	ffe0ba93 	.word	0xffe0ba93
  31eca0:	ff00113f 	.word	0xff00113f
  31eca4:	ff00003b 	.word	0xff00003b
  31eca8:	ff1a2d53 	.word	0xff1a2d53
  31ecac:	ff3a576f 	.word	0xff3a576f
  31ecb0:	ff3b3b5c 	.word	0xff3b3b5c
  31ecb4:	ff212136 	.word	0xff212136
  31ecb8:	47435000 	.word	0x47435000
  31ecbc:	a843      	add	r0, sp, #268
  31ecbe:	7800      	ldrb	r0, [r0, #0]
  31ecc0:	2156      	movs	r1, #86
  31ecc2:	5458      	strb	r0, [r3, r1]
  31ecc4:	a842      	add	r0, sp, #264
  31ecc6:	7800      	ldrb	r0, [r0, #0]
  31ecc8:	2157      	movs	r1, #87
  31ecca:	5458      	strb	r0, [r3, r1]
  31eccc:	a849      	add	r0, sp, #292
  31ecce:	7800      	ldrb	r0, [r0, #0]
  31ecd0:	2158      	movs	r1, #88
  31ecd2:	5458      	strb	r0, [r3, r1]
  31ecd4:	a848      	add	r0, sp, #288
  31ecd6:	7800      	ldrb	r0, [r0, #0]
  31ecd8:	2159      	movs	r1, #89
  31ecda:	5458      	strb	r0, [r3, r1]
  31ecdc:	a847      	add	r0, sp, #284
  31ecde:	7800      	ldrb	r0, [r0, #0]
  31ece0:	215a      	movs	r1, #90
  31ece2:	5458      	strb	r0, [r3, r1]
  31ece4:	a846      	add	r0, sp, #280
  31ece6:	7800      	ldrb	r0, [r0, #0]
  31ece8:	215b      	movs	r1, #91
  31ecea:	5458      	strb	r0, [r3, r1]
  31ecec:	a84d      	add	r0, sp, #308
  31ecee:	7800      	ldrb	r0, [r0, #0]
  31ecf0:	215c      	movs	r1, #92
  31ecf2:	5458      	strb	r0, [r3, r1]
  31ecf4:	a84c      	add	r0, sp, #304
  31ecf6:	7800      	ldrb	r0, [r0, #0]
  31ecf8:	215d      	movs	r1, #93
  31ecfa:	5458      	strb	r0, [r3, r1]
  31ecfc:	a84b      	add	r0, sp, #300
  31ecfe:	7800      	ldrb	r0, [r0, #0]
  31ed00:	215e      	movs	r1, #94
  31ed02:	5458      	strb	r0, [r3, r1]
  31ed04:	a84a      	add	r0, sp, #296
  31ed06:	7800      	ldrb	r0, [r0, #0]
  31ed08:	215f      	movs	r1, #95
  31ed0a:	5458      	strb	r0, [r3, r1]
  31ed0c:	a851      	add	r0, sp, #324
  31ed0e:	7800      	ldrb	r0, [r0, #0]
  31ed10:	2160      	movs	r1, #96
  31ed12:	5458      	strb	r0, [r3, r1]
  31ed14:	a850      	add	r0, sp, #320
  31ed16:	7800      	ldrb	r0, [r0, #0]
  31ed18:	2161      	movs	r1, #97
  31ed1a:	5458      	strb	r0, [r3, r1]
  31ed1c:	a84f      	add	r0, sp, #316
  31ed1e:	7800      	ldrb	r0, [r0, #0]
  31ed20:	2162      	movs	r1, #98
  31ed22:	5458      	strb	r0, [r3, r1]
  31ed24:	a84e      	add	r0, sp, #312
  31ed26:	7800      	ldrb	r0, [r0, #0]
  31ed28:	2163      	movs	r1, #99
  31ed2a:	5458      	strb	r0, [r3, r1]
  31ed2c:	a855      	add	r0, sp, #340
  31ed2e:	7800      	ldrb	r0, [r0, #0]
  31ed30:	2164      	movs	r1, #100
  31ed32:	5458      	strb	r0, [r3, r1]
  31ed34:	a854      	add	r0, sp, #336
  31ed36:	7800      	ldrb	r0, [r0, #0]
  31ed38:	2165      	movs	r1, #101
  31ed3a:	5458      	strb	r0, [r3, r1]
  31ed3c:	a853      	add	r0, sp, #332
  31ed3e:	7800      	ldrb	r0, [r0, #0]
  31ed40:	2166      	movs	r1, #102
  31ed42:	5458      	strb	r0, [r3, r1]
  31ed44:	a852      	add	r0, sp, #328
  31ed46:	7800      	ldrb	r0, [r0, #0]
  31ed48:	2167      	movs	r1, #103
  31ed4a:	5458      	strb	r0, [r3, r1]
  31ed4c:	a959      	add	r1, sp, #356
  31ed4e:	7808      	ldrb	r0, [r1, #0]
  31ed50:	2168      	movs	r1, #104
  31ed52:	5458      	strb	r0, [r3, r1]
  31ed54:	a958      	add	r1, sp, #352
  31ed56:	7808      	ldrb	r0, [r1, #0]
  31ed58:	2169      	movs	r1, #105
  31ed5a:	5458      	strb	r0, [r3, r1]
  31ed5c:	a857      	add	r0, sp, #348
  31ed5e:	7800      	ldrb	r0, [r0, #0]
  31ed60:	216a      	movs	r1, #106
  31ed62:	5458      	strb	r0, [r3, r1]
  31ed64:	a856      	add	r0, sp, #344
  31ed66:	7800      	ldrb	r0, [r0, #0]
  31ed68:	216b      	movs	r1, #107
  31ed6a:	675a      	str	r2, [r3, #116]
  31ed6c:	5458      	strb	r0, [r3, r1]
  31ed6e:	4651      	mov	r1, sl
  31ed70:	66d9      	str	r1, [r3, #108]
  31ed72:	6719      	str	r1, [r3, #112]
  31ed74:	a825      	add	r0, sp, #148
  31ed76:	7801      	ldrb	r1, [r0, #0]
  31ed78:	2028      	movs	r0, #40
  31ed7a:	5419      	strb	r1, [r3, r0]
  31ed7c:	a824      	add	r0, sp, #144
  31ed7e:	7800      	ldrb	r0, [r0, #0]
  31ed80:	2129      	movs	r1, #41
  31ed82:	5458      	strb	r0, [r3, r1]
  31ed84:	a823      	add	r0, sp, #140
  31ed86:	7800      	ldrb	r0, [r0, #0]
  31ed88:	212a      	movs	r1, #42
  31ed8a:	5458      	strb	r0, [r3, r1]
  31ed8c:	a822      	add	r0, sp, #136
  31ed8e:	7800      	ldrb	r0, [r0, #0]
  31ed90:	212b      	movs	r1, #43
  31ed92:	5458      	strb	r0, [r3, r1]
  31ed94:	a829      	add	r0, sp, #164
  31ed96:	7800      	ldrb	r0, [r0, #0]
  31ed98:	212c      	movs	r1, #44
  31ed9a:	5458      	strb	r0, [r3, r1]
  31ed9c:	a828      	add	r0, sp, #160
  31ed9e:	7800      	ldrb	r0, [r0, #0]
  31eda0:	212d      	movs	r1, #45
  31eda2:	5458      	strb	r0, [r3, r1]
  31eda4:	a827      	add	r0, sp, #156
  31eda6:	7800      	ldrb	r0, [r0, #0]
  31eda8:	212e      	movs	r1, #46
  31edaa:	5458      	strb	r0, [r3, r1]
  31edac:	a826      	add	r0, sp, #152
  31edae:	7800      	ldrb	r0, [r0, #0]
  31edb0:	212f      	movs	r1, #47
  31edb2:	5458      	strb	r0, [r3, r1]
  31edb4:	a92d      	add	r1, sp, #180
  31edb6:	7808      	ldrb	r0, [r1, #0]
  31edb8:	2130      	movs	r1, #48
  31edba:	5458      	strb	r0, [r3, r1]
  31edbc:	a82c      	add	r0, sp, #176
  31edbe:	7800      	ldrb	r0, [r0, #0]
  31edc0:	2131      	movs	r1, #49
  31edc2:	5458      	strb	r0, [r3, r1]
  31edc4:	a82b      	add	r0, sp, #172
  31edc6:	7800      	ldrb	r0, [r0, #0]
  31edc8:	2132      	movs	r1, #50
  31edca:	5458      	strb	r0, [r3, r1]
  31edcc:	a82a      	add	r0, sp, #168
  31edce:	7800      	ldrb	r0, [r0, #0]
  31edd0:	2133      	movs	r1, #51
  31edd2:	5458      	strb	r0, [r3, r1]
  31edd4:	a831      	add	r0, sp, #196
  31edd6:	7800      	ldrb	r0, [r0, #0]
  31edd8:	2134      	movs	r1, #52
  31edda:	5458      	strb	r0, [r3, r1]
  31eddc:	a830      	add	r0, sp, #192
  31edde:	7800      	ldrb	r0, [r0, #0]
  31ede0:	2135      	movs	r1, #53
  31ede2:	5458      	strb	r0, [r3, r1]
  31ede4:	a82f      	add	r0, sp, #188
  31ede6:	7800      	ldrb	r0, [r0, #0]
  31ede8:	2136      	movs	r1, #54
  31edea:	5458      	strb	r0, [r3, r1]
  31edec:	a82e      	add	r0, sp, #184
  31edee:	7800      	ldrb	r0, [r0, #0]
  31edf0:	2137      	movs	r1, #55
  31edf2:	5458      	strb	r0, [r3, r1]
  31edf4:	a835      	add	r0, sp, #212
  31edf6:	7800      	ldrb	r0, [r0, #0]
  31edf8:	2138      	movs	r1, #56
  31edfa:	5458      	strb	r0, [r3, r1]
  31edfc:	a834      	add	r0, sp, #208
  31edfe:	7800      	ldrb	r0, [r0, #0]
  31ee00:	2139      	movs	r1, #57
  31ee02:	5458      	strb	r0, [r3, r1]
  31ee04:	a833      	add	r0, sp, #204
  31ee06:	7800      	ldrb	r0, [r0, #0]
  31ee08:	213a      	movs	r1, #58
  31ee0a:	5458      	strb	r0, [r3, r1]
  31ee0c:	a832      	add	r0, sp, #200
  31ee0e:	7800      	ldrb	r0, [r0, #0]
  31ee10:	213b      	movs	r1, #59
  31ee12:	5458      	strb	r0, [r3, r1]
  31ee14:	a839      	add	r0, sp, #228
  31ee16:	7800      	ldrb	r0, [r0, #0]
  31ee18:	213c      	movs	r1, #60
  31ee1a:	5458      	strb	r0, [r3, r1]
  31ee1c:	a838      	add	r0, sp, #224
  31ee1e:	7800      	ldrb	r0, [r0, #0]
  31ee20:	213d      	movs	r1, #61
  31ee22:	5458      	strb	r0, [r3, r1]
  31ee24:	a837      	add	r0, sp, #220
  31ee26:	7800      	ldrb	r0, [r0, #0]
  31ee28:	213e      	movs	r1, #62
  31ee2a:	5458      	strb	r0, [r3, r1]
  31ee2c:	a836      	add	r0, sp, #216
  31ee2e:	7800      	ldrb	r0, [r0, #0]
  31ee30:	213f      	movs	r1, #63
  31ee32:	5458      	strb	r0, [r3, r1]
  31ee34:	a83d      	add	r0, sp, #244
  31ee36:	7800      	ldrb	r0, [r0, #0]
  31ee38:	2140      	movs	r1, #64
  31ee3a:	5458      	strb	r0, [r3, r1]
  31ee3c:	a83c      	add	r0, sp, #240
  31ee3e:	7800      	ldrb	r0, [r0, #0]
  31ee40:	2141      	movs	r1, #65
  31ee42:	5458      	strb	r0, [r3, r1]
  31ee44:	a83b      	add	r0, sp, #236
  31ee46:	7800      	ldrb	r0, [r0, #0]
  31ee48:	2142      	movs	r1, #66
  31ee4a:	5458      	strb	r0, [r3, r1]
  31ee4c:	a83a      	add	r0, sp, #232
  31ee4e:	7800      	ldrb	r0, [r0, #0]
  31ee50:	2143      	movs	r1, #67
  31ee52:	64da      	str	r2, [r3, #76]
  31ee54:	5458      	strb	r0, [r3, r1]
  31ee56:	4651      	mov	r1, sl
  31ee58:	6459      	str	r1, [r3, #68]
  31ee5a:	6499      	str	r1, [r3, #72]
  31ee5c:	aa09      	add	r2, sp, #36
  31ee5e:	7812      	ldrb	r2, [r2, #0]
  31ee60:	a808      	add	r0, sp, #32
  31ee62:	4669      	mov	r1, sp
  31ee64:	701a      	strb	r2, [r3, #0]
  31ee66:	7800      	ldrb	r0, [r0, #0]
  31ee68:	221c      	movs	r2, #28
  31ee6a:	7058      	strb	r0, [r3, #1]
  31ee6c:	5c51      	ldrb	r1, [r2, r1]
  31ee6e:	2018      	movs	r0, #24
  31ee70:	466a      	mov	r2, sp
  31ee72:	7099      	strb	r1, [r3, #2]
  31ee74:	5c82      	ldrb	r2, [r0, r2]
  31ee76:	a80d      	add	r0, sp, #52
  31ee78:	a90c      	add	r1, sp, #48
  31ee7a:	70da      	strb	r2, [r3, #3]
  31ee7c:	7800      	ldrb	r0, [r0, #0]
  31ee7e:	aa0b      	add	r2, sp, #44
  31ee80:	7118      	strb	r0, [r3, #4]
  31ee82:	7809      	ldrb	r1, [r1, #0]
  31ee84:	a80a      	add	r0, sp, #40
  31ee86:	7159      	strb	r1, [r3, #5]
  31ee88:	7812      	ldrb	r2, [r2, #0]
  31ee8a:	a911      	add	r1, sp, #68
  31ee8c:	719a      	strb	r2, [r3, #6]
  31ee8e:	7800      	ldrb	r0, [r0, #0]
  31ee90:	aa10      	add	r2, sp, #64
  31ee92:	71d8      	strb	r0, [r3, #7]
  31ee94:	7809      	ldrb	r1, [r1, #0]
  31ee96:	a80f      	add	r0, sp, #60
  31ee98:	7219      	strb	r1, [r3, #8]
  31ee9a:	7812      	ldrb	r2, [r2, #0]
  31ee9c:	a90e      	add	r1, sp, #56
  31ee9e:	725a      	strb	r2, [r3, #9]
  31eea0:	7800      	ldrb	r0, [r0, #0]
  31eea2:	aa15      	add	r2, sp, #84
  31eea4:	7298      	strb	r0, [r3, #10]
  31eea6:	7809      	ldrb	r1, [r1, #0]
  31eea8:	a814      	add	r0, sp, #80
  31eeaa:	72d9      	strb	r1, [r3, #11]
  31eeac:	7812      	ldrb	r2, [r2, #0]
  31eeae:	a913      	add	r1, sp, #76
  31eeb0:	731a      	strb	r2, [r3, #12]
  31eeb2:	7800      	ldrb	r0, [r0, #0]
  31eeb4:	aa12      	add	r2, sp, #72
  31eeb6:	7358      	strb	r0, [r3, #13]
  31eeb8:	7809      	ldrb	r1, [r1, #0]
  31eeba:	a819      	add	r0, sp, #100
  31eebc:	7399      	strb	r1, [r3, #14]
  31eebe:	7812      	ldrb	r2, [r2, #0]
  31eec0:	a918      	add	r1, sp, #96
  31eec2:	73da      	strb	r2, [r3, #15]
  31eec4:	7800      	ldrb	r0, [r0, #0]
  31eec6:	aa17      	add	r2, sp, #92
  31eec8:	7418      	strb	r0, [r3, #16]
  31eeca:	7809      	ldrb	r1, [r1, #0]
  31eecc:	a816      	add	r0, sp, #88
  31eece:	7459      	strb	r1, [r3, #17]
  31eed0:	7812      	ldrb	r2, [r2, #0]
  31eed2:	a91d      	add	r1, sp, #116
  31eed4:	749a      	strb	r2, [r3, #18]
  31eed6:	7800      	ldrb	r0, [r0, #0]
  31eed8:	aa1c      	add	r2, sp, #112
  31eeda:	74d8      	strb	r0, [r3, #19]
  31eedc:	7809      	ldrb	r1, [r1, #0]
  31eede:	a81b      	add	r0, sp, #108
  31eee0:	7519      	strb	r1, [r3, #20]
  31eee2:	7812      	ldrb	r2, [r2, #0]
  31eee4:	a91a      	add	r1, sp, #104
  31eee6:	755a      	strb	r2, [r3, #21]
  31eee8:	7800      	ldrb	r0, [r0, #0]
  31eeea:	aa21      	add	r2, sp, #132
  31eeec:	7598      	strb	r0, [r3, #22]
  31eeee:	7809      	ldrb	r1, [r1, #0]
  31eef0:	a820      	add	r0, sp, #128
  31eef2:	75d9      	strb	r1, [r3, #23]
  31eef4:	7812      	ldrb	r2, [r2, #0]
  31eef6:	a91f      	add	r1, sp, #124
  31eef8:	761a      	strb	r2, [r3, #24]
  31eefa:	7800      	ldrb	r0, [r0, #0]
  31eefc:	aa1e      	add	r2, sp, #120
  31eefe:	7658      	strb	r0, [r3, #25]
  31ef00:	7809      	ldrb	r1, [r1, #0]
  31ef02:	4650      	mov	r0, sl
  31ef04:	7699      	strb	r1, [r3, #26]
  31ef06:	7812      	ldrb	r2, [r2, #0]
  31ef08:	61d8      	str	r0, [r3, #28]
  31ef0a:	6218      	str	r0, [r3, #32]
  31ef0c:	76da      	strb	r2, [r3, #27]
  31ef0e:	4a06      	ldr	r2, [pc, #24]	(31ef28 <_ZN7DayTimeC2Ev+0xaf0>)
  31ef10:	1c20      	adds	r0, r4, #0
  31ef12:	625a      	str	r2, [r3, #36]
  31ef14:	2389      	movs	r3, #137
  31ef16:	009b      	lsls	r3, r3, #2
  31ef18:	449d      	add	sp, r3
  31ef1a:	bc3c      	pop	{r2, r3, r4, r5}
  31ef1c:	4690      	mov	r8, r2
  31ef1e:	4699      	mov	r9, r3
  31ef20:	46a2      	mov	sl, r4
  31ef22:	46ab      	mov	fp, r5
  31ef24:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31ef26:	46c0      	nop			(mov r8, r8)
  31ef28:	4708b800 	.word	0x4708b800
