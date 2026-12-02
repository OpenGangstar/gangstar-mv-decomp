/* _ZN11MenuManager10_scrollMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE
 * MenuManager::_scrollMap(std::list<Point2D<short>*, GameAllocator<Point2D<short>*> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50123
 * Address: 0x003586e9  Size: 0x21c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager_Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50123
 * Status: analysis listing
 */

003586e8 <_ZN11MenuManager10_scrollMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE>:
  3586e8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3586ea:	465f      	mov	r7, fp
  3586ec:	4656      	mov	r6, sl
  3586ee:	464d      	mov	r5, r9
  3586f0:	4644      	mov	r4, r8
  3586f2:	b4f0      	push	{r4, r5, r6, r7}
  3586f4:	b089      	sub	sp, #36
  3586f6:	1c04      	adds	r4, r0, #0
  3586f8:	1c0d      	adds	r5, r1, #0
  3586fa:	f729 fe85 	bl	282408 <_ZN11Application11GetInstanceEv>
  3586fe:	2300      	movs	r3, #0
  358700:	aa06      	add	r2, sp, #24
  358702:	a907      	add	r1, sp, #28
  358704:	9307      	str	r3, [sp, #28]
  358706:	9306      	str	r3, [sp, #24]
  358708:	f72a ffee 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  35870c:	6860      	ldr	r0, [r4, #4]
  35870e:	2103      	movs	r1, #3
  358710:	f726 e874 	blx	27e7fc <_stack+0x1fe7fc>
  358714:	68a3      	ldr	r3, [r4, #8]
  358716:	1c07      	adds	r7, r0, #0
  358718:	6b20      	ldr	r0, [r4, #48]
  35871a:	17da      	asrs	r2, r3, #31
  35871c:	0f52      	lsrs	r2, r2, #29
  35871e:	18d3      	adds	r3, r2, r3
  358720:	10db      	asrs	r3, r3, #3
  358722:	469b      	mov	fp, r3
  358724:	682b      	ldr	r3, [r5, #0]
  358726:	689b      	ldr	r3, [r3, #8]
  358728:	2204      	movs	r2, #4
  35872a:	5e99      	ldrsh	r1, [r3, r2]
  35872c:	468a      	mov	sl, r1
  35872e:	2206      	movs	r2, #6
  358730:	5e99      	ldrsh	r1, [r3, r2]
  358732:	4653      	mov	r3, sl
  358734:	1ac0      	subs	r0, r0, r3
  358736:	4689      	mov	r9, r1
  358738:	f726 eb2a 	blx	27ed90 <_stack+0x1fed90>
  35873c:	9907      	ldr	r1, [sp, #28]
  35873e:	f726 ecba 	blx	27f0b4 <_stack+0x1ff0b4>
  358742:	f726 e928 	blx	27e994 <_stack+0x1fe994>
  358746:	1c06      	adds	r6, r0, #0
  358748:	6b60      	ldr	r0, [r4, #52]
  35874a:	4649      	mov	r1, r9
  35874c:	1a40      	subs	r0, r0, r1
  35874e:	f726 eb20 	blx	27ed90 <_stack+0x1fed90>
  358752:	9906      	ldr	r1, [sp, #24]
  358754:	f726 ecae 	blx	27f0b4 <_stack+0x1ff0b4>
  358758:	f726 e91c 	blx	27e994 <_stack+0x1fe994>
  35875c:	1c05      	adds	r5, r0, #0
  35875e:	f762 fc67 	bl	2bb030 <_ZN3Map11getInstanceEv>
  358762:	6802      	ldr	r2, [r0, #0]
  358764:	1c03      	adds	r3, r0, #0
  358766:	20fe      	movs	r0, #254
  358768:	6a91      	ldr	r1, [r2, #40]
  35876a:	0580      	lsls	r0, r0, #22
  35876c:	9105      	str	r1, [sp, #20]
  35876e:	6a52      	ldr	r2, [r2, #36]
  358770:	9201      	str	r2, [sp, #4]
  358772:	6899      	ldr	r1, [r3, #8]
  358774:	f726 ec9e 	blx	27f0b4 <_stack+0x1ff0b4>
  358778:	6962      	ldr	r2, [r4, #20]
  35877a:	68e3      	ldr	r3, [r4, #12]
  35877c:	9004      	str	r0, [sp, #16]
  35877e:	18b2      	adds	r2, r6, r2
  358780:	9202      	str	r2, [sp, #8]
  358782:	6162      	str	r2, [r4, #20]
  358784:	6922      	ldr	r2, [r4, #16]
  358786:	18f3      	adds	r3, r6, r3
  358788:	60e3      	str	r3, [r4, #12]
  35878a:	1952      	adds	r2, r2, r5
  35878c:	4690      	mov	r8, r2
  35878e:	6122      	str	r2, [r4, #16]
  358790:	69a2      	ldr	r2, [r4, #24]
  358792:	199b      	adds	r3, r3, r6
  358794:	1952      	adds	r2, r2, r5
  358796:	9203      	str	r2, [sp, #12]
  358798:	61a2      	str	r2, [r4, #24]
  35879a:	427a      	negs	r2, r7
  35879c:	4293      	cmp	r3, r2
  35879e:	dc5e      	bgt.n	35885e <_ZN11MenuManager10_scrollMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x176>
  3587a0:	6863      	ldr	r3, [r4, #4]
  3587a2:	60e2      	str	r2, [r4, #12]
  3587a4:	1bdf      	subs	r7, r3, r7
  3587a6:	6167      	str	r7, [r4, #20]
  3587a8:	4659      	mov	r1, fp
  3587aa:	424b      	negs	r3, r1
  3587ac:	4641      	mov	r1, r8
  3587ae:	194a      	adds	r2, r1, r5
  3587b0:	429a      	cmp	r2, r3
  3587b2:	dc00      	bgt.n	3587b6 <_ZN11MenuManager10_scrollMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xce>
  3587b4:	e09c      	b.n	3588f0 <_ZN11MenuManager10_scrollMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x208>
  3587b6:	9805      	ldr	r0, [sp, #20]
  3587b8:	f726 eaea 	blx	27ed90 <_stack+0x1fed90>
  3587bc:	1c01      	adds	r1, r0, #0
  3587be:	9804      	ldr	r0, [sp, #16]
  3587c0:	f726 ece4 	blx	27f18c <_stack+0x1ff18c>
  3587c4:	f726 e8e6 	blx	27e994 <_stack+0x1fe994>
  3587c8:	f726 eae2 	blx	27ed90 <_stack+0x1fed90>
  3587cc:	21fe      	movs	r1, #254
  3587ce:	1c06      	adds	r6, r0, #0
  3587d0:	0589      	lsls	r1, r1, #22
  3587d2:	9806      	ldr	r0, [sp, #24]
  3587d4:	f726 e866 	blx	27e8a4 <_stack+0x1fe8a4>
  3587d8:	4948      	ldr	r1, [pc, #288]	(3588fc <_ZN11MenuManager10_scrollMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x214>)
  3587da:	f726 ecd8 	blx	27f18c <_stack+0x1ff18c>
  3587de:	1c01      	adds	r1, r0, #0
  3587e0:	1c30      	adds	r0, r6, #0
  3587e2:	f726 ebfc 	blx	27efdc <_stack+0x1fefdc>
  3587e6:	1c07      	adds	r7, r0, #0
  3587e8:	4658      	mov	r0, fp
  3587ea:	f726 ead2 	blx	27ed90 <_stack+0x1fed90>
  3587ee:	9b03      	ldr	r3, [sp, #12]
  3587f0:	1c06      	adds	r6, r0, #0
  3587f2:	18e8      	adds	r0, r5, r3
  3587f4:	f726 eacc 	blx	27ed90 <_stack+0x1fed90>
  3587f8:	1c31      	adds	r1, r6, #0
  3587fa:	4680      	mov	r8, r0
  3587fc:	1c38      	adds	r0, r7, #0
  3587fe:	f726 ebee 	blx	27efdc <_stack+0x1fefdc>
  358802:	1c05      	adds	r5, r0, #0
  358804:	1c29      	adds	r1, r5, #0
  358806:	4640      	mov	r0, r8
  358808:	f726 e8b8 	blx	27e97c <_stack+0x1fe97c>
  35880c:	2800      	cmp	r0, #0
  35880e:	d011      	beq.n	358834 <_ZN11MenuManager10_scrollMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x14c>
  358810:	68a0      	ldr	r0, [r4, #8]
  358812:	f726 eabe 	blx	27ed90 <_stack+0x1fed90>
  358816:	1c01      	adds	r1, r0, #0
  358818:	1c38      	adds	r0, r7, #0
  35881a:	f726 e844 	blx	27e8a4 <_stack+0x1fe8a4>
  35881e:	1c01      	adds	r1, r0, #0
  358820:	1c30      	adds	r0, r6, #0
  358822:	f726 ebdc 	blx	27efdc <_stack+0x1fefdc>
  358826:	f726 e8b6 	blx	27e994 <_stack+0x1fe994>
  35882a:	6120      	str	r0, [r4, #16]
  35882c:	1c28      	adds	r0, r5, #0
  35882e:	f726 e8b2 	blx	27e994 <_stack+0x1fe994>
  358832:	61a0      	str	r0, [r4, #24]
  358834:	f762 fbfc 	bl	2bb030 <_ZN3Map11getInstanceEv>
  358838:	68e3      	ldr	r3, [r4, #12]
  35883a:	4651      	mov	r1, sl
  35883c:	464a      	mov	r2, r9
  35883e:	61c3      	str	r3, [r0, #28]
  358840:	6923      	ldr	r3, [r4, #16]
  358842:	b009      	add	sp, #36
  358844:	6203      	str	r3, [r0, #32]
  358846:	6963      	ldr	r3, [r4, #20]
  358848:	6243      	str	r3, [r0, #36]
  35884a:	69a3      	ldr	r3, [r4, #24]
  35884c:	6283      	str	r3, [r0, #40]
  35884e:	6321      	str	r1, [r4, #48]
  358850:	6362      	str	r2, [r4, #52]
  358852:	bc3c      	pop	{r2, r3, r4, r5}
  358854:	4690      	mov	r8, r2
  358856:	4699      	mov	r9, r3
  358858:	46a2      	mov	sl, r4
  35885a:	46ab      	mov	fp, r5
  35885c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35885e:	9801      	ldr	r0, [sp, #4]
  358860:	f726 ea96 	blx	27ed90 <_stack+0x1fed90>
  358864:	9904      	ldr	r1, [sp, #16]
  358866:	f726 ec92 	blx	27f18c <_stack+0x1ff18c>
  35886a:	f726 e894 	blx	27e994 <_stack+0x1fe994>
  35886e:	f726 ea90 	blx	27ed90 <_stack+0x1fed90>
  358872:	21fe      	movs	r1, #254
  358874:	9001      	str	r0, [sp, #4]
  358876:	0589      	lsls	r1, r1, #22
  358878:	9807      	ldr	r0, [sp, #28]
  35887a:	f726 e814 	blx	27e8a4 <_stack+0x1fe8a4>
  35887e:	4920      	ldr	r1, [pc, #128]	(358900 <_ZN11MenuManager10_scrollMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x218>)
  358880:	f726 ec84 	blx	27f18c <_stack+0x1ff18c>
  358884:	1c01      	adds	r1, r0, #0
  358886:	9801      	ldr	r0, [sp, #4]
  358888:	f726 eba8 	blx	27efdc <_stack+0x1fefdc>
  35888c:	2103      	movs	r1, #3
  35888e:	9001      	str	r0, [sp, #4]
  358890:	1c38      	adds	r0, r7, #0
  358892:	f725 efb4 	blx	27e7fc <_stack+0x1fe7fc>
  358896:	f726 ea7c 	blx	27ed90 <_stack+0x1fed90>
  35889a:	9a02      	ldr	r2, [sp, #8]
  35889c:	1c07      	adds	r7, r0, #0
  35889e:	1990      	adds	r0, r2, r6
  3588a0:	f726 ea76 	blx	27ed90 <_stack+0x1fed90>
  3588a4:	1c39      	adds	r1, r7, #0
  3588a6:	9002      	str	r0, [sp, #8]
  3588a8:	9801      	ldr	r0, [sp, #4]
  3588aa:	f726 eb98 	blx	27efdc <_stack+0x1fefdc>
  3588ae:	1c06      	adds	r6, r0, #0
  3588b0:	1c31      	adds	r1, r6, #0
  3588b2:	9802      	ldr	r0, [sp, #8]
  3588b4:	f726 e862 	blx	27e97c <_stack+0x1fe97c>
  3588b8:	2800      	cmp	r0, #0
  3588ba:	d100      	bne.n	3588be <_ZN11MenuManager10_scrollMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1d6>
  3588bc:	e774      	b.n	3587a8 <_ZN11MenuManager10_scrollMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xc0>
  3588be:	6860      	ldr	r0, [r4, #4]
  3588c0:	f726 ea66 	blx	27ed90 <_stack+0x1fed90>
  3588c4:	1c01      	adds	r1, r0, #0
  3588c6:	9801      	ldr	r0, [sp, #4]
  3588c8:	f725 efec 	blx	27e8a4 <_stack+0x1fe8a4>
  3588cc:	1c01      	adds	r1, r0, #0
  3588ce:	1c38      	adds	r0, r7, #0
  3588d0:	f726 eb84 	blx	27efdc <_stack+0x1fefdc>
  3588d4:	f726 e85e 	blx	27e994 <_stack+0x1fe994>
  3588d8:	60e0      	str	r0, [r4, #12]
  3588da:	1c30      	adds	r0, r6, #0
  3588dc:	f726 e85a 	blx	27e994 <_stack+0x1fe994>
  3588e0:	4659      	mov	r1, fp
  3588e2:	424b      	negs	r3, r1
  3588e4:	4641      	mov	r1, r8
  3588e6:	194a      	adds	r2, r1, r5
  3588e8:	6160      	str	r0, [r4, #20]
  3588ea:	429a      	cmp	r2, r3
  3588ec:	dd00      	ble.n	3588f0 <_ZN11MenuManager10_scrollMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x208>
  3588ee:	e762      	b.n	3587b6 <_ZN11MenuManager10_scrollMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xce>
  3588f0:	6123      	str	r3, [r4, #16]
  3588f2:	68a3      	ldr	r3, [r4, #8]
  3588f4:	465a      	mov	r2, fp
  3588f6:	1a9b      	subs	r3, r3, r2
  3588f8:	61a3      	str	r3, [r4, #24]
  3588fa:	e79b      	b.n	358834 <_ZN11MenuManager10_scrollMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x14c>
  3588fc:	43a00000 	.word	0x43a00000
  358900:	43f00000 	.word	0x43f00000
