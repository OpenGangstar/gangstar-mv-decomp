/* _ZN11Application7_UpdateEi
 * Application::_Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54453
 * Address: 0x00285639  Size: 0x1a8
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54453
 * Status: analysis listing
 */

00285638 <_ZN11Application7_UpdateEi>:
  285638:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  28563a:	465f      	mov	r7, fp
  28563c:	4656      	mov	r6, sl
  28563e:	464d      	mov	r5, r9
  285640:	4644      	mov	r4, r8
  285642:	b4f0      	push	{r4, r5, r6, r7}
  285644:	4a5d      	ldr	r2, [pc, #372]	(2857bc <_ZN11Application7_UpdateEi+0x184>)
  285646:	4681      	mov	r9, r0
  285648:	4688      	mov	r8, r1
  28564a:	4692      	mov	sl, r2
  28564c:	f21d fd92 	bl	4a3174 <_ZN6glitch2os5Timer15getMicroSecondsEv>
  285650:	4b5b      	ldr	r3, [pc, #364]	(2857c0 <_ZN11Application7_UpdateEi+0x188>)
  285652:	4649      	mov	r1, r9
  285654:	44fa      	add	sl, pc
  285656:	1c1f      	adds	r7, r3, #0
  285658:	4683      	mov	fp, r0
  28565a:	58cc      	ldr	r4, [r1, r3]
  28565c:	444f      	add	r7, r9
  28565e:	e00a      	b.n	285676 <_ZN11Application7_UpdateEi+0x3e>
  285660:	4640      	mov	r0, r8
  285662:	f7f9 ed76 	blx	27f150 <_stack+0x1ff150>
  285666:	68a5      	ldr	r5, [r4, #8]
  285668:	1c02      	adds	r2, r0, #0
  28566a:	1c0b      	adds	r3, r1, #0
  28566c:	682e      	ldr	r6, [r5, #0]
  28566e:	1c28      	adds	r0, r5, #0
  285670:	68b1      	ldr	r1, [r6, #8]
  285672:	4788      	blx	r1
  285674:	6824      	ldr	r4, [r4, #0]
  285676:	42bc      	cmp	r4, r7
  285678:	d1f2      	bne.n	285660 <_ZN11Application7_UpdateEi+0x28>
  28567a:	4d52      	ldr	r5, [pc, #328]	(2857c4 <_ZN11Application7_UpdateEi+0x18c>)
  28567c:	464b      	mov	r3, r9
  28567e:	4640      	mov	r0, r8
  285680:	595c      	ldr	r4, [r3, r5]
  285682:	f7f9 ed66 	blx	27f150 <_stack+0x1ff150>
  285686:	6826      	ldr	r6, [r4, #0]
  285688:	1c0b      	adds	r3, r1, #0
  28568a:	1c02      	adds	r2, r0, #0
  28568c:	68b1      	ldr	r1, [r6, #8]
  28568e:	1c20      	adds	r0, r4, #0
  285690:	4788      	blx	r1
  285692:	f0d0 fc23 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  285696:	464a      	mov	r2, r9
  285698:	5951      	ldr	r1, [r2, r5]
  28569a:	4d4b      	ldr	r5, [pc, #300]	(2857c8 <_ZN11Application7_UpdateEi+0x190>)
  28569c:	4e4b      	ldr	r6, [pc, #300]	(2857cc <_ZN11Application7_UpdateEi+0x194>)
  28569e:	f0d0 f841 	bl	355724 <_ZN11MenuManager6updateEP12StateMachine>
  2856a2:	4652      	mov	r2, sl
  2856a4:	4649      	mov	r1, r9
  2856a6:	1954      	adds	r4, r2, r5
  2856a8:	598b      	ldr	r3, [r1, r6]
  2856aa:	6822      	ldr	r2, [r4, #0]
  2856ac:	691f      	ldr	r7, [r3, #16]
  2856ae:	07d1      	lsls	r1, r2, #31
  2856b0:	d562      	bpl.n	285778 <_ZN11Application7_UpdateEi+0x140>
  2856b2:	6a18      	ldr	r0, [r3, #32]
  2856b4:	6803      	ldr	r3, [r0, #0]
  2856b6:	68db      	ldr	r3, [r3, #12]
  2856b8:	4798      	blx	r3
  2856ba:	4653      	mov	r3, sl
  2856bc:	195a      	adds	r2, r3, r5
  2856be:	6851      	ldr	r1, [r2, #4]
  2856c0:	23fa      	movs	r3, #250
  2856c2:	00db      	lsls	r3, r3, #3
  2856c4:	1a41      	subs	r1, r0, r1
  2856c6:	4299      	cmp	r1, r3
  2856c8:	dd06      	ble.n	2856d8 <_ZN11Application7_UpdateEi+0xa0>
  2856ca:	4b41      	ldr	r3, [pc, #260]	(2857d0 <_ZN11Application7_UpdateEi+0x198>)
  2856cc:	4651      	mov	r1, sl
  2856ce:	6050      	str	r0, [r2, #4]
  2856d0:	58cb      	ldr	r3, [r1, r3]
  2856d2:	781b      	ldrb	r3, [r3, #0]
  2856d4:	2b00      	cmp	r3, #0
  2856d6:	d157      	bne.n	285788 <_ZN11Application7_UpdateEi+0x150>
  2856d8:	4652      	mov	r2, sl
  2856da:	1954      	adds	r4, r2, r5
  2856dc:	68a3      	ldr	r3, [r4, #8]
  2856de:	07d9      	lsls	r1, r3, #31
  2856e0:	d537      	bpl.n	285752 <_ZN11Application7_UpdateEi+0x11a>
  2856e2:	4b3a      	ldr	r3, [pc, #232]	(2857cc <_ZN11Application7_UpdateEi+0x194>)
  2856e4:	4649      	mov	r1, r9
  2856e6:	4455      	add	r5, sl
  2856e8:	58cb      	ldr	r3, [r1, r3]
  2856ea:	6a18      	ldr	r0, [r3, #32]
  2856ec:	6803      	ldr	r3, [r0, #0]
  2856ee:	68db      	ldr	r3, [r3, #12]
  2856f0:	4798      	blx	r3
  2856f2:	68ea      	ldr	r2, [r5, #12]
  2856f4:	23fa      	movs	r3, #250
  2856f6:	011b      	lsls	r3, r3, #4
  2856f8:	1a82      	subs	r2, r0, r2
  2856fa:	429a      	cmp	r2, r3
  2856fc:	dd06      	ble.n	28570c <_ZN11Application7_UpdateEi+0xd4>
  2856fe:	4b35      	ldr	r3, [pc, #212]	(2857d4 <_ZN11Application7_UpdateEi+0x19c>)
  285700:	4652      	mov	r2, sl
  285702:	60e8      	str	r0, [r5, #12]
  285704:	58d3      	ldr	r3, [r2, r3]
  285706:	781b      	ldrb	r3, [r3, #0]
  285708:	2b00      	cmp	r3, #0
  28570a:	d11f      	bne.n	28574c <_ZN11Application7_UpdateEi+0x114>
  28570c:	f21d fd32 	bl	4a3174 <_ZN6glitch2os5Timer15getMicroSecondsEv>
  285710:	4b31      	ldr	r3, [pc, #196]	(2857d8 <_ZN11Application7_UpdateEi+0x1a0>)
  285712:	4651      	mov	r1, sl
  285714:	58cb      	ldr	r3, [r1, r3]
  285716:	4659      	mov	r1, fp
  285718:	681a      	ldr	r2, [r3, #0]
  28571a:	1a52      	subs	r2, r2, r1
  28571c:	1810      	adds	r0, r2, r0
  28571e:	6018      	str	r0, [r3, #0]
  285720:	2064      	movs	r0, #100
  285722:	f7fb ffd1 	bl	2816c8 <_Znaj>
  285726:	1c04      	adds	r4, r0, #0
  285728:	1c38      	adds	r0, r7, #0
  28572a:	f1de fd8d 	bl	464248 <_ZNK6glitch5video12IVideoDriver6getFPSEv>
  28572e:	492b      	ldr	r1, [pc, #172]	(2857dc <_ZN11Application7_UpdateEi+0x1a4>)
  285730:	1c02      	adds	r2, r0, #0
  285732:	1c20      	adds	r0, r4, #0
  285734:	4451      	add	r1, sl
  285736:	f7f9 ebd4 	blx	27eee0 <_stack+0x1feee0>
  28573a:	1c20      	adds	r0, r4, #0
  28573c:	f7fb fe72 	bl	281424 <_ZdlPv>
  285740:	bc3c      	pop	{r2, r3, r4, r5}
  285742:	4690      	mov	r8, r2
  285744:	4699      	mov	r9, r3
  285746:	46a2      	mov	sl, r4
  285748:	46ab      	mov	fp, r5
  28574a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  28574c:	f7fb fed4 	bl	2814f8 <_Z13PrintMemStatsv>
  285750:	e7dc      	b.n	28570c <_ZN11Application7_UpdateEi+0xd4>
  285752:	1c26      	adds	r6, r4, #0
  285754:	3608      	adds	r6, #8
  285756:	1c30      	adds	r0, r6, #0
  285758:	f7f9 ea5a 	blx	27ec10 <_stack+0x1fec10>
  28575c:	2800      	cmp	r0, #0
  28575e:	d0c0      	beq.n	2856e2 <_ZN11Application7_UpdateEi+0xaa>
  285760:	4b1a      	ldr	r3, [pc, #104]	(2857cc <_ZN11Application7_UpdateEi+0x194>)
  285762:	464a      	mov	r2, r9
  285764:	58d3      	ldr	r3, [r2, r3]
  285766:	6a18      	ldr	r0, [r3, #32]
  285768:	6803      	ldr	r3, [r0, #0]
  28576a:	68db      	ldr	r3, [r3, #12]
  28576c:	4798      	blx	r3
  28576e:	60e0      	str	r0, [r4, #12]
  285770:	1c30      	adds	r0, r6, #0
  285772:	f7f9 eb6e 	blx	27ee50 <_stack+0x1fee50>
  285776:	e7b4      	b.n	2856e2 <_ZN11Application7_UpdateEi+0xaa>
  285778:	1c20      	adds	r0, r4, #0
  28577a:	f7f9 ea4a 	blx	27ec10 <_stack+0x1fec10>
  28577e:	2800      	cmp	r0, #0
  285780:	d110      	bne.n	2857a4 <_ZN11Application7_UpdateEi+0x16c>
  285782:	464a      	mov	r2, r9
  285784:	5993      	ldr	r3, [r2, r6]
  285786:	e794      	b.n	2856b2 <_ZN11Application7_UpdateEi+0x7a>
  285788:	1c38      	adds	r0, r7, #0
  28578a:	f1de fd5d 	bl	464248 <_ZNK6glitch5video12IVideoDriver6getFPSEv>
  28578e:	2100      	movs	r1, #0
  285790:	1c38      	adds	r0, r7, #0
  285792:	f1de fd47 	bl	464224 <_ZNK6glitch5video12IVideoDriver22getPrimitiveCountDrawnEj>
  285796:	1c38      	adds	r0, r7, #0
  285798:	f1de fd3e 	bl	464218 <_ZNK6glitch5video12IVideoDriver16getDrawCallCountEv>
  28579c:	1c38      	adds	r0, r7, #0
  28579e:	f1de fd35 	bl	46420c <_ZNK6glitch5video12IVideoDriver18getDrawCall2DCountEv>
  2857a2:	e799      	b.n	2856d8 <_ZN11Application7_UpdateEi+0xa0>
  2857a4:	4649      	mov	r1, r9
  2857a6:	598b      	ldr	r3, [r1, r6]
  2857a8:	6a18      	ldr	r0, [r3, #32]
  2857aa:	6803      	ldr	r3, [r0, #0]
  2857ac:	68db      	ldr	r3, [r3, #12]
  2857ae:	4798      	blx	r3
  2857b0:	6060      	str	r0, [r4, #4]
  2857b2:	1c20      	adds	r0, r4, #0
  2857b4:	f7f9 eb4c 	blx	27ee50 <_stack+0x1fee50>
  2857b8:	e7e3      	b.n	285782 <_ZN11Application7_UpdateEi+0x14a>
  2857ba:	46c0      	nop			(mov r8, r8)
  2857bc:	003ee530 	.word	0x003ee530
  2857c0:	0001799c 	.word	0x0001799c
  2857c4:	000179dc 	.word	0x000179dc
  2857c8:	0000d7c8 	.word	0x0000d7c8
  2857cc:	000179bc 	.word	0x000179bc
  2857d0:	00001e0c 	.word	0x00001e0c
  2857d4:	00000f94 	.word	0x00000f94
  2857d8:	00002954 	.word	0x00002954
  2857dc:	fff43b40 	.word	0xfff43b40
