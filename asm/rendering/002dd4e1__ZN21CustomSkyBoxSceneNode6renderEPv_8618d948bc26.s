/* _ZN21CustomSkyBoxSceneNode6renderEPv
 * CustomSkyBoxSceneNode::render(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48296
 * Address: 0x002dd4e1  Size: 0x4a4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48296
 * Status: analysis listing
 */

002dd4e0 <_ZN21CustomSkyBoxSceneNode6renderEPv>:
  2dd4e0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dd4e2:	465f      	mov	r7, fp
  2dd4e4:	4656      	mov	r6, sl
  2dd4e6:	464d      	mov	r5, r9
  2dd4e8:	4644      	mov	r4, r8
  2dd4ea:	b4f0      	push	{r4, r5, r6, r7}
  2dd4ec:	b09b      	sub	sp, #108
  2dd4ee:	1c04      	adds	r4, r0, #0
  2dd4f0:	f7a4 ff8a 	bl	282408 <_ZN11Application11GetInstanceEv>
  2dd4f4:	4be2      	ldr	r3, [pc, #904]	(2dd880 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3a0>)
  2dd4f6:	4fe3      	ldr	r7, [pc, #908]	(2dd884 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3a4>)
  2dd4f8:	58c3      	ldr	r3, [r0, r3]
  2dd4fa:	447f      	add	r7, pc
  2dd4fc:	691e      	ldr	r6, [r3, #16]
  2dd4fe:	f073 fcb5 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2dd502:	6832      	ldr	r2, [r6, #0]
  2dd504:	6805      	ldr	r5, [r0, #0]
  2dd506:	2380      	movs	r3, #128
  2dd508:	2180      	movs	r1, #128
  2dd50a:	58d3      	ldr	r3, [r2, r3]
  2dd50c:	1c30      	adds	r0, r6, #0
  2dd50e:	0049      	lsls	r1, r1, #1
  2dd510:	2200      	movs	r2, #0
  2dd512:	4798      	blx	r3
  2dd514:	2d00      	cmp	r5, #0
  2dd516:	d100      	bne.n	2dd51a <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3a>
  2dd518:	e1f0      	b.n	2dd8fc <_ZN21CustomSkyBoxSceneNode6renderEPv+0x41c>
  2dd51a:	4bdb      	ldr	r3, [pc, #876]	(2dd888 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3a8>)
  2dd51c:	58fb      	ldr	r3, [r7, r3]
  2dd51e:	781b      	ldrb	r3, [r3, #0]
  2dd520:	2b00      	cmp	r3, #0
  2dd522:	d100      	bne.n	2dd526 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x46>
  2dd524:	e1f1      	b.n	2dd90a <_ZN21CustomSkyBoxSceneNode6renderEPv+0x42a>
  2dd526:	4bd9      	ldr	r3, [pc, #868]	(2dd88c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3ac>)
  2dd528:	6832      	ldr	r2, [r6, #0]
  2dd52a:	1c30      	adds	r0, r6, #0
  2dd52c:	9309      	str	r3, [sp, #36]
  2dd52e:	58fb      	ldr	r3, [r7, r3]
  2dd530:	6819      	ldr	r1, [r3, #0]
  2dd532:	23fc      	movs	r3, #252
  2dd534:	58d3      	ldr	r3, [r2, r3]
  2dd536:	22fe      	movs	r2, #254
  2dd538:	0592      	lsls	r2, r2, #22
  2dd53a:	4798      	blx	r3
  2dd53c:	6823      	ldr	r3, [r4, #0]
  2dd53e:	1c20      	adds	r0, r4, #0
  2dd540:	2101      	movs	r1, #1
  2dd542:	6c9b      	ldr	r3, [r3, #72]
  2dd544:	4798      	blx	r3
  2dd546:	682a      	ldr	r2, [r5, #0]
  2dd548:	239a      	movs	r3, #154
  2dd54a:	005b      	lsls	r3, r3, #1
  2dd54c:	58d3      	ldr	r3, [r2, r3]
  2dd54e:	1c28      	adds	r0, r5, #0
  2dd550:	49cf      	ldr	r1, [pc, #828]	(2dd890 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3b0>)
  2dd552:	4798      	blx	r3
  2dd554:	682b      	ldr	r3, [r5, #0]
  2dd556:	2100      	movs	r1, #0
  2dd558:	1c28      	adds	r0, r5, #0
  2dd55a:	69db      	ldr	r3, [r3, #28]
  2dd55c:	4798      	blx	r3
  2dd55e:	682a      	ldr	r2, [r5, #0]
  2dd560:	23a0      	movs	r3, #160
  2dd562:	1c28      	adds	r0, r5, #0
  2dd564:	58d3      	ldr	r3, [r2, r3]
  2dd566:	4798      	blx	r3
  2dd568:	6803      	ldr	r3, [r0, #0]
  2dd56a:	a915      	add	r1, sp, #84
  2dd56c:	2200      	movs	r2, #0
  2dd56e:	9315      	str	r3, [sp, #84]
  2dd570:	6843      	ldr	r3, [r0, #4]
  2dd572:	608a      	str	r2, [r1, #8]
  2dd574:	4690      	mov	r8, r2
  2dd576:	604b      	str	r3, [r1, #4]
  2dd578:	682a      	ldr	r2, [r5, #0]
  2dd57a:	2384      	movs	r3, #132
  2dd57c:	005b      	lsls	r3, r3, #1
  2dd57e:	58d3      	ldr	r3, [r2, r3]
  2dd580:	1c28      	adds	r0, r5, #0
  2dd582:	4689      	mov	r9, r1
  2dd584:	4798      	blx	r3
  2dd586:	6803      	ldr	r3, [r0, #0]
  2dd588:	464a      	mov	r2, r9
  2dd58a:	6851      	ldr	r1, [r2, #4]
  2dd58c:	6840      	ldr	r0, [r0, #4]
  2dd58e:	469b      	mov	fp, r3
  2dd590:	f7a1 e988 	blx	27e8a4 <_stack+0x1fe8a4>
  2dd594:	464b      	mov	r3, r9
  2dd596:	6899      	ldr	r1, [r3, #8]
  2dd598:	9000      	str	r0, [sp, #0]
  2dd59a:	4640      	mov	r0, r8
  2dd59c:	f7a1 e982 	blx	27e8a4 <_stack+0x1fe8a4>
  2dd5a0:	a912      	add	r1, sp, #72
  2dd5a2:	4688      	mov	r8, r1
  2dd5a4:	4682      	mov	sl, r0
  2dd5a6:	9915      	ldr	r1, [sp, #84]
  2dd5a8:	4658      	mov	r0, fp
  2dd5aa:	f7a1 e97c 	blx	27e8a4 <_stack+0x1fe8a4>
  2dd5ae:	9b00      	ldr	r3, [sp, #0]
  2dd5b0:	4642      	mov	r2, r8
  2dd5b2:	4651      	mov	r1, sl
  2dd5b4:	6053      	str	r3, [r2, #4]
  2dd5b6:	6091      	str	r1, [r2, #8]
  2dd5b8:	9012      	str	r0, [sp, #72]
  2dd5ba:	4640      	mov	r0, r8
  2dd5bc:	f7b2 fc5c 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2dd5c0:	23ac      	movs	r3, #172
  2dd5c2:	00db      	lsls	r3, r3, #3
  2dd5c4:	58e3      	ldr	r3, [r4, r3]
  2dd5c6:	6801      	ldr	r1, [r0, #0]
  2dd5c8:	6840      	ldr	r0, [r0, #4]
  2dd5ca:	681a      	ldr	r2, [r3, #0]
  2dd5cc:	4698      	mov	r8, r3
  2dd5ce:	239c      	movs	r3, #156
  2dd5d0:	58d3      	ldr	r3, [r2, r3]
  2dd5d2:	469b      	mov	fp, r3
  2dd5d4:	f7a0 ef20 	blx	27e418 <_stack+0x1fe418>
  2dd5d8:	2280      	movs	r2, #128
  2dd5da:	0612      	lsls	r2, r2, #24
  2dd5dc:	1880      	adds	r0, r0, r2
  2dd5de:	f7a1 eb7e 	blx	27ecdc <_stack+0x1fecdc>
  2dd5e2:	4ba4      	ldr	r3, [pc, #656]	(2dd874 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x394>)
  2dd5e4:	4aa2      	ldr	r2, [pc, #648]	(2dd870 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x390>)
  2dd5e6:	f7a1 ec64 	blx	27eeb0 <_stack+0x1feeb0>
  2dd5ea:	9000      	str	r0, [sp, #0]
  2dd5ec:	9101      	str	r1, [sp, #4]
  2dd5ee:	f7a0 eff8 	blx	27e5e0 <_stack+0x1fe5e0>
  2dd5f2:	9006      	str	r0, [sp, #24]
  2dd5f4:	9107      	str	r1, [sp, #28]
  2dd5f6:	9800      	ldr	r0, [sp, #0]
  2dd5f8:	9901      	ldr	r1, [sp, #4]
  2dd5fa:	f7a1 e86a 	blx	27e6d0 <_stack+0x1fe6d0>
  2dd5fe:	4a9e      	ldr	r2, [pc, #632]	(2dd878 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x398>)
  2dd600:	4b9e      	ldr	r3, [pc, #632]	(2dd87c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x39c>)
  2dd602:	9004      	str	r0, [sp, #16]
  2dd604:	9105      	str	r1, [sp, #20]
  2dd606:	f7a1 ec54 	blx	27eeb0 <_stack+0x1feeb0>
  2dd60a:	4a9b      	ldr	r2, [pc, #620]	(2dd878 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x398>)
  2dd60c:	4b9b      	ldr	r3, [pc, #620]	(2dd87c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x39c>)
  2dd60e:	9000      	str	r0, [sp, #0]
  2dd610:	9101      	str	r1, [sp, #4]
  2dd612:	9806      	ldr	r0, [sp, #24]
  2dd614:	9907      	ldr	r1, [sp, #28]
  2dd616:	f7a1 ec4c 	blx	27eeb0 <_stack+0x1feeb0>
  2dd61a:	ab0b      	add	r3, sp, #44
  2dd61c:	9002      	str	r0, [sp, #8]
  2dd61e:	9103      	str	r1, [sp, #12]
  2dd620:	9800      	ldr	r0, [sp, #0]
  2dd622:	9901      	ldr	r1, [sp, #4]
  2dd624:	469a      	mov	sl, r3
  2dd626:	9a02      	ldr	r2, [sp, #8]
  2dd628:	9b03      	ldr	r3, [sp, #12]
  2dd62a:	f7a1 e9f6 	blx	27ea18 <_stack+0x1fea18>
  2dd62e:	f7a1 eaba 	blx	27eba4 <_stack+0x1feba4>
  2dd632:	9a02      	ldr	r2, [sp, #8]
  2dd634:	9b03      	ldr	r3, [sp, #12]
  2dd636:	900b      	str	r0, [sp, #44]
  2dd638:	9800      	ldr	r0, [sp, #0]
  2dd63a:	9901      	ldr	r1, [sp, #4]
  2dd63c:	f7a1 ec92 	blx	27ef64 <_stack+0x1fef64>
  2dd640:	f7a1 eab0 	blx	27eba4 <_stack+0x1feba4>
  2dd644:	4a8c      	ldr	r2, [pc, #560]	(2dd878 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x398>)
  2dd646:	4b8d      	ldr	r3, [pc, #564]	(2dd87c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x39c>)
  2dd648:	4651      	mov	r1, sl
  2dd64a:	6048      	str	r0, [r1, #4]
  2dd64c:	9800      	ldr	r0, [sp, #0]
  2dd64e:	9901      	ldr	r1, [sp, #4]
  2dd650:	f7a1 ec2e 	blx	27eeb0 <_stack+0x1feeb0>
  2dd654:	1c02      	adds	r2, r0, #0
  2dd656:	1c0b      	adds	r3, r1, #0
  2dd658:	9806      	ldr	r0, [sp, #24]
  2dd65a:	9907      	ldr	r1, [sp, #28]
  2dd65c:	f7a1 e9dc 	blx	27ea18 <_stack+0x1fea18>
  2dd660:	f7a1 eaa0 	blx	27eba4 <_stack+0x1feba4>
  2dd664:	4652      	mov	r2, sl
  2dd666:	6090      	str	r0, [r2, #8]
  2dd668:	9802      	ldr	r0, [sp, #8]
  2dd66a:	9903      	ldr	r1, [sp, #12]
  2dd66c:	4a82      	ldr	r2, [pc, #520]	(2dd878 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x398>)
  2dd66e:	4b83      	ldr	r3, [pc, #524]	(2dd87c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x39c>)
  2dd670:	f7a1 ec1e 	blx	27eeb0 <_stack+0x1feeb0>
  2dd674:	1c02      	adds	r2, r0, #0
  2dd676:	1c0b      	adds	r3, r1, #0
  2dd678:	9804      	ldr	r0, [sp, #16]
  2dd67a:	9905      	ldr	r1, [sp, #20]
  2dd67c:	f7a1 ec72 	blx	27ef64 <_stack+0x1fef64>
  2dd680:	f7a1 ea90 	blx	27eba4 <_stack+0x1feba4>
  2dd684:	4653      	mov	r3, sl
  2dd686:	60d8      	str	r0, [r3, #12]
  2dd688:	4650      	mov	r0, sl
  2dd68a:	f7b2 fba5 	bl	28fdd8 <_ZN6glitch4core10quaternion9normalizeEv>
  2dd68e:	4640      	mov	r0, r8
  2dd690:	4651      	mov	r1, sl
  2dd692:	47d8      	blx	fp
  2dd694:	6822      	ldr	r2, [r4, #0]
  2dd696:	23a4      	movs	r3, #164
  2dd698:	4649      	mov	r1, r9
  2dd69a:	58d3      	ldr	r3, [r2, r3]
  2dd69c:	1c20      	adds	r0, r4, #0
  2dd69e:	4798      	blx	r3
  2dd6a0:	682a      	ldr	r2, [r5, #0]
  2dd6a2:	2392      	movs	r3, #146
  2dd6a4:	005b      	lsls	r3, r3, #1
  2dd6a6:	58d3      	ldr	r3, [r2, r3]
  2dd6a8:	1c28      	adds	r0, r5, #0
  2dd6aa:	4798      	blx	r3
  2dd6ac:	6822      	ldr	r2, [r4, #0]
  2dd6ae:	a90f      	add	r1, sp, #60
  2dd6b0:	4688      	mov	r8, r1
  2dd6b2:	2394      	movs	r3, #148
  2dd6b4:	4977      	ldr	r1, [pc, #476]	(2dd894 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3b4>)
  2dd6b6:	58d3      	ldr	r3, [r2, r3]
  2dd6b8:	4642      	mov	r2, r8
  2dd6ba:	6051      	str	r1, [r2, #4]
  2dd6bc:	469a      	mov	sl, r3
  2dd6be:	910f      	str	r1, [sp, #60]
  2dd6c0:	f7a1 ed64 	blx	27f18c <_stack+0x1ff18c>
  2dd6c4:	4643      	mov	r3, r8
  2dd6c6:	6098      	str	r0, [r3, #8]
  2dd6c8:	4641      	mov	r1, r8
  2dd6ca:	1c20      	adds	r0, r4, #0
  2dd6cc:	47d0      	blx	sl
  2dd6ce:	2396      	movs	r3, #150
  2dd6d0:	005b      	lsls	r3, r3, #1
  2dd6d2:	58e3      	ldr	r3, [r4, r3]
  2dd6d4:	2b00      	cmp	r3, #0
  2dd6d6:	d01a      	beq.n	2dd70e <_ZN21CustomSkyBoxSceneNode6renderEPv+0x22e>
  2dd6d8:	685a      	ldr	r2, [r3, #4]
  2dd6da:	1d19      	adds	r1, r3, #4
  2dd6dc:	4689      	mov	r9, r1
  2dd6de:	4690      	mov	r8, r2
  2dd6e0:	22fc      	movs	r2, #252
  2dd6e2:	2100      	movs	r1, #0
  2dd6e4:	0052      	lsls	r2, r2, #1
  2dd6e6:	468a      	mov	sl, r1
  2dd6e8:	5898      	ldr	r0, [r3, r2]
  2dd6ea:	496b      	ldr	r1, [pc, #428]	(2dd898 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3b8>)
  2dd6ec:	f7a1 e8a4 	blx	27e838 <_stack+0x1fe838>
  2dd6f0:	2800      	cmp	r0, #0
  2dd6f2:	d000      	beq.n	2dd6f6 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x216>
  2dd6f4:	e133      	b.n	2dd95e <_ZN21CustomSkyBoxSceneNode6renderEPv+0x47e>
  2dd6f6:	4653      	mov	r3, sl
  2dd6f8:	0619      	lsls	r1, r3, #24
  2dd6fa:	4642      	mov	r2, r8
  2dd6fc:	6c93      	ldr	r3, [r2, #72]
  2dd6fe:	4648      	mov	r0, r9
  2dd700:	0e09      	lsrs	r1, r1, #24
  2dd702:	4798      	blx	r3
  2dd704:	2396      	movs	r3, #150
  2dd706:	005b      	lsls	r3, r3, #1
  2dd708:	58e0      	ldr	r0, [r4, r3]
  2dd70a:	f7ff fc97 	bl	2dd03c <_ZN11MyBillboard15setPositionHackEv>
  2dd70e:	2398      	movs	r3, #152
  2dd710:	0059      	lsls	r1, r3, #1
  2dd712:	5860      	ldr	r0, [r4, r1]
  2dd714:	4688      	mov	r8, r1
  2dd716:	2800      	cmp	r0, #0
  2dd718:	d019      	beq.n	2dd74e <_ZN21CustomSkyBoxSceneNode6renderEPv+0x26e>
  2dd71a:	f7ff fc8f 	bl	2dd03c <_ZN11MyBillboard15setPositionHackEv>
  2dd71e:	4643      	mov	r3, r8
  2dd720:	58e2      	ldr	r2, [r4, r3]
  2dd722:	6853      	ldr	r3, [r2, #4]
  2dd724:	1d11      	adds	r1, r2, #4
  2dd726:	4689      	mov	r9, r1
  2dd728:	4698      	mov	r8, r3
  2dd72a:	23fc      	movs	r3, #252
  2dd72c:	2100      	movs	r1, #0
  2dd72e:	005b      	lsls	r3, r3, #1
  2dd730:	468a      	mov	sl, r1
  2dd732:	58d0      	ldr	r0, [r2, r3]
  2dd734:	4958      	ldr	r1, [pc, #352]	(2dd898 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3b8>)
  2dd736:	f7a1 e880 	blx	27e838 <_stack+0x1fe838>
  2dd73a:	2800      	cmp	r0, #0
  2dd73c:	d000      	beq.n	2dd740 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x260>
  2dd73e:	e10b      	b.n	2dd958 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x478>
  2dd740:	4653      	mov	r3, sl
  2dd742:	0619      	lsls	r1, r3, #24
  2dd744:	4642      	mov	r2, r8
  2dd746:	0e09      	lsrs	r1, r1, #24
  2dd748:	6c93      	ldr	r3, [r2, #72]
  2dd74a:	4648      	mov	r0, r9
  2dd74c:	4798      	blx	r3
  2dd74e:	6822      	ldr	r2, [r4, #0]
  2dd750:	23b8      	movs	r3, #184
  2dd752:	1c20      	adds	r0, r4, #0
  2dd754:	58d3      	ldr	r3, [r2, r3]
  2dd756:	2101      	movs	r1, #1
  2dd758:	4798      	blx	r3
  2dd75a:	23ac      	movs	r3, #172
  2dd75c:	00db      	lsls	r3, r3, #3
  2dd75e:	58e0      	ldr	r0, [r4, r3]
  2dd760:	2101      	movs	r1, #1
  2dd762:	6803      	ldr	r3, [r0, #0]
  2dd764:	69db      	ldr	r3, [r3, #28]
  2dd766:	4798      	blx	r3
  2dd768:	4b4c      	ldr	r3, [pc, #304]	(2dd89c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3bc>)
  2dd76a:	58e0      	ldr	r0, [r4, r3]
  2dd76c:	2800      	cmp	r0, #0
  2dd76e:	d003      	beq.n	2dd778 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x298>
  2dd770:	6803      	ldr	r3, [r0, #0]
  2dd772:	2101      	movs	r1, #1
  2dd774:	69db      	ldr	r3, [r3, #28]
  2dd776:	4798      	blx	r3
  2dd778:	2396      	movs	r3, #150
  2dd77a:	005b      	lsls	r3, r3, #1
  2dd77c:	58e0      	ldr	r0, [r4, r3]
  2dd77e:	2800      	cmp	r0, #0
  2dd780:	d005      	beq.n	2dd78e <_ZN21CustomSkyBoxSceneNode6renderEPv+0x2ae>
  2dd782:	2390      	movs	r3, #144
  2dd784:	005b      	lsls	r3, r3, #1
  2dd786:	58c3      	ldr	r3, [r0, r3]
  2dd788:	07d9      	lsls	r1, r3, #31
  2dd78a:	d500      	bpl.n	2dd78e <_ZN21CustomSkyBoxSceneNode6renderEPv+0x2ae>
  2dd78c:	e0df      	b.n	2dd94e <_ZN21CustomSkyBoxSceneNode6renderEPv+0x46e>
  2dd78e:	2398      	movs	r3, #152
  2dd790:	005b      	lsls	r3, r3, #1
  2dd792:	58e0      	ldr	r0, [r4, r3]
  2dd794:	2800      	cmp	r0, #0
  2dd796:	d005      	beq.n	2dd7a4 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x2c4>
  2dd798:	2390      	movs	r3, #144
  2dd79a:	005b      	lsls	r3, r3, #1
  2dd79c:	58c3      	ldr	r3, [r0, r3]
  2dd79e:	07da      	lsls	r2, r3, #31
  2dd7a0:	d500      	bpl.n	2dd7a4 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x2c4>
  2dd7a2:	e0cf      	b.n	2dd944 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x464>
  2dd7a4:	682b      	ldr	r3, [r5, #0]
  2dd7a6:	219a      	movs	r1, #154
  2dd7a8:	004a      	lsls	r2, r1, #1
  2dd7aa:	469a      	mov	sl, r3
  2dd7ac:	4b3c      	ldr	r3, [pc, #240]	(2dd8a0 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3c0>)
  2dd7ae:	4690      	mov	r8, r2
  2dd7b0:	58fb      	ldr	r3, [r7, r3]
  2dd7b2:	68d8      	ldr	r0, [r3, #12]
  2dd7b4:	f7a1 eaec 	blx	27ed90 <_stack+0x1fed90>
  2dd7b8:	4652      	mov	r2, sl
  2dd7ba:	4442      	add	r2, r8
  2dd7bc:	6813      	ldr	r3, [r2, #0]
  2dd7be:	1c01      	adds	r1, r0, #0
  2dd7c0:	1c28      	adds	r0, r5, #0
  2dd7c2:	4798      	blx	r3
  2dd7c4:	682b      	ldr	r3, [r5, #0]
  2dd7c6:	1c28      	adds	r0, r5, #0
  2dd7c8:	2100      	movs	r1, #0
  2dd7ca:	69db      	ldr	r3, [r3, #28]
  2dd7cc:	4798      	blx	r3
  2dd7ce:	9a09      	ldr	r2, [sp, #36]
  2dd7d0:	6831      	ldr	r1, [r6, #0]
  2dd7d2:	1c30      	adds	r0, r6, #0
  2dd7d4:	58bb      	ldr	r3, [r7, r2]
  2dd7d6:	681a      	ldr	r2, [r3, #0]
  2dd7d8:	23fc      	movs	r3, #252
  2dd7da:	58cb      	ldr	r3, [r1, r3]
  2dd7dc:	2100      	movs	r1, #0
  2dd7de:	4798      	blx	r3
  2dd7e0:	6823      	ldr	r3, [r4, #0]
  2dd7e2:	1c20      	adds	r0, r4, #0
  2dd7e4:	2100      	movs	r1, #0
  2dd7e6:	6c9b      	ldr	r3, [r3, #72]
  2dd7e8:	4798      	blx	r3
  2dd7ea:	2396      	movs	r3, #150
  2dd7ec:	005b      	lsls	r3, r3, #1
  2dd7ee:	58e3      	ldr	r3, [r4, r3]
  2dd7f0:	2b00      	cmp	r3, #0
  2dd7f2:	d004      	beq.n	2dd7fe <_ZN21CustomSkyBoxSceneNode6renderEPv+0x31e>
  2dd7f4:	1d18      	adds	r0, r3, #4
  2dd7f6:	685b      	ldr	r3, [r3, #4]
  2dd7f8:	2100      	movs	r1, #0
  2dd7fa:	6c9b      	ldr	r3, [r3, #72]
  2dd7fc:	4798      	blx	r3
  2dd7fe:	2398      	movs	r3, #152
  2dd800:	005b      	lsls	r3, r3, #1
  2dd802:	58e3      	ldr	r3, [r4, r3]
  2dd804:	2b00      	cmp	r3, #0
  2dd806:	d004      	beq.n	2dd812 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x332>
  2dd808:	1d18      	adds	r0, r3, #4
  2dd80a:	685b      	ldr	r3, [r3, #4]
  2dd80c:	2100      	movs	r1, #0
  2dd80e:	6c9b      	ldr	r3, [r3, #72]
  2dd810:	4798      	blx	r3
  2dd812:	4b22      	ldr	r3, [pc, #136]	(2dd89c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3bc>)
  2dd814:	58e1      	ldr	r1, [r4, r3]
  2dd816:	2900      	cmp	r1, #0
  2dd818:	d070      	beq.n	2dd8fc <_ZN21CustomSkyBoxSceneNode6renderEPv+0x41c>
  2dd81a:	680a      	ldr	r2, [r1, #0]
  2dd81c:	23f8      	movs	r3, #248
  2dd81e:	a819      	add	r0, sp, #100
  2dd820:	58d3      	ldr	r3, [r2, r3]
  2dd822:	4798      	blx	r3
  2dd824:	9d19      	ldr	r5, [sp, #100]
  2dd826:	2d00      	cmp	r5, #0
  2dd828:	d007      	beq.n	2dd83a <_ZN21CustomSkyBoxSceneNode6renderEPv+0x35a>
  2dd82a:	686b      	ldr	r3, [r5, #4]
  2dd82c:	3301      	adds	r3, #1
  2dd82e:	606b      	str	r3, [r5, #4]
  2dd830:	9819      	ldr	r0, [sp, #100]
  2dd832:	2800      	cmp	r0, #0
  2dd834:	d001      	beq.n	2dd83a <_ZN21CustomSkyBoxSceneNode6renderEPv+0x35a>
  2dd836:	f7a4 fc59 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2dd83a:	682b      	ldr	r3, [r5, #0]
  2dd83c:	a818      	add	r0, sp, #96
  2dd83e:	1c29      	adds	r1, r5, #0
  2dd840:	695b      	ldr	r3, [r3, #20]
  2dd842:	2200      	movs	r2, #0
  2dd844:	4798      	blx	r3
  2dd846:	9f18      	ldr	r7, [sp, #96]
  2dd848:	2f00      	cmp	r7, #0
  2dd84a:	d007      	beq.n	2dd85c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x37c>
  2dd84c:	687b      	ldr	r3, [r7, #4]
  2dd84e:	3301      	adds	r3, #1
  2dd850:	607b      	str	r3, [r7, #4]
  2dd852:	9818      	ldr	r0, [sp, #96]
  2dd854:	2800      	cmp	r0, #0
  2dd856:	d001      	beq.n	2dd85c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x37c>
  2dd858:	f7a4 fc48 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2dd85c:	68bc      	ldr	r4, [r7, #8]
  2dd85e:	2c00      	cmp	r4, #0
  2dd860:	d020      	beq.n	2dd8a4 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3c4>
  2dd862:	6823      	ldr	r3, [r4, #0]
  2dd864:	3301      	adds	r3, #1
  2dd866:	6023      	str	r3, [r4, #0]
  2dd868:	e01c      	b.n	2dd8a4 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3c4>
  2dd86a:	46c0      	nop			(mov r8, r8)
  2dd86c:	46c0      	nop			(mov r8, r8)
  2dd86e:	46c0      	nop			(mov r8, r8)
  2dd870:	00000000 	.word	0x00000000
  2dd874:	3fe00000 	.word	0x3fe00000
  2dd878:	00000000 	.word	0x00000000
  2dd87c:	00000000 	.word	0x00000000
  2dd880:	000179bc 	.word	0x000179bc
  2dd884:	0039668a 	.word	0x0039668a
  2dd888:	00002cc4 	.word	0x00002cc4
  2dd88c:	000026b8 	.word	0x000026b8
  2dd890:	48156a00 	.word	0x48156a00
  2dd894:	476a6000 	.word	0x476a6000
  2dd898:	c2480000 	.word	0xc2480000
  2dd89c:	00000564 	.word	0x00000564
  2dd8a0:	00001354 	.word	0x00001354
  2dd8a4:	1c22      	adds	r2, r4, #0
  2dd8a6:	6923      	ldr	r3, [r4, #16]
  2dd8a8:	3214      	adds	r2, #20
  2dd8aa:	2101      	movs	r1, #1
  2dd8ac:	1c20      	adds	r0, r4, #0
  2dd8ae:	f14d f961 	bl	42ab74 <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  2dd8b2:	2105      	movs	r1, #5
  2dd8b4:	1c06      	adds	r6, r0, #0
  2dd8b6:	6800      	ldr	r0, [r0, #0]
  2dd8b8:	f14d fe3a 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2dd8bc:	6873      	ldr	r3, [r6, #4]
  2dd8be:	18c0      	adds	r0, r0, r3
  2dd8c0:	2800      	cmp	r0, #0
  2dd8c2:	d00a      	beq.n	2dd8da <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3fa>
  2dd8c4:	6836      	ldr	r6, [r6, #0]
  2dd8c6:	221f      	movs	r2, #31
  2dd8c8:	7df3      	ldrb	r3, [r6, #23]
  2dd8ca:	1c19      	adds	r1, r3, #0
  2dd8cc:	4011      	ands	r1, r2
  2dd8ce:	2901      	cmp	r1, #1
  2dd8d0:	d948      	bls.n	2dd964 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x484>
  2dd8d2:	3901      	subs	r1, #1
  2dd8d4:	4393      	bics	r3, r2
  2dd8d6:	430b      	orrs	r3, r1
  2dd8d8:	75f3      	strb	r3, [r6, #23]
  2dd8da:	6823      	ldr	r3, [r4, #0]
  2dd8dc:	3b01      	subs	r3, #1
  2dd8de:	6023      	str	r3, [r4, #0]
  2dd8e0:	2b00      	cmp	r3, #0
  2dd8e2:	d105      	bne.n	2dd8f0 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x410>
  2dd8e4:	1c20      	adds	r0, r4, #0
  2dd8e6:	f14d f901 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  2dd8ea:	1c20      	adds	r0, r4, #0
  2dd8ec:	f7a3 fd9a 	bl	281424 <_ZdlPv>
  2dd8f0:	1c38      	adds	r0, r7, #0
  2dd8f2:	f7a4 fbfb 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2dd8f6:	1c28      	adds	r0, r5, #0
  2dd8f8:	f7a4 fbf8 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2dd8fc:	b01b      	add	sp, #108
  2dd8fe:	bc3c      	pop	{r2, r3, r4, r5}
  2dd900:	4690      	mov	r8, r2
  2dd902:	4699      	mov	r9, r3
  2dd904:	46a2      	mov	sl, r4
  2dd906:	46ab      	mov	fp, r5
  2dd908:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2dd90a:	4b1c      	ldr	r3, [pc, #112]	(2dd97c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x49c>)
  2dd90c:	6829      	ldr	r1, [r5, #0]
  2dd90e:	249a      	movs	r4, #154
  2dd910:	58fb      	ldr	r3, [r7, r3]
  2dd912:	4688      	mov	r8, r1
  2dd914:	0064      	lsls	r4, r4, #1
  2dd916:	68d8      	ldr	r0, [r3, #12]
  2dd918:	f7a1 ea3a 	blx	27ed90 <_stack+0x1fed90>
  2dd91c:	4642      	mov	r2, r8
  2dd91e:	5913      	ldr	r3, [r2, r4]
  2dd920:	1c01      	adds	r1, r0, #0
  2dd922:	1c28      	adds	r0, r5, #0
  2dd924:	4798      	blx	r3
  2dd926:	682b      	ldr	r3, [r5, #0]
  2dd928:	1c28      	adds	r0, r5, #0
  2dd92a:	2100      	movs	r1, #0
  2dd92c:	69db      	ldr	r3, [r3, #28]
  2dd92e:	4798      	blx	r3
  2dd930:	4b13      	ldr	r3, [pc, #76]	(2dd980 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x4a0>)
  2dd932:	6831      	ldr	r1, [r6, #0]
  2dd934:	1c30      	adds	r0, r6, #0
  2dd936:	58fb      	ldr	r3, [r7, r3]
  2dd938:	681a      	ldr	r2, [r3, #0]
  2dd93a:	23fc      	movs	r3, #252
  2dd93c:	58cb      	ldr	r3, [r1, r3]
  2dd93e:	2100      	movs	r1, #0
  2dd940:	4798      	blx	r3
  2dd942:	e7db      	b.n	2dd8fc <_ZN21CustomSkyBoxSceneNode6renderEPv+0x41c>
  2dd944:	6803      	ldr	r3, [r0, #0]
  2dd946:	2101      	movs	r1, #1
  2dd948:	6a1b      	ldr	r3, [r3, #32]
  2dd94a:	4798      	blx	r3
  2dd94c:	e72a      	b.n	2dd7a4 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x2c4>
  2dd94e:	6803      	ldr	r3, [r0, #0]
  2dd950:	2101      	movs	r1, #1
  2dd952:	6a1b      	ldr	r3, [r3, #32]
  2dd954:	4798      	blx	r3
  2dd956:	e71a      	b.n	2dd78e <_ZN21CustomSkyBoxSceneNode6renderEPv+0x2ae>
  2dd958:	2201      	movs	r2, #1
  2dd95a:	4692      	mov	sl, r2
  2dd95c:	e6f0      	b.n	2dd740 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x260>
  2dd95e:	2201      	movs	r2, #1
  2dd960:	4692      	mov	sl, r2
  2dd962:	e6c8      	b.n	2dd6f6 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x216>
  2dd964:	7db3      	ldrb	r3, [r6, #22]
  2dd966:	0699      	lsls	r1, r3, #26
  2dd968:	d402      	bmi.n	2dd970 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x490>
  2dd96a:	2300      	movs	r3, #0
  2dd96c:	75f3      	strb	r3, [r6, #23]
  2dd96e:	e7b4      	b.n	2dd8da <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3fa>
  2dd970:	6833      	ldr	r3, [r6, #0]
  2dd972:	1c30      	adds	r0, r6, #0
  2dd974:	6a5b      	ldr	r3, [r3, #36]
  2dd976:	4798      	blx	r3
  2dd978:	e7f7      	b.n	2dd96a <_ZN21CustomSkyBoxSceneNode6renderEPv+0x48a>
  2dd97a:	46c0      	nop			(mov r8, r8)
  2dd97c:	00001354 	.word	0x00001354
  2dd980:	000026b8 	.word	0x000026b8
