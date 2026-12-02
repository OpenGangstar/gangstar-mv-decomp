/* _Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE
 * createCollisions(CCustomBatchGridSceneNode*, glitch::core::vector3d<float>&, float, glitch::core::aabbox3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49834
 * Address: 0x002d55f5  Size: 0x260
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:createCollisions; source-marker subsystem differs:rendering
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49834
 * Status: analysis listing
 */

002d55f4 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE>:
  2d55f4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d55f6:	465f      	mov	r7, fp
  2d55f8:	4656      	mov	r6, sl
  2d55fa:	464d      	mov	r5, r9
  2d55fc:	4644      	mov	r4, r8
  2d55fe:	b4f0      	push	{r4, r5, r6, r7}
  2d5600:	b091      	sub	sp, #68
  2d5602:	4c8f      	ldr	r4, [pc, #572]	(2d5840 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x24c>)
  2d5604:	9304      	str	r3, [sp, #16]
  2d5606:	4b8f      	ldr	r3, [pc, #572]	(2d5844 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x250>)
  2d5608:	447c      	add	r4, pc
  2d560a:	1c06      	adds	r6, r0, #0
  2d560c:	58e3      	ldr	r3, [r4, r3]
  2d560e:	1c0f      	adds	r7, r1, #0
  2d5610:	1c15      	adds	r5, r2, #0
  2d5612:	781b      	ldrb	r3, [r3, #0]
  2d5614:	2b00      	cmp	r3, #0
  2d5616:	d106      	bne.n	2d5626 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x32>
  2d5618:	b011      	add	sp, #68
  2d561a:	bc3c      	pop	{r2, r3, r4, r5}
  2d561c:	4690      	mov	r8, r2
  2d561e:	4699      	mov	r9, r3
  2d5620:	46a2      	mov	sl, r4
  2d5622:	46ab      	mov	fp, r5
  2d5624:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d5626:	4888      	ldr	r0, [pc, #544]	(2d5848 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x254>)
  2d5628:	9005      	str	r0, [sp, #20]
  2d562a:	5820      	ldr	r0, [r4, r0]
  2d562c:	f23b fab6 	bl	510b9c <_ZN3glf5Mutex4LockEv>
  2d5630:	21fc      	movs	r1, #252
  2d5632:	1c28      	adds	r0, r5, #0
  2d5634:	0589      	lsls	r1, r1, #22
  2d5636:	f7a9 edaa 	blx	27f18c <_stack+0x1ff18c>
  2d563a:	6839      	ldr	r1, [r7, #0]
  2d563c:	1c05      	adds	r5, r0, #0
  2d563e:	4688      	mov	r8, r1
  2d5640:	1c08      	adds	r0, r1, #0
  2d5642:	1c29      	adds	r1, r5, #0
  2d5644:	f7a9 e92e 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5648:	687a      	ldr	r2, [r7, #4]
  2d564a:	1c29      	adds	r1, r5, #0
  2d564c:	9009      	str	r0, [sp, #36]
  2d564e:	1c10      	adds	r0, r2, #0
  2d5650:	4692      	mov	sl, r2
  2d5652:	f7a9 e928 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5656:	9002      	str	r0, [sp, #8]
  2d5658:	68bf      	ldr	r7, [r7, #8]
  2d565a:	1c29      	adds	r1, r5, #0
  2d565c:	1c38      	adds	r0, r7, #0
  2d565e:	f7a9 e922 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5662:	4641      	mov	r1, r8
  2d5664:	4683      	mov	fp, r0
  2d5666:	1c28      	adds	r0, r5, #0
  2d5668:	f7a9 ecb8 	blx	27efdc <_stack+0x1fefdc>
  2d566c:	4651      	mov	r1, sl
  2d566e:	4681      	mov	r9, r0
  2d5670:	1c28      	adds	r0, r5, #0
  2d5672:	f7a9 ecb4 	blx	27efdc <_stack+0x1fefdc>
  2d5676:	1c39      	adds	r1, r7, #0
  2d5678:	4680      	mov	r8, r0
  2d567a:	1c28      	adds	r0, r5, #0
  2d567c:	f7a9 ecae 	blx	27efdc <_stack+0x1fefdc>
  2d5680:	4d72      	ldr	r5, [pc, #456]	(2d584c <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x258>)
  2d5682:	466b      	mov	r3, sp
  2d5684:	3324      	adds	r3, #36
  2d5686:	9f02      	ldr	r7, [sp, #8]
  2d5688:	4659      	mov	r1, fp
  2d568a:	6099      	str	r1, [r3, #8]
  2d568c:	5961      	ldr	r1, [r4, r5]
  2d568e:	464a      	mov	r2, r9
  2d5690:	605f      	str	r7, [r3, #4]
  2d5692:	4647      	mov	r7, r8
  2d5694:	60da      	str	r2, [r3, #12]
  2d5696:	611f      	str	r7, [r3, #16]
  2d5698:	6158      	str	r0, [r3, #20]
  2d569a:	688a      	ldr	r2, [r1, #8]
  2d569c:	68c8      	ldr	r0, [r1, #12]
  2d569e:	9303      	str	r3, [sp, #12]
  2d56a0:	680b      	ldr	r3, [r1, #0]
  2d56a2:	4681      	mov	r9, r0
  2d56a4:	690f      	ldr	r7, [r1, #16]
  2d56a6:	1ad0      	subs	r0, r2, r3
  2d56a8:	1080      	asrs	r0, r0, #2
  2d56aa:	4682      	mov	sl, r0
  2d56ac:	6948      	ldr	r0, [r1, #20]
  2d56ae:	69c9      	ldr	r1, [r1, #28]
  2d56b0:	1a3f      	subs	r7, r7, r0
  2d56b2:	10b8      	asrs	r0, r7, #2
  2d56b4:	3904      	subs	r1, #4
  2d56b6:	464f      	mov	r7, r9
  2d56b8:	1bc9      	subs	r1, r1, r7
  2d56ba:	4450      	add	r0, sl
  2d56bc:	00c9      	lsls	r1, r1, #3
  2d56be:	1840      	adds	r0, r0, r1
  2d56c0:	4682      	mov	sl, r0
  2d56c2:	2800      	cmp	r0, #0
  2d56c4:	d100      	bne.n	2d56c8 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0xd4>
  2d56c6:	e0b8      	b.n	2d583a <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x246>
  2d56c8:	4961      	ldr	r1, [pc, #388]	(2d5850 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x25c>)
  2d56ca:	2096      	movs	r0, #150
  2d56cc:	2700      	movs	r7, #0
  2d56ce:	9106      	str	r1, [sp, #24]
  2d56d0:	0041      	lsls	r1, r0, #1
  2d56d2:	4668      	mov	r0, sp
  2d56d4:	303c      	adds	r0, #60
  2d56d6:	4688      	mov	r8, r1
  2d56d8:	9007      	str	r0, [sp, #28]
  2d56da:	e011      	b.n	2d5700 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x10c>
  2d56dc:	5960      	ldr	r0, [r4, r5]
  2d56de:	6982      	ldr	r2, [r0, #24]
  2d56e0:	6903      	ldr	r3, [r0, #16]
  2d56e2:	3a04      	subs	r2, #4
  2d56e4:	4293      	cmp	r3, r2
  2d56e6:	d100      	bne.n	2d56ea <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0xf6>
  2d56e8:	e0a3      	b.n	2d5832 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x23e>
  2d56ea:	9a0f      	ldr	r2, [sp, #60]
  2d56ec:	601a      	str	r2, [r3, #0]
  2d56ee:	6903      	ldr	r3, [r0, #16]
  2d56f0:	3304      	adds	r3, #4
  2d56f2:	6103      	str	r3, [r0, #16]
  2d56f4:	3701      	adds	r7, #1
  2d56f6:	45ba      	cmp	sl, r7
  2d56f8:	d976      	bls.n	2d57e8 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x1f4>
  2d56fa:	5962      	ldr	r2, [r4, r5]
  2d56fc:	6813      	ldr	r3, [r2, #0]
  2d56fe:	6892      	ldr	r2, [r2, #8]
  2d5700:	6819      	ldr	r1, [r3, #0]
  2d5702:	3a04      	subs	r2, #4
  2d5704:	910f      	str	r1, [sp, #60]
  2d5706:	4293      	cmp	r3, r2
  2d5708:	d100      	bne.n	2d570c <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x118>
  2d570a:	e07f      	b.n	2d580c <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x218>
  2d570c:	5962      	ldr	r2, [r4, r5]
  2d570e:	3304      	adds	r3, #4
  2d5710:	6013      	str	r3, [r2, #0]
  2d5712:	4642      	mov	r2, r8
  2d5714:	58b3      	ldr	r3, [r6, r2]
  2d5716:	00ca      	lsls	r2, r1, #3
  2d5718:	6958      	ldr	r0, [r3, #20]
  2d571a:	1882      	adds	r2, r0, r2
  2d571c:	6810      	ldr	r0, [r2, #0]
  2d571e:	6852      	ldr	r2, [r2, #4]
  2d5720:	4683      	mov	fp, r0
  2d5722:	6a18      	ldr	r0, [r3, #32]
  2d5724:	4684      	mov	ip, r0
  2d5726:	4658      	mov	r0, fp
  2d5728:	0080      	lsls	r0, r0, #2
  2d572a:	4681      	mov	r9, r0
  2d572c:	44d9      	add	r9, fp
  2d572e:	4648      	mov	r0, r9
  2d5730:	0080      	lsls	r0, r0, #2
  2d5732:	4681      	mov	r9, r0
  2d5734:	4693      	mov	fp, r2
  2d5736:	6f1a      	ldr	r2, [r3, #112]
  2d5738:	44cc      	add	ip, r9
  2d573a:	4660      	mov	r0, ip
  2d573c:	8980      	ldrh	r0, [r0, #12]
  2d573e:	9201      	str	r2, [sp, #4]
  2d5740:	689b      	ldr	r3, [r3, #8]
  2d5742:	4681      	mov	r9, r0
  2d5744:	1c30      	adds	r0, r6, #0
  2d5746:	9302      	str	r3, [sp, #8]
  2d5748:	f7f9 f96c 	bl	2cea24 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv>
  2d574c:	2800      	cmp	r0, #0
  2d574e:	d0c5      	beq.n	2d56dc <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0xe8>
  2d5750:	1c30      	adds	r0, r6, #0
  2d5752:	990f      	ldr	r1, [sp, #60]
  2d5754:	f7f9 f99e 	bl	2cea94 <_Z15isSegmentLoadedP25CCustomBatchGridSceneNodePv>
  2d5758:	2800      	cmp	r0, #0
  2d575a:	d0bf      	beq.n	2d56dc <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0xe8>
  2d575c:	9901      	ldr	r1, [sp, #4]
  2d575e:	464b      	mov	r3, r9
  2d5760:	445b      	add	r3, fp
  2d5762:	434b      	muls	r3, r1
  2d5764:	9a02      	ldr	r2, [sp, #8]
  2d5766:	18d3      	adds	r3, r2, r3
  2d5768:	68db      	ldr	r3, [r3, #12]
  2d576a:	4699      	mov	r9, r3
  2d576c:	6818      	ldr	r0, [r3, #0]
  2d576e:	9b03      	ldr	r3, [sp, #12]
  2d5770:	68d9      	ldr	r1, [r3, #12]
  2d5772:	f7a9 eb2c 	blx	27edcc <_stack+0x1fedcc>
  2d5776:	2800      	cmp	r0, #0
  2d5778:	d0b0      	beq.n	2d56dc <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0xe8>
  2d577a:	9a03      	ldr	r2, [sp, #12]
  2d577c:	4649      	mov	r1, r9
  2d577e:	6848      	ldr	r0, [r1, #4]
  2d5780:	6911      	ldr	r1, [r2, #16]
  2d5782:	f7a9 eb24 	blx	27edcc <_stack+0x1fedcc>
  2d5786:	2800      	cmp	r0, #0
  2d5788:	d0a8      	beq.n	2d56dc <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0xe8>
  2d578a:	9a03      	ldr	r2, [sp, #12]
  2d578c:	464b      	mov	r3, r9
  2d578e:	6898      	ldr	r0, [r3, #8]
  2d5790:	6951      	ldr	r1, [r2, #20]
  2d5792:	f7a9 eb1c 	blx	27edcc <_stack+0x1fedcc>
  2d5796:	2800      	cmp	r0, #0
  2d5798:	d0a0      	beq.n	2d56dc <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0xe8>
  2d579a:	9a03      	ldr	r2, [sp, #12]
  2d579c:	464b      	mov	r3, r9
  2d579e:	68d8      	ldr	r0, [r3, #12]
  2d57a0:	6811      	ldr	r1, [r2, #0]
  2d57a2:	f7a9 e8ec 	blx	27e97c <_stack+0x1fe97c>
  2d57a6:	2800      	cmp	r0, #0
  2d57a8:	d098      	beq.n	2d56dc <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0xe8>
  2d57aa:	9a03      	ldr	r2, [sp, #12]
  2d57ac:	464b      	mov	r3, r9
  2d57ae:	6918      	ldr	r0, [r3, #16]
  2d57b0:	6851      	ldr	r1, [r2, #4]
  2d57b2:	f7a9 e8e4 	blx	27e97c <_stack+0x1fe97c>
  2d57b6:	2800      	cmp	r0, #0
  2d57b8:	d090      	beq.n	2d56dc <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0xe8>
  2d57ba:	9a03      	ldr	r2, [sp, #12]
  2d57bc:	464b      	mov	r3, r9
  2d57be:	6958      	ldr	r0, [r3, #20]
  2d57c0:	6891      	ldr	r1, [r2, #8]
  2d57c2:	f7a9 e8dc 	blx	27e97c <_stack+0x1fe97c>
  2d57c6:	2800      	cmp	r0, #0
  2d57c8:	d088      	beq.n	2d56dc <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0xe8>
  2d57ca:	9b06      	ldr	r3, [sp, #24]
  2d57cc:	58e0      	ldr	r0, [r4, r3]
  2d57ce:	6983      	ldr	r3, [r0, #24]
  2d57d0:	6902      	ldr	r2, [r0, #16]
  2d57d2:	3b04      	subs	r3, #4
  2d57d4:	429a      	cmp	r2, r3
  2d57d6:	d02c      	beq.n	2d5832 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x23e>
  2d57d8:	9b0f      	ldr	r3, [sp, #60]
  2d57da:	3701      	adds	r7, #1
  2d57dc:	6013      	str	r3, [r2, #0]
  2d57de:	6903      	ldr	r3, [r0, #16]
  2d57e0:	3304      	adds	r3, #4
  2d57e2:	6103      	str	r3, [r0, #16]
  2d57e4:	45ba      	cmp	sl, r7
  2d57e6:	d888      	bhi.n	2d56fa <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x106>
  2d57e8:	9f06      	ldr	r7, [sp, #24]
  2d57ea:	1c30      	adds	r0, r6, #0
  2d57ec:	9a03      	ldr	r2, [sp, #12]
  2d57ee:	59e1      	ldr	r1, [r4, r7]
  2d57f0:	2300      	movs	r3, #0
  2d57f2:	f7ff fda5 	bl	2d5340 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb>
  2d57f6:	5961      	ldr	r1, [r4, r5]
  2d57f8:	1c30      	adds	r0, r6, #0
  2d57fa:	9a04      	ldr	r2, [sp, #16]
  2d57fc:	2301      	movs	r3, #1
  2d57fe:	f7ff fd9f 	bl	2d5340 <_Z15buildCollisionsP25CCustomBatchGridSceneNodeRSt5queueIPvSt5dequeIS2_SaIS2_EEERKN6glitch4core8aabbox3dIfEEb>
  2d5802:	9905      	ldr	r1, [sp, #20]
  2d5804:	5860      	ldr	r0, [r4, r1]
  2d5806:	f23b f9bb 	bl	510b80 <_ZN3glf5Mutex6UnlockEv>
  2d580a:	e705      	b.n	2d5618 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x24>
  2d580c:	5963      	ldr	r3, [r4, r5]
  2d580e:	6858      	ldr	r0, [r3, #4]
  2d5810:	2800      	cmp	r0, #0
  2d5812:	d002      	beq.n	2d581a <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x226>
  2d5814:	2180      	movs	r1, #128
  2d5816:	f2d0 fd95 	bl	5a6344 <_ZNSt12__node_alloc13_M_deallocateEPvj>
  2d581a:	5963      	ldr	r3, [r4, r5]
  2d581c:	68da      	ldr	r2, [r3, #12]
  2d581e:	1d11      	adds	r1, r2, #4
  2d5820:	60d9      	str	r1, [r3, #12]
  2d5822:	6852      	ldr	r2, [r2, #4]
  2d5824:	1c11      	adds	r1, r2, #0
  2d5826:	3180      	adds	r1, #128
  2d5828:	6099      	str	r1, [r3, #8]
  2d582a:	605a      	str	r2, [r3, #4]
  2d582c:	601a      	str	r2, [r3, #0]
  2d582e:	990f      	ldr	r1, [sp, #60]
  2d5830:	e76f      	b.n	2d5712 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x11e>
  2d5832:	9907      	ldr	r1, [sp, #28]
  2d5834:	f7ff fd04 	bl	2d5240 <_ZNSt5dequeIPvSaIS0_EE18_M_push_back_aux_vERKS0_>
  2d5838:	e75c      	b.n	2d56f4 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x100>
  2d583a:	4805      	ldr	r0, [pc, #20]	(2d5850 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x25c>)
  2d583c:	9006      	str	r0, [sp, #24]
  2d583e:	e7d3      	b.n	2d57e8 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE+0x1f4>
  2d5840:	0039e57c 	.word	0x0039e57c
  2d5844:	00001e90 	.word	0x00001e90
  2d5848:	00001cfc 	.word	0x00001cfc
  2d584c:	0000293c 	.word	0x0000293c
  2d5850:	00000d98 	.word	0x00000d98
