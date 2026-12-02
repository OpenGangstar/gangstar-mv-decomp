/* _ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i
 * AnimatorTreeSelector::switchAnimation(int, AnimationManager::Clip*, int, AnimationManager::Clip*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57437
 * Address: 0x00333589  Size: 0x36c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57437
 * Status: analysis listing
 */

00333588 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i>:
  333588:	b5f0      	push	{r4, r5, r6, r7, lr}
  33358a:	465f      	mov	r7, fp
  33358c:	4656      	mov	r6, sl
  33358e:	464d      	mov	r5, r9
  333590:	4644      	mov	r4, r8
  333592:	b4f0      	push	{r4, r5, r6, r7}
  333594:	b089      	sub	sp, #36
  333596:	1c1f      	adds	r7, r3, #0
  333598:	2300      	movs	r3, #0
  33359a:	9e12      	ldr	r6, [sp, #72]
  33359c:	6543      	str	r3, [r0, #84]
  33359e:	1c04      	adds	r4, r0, #0
  3335a0:	6990      	ldr	r0, [r2, #24]
  3335a2:	1c15      	adds	r5, r2, #0
  3335a4:	468b      	mov	fp, r1
  3335a6:	f7fc fbe5 	bl	32fd74 <_ZN16AnimationManager17isBlend2AnimationEi>
  3335aa:	2200      	movs	r2, #0
  3335ac:	9201      	str	r2, [sp, #4]
  3335ae:	2800      	cmp	r0, #0
  3335b0:	d003      	beq.n	3335ba <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x32>
  3335b2:	2301      	movs	r3, #1
  3335b4:	1c2e      	adds	r6, r5, #0
  3335b6:	9301      	str	r3, [sp, #4]
  3335b8:	9213      	str	r2, [sp, #76]
  3335ba:	2e00      	cmp	r6, #0
  3335bc:	d00a      	beq.n	3335d4 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x4c>
  3335be:	69b0      	ldr	r0, [r6, #24]
  3335c0:	f7fc fbe4 	bl	32fd8c <_ZN16AnimationManager17isBlend9AnimationEi>
  3335c4:	2800      	cmp	r0, #0
  3335c6:	d100      	bne.n	3335ca <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x42>
  3335c8:	e0fc      	b.n	3337c4 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x23c>
  3335ca:	2304      	movs	r3, #4
  3335cc:	6563      	str	r3, [r4, #84]
  3335ce:	68b2      	ldr	r2, [r6, #8]
  3335d0:	9206      	str	r2, [sp, #24]
  3335d2:	9207      	str	r2, [sp, #28]
  3335d4:	6a20      	ldr	r0, [r4, #32]
  3335d6:	2800      	cmp	r0, #0
  3335d8:	d003      	beq.n	3335e2 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x5a>
  3335da:	782b      	ldrb	r3, [r5, #0]
  3335dc:	2b00      	cmp	r3, #0
  3335de:	d000      	beq.n	3335e2 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x5a>
  3335e0:	e0fd      	b.n	3337de <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x256>
  3335e2:	2200      	movs	r2, #0
  3335e4:	9200      	str	r2, [sp, #0]
  3335e6:	1c32      	adds	r2, r6, #0
  3335e8:	1e53      	subs	r3, r2, #1
  3335ea:	419a      	sbcs	r2, r3
  3335ec:	4692      	mov	sl, r2
  3335ee:	2a00      	cmp	r2, #0
  3335f0:	d003      	beq.n	3335fa <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x72>
  3335f2:	6a63      	ldr	r3, [r4, #36]
  3335f4:	2b00      	cmp	r3, #0
  3335f6:	d000      	beq.n	3335fa <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x72>
  3335f8:	e0bb      	b.n	333772 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x1ea>
  3335fa:	22fc      	movs	r2, #252
  3335fc:	0592      	lsls	r2, r2, #22
  3335fe:	2300      	movs	r3, #0
  333600:	9302      	str	r3, [sp, #8]
  333602:	4690      	mov	r8, r2
  333604:	9203      	str	r2, [sp, #12]
  333606:	9204      	str	r2, [sp, #16]
  333608:	9205      	str	r2, [sp, #20]
  33360a:	17fb      	asrs	r3, r7, #31
  33360c:	1bdb      	subs	r3, r3, r7
  33360e:	0fdb      	lsrs	r3, r3, #31
  333610:	1c19      	adds	r1, r3, #0
  333612:	1c20      	adds	r0, r4, #0
  333614:	2200      	movs	r2, #0
  333616:	4699      	mov	r9, r3
  333618:	f7ff fe2a 	bl	333270 <_ZN20AnimatorTreeSelector10selectTreeEbb>
  33361c:	6b63      	ldr	r3, [r4, #52]
  33361e:	2b00      	cmp	r3, #0
  333620:	d00b      	beq.n	33363a <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0xb2>
  333622:	9a01      	ldr	r2, [sp, #4]
  333624:	2a00      	cmp	r2, #0
  333626:	d100      	bne.n	33362a <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0xa2>
  333628:	e09b      	b.n	333762 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x1da>
  33362a:	6b5b      	ldr	r3, [r3, #52]
  33362c:	2200      	movs	r2, #0
  33362e:	601a      	str	r2, [r3, #0]
  333630:	6b63      	ldr	r3, [r4, #52]
  333632:	22fe      	movs	r2, #254
  333634:	0592      	lsls	r2, r2, #22
  333636:	6b5b      	ldr	r3, [r3, #52]
  333638:	605a      	str	r2, [r3, #4]
  33363a:	2301      	movs	r3, #1
  33363c:	706b      	strb	r3, [r5, #1]
  33363e:	6a20      	ldr	r0, [r4, #32]
  333640:	6803      	ldr	r3, [r0, #0]
  333642:	6c5b      	ldr	r3, [r3, #68]
  333644:	4798      	blx	r3
  333646:	6803      	ldr	r3, [r0, #0]
  333648:	68a9      	ldr	r1, [r5, #8]
  33364a:	691b      	ldr	r3, [r3, #16]
  33364c:	4798      	blx	r3
  33364e:	6a20      	ldr	r0, [r4, #32]
  333650:	6803      	ldr	r3, [r0, #0]
  333652:	6c5b      	ldr	r3, [r3, #68]
  333654:	4798      	blx	r3
  333656:	6803      	ldr	r3, [r0, #0]
  333658:	7829      	ldrb	r1, [r5, #0]
  33365a:	6c1b      	ldr	r3, [r3, #64]
  33365c:	4798      	blx	r3
  33365e:	6a20      	ldr	r0, [r4, #32]
  333660:	6803      	ldr	r3, [r0, #0]
  333662:	6c5b      	ldr	r3, [r3, #68]
  333664:	4798      	blx	r3
  333666:	6803      	ldr	r3, [r0, #0]
  333668:	6929      	ldr	r1, [r5, #16]
  33366a:	6c9b      	ldr	r3, [r3, #72]
  33366c:	4798      	blx	r3
  33366e:	9b00      	ldr	r3, [sp, #0]
  333670:	2b00      	cmp	r3, #0
  333672:	d065      	beq.n	333740 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x1b8>
  333674:	6a20      	ldr	r0, [r4, #32]
  333676:	6803      	ldr	r3, [r0, #0]
  333678:	6c5b      	ldr	r3, [r3, #68]
  33367a:	4798      	blx	r3
  33367c:	6803      	ldr	r3, [r0, #0]
  33367e:	9900      	ldr	r1, [sp, #0]
  333680:	68db      	ldr	r3, [r3, #12]
  333682:	4798      	blx	r3
  333684:	6a20      	ldr	r0, [r4, #32]
  333686:	2300      	movs	r3, #0
  333688:	4659      	mov	r1, fp
  33368a:	3058      	adds	r0, #88
  33368c:	9a13      	ldr	r2, [sp, #76]
  33368e:	f7a8 fc8d 	bl	2dbfac <_ZN29CustomSceneNodeAnimatorFilter9setFilterEiib>
  333692:	4653      	mov	r3, sl
  333694:	2b00      	cmp	r3, #0
  333696:	d044      	beq.n	333722 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x19a>
  333698:	68b3      	ldr	r3, [r6, #8]
  33369a:	2b00      	cmp	r3, #0
  33369c:	db41      	blt.n	333722 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x19a>
  33369e:	2301      	movs	r3, #1
  3336a0:	7073      	strb	r3, [r6, #1]
  3336a2:	6a60      	ldr	r0, [r4, #36]
  3336a4:	6803      	ldr	r3, [r0, #0]
  3336a6:	6c5b      	ldr	r3, [r3, #68]
  3336a8:	4798      	blx	r3
  3336aa:	6803      	ldr	r3, [r0, #0]
  3336ac:	68b1      	ldr	r1, [r6, #8]
  3336ae:	691b      	ldr	r3, [r3, #16]
  3336b0:	4798      	blx	r3
  3336b2:	6a60      	ldr	r0, [r4, #36]
  3336b4:	6803      	ldr	r3, [r0, #0]
  3336b6:	6c5b      	ldr	r3, [r3, #68]
  3336b8:	4798      	blx	r3
  3336ba:	6803      	ldr	r3, [r0, #0]
  3336bc:	7831      	ldrb	r1, [r6, #0]
  3336be:	6c1b      	ldr	r3, [r3, #64]
  3336c0:	4798      	blx	r3
  3336c2:	6a60      	ldr	r0, [r4, #36]
  3336c4:	6803      	ldr	r3, [r0, #0]
  3336c6:	6c5b      	ldr	r3, [r3, #68]
  3336c8:	4798      	blx	r3
  3336ca:	6803      	ldr	r3, [r0, #0]
  3336cc:	6931      	ldr	r1, [r6, #16]
  3336ce:	6c9b      	ldr	r3, [r3, #72]
  3336d0:	4798      	blx	r3
  3336d2:	6d63      	ldr	r3, [r4, #84]
  3336d4:	2b04      	cmp	r3, #4
  3336d6:	d100      	bne.n	3336da <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x152>
  3336d8:	e0da      	b.n	333890 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x308>
  3336da:	9a02      	ldr	r2, [sp, #8]
  3336dc:	2a00      	cmp	r2, #0
  3336de:	d100      	bne.n	3336e2 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x15a>
  3336e0:	e08f      	b.n	333802 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x27a>
  3336e2:	6a60      	ldr	r0, [r4, #36]
  3336e4:	6803      	ldr	r3, [r0, #0]
  3336e6:	6c5b      	ldr	r3, [r3, #68]
  3336e8:	4798      	blx	r3
  3336ea:	6803      	ldr	r3, [r0, #0]
  3336ec:	9902      	ldr	r1, [sp, #8]
  3336ee:	68db      	ldr	r3, [r3, #12]
  3336f0:	4798      	blx	r3
  3336f2:	6d63      	ldr	r3, [r4, #84]
  3336f4:	2b04      	cmp	r3, #4
  3336f6:	d100      	bne.n	3336fa <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x172>
  3336f8:	e0db      	b.n	3338b2 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x32a>
  3336fa:	6a60      	ldr	r0, [r4, #36]
  3336fc:	4659      	mov	r1, fp
  3336fe:	9a13      	ldr	r2, [sp, #76]
  333700:	3058      	adds	r0, #88
  333702:	2301      	movs	r3, #1
  333704:	f7a8 fc52 	bl	2dbfac <_ZN29CustomSceneNodeAnimatorFilter9setFilterEiib>
  333708:	6ba0      	ldr	r0, [r4, #56]
  33370a:	2800      	cmp	r0, #0
  33370c:	d005      	beq.n	33371a <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x192>
  33370e:	3070      	adds	r0, #112
  333710:	4659      	mov	r1, fp
  333712:	9a13      	ldr	r2, [sp, #76]
  333714:	2301      	movs	r3, #1
  333716:	f7a8 fc49 	bl	2dbfac <_ZN29CustomSceneNodeAnimatorFilter9setFilterEiib>
  33371a:	6d63      	ldr	r3, [r4, #84]
  33371c:	2b04      	cmp	r3, #4
  33371e:	d100      	bne.n	333722 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x19a>
  333720:	e0a0      	b.n	333864 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x2dc>
  333722:	464b      	mov	r3, r9
  333724:	2b00      	cmp	r3, #0
  333726:	d004      	beq.n	333732 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x1aa>
  333728:	6ca0      	ldr	r0, [r4, #72]
  33372a:	f7a8 fc71 	bl	2dc010 <_ZN31CustomSceneNodeAnimatorSnapShot12CaptureFrameEv>
  33372e:	64e7      	str	r7, [r4, #76]
  333730:	6527      	str	r7, [r4, #80]
  333732:	b009      	add	sp, #36
  333734:	bc3c      	pop	{r2, r3, r4, r5}
  333736:	4690      	mov	r8, r2
  333738:	4699      	mov	r9, r3
  33373a:	46a2      	mov	sl, r4
  33373c:	46ab      	mov	fp, r5
  33373e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  333740:	6a20      	ldr	r0, [r4, #32]
  333742:	6803      	ldr	r3, [r0, #0]
  333744:	6c5b      	ldr	r3, [r3, #68]
  333746:	4798      	blx	r3
  333748:	6803      	ldr	r3, [r0, #0]
  33374a:	1c05      	adds	r5, r0, #0
  33374c:	6a20      	ldr	r0, [r4, #32]
  33374e:	68db      	ldr	r3, [r3, #12]
  333750:	9300      	str	r3, [sp, #0]
  333752:	6803      	ldr	r3, [r0, #0]
  333754:	6c5b      	ldr	r3, [r3, #68]
  333756:	4798      	blx	r3
  333758:	9a00      	ldr	r2, [sp, #0]
  33375a:	6901      	ldr	r1, [r0, #16]
  33375c:	1c28      	adds	r0, r5, #0
  33375e:	4790      	blx	r2
  333760:	e790      	b.n	333684 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0xfc>
  333762:	6b5a      	ldr	r2, [r3, #52]
  333764:	23fc      	movs	r3, #252
  333766:	059b      	lsls	r3, r3, #22
  333768:	6013      	str	r3, [r2, #0]
  33376a:	6b62      	ldr	r2, [r4, #52]
  33376c:	6b52      	ldr	r2, [r2, #52]
  33376e:	6053      	str	r3, [r2, #4]
  333770:	e763      	b.n	33363a <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0xb2>
  333772:	6968      	ldr	r0, [r5, #20]
  333774:	6971      	ldr	r1, [r6, #20]
  333776:	f7fc fad3 	bl	32fd20 <_ZN16AnimationManager16isSynchronizableEii>
  33377a:	2800      	cmp	r0, #0
  33377c:	d050      	beq.n	333820 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x298>
  33377e:	6a20      	ldr	r0, [r4, #32]
  333780:	6803      	ldr	r3, [r0, #0]
  333782:	6c5b      	ldr	r3, [r3, #68]
  333784:	4798      	blx	r3
  333786:	6803      	ldr	r3, [r0, #0]
  333788:	6adb      	ldr	r3, [r3, #44]
  33378a:	4798      	blx	r3
  33378c:	4681      	mov	r9, r0
  33378e:	6a20      	ldr	r0, [r4, #32]
  333790:	6803      	ldr	r3, [r0, #0]
  333792:	6c5b      	ldr	r3, [r3, #68]
  333794:	4798      	blx	r3
  333796:	6840      	ldr	r0, [r0, #4]
  333798:	4680      	mov	r8, r0
  33379a:	6a60      	ldr	r0, [r4, #36]
  33379c:	6803      	ldr	r3, [r0, #0]
  33379e:	6c5b      	ldr	r3, [r3, #68]
  3337a0:	4798      	blx	r3
  3337a2:	6803      	ldr	r3, [r0, #0]
  3337a4:	6adb      	ldr	r3, [r3, #44]
  3337a6:	4798      	blx	r3
  3337a8:	464b      	mov	r3, r9
  3337aa:	4440      	add	r0, r8
  3337ac:	1ac3      	subs	r3, r0, r3
  3337ae:	9302      	str	r3, [sp, #8]
  3337b0:	6d63      	ldr	r3, [r4, #84]
  3337b2:	2b04      	cmp	r3, #4
  3337b4:	d049      	beq.n	33384a <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x2c2>
  3337b6:	23fc      	movs	r3, #252
  3337b8:	059b      	lsls	r3, r3, #22
  3337ba:	4698      	mov	r8, r3
  3337bc:	9303      	str	r3, [sp, #12]
  3337be:	9304      	str	r3, [sp, #16]
  3337c0:	9305      	str	r3, [sp, #20]
  3337c2:	e722      	b.n	33360a <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x82>
  3337c4:	69b0      	ldr	r0, [r6, #24]
  3337c6:	f7fc fad5 	bl	32fd74 <_ZN16AnimationManager17isBlend2AnimationEi>
  3337ca:	2800      	cmp	r0, #0
  3337cc:	d000      	beq.n	3337d0 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x248>
  3337ce:	e6fc      	b.n	3335ca <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x42>
  3337d0:	68b3      	ldr	r3, [r6, #8]
  3337d2:	2b00      	cmp	r3, #0
  3337d4:	da00      	bge.n	3337d8 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x250>
  3337d6:	e6fd      	b.n	3335d4 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x4c>
  3337d8:	2302      	movs	r3, #2
  3337da:	6563      	str	r3, [r4, #84]
  3337dc:	e6fa      	b.n	3335d4 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x4c>
  3337de:	68ab      	ldr	r3, [r5, #8]
  3337e0:	4698      	mov	r8, r3
  3337e2:	6803      	ldr	r3, [r0, #0]
  3337e4:	6c5b      	ldr	r3, [r3, #68]
  3337e6:	4798      	blx	r3
  3337e8:	6803      	ldr	r3, [r0, #0]
  3337ea:	6b9b      	ldr	r3, [r3, #56]
  3337ec:	4798      	blx	r3
  3337ee:	4580      	cmp	r8, r0
  3337f0:	d000      	beq.n	3337f4 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x26c>
  3337f2:	e6f6      	b.n	3335e2 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x5a>
  3337f4:	6a20      	ldr	r0, [r4, #32]
  3337f6:	6803      	ldr	r3, [r0, #0]
  3337f8:	6c5b      	ldr	r3, [r3, #68]
  3337fa:	4798      	blx	r3
  3337fc:	6840      	ldr	r0, [r0, #4]
  3337fe:	9000      	str	r0, [sp, #0]
  333800:	e6f1      	b.n	3335e6 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x5e>
  333802:	6a60      	ldr	r0, [r4, #36]
  333804:	6803      	ldr	r3, [r0, #0]
  333806:	6c5b      	ldr	r3, [r3, #68]
  333808:	4798      	blx	r3
  33380a:	6803      	ldr	r3, [r0, #0]
  33380c:	1c05      	adds	r5, r0, #0
  33380e:	6a60      	ldr	r0, [r4, #36]
  333810:	68de      	ldr	r6, [r3, #12]
  333812:	6803      	ldr	r3, [r0, #0]
  333814:	6c5b      	ldr	r3, [r3, #68]
  333816:	4798      	blx	r3
  333818:	6901      	ldr	r1, [r0, #16]
  33381a:	1c28      	adds	r0, r5, #0
  33381c:	47b0      	blx	r6
  33381e:	e76c      	b.n	3336fa <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x172>
  333820:	68b3      	ldr	r3, [r6, #8]
  333822:	6a60      	ldr	r0, [r4, #36]
  333824:	4698      	mov	r8, r3
  333826:	6803      	ldr	r3, [r0, #0]
  333828:	6c5b      	ldr	r3, [r3, #68]
  33382a:	4798      	blx	r3
  33382c:	6803      	ldr	r3, [r0, #0]
  33382e:	6b9b      	ldr	r3, [r3, #56]
  333830:	4798      	blx	r3
  333832:	4580      	cmp	r8, r0
  333834:	d000      	beq.n	333838 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x2b0>
  333836:	e6e0      	b.n	3335fa <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x72>
  333838:	6a60      	ldr	r0, [r4, #36]
  33383a:	6803      	ldr	r3, [r0, #0]
  33383c:	6c5b      	ldr	r3, [r3, #68]
  33383e:	4798      	blx	r3
  333840:	6d63      	ldr	r3, [r4, #84]
  333842:	6840      	ldr	r0, [r0, #4]
  333844:	9002      	str	r0, [sp, #8]
  333846:	2b04      	cmp	r3, #4
  333848:	d1b5      	bne.n	3337b6 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x22e>
  33384a:	6ba3      	ldr	r3, [r4, #56]
  33384c:	6b5b      	ldr	r3, [r3, #52]
  33384e:	681a      	ldr	r2, [r3, #0]
  333850:	9205      	str	r2, [sp, #20]
  333852:	685b      	ldr	r3, [r3, #4]
  333854:	9304      	str	r3, [sp, #16]
  333856:	6be3      	ldr	r3, [r4, #60]
  333858:	6b5b      	ldr	r3, [r3, #52]
  33385a:	681a      	ldr	r2, [r3, #0]
  33385c:	9203      	str	r2, [sp, #12]
  33385e:	685b      	ldr	r3, [r3, #4]
  333860:	4698      	mov	r8, r3
  333862:	e6d2      	b.n	33360a <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x82>
  333864:	6aa0      	ldr	r0, [r4, #40]
  333866:	4659      	mov	r1, fp
  333868:	9a13      	ldr	r2, [sp, #76]
  33386a:	3058      	adds	r0, #88
  33386c:	2301      	movs	r3, #1
  33386e:	f7a8 fb9d 	bl	2dbfac <_ZN29CustomSceneNodeAnimatorFilter9setFilterEiib>
  333872:	6ae0      	ldr	r0, [r4, #44]
  333874:	4659      	mov	r1, fp
  333876:	9a13      	ldr	r2, [sp, #76]
  333878:	3058      	adds	r0, #88
  33387a:	2301      	movs	r3, #1
  33387c:	f7a8 fb96 	bl	2dbfac <_ZN29CustomSceneNodeAnimatorFilter9setFilterEiib>
  333880:	6be0      	ldr	r0, [r4, #60]
  333882:	4659      	mov	r1, fp
  333884:	9a13      	ldr	r2, [sp, #76]
  333886:	3070      	adds	r0, #112
  333888:	2301      	movs	r3, #1
  33388a:	f7a8 fb8f 	bl	2dbfac <_ZN29CustomSceneNodeAnimatorFilter9setFilterEiib>
  33388e:	e748      	b.n	333722 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x19a>
  333890:	6aa0      	ldr	r0, [r4, #40]
  333892:	6803      	ldr	r3, [r0, #0]
  333894:	6c5b      	ldr	r3, [r3, #68]
  333896:	4798      	blx	r3
  333898:	6803      	ldr	r3, [r0, #0]
  33389a:	9906      	ldr	r1, [sp, #24]
  33389c:	691b      	ldr	r3, [r3, #16]
  33389e:	4798      	blx	r3
  3338a0:	6ae0      	ldr	r0, [r4, #44]
  3338a2:	6803      	ldr	r3, [r0, #0]
  3338a4:	6c5b      	ldr	r3, [r3, #68]
  3338a6:	4798      	blx	r3
  3338a8:	6803      	ldr	r3, [r0, #0]
  3338aa:	9907      	ldr	r1, [sp, #28]
  3338ac:	691b      	ldr	r3, [r3, #16]
  3338ae:	4798      	blx	r3
  3338b0:	e713      	b.n	3336da <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x152>
  3338b2:	6aa0      	ldr	r0, [r4, #40]
  3338b4:	6803      	ldr	r3, [r0, #0]
  3338b6:	6c5b      	ldr	r3, [r3, #68]
  3338b8:	4798      	blx	r3
  3338ba:	6803      	ldr	r3, [r0, #0]
  3338bc:	9902      	ldr	r1, [sp, #8]
  3338be:	68db      	ldr	r3, [r3, #12]
  3338c0:	4798      	blx	r3
  3338c2:	6ae0      	ldr	r0, [r4, #44]
  3338c4:	6803      	ldr	r3, [r0, #0]
  3338c6:	6c5b      	ldr	r3, [r3, #68]
  3338c8:	4798      	blx	r3
  3338ca:	6803      	ldr	r3, [r0, #0]
  3338cc:	9902      	ldr	r1, [sp, #8]
  3338ce:	68db      	ldr	r3, [r3, #12]
  3338d0:	4798      	blx	r3
  3338d2:	6ba3      	ldr	r3, [r4, #56]
  3338d4:	9a05      	ldr	r2, [sp, #20]
  3338d6:	6b5b      	ldr	r3, [r3, #52]
  3338d8:	601a      	str	r2, [r3, #0]
  3338da:	6ba3      	ldr	r3, [r4, #56]
  3338dc:	9a04      	ldr	r2, [sp, #16]
  3338de:	6b5b      	ldr	r3, [r3, #52]
  3338e0:	605a      	str	r2, [r3, #4]
  3338e2:	6be3      	ldr	r3, [r4, #60]
  3338e4:	9a03      	ldr	r2, [sp, #12]
  3338e6:	6b5b      	ldr	r3, [r3, #52]
  3338e8:	601a      	str	r2, [r3, #0]
  3338ea:	6be3      	ldr	r3, [r4, #60]
  3338ec:	4642      	mov	r2, r8
  3338ee:	6b5b      	ldr	r3, [r3, #52]
  3338f0:	605a      	str	r2, [r3, #4]
  3338f2:	e702      	b.n	3336fa <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i+0x172>
