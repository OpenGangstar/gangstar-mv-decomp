/* _ZN9Character5driveERKN6glitch4core8vector3dIfEE
 * Character::drive(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48501
 * Address: 0x00315601  Size: 0x2b0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48501
 * Status: analysis listing
 */

00315600 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE>:
  315600:	b5f0      	push	{r4, r5, r6, r7, lr}
  315602:	465f      	mov	r7, fp
  315604:	4656      	mov	r6, sl
  315606:	464d      	mov	r5, r9
  315608:	4644      	mov	r4, r8
  31560a:	b4f0      	push	{r4, r5, r6, r7}
  31560c:	4aa0      	ldr	r2, [pc, #640]	(315890 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x290>)
  31560e:	4ba1      	ldr	r3, [pc, #644]	(315894 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x294>)
  315610:	b095      	sub	sp, #84
  315612:	5882      	ldr	r2, [r0, r2]
  315614:	447b      	add	r3, pc
  315616:	1c04      	adds	r4, r0, #0
  315618:	05d1      	lsls	r1, r2, #23
  31561a:	d500      	bpl.n	31561e <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x1e>
  31561c:	e11e      	b.n	31585c <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x25c>
  31561e:	26ab      	movs	r6, #171
  315620:	00f6      	lsls	r6, r6, #3
  315622:	59a1      	ldr	r1, [r4, r6]
  315624:	ad11      	add	r5, sp, #68
  315626:	1c28      	adds	r0, r5, #0
  315628:	680b      	ldr	r3, [r1, #0]
  31562a:	2700      	movs	r7, #0
  31562c:	6ddb      	ldr	r3, [r3, #92]
  31562e:	4798      	blx	r3
  315630:	4b99      	ldr	r3, [pc, #612]	(315898 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x298>)
  315632:	9911      	ldr	r1, [sp, #68]
  315634:	58e0      	ldr	r0, [r4, r3]
  315636:	f769 e936 	blx	27e8a4 <_stack+0x1fe8a4>
  31563a:	23a3      	movs	r3, #163
  31563c:	00db      	lsls	r3, r3, #3
  31563e:	6869      	ldr	r1, [r5, #4]
  315640:	4681      	mov	r9, r0
  315642:	58e0      	ldr	r0, [r4, r3]
  315644:	f769 e92e 	blx	27e8a4 <_stack+0x1fe8a4>
  315648:	4b94      	ldr	r3, [pc, #592]	(31589c <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x29c>)
  31564a:	68a9      	ldr	r1, [r5, #8]
  31564c:	4683      	mov	fp, r0
  31564e:	58e0      	ldr	r0, [r4, r3]
  315650:	f769 e928 	blx	27e8a4 <_stack+0x1fe8a4>
  315654:	ad0e      	add	r5, sp, #56
  315656:	a90b      	add	r1, sp, #44
  315658:	465b      	mov	r3, fp
  31565a:	606b      	str	r3, [r5, #4]
  31565c:	60a8      	str	r0, [r5, #8]
  31565e:	4680      	mov	r8, r0
  315660:	464a      	mov	r2, r9
  315662:	1c28      	adds	r0, r5, #0
  315664:	604f      	str	r7, [r1, #4]
  315666:	608f      	str	r7, [r1, #8]
  315668:	920e      	str	r2, [sp, #56]
  31566a:	970b      	str	r7, [sp, #44]
  31566c:	f7fe fa8a 	bl	313b84 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_.clone.4>
  315670:	59a1      	ldr	r1, [r4, r6]
  315672:	aa08      	add	r2, sp, #32
  315674:	1c10      	adds	r0, r2, #0
  315676:	680b      	ldr	r3, [r1, #0]
  315678:	4692      	mov	sl, r2
  31567a:	6e9b      	ldr	r3, [r3, #104]
  31567c:	4798      	blx	r3
  31567e:	9908      	ldr	r1, [sp, #32]
  315680:	980e      	ldr	r0, [sp, #56]
  315682:	f769 ed84 	blx	27f18c <_stack+0x1ff18c>
  315686:	4653      	mov	r3, sl
  315688:	9000      	str	r0, [sp, #0]
  31568a:	6859      	ldr	r1, [r3, #4]
  31568c:	6868      	ldr	r0, [r5, #4]
  31568e:	f769 ed7e 	blx	27f18c <_stack+0x1ff18c>
  315692:	1c01      	adds	r1, r0, #0
  315694:	9800      	ldr	r0, [sp, #0]
  315696:	f769 eca2 	blx	27efdc <_stack+0x1fefdc>
  31569a:	4652      	mov	r2, sl
  31569c:	9000      	str	r0, [sp, #0]
  31569e:	6891      	ldr	r1, [r2, #8]
  3156a0:	68a8      	ldr	r0, [r5, #8]
  3156a2:	f769 ed74 	blx	27f18c <_stack+0x1ff18c>
  3156a6:	1c01      	adds	r1, r0, #0
  3156a8:	9800      	ldr	r0, [sp, #0]
  3156aa:	f769 ec98 	blx	27efdc <_stack+0x1fefdc>
  3156ae:	4649      	mov	r1, r9
  3156b0:	4682      	mov	sl, r0
  3156b2:	4648      	mov	r0, r9
  3156b4:	f769 ed6a 	blx	27f18c <_stack+0x1ff18c>
  3156b8:	4659      	mov	r1, fp
  3156ba:	1c05      	adds	r5, r0, #0
  3156bc:	4658      	mov	r0, fp
  3156be:	f769 ed66 	blx	27f18c <_stack+0x1ff18c>
  3156c2:	1c01      	adds	r1, r0, #0
  3156c4:	1c28      	adds	r0, r5, #0
  3156c6:	f769 ec8a 	blx	27efdc <_stack+0x1fefdc>
  3156ca:	4641      	mov	r1, r8
  3156cc:	1c05      	adds	r5, r0, #0
  3156ce:	4640      	mov	r0, r8
  3156d0:	f769 ed5c 	blx	27f18c <_stack+0x1ff18c>
  3156d4:	1c01      	adds	r1, r0, #0
  3156d6:	1c28      	adds	r0, r5, #0
  3156d8:	f769 ec80 	blx	27efdc <_stack+0x1fefdc>
  3156dc:	f769 eafe 	blx	27ecdc <_stack+0x1fecdc>
  3156e0:	4b6a      	ldr	r3, [pc, #424]	(31588c <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x28c>)
  3156e2:	4a69      	ldr	r2, [pc, #420]	(315888 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x288>)
  3156e4:	9000      	str	r0, [sp, #0]
  3156e6:	9101      	str	r1, [sp, #4]
  3156e8:	f769 ea8c 	blx	27ec04 <_stack+0x1fec04>
  3156ec:	1c3d      	adds	r5, r7, #0
  3156ee:	2800      	cmp	r0, #0
  3156f0:	d036      	beq.n	315760 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x160>
  3156f2:	1c28      	adds	r0, r5, #0
  3156f4:	496a      	ldr	r1, [pc, #424]	(3158a0 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x2a0>)
  3156f6:	f769 ecde 	blx	27f0b4 <_stack+0x1ff0b4>
  3156fa:	1c05      	adds	r5, r0, #0
  3156fc:	4650      	mov	r0, sl
  3156fe:	2100      	movs	r1, #0
  315700:	f769 ea6e 	blx	27ebe0 <_stack+0x1febe0>
  315704:	2800      	cmp	r0, #0
  315706:	d020      	beq.n	31574a <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x14a>
  315708:	23ab      	movs	r3, #171
  31570a:	00db      	lsls	r3, r3, #3
  31570c:	58e0      	ldr	r0, [r4, r3]
  31570e:	2388      	movs	r3, #136
  315710:	005b      	lsls	r3, r3, #1
  315712:	6802      	ldr	r2, [r0, #0]
  315714:	2100      	movs	r1, #0
  315716:	58d3      	ldr	r3, [r2, r3]
  315718:	1c2a      	adds	r2, r5, #0
  31571a:	4798      	blx	r3
  31571c:	4b61      	ldr	r3, [pc, #388]	(3158a4 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x2a4>)
  31571e:	58e3      	ldr	r3, [r4, r3]
  315720:	2b04      	cmp	r3, #4
  315722:	d00b      	beq.n	31573c <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x13c>
  315724:	23ab      	movs	r3, #171
  315726:	00db      	lsls	r3, r3, #3
  315728:	58e0      	ldr	r0, [r4, r3]
  31572a:	4b59      	ldr	r3, [pc, #356]	(315890 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x290>)
  31572c:	58e3      	ldr	r3, [r4, r3]
  31572e:	075a      	lsls	r2, r3, #29
  315730:	d500      	bpl.n	315734 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x134>
  315732:	e07d      	b.n	315830 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x230>
  315734:	21fc      	movs	r1, #252
  315736:	0589      	lsls	r1, r1, #22
  315738:	f030 fb42 	bl	345dc0 <_ZN7Vehicle10accelerateEf>
  31573c:	b015      	add	sp, #84
  31573e:	bc3c      	pop	{r2, r3, r4, r5}
  315740:	4690      	mov	r8, r2
  315742:	4699      	mov	r9, r3
  315744:	46a2      	mov	sl, r4
  315746:	46ab      	mov	fp, r5
  315748:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31574a:	23ab      	movs	r3, #171
  31574c:	00db      	lsls	r3, r3, #3
  31574e:	58e0      	ldr	r0, [r4, r3]
  315750:	2388      	movs	r3, #136
  315752:	005b      	lsls	r3, r3, #1
  315754:	6802      	ldr	r2, [r0, #0]
  315756:	2101      	movs	r1, #1
  315758:	58d3      	ldr	r3, [r2, r3]
  31575a:	1c2a      	adds	r2, r5, #0
  31575c:	4798      	blx	r3
  31575e:	e7dd      	b.n	31571c <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x11c>
  315760:	59a1      	ldr	r1, [r4, r6]
  315762:	ad05      	add	r5, sp, #20
  315764:	1c28      	adds	r0, r5, #0
  315766:	680b      	ldr	r3, [r1, #0]
  315768:	6e9b      	ldr	r3, [r3, #104]
  31576a:	4798      	blx	r3
  31576c:	9905      	ldr	r1, [sp, #20]
  31576e:	2380      	movs	r3, #128
  315770:	061b      	lsls	r3, r3, #24
  315772:	18c9      	adds	r1, r1, r3
  315774:	4648      	mov	r0, r9
  315776:	f769 ed0a 	blx	27f18c <_stack+0x1ff18c>
  31577a:	6869      	ldr	r1, [r5, #4]
  31577c:	2280      	movs	r2, #128
  31577e:	0612      	lsls	r2, r2, #24
  315780:	1889      	adds	r1, r1, r2
  315782:	4681      	mov	r9, r0
  315784:	4658      	mov	r0, fp
  315786:	f769 ed02 	blx	27f18c <_stack+0x1ff18c>
  31578a:	1c01      	adds	r1, r0, #0
  31578c:	4648      	mov	r0, r9
  31578e:	f769 ec26 	blx	27efdc <_stack+0x1fefdc>
  315792:	68a9      	ldr	r1, [r5, #8]
  315794:	2380      	movs	r3, #128
  315796:	061b      	lsls	r3, r3, #24
  315798:	18c9      	adds	r1, r1, r3
  31579a:	4681      	mov	r9, r0
  31579c:	4640      	mov	r0, r8
  31579e:	f769 ecf6 	blx	27f18c <_stack+0x1ff18c>
  3157a2:	1c01      	adds	r1, r0, #0
  3157a4:	4648      	mov	r0, r9
  3157a6:	f769 ec1a 	blx	27efdc <_stack+0x1fefdc>
  3157aa:	4681      	mov	r9, r0
  3157ac:	9800      	ldr	r0, [sp, #0]
  3157ae:	9901      	ldr	r1, [sp, #4]
  3157b0:	f768 efbe 	blx	27e730 <_stack+0x1fe730>
  3157b4:	9000      	str	r0, [sp, #0]
  3157b6:	9101      	str	r1, [sp, #4]
  3157b8:	59a1      	ldr	r1, [r4, r6]
  3157ba:	ad02      	add	r5, sp, #8
  3157bc:	1c28      	adds	r0, r5, #0
  3157be:	680b      	ldr	r3, [r1, #0]
  3157c0:	6e9b      	ldr	r3, [r3, #104]
  3157c2:	4798      	blx	r3
  3157c4:	9902      	ldr	r1, [sp, #8]
  3157c6:	686e      	ldr	r6, [r5, #4]
  3157c8:	68ad      	ldr	r5, [r5, #8]
  3157ca:	1c08      	adds	r0, r1, #0
  3157cc:	f769 ecde 	blx	27f18c <_stack+0x1ff18c>
  3157d0:	1c31      	adds	r1, r6, #0
  3157d2:	4680      	mov	r8, r0
  3157d4:	1c30      	adds	r0, r6, #0
  3157d6:	f769 ecda 	blx	27f18c <_stack+0x1ff18c>
  3157da:	1c01      	adds	r1, r0, #0
  3157dc:	4640      	mov	r0, r8
  3157de:	f769 ebfe 	blx	27efdc <_stack+0x1fefdc>
  3157e2:	1c29      	adds	r1, r5, #0
  3157e4:	1c06      	adds	r6, r0, #0
  3157e6:	1c28      	adds	r0, r5, #0
  3157e8:	f769 ecd0 	blx	27f18c <_stack+0x1ff18c>
  3157ec:	1c01      	adds	r1, r0, #0
  3157ee:	1c30      	adds	r0, r6, #0
  3157f0:	f769 ebf4 	blx	27efdc <_stack+0x1fefdc>
  3157f4:	f769 ea72 	blx	27ecdc <_stack+0x1fecdc>
  3157f8:	f768 ef9a 	blx	27e730 <_stack+0x1fe730>
  3157fc:	f769 e9d2 	blx	27eba4 <_stack+0x1feba4>
  315800:	2180      	movs	r1, #128
  315802:	0609      	lsls	r1, r1, #24
  315804:	1845      	adds	r5, r0, r1
  315806:	9800      	ldr	r0, [sp, #0]
  315808:	9901      	ldr	r1, [sp, #4]
  31580a:	f769 e9cc 	blx	27eba4 <_stack+0x1feba4>
  31580e:	1c01      	adds	r1, r0, #0
  315810:	1c28      	adds	r0, r5, #0
  315812:	f769 ecbc 	blx	27f18c <_stack+0x1ff18c>
  315816:	1c01      	adds	r1, r0, #0
  315818:	4648      	mov	r0, r9
  31581a:	f769 ec4c 	blx	27f0b4 <_stack+0x1ff0b4>
  31581e:	4922      	ldr	r1, [pc, #136]	(3158a8 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x2a8>)
  315820:	1c06      	adds	r6, r0, #0
  315822:	f769 e9de 	blx	27ebe0 <_stack+0x1febe0>
  315826:	2800      	cmp	r0, #0
  315828:	d005      	beq.n	315836 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x236>
  31582a:	25fe      	movs	r5, #254
  31582c:	05ad      	lsls	r5, r5, #22
  31582e:	e765      	b.n	3156fc <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0xfc>
  315830:	21fe      	movs	r1, #254
  315832:	0589      	lsls	r1, r1, #22
  315834:	e780      	b.n	315738 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x138>
  315836:	21fe      	movs	r1, #254
  315838:	1c30      	adds	r0, r6, #0
  31583a:	0589      	lsls	r1, r1, #22
  31583c:	f769 e9d0 	blx	27ebe0 <_stack+0x1febe0>
  315840:	1c3d      	adds	r5, r7, #0
  315842:	2800      	cmp	r0, #0
  315844:	d100      	bne.n	315848 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x248>
  315846:	e754      	b.n	3156f2 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0xf2>
  315848:	1c30      	adds	r0, r6, #0
  31584a:	f769 e844 	blx	27e8d4 <_stack+0x1fe8d4>
  31584e:	4914      	ldr	r1, [pc, #80]	(3158a0 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x2a0>)
  315850:	1c05      	adds	r5, r0, #0
  315852:	f768 eff2 	blx	27e838 <_stack+0x1fe838>
  315856:	2800      	cmp	r0, #0
  315858:	d1e7      	bne.n	31582a <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x22a>
  31585a:	e74a      	b.n	3156f2 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0xf2>
  31585c:	4a13      	ldr	r2, [pc, #76]	(3158ac <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x2ac>)
  31585e:	589b      	ldr	r3, [r3, r2]
  315860:	6818      	ldr	r0, [r3, #0]
  315862:	6803      	ldr	r3, [r0, #0]
  315864:	6c5b      	ldr	r3, [r3, #68]
  315866:	4798      	blx	r3
  315868:	2800      	cmp	r0, #0
  31586a:	d100      	bne.n	31586e <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x26e>
  31586c:	e6d7      	b.n	31561e <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x1e>
  31586e:	23ab      	movs	r3, #171
  315870:	00db      	lsls	r3, r3, #3
  315872:	58e1      	ldr	r1, [r4, r3]
  315874:	23c0      	movs	r3, #192
  315876:	005b      	lsls	r3, r3, #1
  315878:	58c8      	ldr	r0, [r1, r3]
  31587a:	2280      	movs	r2, #128
  31587c:	0552      	lsls	r2, r2, #21
  31587e:	4302      	orrs	r2, r0
  315880:	50ca      	str	r2, [r1, r3]
  315882:	e6cc      	b.n	31561e <_ZN9Character5driveERKN6glitch4core8vector3dIfEE+0x1e>
  315884:	46c0      	nop			(mov r8, r8)
  315886:	46c0      	nop			(mov r8, r8)
  315888:	9999999a 	.word	0x9999999a
  31588c:	3fb99999 	.word	0x3fb99999
  315890:	00000584 	.word	0x00000584
  315894:	0035e570 	.word	0x0035e570
  315898:	00000514 	.word	0x00000514
  31589c:	0000051c 	.word	0x0000051c
  3158a0:	3fc90fdb 	.word	0x3fc90fdb
  3158a4:	0000049c 	.word	0x0000049c
  3158a8:	bf800000 	.word	0xbf800000
  3158ac:	00002844 	.word	0x00002844
