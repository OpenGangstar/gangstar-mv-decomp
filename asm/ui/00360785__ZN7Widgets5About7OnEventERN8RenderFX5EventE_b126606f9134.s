/* _ZN7Widgets5About7OnEventERN8RenderFX5EventE
 * Widgets::About::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63799
 * Address: 0x00360785  Size: 0x214
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63799
 * Status: analysis listing
 */

00360784 <_ZN7Widgets5About7OnEventERN8RenderFX5EventE>:
  360784:	b5f0      	push	{r4, r5, r6, r7, lr}
  360786:	4657      	mov	r7, sl
  360788:	4646      	mov	r6, r8
  36078a:	b4c0      	push	{r6, r7}
  36078c:	4e7b      	ldr	r6, [pc, #492]	(36097c <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x1f8>)
  36078e:	1c04      	adds	r4, r0, #0
  360790:	1c0d      	adds	r5, r1, #0
  360792:	6848      	ldr	r0, [r1, #4]
  360794:	497a      	ldr	r1, [pc, #488]	(360980 <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x1fc>)
  360796:	447e      	add	r6, pc
  360798:	b085      	sub	sp, #20
  36079a:	1871      	adds	r1, r6, r1
  36079c:	f71e e85e 	blx	27e85c <_stack+0x1fe85c>
  3607a0:	2800      	cmp	r0, #0
  3607a2:	d10d      	bne.n	3607c0 <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x3c>
  3607a4:	4b77      	ldr	r3, [pc, #476]	(360984 <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x200>)
  3607a6:	2201      	movs	r2, #1
  3607a8:	58f3      	ldr	r3, [r6, r3]
  3607aa:	701a      	strb	r2, [r3, #0]
  3607ac:	68ab      	ldr	r3, [r5, #8]
  3607ae:	2b05      	cmp	r3, #5
  3607b0:	d02f      	beq.n	360812 <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x8e>
  3607b2:	2b06      	cmp	r3, #6
  3607b4:	d009      	beq.n	3607ca <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x46>
  3607b6:	2b01      	cmp	r3, #1
  3607b8:	d010      	beq.n	3607dc <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x58>
  3607ba:	2201      	movs	r2, #1
  3607bc:	2324      	movs	r3, #36
  3607be:	54ea      	strb	r2, [r5, r3]
  3607c0:	b005      	add	sp, #20
  3607c2:	bc0c      	pop	{r2, r3}
  3607c4:	4690      	mov	r8, r2
  3607c6:	469a      	mov	sl, r3
  3607c8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3607ca:	2394      	movs	r3, #148
  3607cc:	5ce2      	ldrb	r2, [r4, r3]
  3607ce:	2a00      	cmp	r2, #0
  3607d0:	d07a      	beq.n	3608c8 <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x144>
  3607d2:	54e0      	strb	r0, [r4, r3]
  3607d4:	f7f5 fb82 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3607d8:	f7f5 fcb4 	bl	356144 <_ZN11MenuManager10clearFocusEv>
  3607dc:	6ae0      	ldr	r0, [r4, #44]
  3607de:	2398      	movs	r3, #152
  3607e0:	6802      	ldr	r2, [r0, #0]
  3607e2:	58d3      	ldr	r3, [r2, r3]
  3607e4:	4798      	blx	r3
  3607e6:	2800      	cmp	r0, #0
  3607e8:	d167      	bne.n	3608ba <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x136>
  3607ea:	2301      	movs	r3, #1
  3607ec:	425b      	negs	r3, r3
  3607ee:	61a3      	str	r3, [r4, #24]
  3607f0:	68a8      	ldr	r0, [r5, #8]
  3607f2:	6aa1      	ldr	r1, [r4, #40]
  3607f4:	3806      	subs	r0, #6
  3607f6:	1e43      	subs	r3, r0, #1
  3607f8:	4198      	sbcs	r0, r3
  3607fa:	6963      	ldr	r3, [r4, #20]
  3607fc:	18c0      	adds	r0, r0, r3
  3607fe:	6a63      	ldr	r3, [r4, #36]
  360800:	1ac9      	subs	r1, r1, r3
  360802:	f71e ea96 	blx	27ed30 <_stack+0x1fed30>
  360806:	4b60      	ldr	r3, [pc, #384]	(360988 <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x204>)
  360808:	2201      	movs	r2, #1
  36080a:	6161      	str	r1, [r4, #20]
  36080c:	58f3      	ldr	r3, [r6, r3]
  36080e:	701a      	strb	r2, [r3, #0]
  360810:	e7d3      	b.n	3607ba <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x36>
  360812:	2394      	movs	r3, #148
  360814:	54e2      	strb	r2, [r4, r3]
  360816:	6828      	ldr	r0, [r5, #0]
  360818:	f017 ffd8 	bl	3787cc <_ZN7gameswf9character16get_world_matrixEv>
  36081c:	6943      	ldr	r3, [r0, #20]
  36081e:	6906      	ldr	r6, [r0, #16]
  360820:	68c1      	ldr	r1, [r0, #12]
  360822:	4698      	mov	r8, r3
  360824:	692b      	ldr	r3, [r5, #16]
  360826:	68e8      	ldr	r0, [r5, #12]
  360828:	469a      	mov	sl, r3
  36082a:	f71e ecb0 	blx	27f18c <_stack+0x1ff18c>
  36082e:	1c31      	adds	r1, r6, #0
  360830:	1c07      	adds	r7, r0, #0
  360832:	4650      	mov	r0, sl
  360834:	f71e ecaa 	blx	27f18c <_stack+0x1ff18c>
  360838:	1c01      	adds	r1, r0, #0
  36083a:	1c38      	adds	r0, r7, #0
  36083c:	f71e ebce 	blx	27efdc <_stack+0x1fefdc>
  360840:	1c01      	adds	r1, r0, #0
  360842:	4640      	mov	r0, r8
  360844:	f71e ebca 	blx	27efdc <_stack+0x1fefdc>
  360848:	1c06      	adds	r6, r0, #0
  36084a:	69a0      	ldr	r0, [r4, #24]
  36084c:	1c43      	adds	r3, r0, #1
  36084e:	d075      	beq.n	36093c <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x1b8>
  360850:	69e3      	ldr	r3, [r4, #28]
  360852:	4698      	mov	r8, r3
  360854:	6963      	ldr	r3, [r4, #20]
  360856:	469a      	mov	sl, r3
  360858:	f71e ea9a 	blx	27ed90 <_stack+0x1fed90>
  36085c:	494b      	ldr	r1, [pc, #300]	(36098c <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x208>)
  36085e:	1c07      	adds	r7, r0, #0
  360860:	1c30      	adds	r0, r6, #0
  360862:	f71e ec28 	blx	27f0b4 <_stack+0x1ff0b4>
  360866:	1c01      	adds	r1, r0, #0
  360868:	1c38      	adds	r0, r7, #0
  36086a:	f71e ebb8 	blx	27efdc <_stack+0x1fefdc>
  36086e:	f71e e892 	blx	27e994 <_stack+0x1fe994>
  360872:	2114      	movs	r1, #20
  360874:	1c06      	adds	r6, r0, #0
  360876:	f71d efc2 	blx	27e7fc <_stack+0x1fe7fc>
  36087a:	0ff3      	lsrs	r3, r6, #31
  36087c:	1ac0      	subs	r0, r0, r3
  36087e:	6aa7      	ldr	r7, [r4, #40]
  360880:	6a63      	ldr	r3, [r4, #36]
  360882:	4440      	add	r0, r8
  360884:	1aff      	subs	r7, r7, r3
  360886:	1c39      	adds	r1, r7, #0
  360888:	f71e ea52 	blx	27ed30 <_stack+0x1fed30>
  36088c:	458a      	cmp	sl, r1
  36088e:	d006      	beq.n	36089e <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x11a>
  360890:	6161      	str	r1, [r4, #20]
  360892:	2900      	cmp	r1, #0
  360894:	db4f      	blt.n	360936 <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x1b2>
  360896:	6823      	ldr	r3, [r4, #0]
  360898:	1c20      	adds	r0, r4, #0
  36089a:	699b      	ldr	r3, [r3, #24]
  36089c:	4798      	blx	r3
  36089e:	2e00      	cmp	r6, #0
  3608a0:	db3e      	blt.n	360920 <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x19c>
  3608a2:	1c30      	adds	r0, r6, #0
  3608a4:	2114      	movs	r1, #20
  3608a6:	f71e ea44 	blx	27ed30 <_stack+0x1fed30>
  3608aa:	1c0a      	adds	r2, r1, #0
  3608ac:	6221      	str	r1, [r4, #32]
  3608ae:	68a0      	ldr	r0, [r4, #8]
  3608b0:	6ae1      	ldr	r1, [r4, #44]
  3608b2:	2300      	movs	r3, #0
  3608b4:	f050 f8aa 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  3608b8:	e77f      	b.n	3607ba <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x36>
  3608ba:	68a0      	ldr	r0, [r4, #8]
  3608bc:	6ae1      	ldr	r1, [r4, #44]
  3608be:	6a22      	ldr	r2, [r4, #32]
  3608c0:	2301      	movs	r3, #1
  3608c2:	f050 f8a3 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  3608c6:	e790      	b.n	3607ea <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x66>
  3608c8:	6828      	ldr	r0, [r5, #0]
  3608ca:	2396      	movs	r3, #150
  3608cc:	005b      	lsls	r3, r3, #1
  3608ce:	6802      	ldr	r2, [r0, #0]
  3608d0:	466f      	mov	r7, sp
  3608d2:	4669      	mov	r1, sp
  3608d4:	58d3      	ldr	r3, [r2, r3]
  3608d6:	4798      	blx	r3
  3608d8:	68b9      	ldr	r1, [r7, #8]
  3608da:	68f8      	ldr	r0, [r7, #12]
  3608dc:	f71d efe2 	blx	27e8a4 <_stack+0x1fe8a4>
  3608e0:	1c01      	adds	r1, r0, #0
  3608e2:	6928      	ldr	r0, [r5, #16]
  3608e4:	f71e ebe6 	blx	27f0b4 <_stack+0x1ff0b4>
  3608e8:	4929      	ldr	r1, [pc, #164]	(360990 <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x20c>)
  3608ea:	f71e ec50 	blx	27f18c <_stack+0x1ff18c>
  3608ee:	f71e e852 	blx	27e994 <_stack+0x1fe994>
  3608f2:	1c07      	adds	r7, r0, #0
  3608f4:	1c3b      	adds	r3, r7, #0
  3608f6:	330c      	adds	r3, #12
  3608f8:	009b      	lsls	r3, r3, #2
  3608fa:	3718      	adds	r7, #24
  3608fc:	5919      	ldr	r1, [r3, r4]
  3608fe:	68a0      	ldr	r0, [r4, #8]
  360900:	00bf      	lsls	r7, r7, #2
  360902:	f050 f869 	bl	3b09d8 <_ZN8RenderFX7GetTextEPN7gameswf9characterE>
  360906:	593b      	ldr	r3, [r7, r4]
  360908:	2b00      	cmp	r3, #0
  36090a:	d100      	bne.n	36090e <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x18a>
  36090c:	e762      	b.n	3607d4 <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x50>
  36090e:	68e0      	ldr	r0, [r4, #12]
  360910:	2290      	movs	r2, #144
  360912:	50a3      	str	r3, [r4, r2]
  360914:	6803      	ldr	r3, [r0, #0]
  360916:	1c21      	adds	r1, r4, #0
  360918:	2201      	movs	r2, #1
  36091a:	6bdb      	ldr	r3, [r3, #60]
  36091c:	4798      	blx	r3
  36091e:	e759      	b.n	3607d4 <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x50>
  360920:	1c30      	adds	r0, r6, #0
  360922:	2114      	movs	r1, #20
  360924:	f71e ea04 	blx	27ed30 <_stack+0x1fed30>
  360928:	17cb      	asrs	r3, r1, #31
  36092a:	18c9      	adds	r1, r1, r3
  36092c:	4059      	eors	r1, r3
  36092e:	2213      	movs	r2, #19
  360930:	1a52      	subs	r2, r2, r1
  360932:	6222      	str	r2, [r4, #32]
  360934:	e7bb      	b.n	3608ae <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x12a>
  360936:	1879      	adds	r1, r7, r1
  360938:	6161      	str	r1, [r4, #20]
  36093a:	e7ac      	b.n	360896 <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x112>
  36093c:	6ae0      	ldr	r0, [r4, #44]
  36093e:	239c      	movs	r3, #156
  360940:	005b      	lsls	r3, r3, #1
  360942:	6802      	ldr	r2, [r0, #0]
  360944:	58d3      	ldr	r3, [r2, r3]
  360946:	4798      	blx	r3
  360948:	4912      	ldr	r1, [pc, #72]	(360994 <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0x210>)
  36094a:	1c07      	adds	r7, r0, #0
  36094c:	1c30      	adds	r0, r6, #0
  36094e:	f71e ebb2 	blx	27f0b4 <_stack+0x1ff0b4>
  360952:	4680      	mov	r8, r0
  360954:	1c38      	adds	r0, r7, #0
  360956:	f71e ea1c 	blx	27ed90 <_stack+0x1fed90>
  36095a:	1c01      	adds	r1, r0, #0
  36095c:	4640      	mov	r0, r8
  36095e:	f71e eb3e 	blx	27efdc <_stack+0x1fefdc>
  360962:	f71e e818 	blx	27e994 <_stack+0x1fe994>
  360966:	6963      	ldr	r3, [r4, #20]
  360968:	61a0      	str	r0, [r4, #24]
  36096a:	469a      	mov	sl, r3
  36096c:	2301      	movs	r3, #1
  36096e:	425b      	negs	r3, r3
  360970:	4698      	mov	r8, r3
  360972:	44d0      	add	r8, sl
  360974:	4643      	mov	r3, r8
  360976:	61e3      	str	r3, [r4, #28]
  360978:	e76e      	b.n	360858 <_ZN7Widgets5About7OnEventERN8RenderFX5EventE+0xd4>
  36097a:	46c0      	nop			(mov r8, r8)
  36097c:	003133ee 	.word	0x003133ee
  360980:	fff507f4 	.word	0xfff507f4
  360984:	00000b5c 	.word	0x00000b5c
  360988:	00000610 	.word	0x00000610
  36098c:	c1a00000 	.word	0xc1a00000
  360990:	41300000 	.word	0x41300000
  360994:	41a00000 	.word	0x41a00000
