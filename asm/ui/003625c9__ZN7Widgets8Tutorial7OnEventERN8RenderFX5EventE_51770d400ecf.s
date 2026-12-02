/* _ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE
 * Widgets::Tutorial::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64002
 * Address: 0x003625c9  Size: 0x254
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64002
 * Status: analysis listing
 */

003625c8 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE>:
  3625c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3625ca:	4657      	mov	r7, sl
  3625cc:	464e      	mov	r6, r9
  3625ce:	4645      	mov	r5, r8
  3625d0:	b4e0      	push	{r5, r6, r7}
  3625d2:	4c87      	ldr	r4, [pc, #540]	(3627f0 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x228>)
  3625d4:	4f87      	ldr	r7, [pc, #540]	(3627f4 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x22c>)
  3625d6:	b092      	sub	sp, #72
  3625d8:	447c      	add	r4, pc
  3625da:	59e3      	ldr	r3, [r4, r7]
  3625dc:	1c06      	adds	r6, r0, #0
  3625de:	1c0d      	adds	r5, r1, #0
  3625e0:	681b      	ldr	r3, [r3, #0]
  3625e2:	9311      	str	r3, [sp, #68]
  3625e4:	688b      	ldr	r3, [r1, #8]
  3625e6:	2b04      	cmp	r3, #4
  3625e8:	d100      	bne.n	3625ec <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x24>
  3625ea:	e0ba      	b.n	362762 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x19a>
  3625ec:	2b04      	cmp	r3, #4
  3625ee:	dc0e      	bgt.n	36260e <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x46>
  3625f0:	2b01      	cmp	r3, #1
  3625f2:	d100      	bne.n	3625f6 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x2e>
  3625f4:	e0c2      	b.n	36277c <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x1b4>
  3625f6:	59e3      	ldr	r3, [r4, r7]
  3625f8:	9a11      	ldr	r2, [sp, #68]
  3625fa:	681b      	ldr	r3, [r3, #0]
  3625fc:	429a      	cmp	r2, r3
  3625fe:	d000      	beq.n	362602 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x3a>
  362600:	e0f4      	b.n	3627ec <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x224>
  362602:	b012      	add	sp, #72
  362604:	bc1c      	pop	{r2, r3, r4}
  362606:	4690      	mov	r8, r2
  362608:	4699      	mov	r9, r3
  36260a:	46a2      	mov	sl, r4
  36260c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36260e:	2b05      	cmp	r3, #5
  362610:	d015      	beq.n	36263e <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x76>
  362612:	2b06      	cmp	r3, #6
  362614:	d1ef      	bne.n	3625f6 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x2e>
  362616:	4878      	ldr	r0, [pc, #480]	(3627f8 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x230>)
  362618:	6849      	ldr	r1, [r1, #4]
  36261a:	1820      	adds	r0, r4, r0
  36261c:	f71c e91e 	blx	27e85c <_stack+0x1fe85c>
  362620:	2800      	cmp	r0, #0
  362622:	d000      	beq.n	362626 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x5e>
  362624:	e0c3      	b.n	3627ae <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x1e6>
  362626:	68f0      	ldr	r0, [r6, #12]
  362628:	2800      	cmp	r0, #0
  36262a:	d004      	beq.n	362636 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x6e>
  36262c:	6803      	ldr	r3, [r0, #0]
  36262e:	1c31      	adds	r1, r6, #0
  362630:	2201      	movs	r2, #1
  362632:	6bdb      	ldr	r3, [r3, #60]
  362634:	4798      	blx	r3
  362636:	2201      	movs	r2, #1
  362638:	2324      	movs	r3, #36
  36263a:	54ea      	strb	r2, [r5, r3]
  36263c:	e7db      	b.n	3625f6 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x2e>
  36263e:	6a82      	ldr	r2, [r0, #40]
  362640:	6a03      	ldr	r3, [r0, #32]
  362642:	429a      	cmp	r2, r3
  362644:	ddf7      	ble.n	362636 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x6e>
  362646:	2324      	movs	r3, #36
  362648:	5cc3      	ldrb	r3, [r0, r3]
  36264a:	2b00      	cmp	r3, #0
  36264c:	d0f3      	beq.n	362636 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x6e>
  36264e:	486b      	ldr	r0, [pc, #428]	(3627fc <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x234>)
  362650:	6849      	ldr	r1, [r1, #4]
  362652:	1820      	adds	r0, r4, r0
  362654:	f71c e902 	blx	27e85c <_stack+0x1fe85c>
  362658:	2800      	cmp	r0, #0
  36265a:	d1ec      	bne.n	362636 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x6e>
  36265c:	6828      	ldr	r0, [r5, #0]
  36265e:	f016 f8b5 	bl	3787cc <_ZN7gameswf9character16get_world_matrixEv>
  362662:	6942      	ldr	r2, [r0, #20]
  362664:	6903      	ldr	r3, [r0, #16]
  362666:	68c1      	ldr	r1, [r0, #12]
  362668:	68e8      	ldr	r0, [r5, #12]
  36266a:	4698      	mov	r8, r3
  36266c:	4691      	mov	r9, r2
  36266e:	f71c ed8e 	blx	27f18c <_stack+0x1ff18c>
  362672:	4641      	mov	r1, r8
  362674:	4682      	mov	sl, r0
  362676:	6928      	ldr	r0, [r5, #16]
  362678:	f71c ed88 	blx	27f18c <_stack+0x1ff18c>
  36267c:	1c01      	adds	r1, r0, #0
  36267e:	4650      	mov	r0, sl
  362680:	f71c ecac 	blx	27efdc <_stack+0x1fefdc>
  362684:	1c01      	adds	r1, r0, #0
  362686:	4648      	mov	r0, r9
  362688:	f71c eca8 	blx	27efdc <_stack+0x1fefdc>
  36268c:	4680      	mov	r8, r0
  36268e:	6970      	ldr	r0, [r6, #20]
  362690:	1c42      	adds	r2, r0, #1
  362692:	d100      	bne.n	362696 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0xce>
  362694:	e096      	b.n	3627c4 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x1fc>
  362696:	69f3      	ldr	r3, [r6, #28]
  362698:	469a      	mov	sl, r3
  36269a:	f71c eb7a 	blx	27ed90 <_stack+0x1fed90>
  36269e:	4958      	ldr	r1, [pc, #352]	(362800 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x238>)
  3626a0:	4681      	mov	r9, r0
  3626a2:	4640      	mov	r0, r8
  3626a4:	f71c ed06 	blx	27f0b4 <_stack+0x1ff0b4>
  3626a8:	1c01      	adds	r1, r0, #0
  3626aa:	4648      	mov	r0, r9
  3626ac:	f71c ec96 	blx	27efdc <_stack+0x1fefdc>
  3626b0:	f71c e970 	blx	27e994 <_stack+0x1fe994>
  3626b4:	2103      	movs	r1, #3
  3626b6:	f71c e8a2 	blx	27e7fc <_stack+0x1fe7fc>
  3626ba:	4450      	add	r0, sl
  3626bc:	61b0      	str	r0, [r6, #24]
  3626be:	2800      	cmp	r0, #0
  3626c0:	da00      	bge.n	3626c4 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0xfc>
  3626c2:	e090      	b.n	3627e6 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x21e>
  3626c4:	2818      	cmp	r0, #24
  3626c6:	dd01      	ble.n	3626cc <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x104>
  3626c8:	2318      	movs	r3, #24
  3626ca:	61b3      	str	r3, [r6, #24]
  3626cc:	6873      	ldr	r3, [r6, #4]
  3626ce:	2244      	movs	r2, #68
  3626d0:	5699      	ldrsb	r1, [r3, r2]
  3626d2:	1c1a      	adds	r2, r3, #0
  3626d4:	3245      	adds	r2, #69
  3626d6:	3101      	adds	r1, #1
  3626d8:	d100      	bne.n	3626dc <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x114>
  3626da:	e082      	b.n	3627e2 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x21a>
  3626dc:	ab01      	add	r3, sp, #4
  3626de:	4698      	mov	r8, r3
  3626e0:	4b48      	ldr	r3, [pc, #288]	(362804 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x23c>)
  3626e2:	4640      	mov	r0, r8
  3626e4:	18e1      	adds	r1, r4, r3
  3626e6:	469a      	mov	sl, r3
  3626e8:	4b47      	ldr	r3, [pc, #284]	(362808 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x240>)
  3626ea:	18e3      	adds	r3, r4, r3
  3626ec:	f71c ebf8 	blx	27eee0 <_stack+0x1feee0>
  3626f0:	69b2      	ldr	r2, [r6, #24]
  3626f2:	4641      	mov	r1, r8
  3626f4:	2300      	movs	r3, #0
  3626f6:	68b0      	ldr	r0, [r6, #8]
  3626f8:	f04f f904 	bl	3b1904 <_ZN8RenderFX9GotoFrameEPKcib>
  3626fc:	6873      	ldr	r3, [r6, #4]
  3626fe:	2244      	movs	r2, #68
  362700:	5699      	ldrsb	r1, [r3, r2]
  362702:	1c1a      	adds	r2, r3, #0
  362704:	3245      	adds	r2, #69
  362706:	3101      	adds	r1, #1
  362708:	d069      	beq.n	3627de <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x216>
  36270a:	4653      	mov	r3, sl
  36270c:	18e1      	adds	r1, r4, r3
  36270e:	4b3f      	ldr	r3, [pc, #252]	(36280c <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x244>)
  362710:	4640      	mov	r0, r8
  362712:	18e3      	adds	r3, r4, r3
  362714:	f71c ebe4 	blx	27eee0 <_stack+0x1feee0>
  362718:	69b3      	ldr	r3, [r6, #24]
  36271a:	4641      	mov	r1, r8
  36271c:	68b0      	ldr	r0, [r6, #8]
  36271e:	17da      	asrs	r2, r3, #31
  362720:	1ad3      	subs	r3, r2, r3
  362722:	0fda      	lsrs	r2, r3, #31
  362724:	f04f f906 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  362728:	6873      	ldr	r3, [r6, #4]
  36272a:	2244      	movs	r2, #68
  36272c:	5699      	ldrsb	r1, [r3, r2]
  36272e:	1c1a      	adds	r2, r3, #0
  362730:	3245      	adds	r2, #69
  362732:	3101      	adds	r1, #1
  362734:	d051      	beq.n	3627da <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x212>
  362736:	4653      	mov	r3, sl
  362738:	18e1      	adds	r1, r4, r3
  36273a:	4b35      	ldr	r3, [pc, #212]	(362810 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x248>)
  36273c:	4640      	mov	r0, r8
  36273e:	18e3      	adds	r3, r4, r3
  362740:	f71c ebce 	blx	27eee0 <_stack+0x1feee0>
  362744:	69b3      	ldr	r3, [r6, #24]
  362746:	68b0      	ldr	r0, [r6, #8]
  362748:	2117      	movs	r1, #23
  36274a:	0fde      	lsrs	r6, r3, #31
  36274c:	2200      	movs	r2, #0
  36274e:	4299      	cmp	r1, r3
  362750:	4172      	adcs	r2, r6
  362752:	4641      	mov	r1, r8
  362754:	f04f f8ee 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  362758:	f7f3 fbc0 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  36275c:	f7f2 f918 	bl	354990 <_ZN11MenuManager13consumeCursorEv>
  362760:	e769      	b.n	362636 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x6e>
  362762:	2224      	movs	r2, #36
  362764:	2301      	movs	r3, #1
  362766:	5483      	strb	r3, [r0, r2]
  362768:	4692      	mov	sl, r2
  36276a:	4698      	mov	r8, r3
  36276c:	f7f3 fbb6 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  362770:	f7f2 f90e 	bl	354990 <_ZN11MenuManager13consumeCursorEv>
  362774:	4643      	mov	r3, r8
  362776:	4652      	mov	r2, sl
  362778:	54ab      	strb	r3, [r5, r2]
  36277a:	e73c      	b.n	3625f6 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x2e>
  36277c:	6943      	ldr	r3, [r0, #20]
  36277e:	3301      	adds	r3, #1
  362780:	d100      	bne.n	362784 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x1bc>
  362782:	e758      	b.n	362636 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x6e>
  362784:	684a      	ldr	r2, [r1, #4]
  362786:	4923      	ldr	r1, [pc, #140]	(362814 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x24c>)
  362788:	1c10      	adds	r0, r2, #0
  36278a:	1861      	adds	r1, r4, r1
  36278c:	4690      	mov	r8, r2
  36278e:	f71c ec3e 	blx	27f00c <_stack+0x1ff00c>
  362792:	4580      	cmp	r8, r0
  362794:	d000      	beq.n	362798 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x1d0>
  362796:	e74e      	b.n	362636 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x6e>
  362798:	2301      	movs	r3, #1
  36279a:	425b      	negs	r3, r3
  36279c:	2200      	movs	r2, #0
  36279e:	6173      	str	r3, [r6, #20]
  3627a0:	2324      	movs	r3, #36
  3627a2:	54f2      	strb	r2, [r6, r3]
  3627a4:	f7f3 fb9a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3627a8:	f7f2 f8f2 	bl	354990 <_ZN11MenuManager13consumeCursorEv>
  3627ac:	e743      	b.n	362636 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x6e>
  3627ae:	2301      	movs	r3, #1
  3627b0:	425b      	negs	r3, r3
  3627b2:	2200      	movs	r2, #0
  3627b4:	6173      	str	r3, [r6, #20]
  3627b6:	2324      	movs	r3, #36
  3627b8:	54f2      	strb	r2, [r6, r3]
  3627ba:	f7f3 fb8f 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3627be:	f7f2 f8e7 	bl	354990 <_ZN11MenuManager13consumeCursorEv>
  3627c2:	e718      	b.n	3625f6 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x2e>
  3627c4:	4914      	ldr	r1, [pc, #80]	(362818 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x250>)
  3627c6:	4640      	mov	r0, r8
  3627c8:	f71c ec74 	blx	27f0b4 <_stack+0x1ff0b4>
  3627cc:	f71c e8e2 	blx	27e994 <_stack+0x1fe994>
  3627d0:	69b2      	ldr	r2, [r6, #24]
  3627d2:	6170      	str	r0, [r6, #20]
  3627d4:	4692      	mov	sl, r2
  3627d6:	61f2      	str	r2, [r6, #28]
  3627d8:	e75f      	b.n	36269a <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0xd2>
  3627da:	6d1a      	ldr	r2, [r3, #80]
  3627dc:	e7ab      	b.n	362736 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x16e>
  3627de:	6d1a      	ldr	r2, [r3, #80]
  3627e0:	e793      	b.n	36270a <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x142>
  3627e2:	6d1a      	ldr	r2, [r3, #80]
  3627e4:	e77a      	b.n	3626dc <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x114>
  3627e6:	2300      	movs	r3, #0
  3627e8:	61b3      	str	r3, [r6, #24]
  3627ea:	e76f      	b.n	3626cc <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE+0x104>
  3627ec:	f71c e830 	blx	27e850 <_stack+0x1fe850>
  3627f0:	003115ac 	.word	0x003115ac
  3627f4:	00002ec8 	.word	0x00002ec8
  3627f8:	fff50a74 	.word	0xfff50a74
  3627fc:	fff5040c 	.word	0xfff5040c
  362800:	c1a00000 	.word	0xc1a00000
  362804:	fff4f930 	.word	0xfff4f930
  362808:	fff51010 	.word	0xfff51010
  36280c:	fff51024 	.word	0xfff51024
  362810:	fff51034 	.word	0xfff51034
  362814:	fff4feec 	.word	0xfff4feec
  362818:	41a00000 	.word	0x41a00000
