/* _ZN11Application5_DrawEv
 * Application::_Draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52147
 * Address: 0x0028d5f9  Size: 0x630
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52147
 * Status: analysis listing
 */

0028d5f8 <_ZN11Application5_DrawEv>:
  28d5f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  28d5fa:	465f      	mov	r7, fp
  28d5fc:	4656      	mov	r6, sl
  28d5fe:	464d      	mov	r5, r9
  28d600:	4644      	mov	r4, r8
  28d602:	b4f0      	push	{r4, r5, r6, r7}
  28d604:	4cb3      	ldr	r4, [pc, #716]	(28d8d4 <_ZN11Application5_DrawEv+0x2dc>)
  28d606:	4bb4      	ldr	r3, [pc, #720]	(28d8d8 <_ZN11Application5_DrawEv+0x2e0>)
  28d608:	b093      	sub	sp, #76
  28d60a:	447c      	add	r4, pc
  28d60c:	58e3      	ldr	r3, [r4, r3]
  28d60e:	1c07      	adds	r7, r0, #0
  28d610:	781d      	ldrb	r5, [r3, #0]
  28d612:	2d00      	cmp	r5, #0
  28d614:	d017      	beq.n	28d646 <_ZN11Application5_DrawEv+0x4e>
  28d616:	f215 fdad 	bl	4a3174 <_ZN6glitch2os5Timer15getMicroSecondsEv>
  28d61a:	4bb0      	ldr	r3, [pc, #704]	(28d8dc <_ZN11Application5_DrawEv+0x2e4>)
  28d61c:	4682      	mov	sl, r0
  28d61e:	58f8      	ldr	r0, [r7, r3]
  28d620:	f000 fd5e 	bl	28e0e0 <_ZN12StateMachine10isDrawableEv>
  28d624:	2800      	cmp	r0, #0
  28d626:	d007      	beq.n	28d638 <_ZN11Application5_DrawEv+0x40>
  28d628:	4bad      	ldr	r3, [pc, #692]	(28d8e0 <_ZN11Application5_DrawEv+0x2e8>)
  28d62a:	58e3      	ldr	r3, [r4, r3]
  28d62c:	681a      	ldr	r2, [r3, #0]
  28d62e:	2a00      	cmp	r2, #0
  28d630:	dc00      	bgt.n	28d634 <_ZN11Application5_DrawEv+0x3c>
  28d632:	e088      	b.n	28d746 <_ZN11Application5_DrawEv+0x14e>
  28d634:	3a01      	subs	r2, #1
  28d636:	601a      	str	r2, [r3, #0]
  28d638:	b013      	add	sp, #76
  28d63a:	bc3c      	pop	{r2, r3, r4, r5}
  28d63c:	4690      	mov	r8, r2
  28d63e:	4699      	mov	r9, r3
  28d640:	46a2      	mov	sl, r4
  28d642:	46ab      	mov	fp, r5
  28d644:	bdf0      	pop	{r4, r5, r6, r7, pc}
  28d646:	f215 fd95 	bl	4a3174 <_ZN6glitch2os5Timer15getMicroSecondsEv>
  28d64a:	4ba4      	ldr	r3, [pc, #656]	(28d8dc <_ZN11Application5_DrawEv+0x2e4>)
  28d64c:	4682      	mov	sl, r0
  28d64e:	58f8      	ldr	r0, [r7, r3]
  28d650:	f000 fd46 	bl	28e0e0 <_ZN12StateMachine10isDrawableEv>
  28d654:	2800      	cmp	r0, #0
  28d656:	d0ef      	beq.n	28d638 <_ZN11Application5_DrawEv+0x40>
  28d658:	4ba1      	ldr	r3, [pc, #644]	(28d8e0 <_ZN11Application5_DrawEv+0x2e8>)
  28d65a:	58e3      	ldr	r3, [r4, r3]
  28d65c:	681a      	ldr	r2, [r3, #0]
  28d65e:	2a00      	cmp	r2, #0
  28d660:	dce8      	bgt.n	28d634 <_ZN11Application5_DrawEv+0x3c>
  28d662:	4ba0      	ldr	r3, [pc, #640]	(28d8e4 <_ZN11Application5_DrawEv+0x2ec>)
  28d664:	2260      	movs	r2, #96
  28d666:	2101      	movs	r1, #1
  28d668:	58fb      	ldr	r3, [r7, r3]
  28d66a:	4249      	negs	r1, r1
  28d66c:	691e      	ldr	r6, [r3, #16]
  28d66e:	69db      	ldr	r3, [r3, #28]
  28d670:	1c30      	adds	r0, r6, #0
  28d672:	4698      	mov	r8, r3
  28d674:	2382      	movs	r3, #130
  28d676:	005b      	lsls	r3, r3, #1
  28d678:	50f2      	str	r2, [r6, r3]
  28d67a:	6832      	ldr	r2, [r6, #0]
  28d67c:	23bc      	movs	r3, #188
  28d67e:	58d3      	ldr	r3, [r2, r3]
  28d680:	aa10      	add	r2, sp, #64
  28d682:	7015      	strb	r5, [r2, #0]
  28d684:	7055      	strb	r5, [r2, #1]
  28d686:	7095      	strb	r5, [r2, #2]
  28d688:	70d1      	strb	r1, [r2, #3]
  28d68a:	9910      	ldr	r1, [sp, #64]
  28d68c:	4798      	blx	r3
  28d68e:	4896      	ldr	r0, [pc, #600]	(28d8e8 <_ZN11Application5_DrawEv+0x2f0>)
  28d690:	5823      	ldr	r3, [r4, r0]
  28d692:	4681      	mov	r9, r0
  28d694:	781b      	ldrb	r3, [r3, #0]
  28d696:	2b00      	cmp	r3, #0
  28d698:	d005      	beq.n	28d6a6 <_ZN11Application5_DrawEv+0xae>
  28d69a:	4b94      	ldr	r3, [pc, #592]	(28d8ec <_ZN11Application5_DrawEv+0x2f4>)
  28d69c:	58e3      	ldr	r3, [r4, r3]
  28d69e:	781b      	ldrb	r3, [r3, #0]
  28d6a0:	2b00      	cmp	r3, #0
  28d6a2:	d000      	beq.n	28d6a6 <_ZN11Application5_DrawEv+0xae>
  28d6a4:	e0af      	b.n	28d806 <_ZN11Application5_DrawEv+0x20e>
  28d6a6:	6833      	ldr	r3, [r6, #0]
  28d6a8:	1c30      	adds	r0, r6, #0
  28d6aa:	68db      	ldr	r3, [r3, #12]
  28d6ac:	4798      	blx	r3
  28d6ae:	6832      	ldr	r2, [r6, #0]
  28d6b0:	2388      	movs	r3, #136
  28d6b2:	1c30      	adds	r0, r6, #0
  28d6b4:	58d3      	ldr	r3, [r2, r3]
  28d6b6:	2103      	movs	r1, #3
  28d6b8:	4798      	blx	r3
  28d6ba:	4640      	mov	r0, r8
  28d6bc:	6803      	ldr	r3, [r0, #0]
  28d6be:	498c      	ldr	r1, [pc, #560]	(28d8f0 <_ZN11Application5_DrawEv+0x2f8>)
  28d6c0:	2200      	movs	r2, #0
  28d6c2:	6e1b      	ldr	r3, [r3, #96]
  28d6c4:	4798      	blx	r3
  28d6c6:	23bd      	movs	r3, #189
  28d6c8:	025b      	lsls	r3, r3, #9
  28d6ca:	5cfb      	ldrb	r3, [r7, r3]
  28d6cc:	2b00      	cmp	r3, #0
  28d6ce:	d000      	beq.n	28d6d2 <_ZN11Application5_DrawEv+0xda>
  28d6d0:	e172      	b.n	28d9b8 <_ZN11Application5_DrawEv+0x3c0>
  28d6d2:	4b88      	ldr	r3, [pc, #544]	(28d8f4 <_ZN11Application5_DrawEv+0x2fc>)
  28d6d4:	19da      	adds	r2, r3, r7
  28d6d6:	58fd      	ldr	r5, [r7, r3]
  28d6d8:	4690      	mov	r8, r2
  28d6da:	e004      	b.n	28d6e6 <_ZN11Application5_DrawEv+0xee>
  28d6dc:	68a8      	ldr	r0, [r5, #8]
  28d6de:	6803      	ldr	r3, [r0, #0]
  28d6e0:	689b      	ldr	r3, [r3, #8]
  28d6e2:	4798      	blx	r3
  28d6e4:	682d      	ldr	r5, [r5, #0]
  28d6e6:	45a8      	cmp	r8, r5
  28d6e8:	d1f8      	bne.n	28d6dc <_ZN11Application5_DrawEv+0xe4>
  28d6ea:	f0e5 fa3f 	bl	372b6c <_ZN12DebugConsole11getInstanceEv>
  28d6ee:	464d      	mov	r5, r9
  28d6f0:	f0e3 fffc 	bl	3716ec <_ZN12DebugConsole4drawEv>
  28d6f4:	f006 f9ae 	bl	293a54 <_ZN9GS3DStuff18flushBufferedLinesEv>
  28d6f8:	5963      	ldr	r3, [r4, r5]
  28d6fa:	781b      	ldrb	r3, [r3, #0]
  28d6fc:	2b00      	cmp	r3, #0
  28d6fe:	d005      	beq.n	28d70c <_ZN11Application5_DrawEv+0x114>
  28d700:	4b7a      	ldr	r3, [pc, #488]	(28d8ec <_ZN11Application5_DrawEv+0x2f4>)
  28d702:	58e3      	ldr	r3, [r4, r3]
  28d704:	781b      	ldrb	r3, [r3, #0]
  28d706:	2b00      	cmp	r3, #0
  28d708:	d000      	beq.n	28d70c <_ZN11Application5_DrawEv+0x114>
  28d70a:	e105      	b.n	28d918 <_ZN11Application5_DrawEv+0x320>
  28d70c:	4b7a      	ldr	r3, [pc, #488]	(28d8f8 <_ZN11Application5_DrawEv+0x300>)
  28d70e:	58e3      	ldr	r3, [r4, r3]
  28d710:	781b      	ldrb	r3, [r3, #0]
  28d712:	2b00      	cmp	r3, #0
  28d714:	d000      	beq.n	28d718 <_ZN11Application5_DrawEv+0x120>
  28d716:	e16e      	b.n	28d9f6 <_ZN11Application5_DrawEv+0x3fe>
  28d718:	6833      	ldr	r3, [r6, #0]
  28d71a:	1c30      	adds	r0, r6, #0
  28d71c:	691b      	ldr	r3, [r3, #16]
  28d71e:	4798      	blx	r3
  28d720:	6832      	ldr	r2, [r6, #0]
  28d722:	2384      	movs	r3, #132
  28d724:	2100      	movs	r1, #0
  28d726:	58d3      	ldr	r3, [r2, r3]
  28d728:	1c30      	adds	r0, r6, #0
  28d72a:	4798      	blx	r3
  28d72c:	1c38      	adds	r0, r7, #0
  28d72e:	f287 fd01 	bl	515134 <_ZN3glf3App7PresentEv>
  28d732:	f215 fd1f 	bl	4a3174 <_ZN6glitch2os5Timer15getMicroSecondsEv>
  28d736:	4b71      	ldr	r3, [pc, #452]	(28d8fc <_ZN11Application5_DrawEv+0x304>)
  28d738:	4651      	mov	r1, sl
  28d73a:	1a42      	subs	r2, r0, r1
  28d73c:	58e3      	ldr	r3, [r4, r3]
  28d73e:	6819      	ldr	r1, [r3, #0]
  28d740:	1852      	adds	r2, r2, r1
  28d742:	601a      	str	r2, [r3, #0]
  28d744:	e778      	b.n	28d638 <_ZN11Application5_DrawEv+0x40>
  28d746:	4b67      	ldr	r3, [pc, #412]	(28d8e4 <_ZN11Application5_DrawEv+0x2ec>)
  28d748:	2260      	movs	r2, #96
  28d74a:	2101      	movs	r1, #1
  28d74c:	58fb      	ldr	r3, [r7, r3]
  28d74e:	2000      	movs	r0, #0
  28d750:	4249      	negs	r1, r1
  28d752:	691e      	ldr	r6, [r3, #16]
  28d754:	69dd      	ldr	r5, [r3, #28]
  28d756:	2382      	movs	r3, #130
  28d758:	005b      	lsls	r3, r3, #1
  28d75a:	50f2      	str	r2, [r6, r3]
  28d75c:	6832      	ldr	r2, [r6, #0]
  28d75e:	23bc      	movs	r3, #188
  28d760:	4680      	mov	r8, r0
  28d762:	58d3      	ldr	r3, [r2, r3]
  28d764:	aa11      	add	r2, sp, #68
  28d766:	7010      	strb	r0, [r2, #0]
  28d768:	7050      	strb	r0, [r2, #1]
  28d76a:	7090      	strb	r0, [r2, #2]
  28d76c:	70d1      	strb	r1, [r2, #3]
  28d76e:	1c30      	adds	r0, r6, #0
  28d770:	9911      	ldr	r1, [sp, #68]
  28d772:	4798      	blx	r3
  28d774:	4b5c      	ldr	r3, [pc, #368]	(28d8e8 <_ZN11Application5_DrawEv+0x2f0>)
  28d776:	58e3      	ldr	r3, [r4, r3]
  28d778:	781b      	ldrb	r3, [r3, #0]
  28d77a:	2b00      	cmp	r3, #0
  28d77c:	d004      	beq.n	28d788 <_ZN11Application5_DrawEv+0x190>
  28d77e:	4b5b      	ldr	r3, [pc, #364]	(28d8ec <_ZN11Application5_DrawEv+0x2f4>)
  28d780:	58e3      	ldr	r3, [r4, r3]
  28d782:	781b      	ldrb	r3, [r3, #0]
  28d784:	2b00      	cmp	r3, #0
  28d786:	d170      	bne.n	28d86a <_ZN11Application5_DrawEv+0x272>
  28d788:	6833      	ldr	r3, [r6, #0]
  28d78a:	1c30      	adds	r0, r6, #0
  28d78c:	68db      	ldr	r3, [r3, #12]
  28d78e:	4798      	blx	r3
  28d790:	6832      	ldr	r2, [r6, #0]
  28d792:	2388      	movs	r3, #136
  28d794:	1c30      	adds	r0, r6, #0
  28d796:	58d3      	ldr	r3, [r2, r3]
  28d798:	2103      	movs	r1, #3
  28d79a:	4798      	blx	r3
  28d79c:	682b      	ldr	r3, [r5, #0]
  28d79e:	1c28      	adds	r0, r5, #0
  28d7a0:	4953      	ldr	r1, [pc, #332]	(28d8f0 <_ZN11Application5_DrawEv+0x2f8>)
  28d7a2:	6e1b      	ldr	r3, [r3, #96]
  28d7a4:	2200      	movs	r2, #0
  28d7a6:	4798      	blx	r3
  28d7a8:	23bd      	movs	r3, #189
  28d7aa:	025b      	lsls	r3, r3, #9
  28d7ac:	5cfb      	ldrb	r3, [r7, r3]
  28d7ae:	2b00      	cmp	r3, #0
  28d7b0:	d000      	beq.n	28d7b4 <_ZN11Application5_DrawEv+0x1bc>
  28d7b2:	e111      	b.n	28d9d8 <_ZN11Application5_DrawEv+0x3e0>
  28d7b4:	4b4f      	ldr	r3, [pc, #316]	(28d8f4 <_ZN11Application5_DrawEv+0x2fc>)
  28d7b6:	19da      	adds	r2, r3, r7
  28d7b8:	58fd      	ldr	r5, [r7, r3]
  28d7ba:	4690      	mov	r8, r2
  28d7bc:	e004      	b.n	28d7c8 <_ZN11Application5_DrawEv+0x1d0>
  28d7be:	68a8      	ldr	r0, [r5, #8]
  28d7c0:	6803      	ldr	r3, [r0, #0]
  28d7c2:	689b      	ldr	r3, [r3, #8]
  28d7c4:	4798      	blx	r3
  28d7c6:	682d      	ldr	r5, [r5, #0]
  28d7c8:	45a8      	cmp	r8, r5
  28d7ca:	d1f8      	bne.n	28d7be <_ZN11Application5_DrawEv+0x1c6>
  28d7cc:	f0e5 f9ce 	bl	372b6c <_ZN12DebugConsole11getInstanceEv>
  28d7d0:	f0e3 ff8c 	bl	3716ec <_ZN12DebugConsole4drawEv>
  28d7d4:	f006 f93e 	bl	293a54 <_ZN9GS3DStuff18flushBufferedLinesEv>
  28d7d8:	6833      	ldr	r3, [r6, #0]
  28d7da:	1c30      	adds	r0, r6, #0
  28d7dc:	4655      	mov	r5, sl
  28d7de:	691b      	ldr	r3, [r3, #16]
  28d7e0:	4798      	blx	r3
  28d7e2:	6832      	ldr	r2, [r6, #0]
  28d7e4:	2384      	movs	r3, #132
  28d7e6:	2100      	movs	r1, #0
  28d7e8:	58d3      	ldr	r3, [r2, r3]
  28d7ea:	1c30      	adds	r0, r6, #0
  28d7ec:	4798      	blx	r3
  28d7ee:	1c38      	adds	r0, r7, #0
  28d7f0:	f287 fca0 	bl	515134 <_ZN3glf3App7PresentEv>
  28d7f4:	f215 fcbe 	bl	4a3174 <_ZN6glitch2os5Timer15getMicroSecondsEv>
  28d7f8:	4b40      	ldr	r3, [pc, #256]	(28d8fc <_ZN11Application5_DrawEv+0x304>)
  28d7fa:	1b42      	subs	r2, r0, r5
  28d7fc:	58e3      	ldr	r3, [r4, r3]
  28d7fe:	6819      	ldr	r1, [r3, #0]
  28d800:	1852      	adds	r2, r2, r1
  28d802:	601a      	str	r2, [r3, #0]
  28d804:	e718      	b.n	28d638 <_ZN11Application5_DrawEv+0x40>
  28d806:	4a3e      	ldr	r2, [pc, #248]	(28d900 <_ZN11Application5_DrawEv+0x308>)
  28d808:	6833      	ldr	r3, [r6, #0]
  28d80a:	1c30      	adds	r0, r6, #0
  28d80c:	58a1      	ldr	r1, [r4, r2]
  28d80e:	6edb      	ldr	r3, [r3, #108]
  28d810:	4798      	blx	r3
  28d812:	4a3c      	ldr	r2, [pc, #240]	(28d904 <_ZN11Application5_DrawEv+0x30c>)
  28d814:	4b3c      	ldr	r3, [pc, #240]	(28d908 <_ZN11Application5_DrawEv+0x310>)
  28d816:	483d      	ldr	r0, [pc, #244]	(28d90c <_ZN11Application5_DrawEv+0x314>)
  28d818:	58a2      	ldr	r2, [r4, r2]
  28d81a:	18e3      	adds	r3, r4, r3
  28d81c:	5820      	ldr	r0, [r4, r0]
  28d81e:	6811      	ldr	r1, [r2, #0]
  28d820:	9504      	str	r5, [sp, #16]
  28d822:	4683      	mov	fp, r0
  28d824:	00ca      	lsls	r2, r1, #3
  28d826:	00c9      	lsls	r1, r1, #3
  28d828:	189a      	adds	r2, r3, r2
  28d82a:	185b      	adds	r3, r3, r1
  28d82c:	4938      	ldr	r1, [pc, #224]	(28d910 <_ZN11Application5_DrawEv+0x318>)
  28d82e:	6cdb      	ldr	r3, [r3, #76]
  28d830:	6c92      	ldr	r2, [r2, #72]
  28d832:	5861      	ldr	r1, [r4, r1]
  28d834:	6002      	str	r2, [r0, #0]
  28d836:	9103      	str	r1, [sp, #12]
  28d838:	600b      	str	r3, [r1, #0]
  28d83a:	a904      	add	r1, sp, #16
  28d83c:	604d      	str	r5, [r1, #4]
  28d83e:	608a      	str	r2, [r1, #8]
  28d840:	60cb      	str	r3, [r1, #12]
  28d842:	23cc      	movs	r3, #204
  28d844:	58f3      	ldr	r3, [r6, r3]
  28d846:	3b04      	subs	r3, #4
  28d848:	6818      	ldr	r0, [r3, #0]
  28d84a:	6803      	ldr	r3, [r0, #0]
  28d84c:	68db      	ldr	r3, [r3, #12]
  28d84e:	4798      	blx	r3
  28d850:	4b30      	ldr	r3, [pc, #192]	(28d914 <_ZN11Application5_DrawEv+0x31c>)
  28d852:	4659      	mov	r1, fp
  28d854:	680a      	ldr	r2, [r1, #0]
  28d856:	58e3      	ldr	r3, [r4, r3]
  28d858:	3a01      	subs	r2, #1
  28d85a:	601d      	str	r5, [r3, #0]
  28d85c:	605d      	str	r5, [r3, #4]
  28d85e:	9d03      	ldr	r5, [sp, #12]
  28d860:	609a      	str	r2, [r3, #8]
  28d862:	682a      	ldr	r2, [r5, #0]
  28d864:	3a01      	subs	r2, #1
  28d866:	60da      	str	r2, [r3, #12]
  28d868:	e71d      	b.n	28d6a6 <_ZN11Application5_DrawEv+0xae>
  28d86a:	4a25      	ldr	r2, [pc, #148]	(28d900 <_ZN11Application5_DrawEv+0x308>)
  28d86c:	6833      	ldr	r3, [r6, #0]
  28d86e:	1c30      	adds	r0, r6, #0
  28d870:	58a1      	ldr	r1, [r4, r2]
  28d872:	6edb      	ldr	r3, [r3, #108]
  28d874:	4798      	blx	r3
  28d876:	4a23      	ldr	r2, [pc, #140]	(28d904 <_ZN11Application5_DrawEv+0x30c>)
  28d878:	4b23      	ldr	r3, [pc, #140]	(28d908 <_ZN11Application5_DrawEv+0x310>)
  28d87a:	4824      	ldr	r0, [pc, #144]	(28d90c <_ZN11Application5_DrawEv+0x314>)
  28d87c:	58a2      	ldr	r2, [r4, r2]
  28d87e:	18e3      	adds	r3, r4, r3
  28d880:	5820      	ldr	r0, [r4, r0]
  28d882:	6811      	ldr	r1, [r2, #0]
  28d884:	4681      	mov	r9, r0
  28d886:	00ca      	lsls	r2, r1, #3
  28d888:	00c9      	lsls	r1, r1, #3
  28d88a:	189a      	adds	r2, r3, r2
  28d88c:	185b      	adds	r3, r3, r1
  28d88e:	4920      	ldr	r1, [pc, #128]	(28d910 <_ZN11Application5_DrawEv+0x318>)
  28d890:	6c92      	ldr	r2, [r2, #72]
  28d892:	6cdb      	ldr	r3, [r3, #76]
  28d894:	5861      	ldr	r1, [r4, r1]
  28d896:	6002      	str	r2, [r0, #0]
  28d898:	4640      	mov	r0, r8
  28d89a:	600b      	str	r3, [r1, #0]
  28d89c:	468b      	mov	fp, r1
  28d89e:	a908      	add	r1, sp, #32
  28d8a0:	608a      	str	r2, [r1, #8]
  28d8a2:	60cb      	str	r3, [r1, #12]
  28d8a4:	6048      	str	r0, [r1, #4]
  28d8a6:	9008      	str	r0, [sp, #32]
  28d8a8:	23cc      	movs	r3, #204
  28d8aa:	58f3      	ldr	r3, [r6, r3]
  28d8ac:	3b04      	subs	r3, #4
  28d8ae:	6818      	ldr	r0, [r3, #0]
  28d8b0:	6803      	ldr	r3, [r0, #0]
  28d8b2:	68db      	ldr	r3, [r3, #12]
  28d8b4:	4798      	blx	r3
  28d8b6:	4b17      	ldr	r3, [pc, #92]	(28d914 <_ZN11Application5_DrawEv+0x31c>)
  28d8b8:	4648      	mov	r0, r9
  28d8ba:	6802      	ldr	r2, [r0, #0]
  28d8bc:	58e3      	ldr	r3, [r4, r3]
  28d8be:	4641      	mov	r1, r8
  28d8c0:	3a01      	subs	r2, #1
  28d8c2:	6019      	str	r1, [r3, #0]
  28d8c4:	6059      	str	r1, [r3, #4]
  28d8c6:	4659      	mov	r1, fp
  28d8c8:	609a      	str	r2, [r3, #8]
  28d8ca:	680a      	ldr	r2, [r1, #0]
  28d8cc:	3a01      	subs	r2, #1
  28d8ce:	60da      	str	r2, [r3, #12]
  28d8d0:	e75a      	b.n	28d788 <_ZN11Application5_DrawEv+0x190>
  28d8d2:	46c0      	nop			(mov r8, r8)
  28d8d4:	003e657a 	.word	0x003e657a
  28d8d8:	00000578 	.word	0x00000578
  28d8dc:	000179dc 	.word	0x000179dc
  28d8e0:	00002888 	.word	0x00002888
  28d8e4:	000179bc 	.word	0x000179bc
  28d8e8:	00001718 	.word	0x00001718
  28d8ec:	000017e0 	.word	0x000017e0
  28d8f0:	c7f12000 	.word	0xc7f12000
  28d8f4:	000179a4 	.word	0x000179a4
  28d8f8:	000012a0 	.word	0x000012a0
  28d8fc:	00002408 	.word	0x00002408
  28d900:	00001da0 	.word	0x00001da0
  28d904:	00002128 	.word	0x00002128
  28d908:	fff4397c 	.word	0xfff4397c
  28d90c:	0000220c 	.word	0x0000220c
  28d910:	00001468 	.word	0x00001468
  28d914:	00003138 	.word	0x00003138
  28d918:	6833      	ldr	r3, [r6, #0]
  28d91a:	ad0f      	add	r5, sp, #60
  28d91c:	1c28      	adds	r0, r5, #0
  28d91e:	6f1b      	ldr	r3, [r3, #112]
  28d920:	1c31      	adds	r1, r6, #0
  28d922:	4798      	blx	r3
  28d924:	1c28      	adds	r0, r5, #0
  28d926:	4dad      	ldr	r5, [pc, #692]	(28dbdc <_ZN11Application5_DrawEv+0x5e4>)
  28d928:	f7f5 ff5a 	bl	2837e0 <_ZN5boost13intrusive_ptrIN6glitch5video13IRenderTargetEED1Ev>
  28d92c:	5963      	ldr	r3, [r4, r5]
  28d92e:	22ff      	movs	r2, #255
  28d930:	6818      	ldr	r0, [r3, #0]
  28d932:	2800      	cmp	r0, #0
  28d934:	d002      	beq.n	28d93c <_ZN11Application5_DrawEv+0x344>
  28d936:	f1a5 feb3 	bl	4336a0 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  28d93a:	1c02      	adds	r2, r0, #0
  28d93c:	5961      	ldr	r1, [r4, r5]
  28d93e:	1c30      	adds	r0, r6, #0
  28d940:	2300      	movs	r3, #0
  28d942:	f1d8 fa37 	bl	465db4 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  28d946:	48a6      	ldr	r0, [pc, #664]	(28dbe0 <_ZN11Application5_DrawEv+0x5e8>)
  28d948:	1825      	adds	r5, r4, r0
  28d94a:	6b6b      	ldr	r3, [r5, #52]
  28d94c:	4681      	mov	r9, r0
  28d94e:	07d9      	lsls	r1, r3, #31
  28d950:	d400      	bmi.n	28d954 <_ZN11Application5_DrawEv+0x35c>
  28d952:	e114      	b.n	28db7e <_ZN11Application5_DrawEv+0x586>
  28d954:	6833      	ldr	r3, [r6, #0]
  28d956:	2588      	movs	r5, #136
  28d958:	2101      	movs	r1, #1
  28d95a:	595b      	ldr	r3, [r3, r5]
  28d95c:	1c30      	adds	r0, r6, #0
  28d95e:	4249      	negs	r1, r1
  28d960:	4798      	blx	r3
  28d962:	6833      	ldr	r3, [r6, #0]
  28d964:	1c30      	adds	r0, r6, #0
  28d966:	695b      	ldr	r3, [r3, #20]
  28d968:	4798      	blx	r3
  28d96a:	5973      	ldr	r3, [r6, r5]
  28d96c:	2180      	movs	r1, #128
  28d96e:	2580      	movs	r5, #128
  28d970:	05db      	lsls	r3, r3, #23
  28d972:	0fdb      	lsrs	r3, r3, #31
  28d974:	469b      	mov	fp, r3
  28d976:	6833      	ldr	r3, [r6, #0]
  28d978:	1c30      	adds	r0, r6, #0
  28d97a:	0049      	lsls	r1, r1, #1
  28d97c:	595b      	ldr	r3, [r3, r5]
  28d97e:	2200      	movs	r2, #0
  28d980:	4798      	blx	r3
  28d982:	4b98      	ldr	r3, [pc, #608]	(28dbe4 <_ZN11Application5_DrawEv+0x5ec>)
  28d984:	6830      	ldr	r0, [r6, #0]
  28d986:	46a8      	mov	r8, r5
  28d988:	58e1      	ldr	r1, [r4, r3]
  28d98a:	4b97      	ldr	r3, [pc, #604]	(28dbe8 <_ZN11Application5_DrawEv+0x5f0>)
  28d98c:	464d      	mov	r5, r9
  28d98e:	58e2      	ldr	r2, [r4, r3]
  28d990:	1963      	adds	r3, r4, r5
  28d992:	2500      	movs	r5, #0
  28d994:	9500      	str	r5, [sp, #0]
  28d996:	6b45      	ldr	r5, [r0, #52]
  28d998:	3338      	adds	r3, #56
  28d99a:	1c30      	adds	r0, r6, #0
  28d99c:	47a8      	blx	r5
  28d99e:	6833      	ldr	r3, [r6, #0]
  28d9a0:	4640      	mov	r0, r8
  28d9a2:	2180      	movs	r1, #128
  28d9a4:	581b      	ldr	r3, [r3, r0]
  28d9a6:	0049      	lsls	r1, r1, #1
  28d9a8:	1c30      	adds	r0, r6, #0
  28d9aa:	465a      	mov	r2, fp
  28d9ac:	4798      	blx	r3
  28d9ae:	6833      	ldr	r3, [r6, #0]
  28d9b0:	1c30      	adds	r0, r6, #0
  28d9b2:	699b      	ldr	r3, [r3, #24]
  28d9b4:	4798      	blx	r3
  28d9b6:	e6a9      	b.n	28d70c <_ZN11Application5_DrawEv+0x114>
  28d9b8:	4641      	mov	r1, r8
  28d9ba:	680b      	ldr	r3, [r1, #0]
  28d9bc:	4640      	mov	r0, r8
  28d9be:	2100      	movs	r1, #0
  28d9c0:	6bdb      	ldr	r3, [r3, #60]
  28d9c2:	4798      	blx	r3
  28d9c4:	4b89      	ldr	r3, [pc, #548]	(28dbec <_ZN11Application5_DrawEv+0x5f4>)
  28d9c6:	58e3      	ldr	r3, [r4, r3]
  28d9c8:	781b      	ldrb	r3, [r3, #0]
  28d9ca:	2b00      	cmp	r3, #0
  28d9cc:	d100      	bne.n	28d9d0 <_ZN11Application5_DrawEv+0x3d8>
  28d9ce:	e680      	b.n	28d6d2 <_ZN11Application5_DrawEv+0xda>
  28d9d0:	2005      	movs	r0, #5
  28d9d2:	f282 fe11 	bl	5105f8 <_ZN3glf6Thread5SleepEj>
  28d9d6:	e67c      	b.n	28d6d2 <_ZN11Application5_DrawEv+0xda>
  28d9d8:	682b      	ldr	r3, [r5, #0]
  28d9da:	1c28      	adds	r0, r5, #0
  28d9dc:	2100      	movs	r1, #0
  28d9de:	6bdb      	ldr	r3, [r3, #60]
  28d9e0:	4798      	blx	r3
  28d9e2:	4b82      	ldr	r3, [pc, #520]	(28dbec <_ZN11Application5_DrawEv+0x5f4>)
  28d9e4:	58e3      	ldr	r3, [r4, r3]
  28d9e6:	781b      	ldrb	r3, [r3, #0]
  28d9e8:	2b00      	cmp	r3, #0
  28d9ea:	d100      	bne.n	28d9ee <_ZN11Application5_DrawEv+0x3f6>
  28d9ec:	e6e2      	b.n	28d7b4 <_ZN11Application5_DrawEv+0x1bc>
  28d9ee:	2005      	movs	r0, #5
  28d9f0:	f282 fe02 	bl	5105f8 <_ZN3glf6Thread5SleepEj>
  28d9f4:	e6de      	b.n	28d7b4 <_ZN11Application5_DrawEv+0x1bc>
  28d9f6:	497e      	ldr	r1, [pc, #504]	(28dbf0 <_ZN11Application5_DrawEv+0x5f8>)
  28d9f8:	5863      	ldr	r3, [r4, r1]
  28d9fa:	4689      	mov	r9, r1
  28d9fc:	6818      	ldr	r0, [r3, #0]
  28d9fe:	f0d5 fcb1 	bl	363364 <_ZN7ASprite8Renderer5BeginEv>
  28da02:	6833      	ldr	r3, [r6, #0]
  28da04:	1c30      	adds	r0, r6, #0
  28da06:	695b      	ldr	r3, [r3, #20]
  28da08:	4798      	blx	r3
  28da0a:	f0e5 f8af 	bl	372b6c <_ZN12DebugConsole11getInstanceEv>
  28da0e:	f0e3 fe3f 	bl	371690 <_ZN12DebugConsole6draw2DEv>
  28da12:	4b78      	ldr	r3, [pc, #480]	(28dbf4 <_ZN11Application5_DrawEv+0x5fc>)
  28da14:	19da      	adds	r2, r3, r7
  28da16:	58fd      	ldr	r5, [r7, r3]
  28da18:	4690      	mov	r8, r2
  28da1a:	e004      	b.n	28da26 <_ZN11Application5_DrawEv+0x42e>
  28da1c:	68a8      	ldr	r0, [r5, #8]
  28da1e:	6803      	ldr	r3, [r0, #0]
  28da20:	68db      	ldr	r3, [r3, #12]
  28da22:	4798      	blx	r3
  28da24:	682d      	ldr	r5, [r5, #0]
  28da26:	4545      	cmp	r5, r8
  28da28:	d1f8      	bne.n	28da1c <_ZN11Application5_DrawEv+0x424>
  28da2a:	4b73      	ldr	r3, [pc, #460]	(28dbf8 <_ZN11Application5_DrawEv+0x600>)
  28da2c:	58f8      	ldr	r0, [r7, r3]
  28da2e:	6803      	ldr	r3, [r0, #0]
  28da30:	691b      	ldr	r3, [r3, #16]
  28da32:	4798      	blx	r3
  28da34:	f07b f9a8 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  28da38:	f07a fa64 	bl	307f04 <_ZN13ScriptManager4drawEv>
  28da3c:	f040 f98c 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  28da40:	f040 f9da 	bl	2cddf8 <_ZN12StoryManager4drawEv>
  28da44:	4b6d      	ldr	r3, [pc, #436]	(28dbfc <_ZN11Application5_DrawEv+0x604>)
  28da46:	58e3      	ldr	r3, [r4, r3]
  28da48:	781b      	ldrb	r3, [r3, #0]
  28da4a:	2b00      	cmp	r3, #0
  28da4c:	d073      	beq.n	28db36 <_ZN11Application5_DrawEv+0x53e>
  28da4e:	4b6c      	ldr	r3, [pc, #432]	(28dc00 <_ZN11Application5_DrawEv+0x608>)
  28da50:	58e3      	ldr	r3, [r4, r3]
  28da52:	681d      	ldr	r5, [r3, #0]
  28da54:	2300      	movs	r3, #0
  28da56:	9303      	str	r3, [sp, #12]
  28da58:	2d00      	cmp	r5, #0
  28da5a:	d010      	beq.n	28da7e <_ZN11Application5_DrawEv+0x486>
  28da5c:	682b      	ldr	r3, [r5, #0]
  28da5e:	1c28      	adds	r0, r5, #0
  28da60:	6c5b      	ldr	r3, [r3, #68]
  28da62:	4798      	blx	r3
  28da64:	1d29      	adds	r1, r5, #4
  28da66:	2800      	cmp	r0, #0
  28da68:	d000      	beq.n	28da6c <_ZN11Application5_DrawEv+0x474>
  28da6a:	1c01      	adds	r1, r0, #0
  28da6c:	680b      	ldr	r3, [r1, #0]
  28da6e:	ad0c      	add	r5, sp, #48
  28da70:	1c28      	adds	r0, r5, #0
  28da72:	6ddb      	ldr	r3, [r3, #92]
  28da74:	4798      	blx	r3
  28da76:	68a8      	ldr	r0, [r5, #8]
  28da78:	f7f0 ef8c 	blx	27e994 <_stack+0x1fe994>
  28da7c:	9003      	str	r0, [sp, #12]
  28da7e:	4b61      	ldr	r3, [pc, #388]	(28dc04 <_ZN11Application5_DrawEv+0x60c>)
  28da80:	2101      	movs	r1, #1
  28da82:	4249      	negs	r1, r1
  28da84:	58e5      	ldr	r5, [r4, r3]
  28da86:	4b60      	ldr	r3, [pc, #384]	(28dc08 <_ZN11Application5_DrawEv+0x610>)
  28da88:	1c0a      	adds	r2, r1, #0
  28da8a:	6828      	ldr	r0, [r5, #0]
  28da8c:	191b      	adds	r3, r3, r4
  28da8e:	4698      	mov	r8, r3
  28da90:	f7ff fbc6 	bl	28d220 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc>
  28da94:	4b5d      	ldr	r3, [pc, #372]	(28dc0c <_ZN11Application5_DrawEv+0x614>)
  28da96:	6828      	ldr	r0, [r5, #0]
  28da98:	58e3      	ldr	r3, [r4, r3]
  28da9a:	6819      	ldr	r1, [r3, #0]
  28da9c:	469b      	mov	fp, r3
  28da9e:	f7f1 ea9e 	blx	27efdc <_stack+0x1fefdc>
  28daa2:	2201      	movs	r2, #1
  28daa4:	2100      	movs	r1, #0
  28daa6:	4252      	negs	r2, r2
  28daa8:	4643      	mov	r3, r8
  28daaa:	465d      	mov	r5, fp
  28daac:	f7ff fbb8 	bl	28d220 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc>
  28dab0:	6828      	ldr	r0, [r5, #0]
  28dab2:	2201      	movs	r2, #1
  28dab4:	4d56      	ldr	r5, [pc, #344]	(28dc10 <_ZN11Application5_DrawEv+0x618>)
  28dab6:	2101      	movs	r1, #1
  28dab8:	4252      	negs	r2, r2
  28daba:	4643      	mov	r3, r8
  28dabc:	f7ff fbb0 	bl	28d220 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc>
  28dac0:	1c30      	adds	r0, r6, #0
  28dac2:	f1d6 fbc1 	bl	464248 <_ZNK6glitch5video12IVideoDriver6getFPSEv>
  28dac6:	1965      	adds	r5, r4, r5
  28dac8:	2101      	movs	r1, #1
  28daca:	1c2b      	adds	r3, r5, #0
  28dacc:	2201      	movs	r2, #1
  28dace:	4249      	negs	r1, r1
  28dad0:	f7fb fb90 	bl	2891f4 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc>
  28dad4:	2100      	movs	r1, #0
  28dad6:	1c30      	adds	r0, r6, #0
  28dad8:	f1d6 fba4 	bl	464224 <_ZNK6glitch5video12IVideoDriver22getPrimitiveCountDrawnEj>
  28dadc:	4b4d      	ldr	r3, [pc, #308]	(28dc14 <_ZN11Application5_DrawEv+0x61c>)
  28dade:	2100      	movs	r1, #0
  28dae0:	2201      	movs	r2, #1
  28dae2:	18e3      	adds	r3, r4, r3
  28dae4:	f7ff fc98 	bl	28d418 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc>
  28dae8:	1c30      	adds	r0, r6, #0
  28daea:	f1d6 fb95 	bl	464218 <_ZNK6glitch5video12IVideoDriver16getDrawCallCountEv>
  28daee:	1c2b      	adds	r3, r5, #0
  28daf0:	2101      	movs	r1, #1
  28daf2:	2201      	movs	r2, #1
  28daf4:	f7ff fc90 	bl	28d418 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc>
  28daf8:	4b47      	ldr	r3, [pc, #284]	(28dc18 <_ZN11Application5_DrawEv+0x620>)
  28dafa:	58e3      	ldr	r3, [r4, r3]
  28dafc:	6819      	ldr	r1, [r3, #0]
  28dafe:	6898      	ldr	r0, [r3, #8]
  28db00:	68da      	ldr	r2, [r3, #12]
  28db02:	691d      	ldr	r5, [r3, #16]
  28db04:	1a40      	subs	r0, r0, r1
  28db06:	6959      	ldr	r1, [r3, #20]
  28db08:	69db      	ldr	r3, [r3, #28]
  28db0a:	1080      	asrs	r0, r0, #2
  28db0c:	1a69      	subs	r1, r5, r1
  28db0e:	3b04      	subs	r3, #4
  28db10:	1089      	asrs	r1, r1, #2
  28db12:	1a9b      	subs	r3, r3, r2
  28db14:	1840      	adds	r0, r0, r1
  28db16:	00db      	lsls	r3, r3, #3
  28db18:	18c0      	adds	r0, r0, r3
  28db1a:	4b40      	ldr	r3, [pc, #256]	(28dc1c <_ZN11Application5_DrawEv+0x624>)
  28db1c:	2101      	movs	r1, #1
  28db1e:	4249      	negs	r1, r1
  28db20:	18e3      	adds	r3, r4, r3
  28db22:	2200      	movs	r2, #0
  28db24:	f7fb fb66 	bl	2891f4 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc>
  28db28:	4b3d      	ldr	r3, [pc, #244]	(28dc20 <_ZN11Application5_DrawEv+0x628>)
  28db2a:	9803      	ldr	r0, [sp, #12]
  28db2c:	2101      	movs	r1, #1
  28db2e:	18e3      	adds	r3, r4, r3
  28db30:	2200      	movs	r2, #0
  28db32:	f7fb fb5f 	bl	2891f4 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc>
  28db36:	4648      	mov	r0, r9
  28db38:	5823      	ldr	r3, [r4, r0]
  28db3a:	6818      	ldr	r0, [r3, #0]
  28db3c:	f0d7 f950 	bl	364de0 <_ZN7ASprite8Renderer3EndEv>
  28db40:	6833      	ldr	r3, [r6, #0]
  28db42:	1c30      	adds	r0, r6, #0
  28db44:	699b      	ldr	r3, [r3, #24]
  28db46:	4798      	blx	r3
  28db48:	f0c8 f9c8 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  28db4c:	1c05      	adds	r5, r0, #0
  28db4e:	f7f7 fa43 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  28db52:	1c01      	adds	r1, r0, #0
  28db54:	1c28      	adds	r0, r5, #0
  28db56:	f0c7 fd6f 	bl	355638 <_ZN11MenuManager4drawEPK12StateMachine>
  28db5a:	4b32      	ldr	r3, [pc, #200]	(28dc24 <_ZN11Application5_DrawEv+0x62c>)
  28db5c:	5cfb      	ldrb	r3, [r7, r3]
  28db5e:	2b00      	cmp	r3, #0
  28db60:	d100      	bne.n	28db64 <_ZN11Application5_DrawEv+0x56c>
  28db62:	e5d9      	b.n	28d718 <_ZN11Application5_DrawEv+0x120>
  28db64:	6833      	ldr	r3, [r6, #0]
  28db66:	1c30      	adds	r0, r6, #0
  28db68:	695b      	ldr	r3, [r3, #20]
  28db6a:	4798      	blx	r3
  28db6c:	f0c8 f9b6 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  28db70:	f0c8 ff54 	bl	356a1c <_ZN11MenuManager13drawLowMemoryEv>
  28db74:	6833      	ldr	r3, [r6, #0]
  28db76:	1c30      	adds	r0, r6, #0
  28db78:	699b      	ldr	r3, [r3, #24]
  28db7a:	4798      	blx	r3
  28db7c:	e5cc      	b.n	28d718 <_ZN11Application5_DrawEv+0x120>
  28db7e:	2234      	movs	r2, #52
  28db80:	1952      	adds	r2, r2, r5
  28db82:	1c10      	adds	r0, r2, #0
  28db84:	4690      	mov	r8, r2
  28db86:	f7f1 e844 	blx	27ec10 <_stack+0x1fec10>
  28db8a:	2800      	cmp	r0, #0
  28db8c:	d100      	bne.n	28db90 <_ZN11Application5_DrawEv+0x598>
  28db8e:	e6e1      	b.n	28d954 <_ZN11Application5_DrawEv+0x35c>
  28db90:	2301      	movs	r3, #1
  28db92:	425b      	negs	r3, r3
  28db94:	2238      	movs	r2, #56
  28db96:	54ab      	strb	r3, [r5, r2]
  28db98:	2239      	movs	r2, #57
  28db9a:	54ab      	strb	r3, [r5, r2]
  28db9c:	223a      	movs	r2, #58
  28db9e:	54ab      	strb	r3, [r5, r2]
  28dba0:	223b      	movs	r2, #59
  28dba2:	54ab      	strb	r3, [r5, r2]
  28dba4:	223c      	movs	r2, #60
  28dba6:	54ab      	strb	r3, [r5, r2]
  28dba8:	223d      	movs	r2, #61
  28dbaa:	54ab      	strb	r3, [r5, r2]
  28dbac:	223e      	movs	r2, #62
  28dbae:	54ab      	strb	r3, [r5, r2]
  28dbb0:	223f      	movs	r2, #63
  28dbb2:	54ab      	strb	r3, [r5, r2]
  28dbb4:	2240      	movs	r2, #64
  28dbb6:	54ab      	strb	r3, [r5, r2]
  28dbb8:	2241      	movs	r2, #65
  28dbba:	54ab      	strb	r3, [r5, r2]
  28dbbc:	2242      	movs	r2, #66
  28dbbe:	54ab      	strb	r3, [r5, r2]
  28dbc0:	2243      	movs	r2, #67
  28dbc2:	54ab      	strb	r3, [r5, r2]
  28dbc4:	2244      	movs	r2, #68
  28dbc6:	54ab      	strb	r3, [r5, r2]
  28dbc8:	2245      	movs	r2, #69
  28dbca:	54ab      	strb	r3, [r5, r2]
  28dbcc:	2246      	movs	r2, #70
  28dbce:	54ab      	strb	r3, [r5, r2]
  28dbd0:	2247      	movs	r2, #71
  28dbd2:	54ab      	strb	r3, [r5, r2]
  28dbd4:	4640      	mov	r0, r8
  28dbd6:	f7f1 e93c 	blx	27ee50 <_stack+0x1fee50>
  28dbda:	e6bb      	b.n	28d954 <_ZN11Application5_DrawEv+0x35c>
  28dbdc:	00001fe8 	.word	0x00001fe8
  28dbe0:	0000d7c8 	.word	0x0000d7c8
  28dbe4:	00002b08 	.word	0x00002b08
  28dbe8:	00003138 	.word	0x00003138
  28dbec:	00000968 	.word	0x00000968
  28dbf0:	0000267c 	.word	0x0000267c
  28dbf4:	000179ac 	.word	0x000179ac
  28dbf8:	000179dc 	.word	0x000179dc
  28dbfc:	00000514 	.word	0x00000514
  28dc00:	00002844 	.word	0x00002844
  28dc04:	00001074 	.word	0x00001074
  28dc08:	fff443f4 	.word	0xfff443f4
  28dc0c:	00000c10 	.word	0x00000c10
  28dc10:	fff443fc 	.word	0xfff443fc
  28dc14:	fff44404 	.word	0xfff44404
  28dc18:	0000293c 	.word	0x0000293c
  28dc1c:	fff4440c 	.word	0xfff4440c
  28dc20:	fff44414 	.word	0xfff44414
  28dc24:	00017a02 	.word	0x00017a02
