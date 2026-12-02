/* _ZN13StringManager13loadPackSheetEjj
 * StringManager::loadPackSheet(unsigned int, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49057
 * Address: 0x00366595  Size: 0x3da
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49057
 * Status: analysis listing
 */

00366594 <_ZN13StringManager13loadPackSheetEjj>:
  366594:	b5f0      	push	{r4, r5, r6, r7, lr}
  366596:	465f      	mov	r7, fp
  366598:	4656      	mov	r6, sl
  36659a:	464d      	mov	r5, r9
  36659c:	4644      	mov	r4, r8
  36659e:	b4f0      	push	{r4, r5, r6, r7}
  3665a0:	4bb9      	ldr	r3, [pc, #740]	(366888 <_ZN13StringManager13loadPackSheetEjj+0x2f4>)
  3665a2:	4dba      	ldr	r5, [pc, #744]	(36688c <_ZN13StringManager13loadPackSheetEjj+0x2f8>)
  3665a4:	b0af      	sub	sp, #188
  3665a6:	447b      	add	r3, pc
  3665a8:	9304      	str	r3, [sp, #16]
  3665aa:	595b      	ldr	r3, [r3, r5]
  3665ac:	9011      	str	r0, [sp, #68]
  3665ae:	9804      	ldr	r0, [sp, #16]
  3665b0:	681b      	ldr	r3, [r3, #0]
  3665b2:	9210      	str	r2, [sp, #64]
  3665b4:	0092      	lsls	r2, r2, #2
  3665b6:	932d      	str	r3, [sp, #180]
  3665b8:	4bb5      	ldr	r3, [pc, #724]	(366890 <_ZN13StringManager13loadPackSheetEjj+0x2fc>)
  3665ba:	910b      	str	r1, [sp, #44]
  3665bc:	950e      	str	r5, [sp, #56]
  3665be:	58c3      	ldr	r3, [r0, r3]
  3665c0:	9d0b      	ldr	r5, [sp, #44]
  3665c2:	49b4      	ldr	r1, [pc, #720]	(366894 <_ZN13StringManager13loadPackSheetEjj+0x300>)
  3665c4:	58d2      	ldr	r2, [r2, r3]
  3665c6:	4bb4      	ldr	r3, [pc, #720]	(366898 <_ZN13StringManager13loadPackSheetEjj+0x304>)
  3665c8:	1841      	adds	r1, r0, r1
  3665ca:	ac14      	add	r4, sp, #80
  3665cc:	58c3      	ldr	r3, [r0, r3]
  3665ce:	00a8      	lsls	r0, r5, #2
  3665d0:	58c3      	ldr	r3, [r0, r3]
  3665d2:	1c20      	adds	r0, r4, #0
  3665d4:	f718 ec84 	blx	27eee0 <_stack+0x1feee0>
  3665d8:	f71b ff16 	bl	282408 <_ZN11Application11GetInstanceEv>
  3665dc:	4baf      	ldr	r3, [pc, #700]	(36689c <_ZN13StringManager13loadPackSheetEjj+0x308>)
  3665de:	1c21      	adds	r1, r4, #0
  3665e0:	58c3      	ldr	r3, [r0, r3]
  3665e2:	6b58      	ldr	r0, [r3, #52]
  3665e4:	6803      	ldr	r3, [r0, #0]
  3665e6:	68db      	ldr	r3, [r3, #12]
  3665e8:	4798      	blx	r3
  3665ea:	9001      	str	r0, [sp, #4]
  3665ec:	9901      	ldr	r1, [sp, #4]
  3665ee:	2000      	movs	r0, #0
  3665f0:	2900      	cmp	r1, #0
  3665f2:	d100      	bne.n	3665f6 <_ZN13StringManager13loadPackSheetEjj+0x62>
  3665f4:	e11e      	b.n	366834 <_ZN13StringManager13loadPackSheetEjj+0x2a0>
  3665f6:	680b      	ldr	r3, [r1, #0]
  3665f8:	466d      	mov	r5, sp
  3665fa:	354e      	adds	r5, #78
  3665fc:	9505      	str	r5, [sp, #20]
  3665fe:	68db      	ldr	r3, [r3, #12]
  366600:	1c08      	adds	r0, r1, #0
  366602:	2202      	movs	r2, #2
  366604:	1c29      	adds	r1, r5, #0
  366606:	4798      	blx	r3
  366608:	4668      	mov	r0, sp
  36660a:	2301      	movs	r3, #1
  36660c:	3048      	adds	r0, #72
  36660e:	9312      	str	r3, [sp, #72]
  366610:	9007      	str	r0, [sp, #28]
  366612:	7803      	ldrb	r3, [r0, #0]
  366614:	2b00      	cmp	r3, #0
  366616:	d100      	bne.n	36661a <_ZN13StringManager13loadPackSheetEjj+0x86>
  366618:	e195      	b.n	366946 <_ZN13StringManager13loadPackSheetEjj+0x3b2>
  36661a:	9905      	ldr	r1, [sp, #20]
  36661c:	4aa0      	ldr	r2, [pc, #640]	(3668a0 <_ZN13StringManager13loadPackSheetEjj+0x30c>)
  36661e:	9b04      	ldr	r3, [sp, #16]
  366620:	8808      	ldrh	r0, [r1, #0]
  366622:	920c      	str	r2, [sp, #48]
  366624:	1899      	adds	r1, r3, r2
  366626:	3001      	adds	r0, #1
  366628:	2302      	movs	r3, #2
  36662a:	22a2      	movs	r2, #162
  36662c:	0080      	lsls	r0, r0, #2
  36662e:	f71a ff77 	bl	281520 <_Z11CustomAllocjPKcii>
  366632:	9d05      	ldr	r5, [sp, #20]
  366634:	2100      	movs	r1, #0
  366636:	9006      	str	r0, [sp, #24]
  366638:	882a      	ldrh	r2, [r5, #0]
  36663a:	0092      	lsls	r2, r2, #2
  36663c:	3201      	adds	r2, #1
  36663e:	f718 e98c 	blx	27e958 <_stack+0x1fe958>
  366642:	882b      	ldrh	r3, [r5, #0]
  366644:	2b00      	cmp	r3, #0
  366646:	d100      	bne.n	36664a <_ZN13StringManager13loadPackSheetEjj+0xb6>
  366648:	e0e1      	b.n	36680e <_ZN13StringManager13loadPackSheetEjj+0x27a>
  36664a:	9804      	ldr	r0, [sp, #16]
  36664c:	4b95      	ldr	r3, [pc, #596]	(3668a4 <_ZN13StringManager13loadPackSheetEjj+0x310>)
  36664e:	18c3      	adds	r3, r0, r3
  366650:	6859      	ldr	r1, [r3, #4]
  366652:	689a      	ldr	r2, [r3, #8]
  366654:	68dd      	ldr	r5, [r3, #12]
  366656:	6918      	ldr	r0, [r3, #16]
  366658:	695b      	ldr	r3, [r3, #20]
  36665a:	950a      	str	r5, [sp, #40]
  36665c:	9d04      	ldr	r5, [sp, #16]
  36665e:	930f      	str	r3, [sp, #60]
  366660:	4b91      	ldr	r3, [pc, #580]	(3668a8 <_ZN13StringManager13loadPackSheetEjj+0x314>)
  366662:	9009      	str	r0, [sp, #36]
  366664:	9804      	ldr	r0, [sp, #16]
  366666:	18ed      	adds	r5, r5, r3
  366668:	4b90      	ldr	r3, [pc, #576]	(3668ac <_ZN13StringManager13loadPackSheetEjj+0x318>)
  36666a:	9103      	str	r1, [sp, #12]
  36666c:	2100      	movs	r1, #0
  36666e:	9208      	str	r2, [sp, #32]
  366670:	9102      	str	r1, [sp, #8]
  366672:	466a      	mov	r2, sp
  366674:	4689      	mov	r9, r1
  366676:	18c0      	adds	r0, r0, r3
  366678:	216c      	movs	r1, #108
  36667a:	324c      	adds	r2, #76
  36667c:	46a8      	mov	r8, r5
  36667e:	4682      	mov	sl, r0
  366680:	3554      	adds	r5, #84
  366682:	468b      	mov	fp, r1
  366684:	9200      	str	r2, [sp, #0]
  366686:	950d      	str	r5, [sp, #52]
  366688:	44d3      	add	fp, sl
  36668a:	9a01      	ldr	r2, [sp, #4]
  36668c:	9900      	ldr	r1, [sp, #0]
  36668e:	6813      	ldr	r3, [r2, #0]
  366690:	1c10      	adds	r0, r2, #0
  366692:	2202      	movs	r2, #2
  366694:	68db      	ldr	r3, [r3, #12]
  366696:	4798      	blx	r3
  366698:	9d07      	ldr	r5, [sp, #28]
  36669a:	2301      	movs	r3, #1
  36669c:	9312      	str	r3, [sp, #72]
  36669e:	782b      	ldrb	r3, [r5, #0]
  3666a0:	2b00      	cmp	r3, #0
  3666a2:	d110      	bne.n	3666c6 <_ZN13StringManager13loadPackSheetEjj+0x132>
  3666a4:	9b00      	ldr	r3, [sp, #0]
  3666a6:	466a      	mov	r2, sp
  3666a8:	324d      	adds	r2, #77
  3666aa:	7810      	ldrb	r0, [r2, #0]
  3666ac:	7819      	ldrb	r1, [r3, #0]
  3666ae:	4041      	eors	r1, r0
  3666b0:	7019      	strb	r1, [r3, #0]
  3666b2:	7810      	ldrb	r0, [r2, #0]
  3666b4:	4041      	eors	r1, r0
  3666b6:	7011      	strb	r1, [r2, #0]
  3666b8:	7818      	ldrb	r0, [r3, #0]
  3666ba:	3a01      	subs	r2, #1
  3666bc:	4041      	eors	r1, r0
  3666be:	7019      	strb	r1, [r3, #0]
  3666c0:	3301      	adds	r3, #1
  3666c2:	4293      	cmp	r3, r2
  3666c4:	d3f1      	bcc.n	3666aa <_ZN13StringManager13loadPackSheetEjj+0x116>
  3666c6:	4640      	mov	r0, r8
  3666c8:	6d43      	ldr	r3, [r0, #84]
  3666ca:	2101      	movs	r1, #1
  3666cc:	420b      	tst	r3, r1
  3666ce:	d100      	bne.n	3666d2 <_ZN13StringManager13loadPackSheetEjj+0x13e>
  3666d0:	e0ee      	b.n	3668b0 <_ZN13StringManager13loadPackSheetEjj+0x31c>
  3666d2:	4645      	mov	r5, r8
  3666d4:	6deb      	ldr	r3, [r5, #92]
  3666d6:	2001      	movs	r0, #1
  3666d8:	4203      	tst	r3, r0
  3666da:	d100      	bne.n	3666de <_ZN13StringManager13loadPackSheetEjj+0x14a>
  3666dc:	e0fc      	b.n	3668d8 <_ZN13StringManager13loadPackSheetEjj+0x344>
  3666de:	4641      	mov	r1, r8
  3666e0:	6e4b      	ldr	r3, [r1, #100]
  3666e2:	2201      	movs	r2, #1
  3666e4:	4213      	tst	r3, r2
  3666e6:	d100      	bne.n	3666ea <_ZN13StringManager13loadPackSheetEjj+0x156>
  3666e8:	e10b      	b.n	366902 <_ZN13StringManager13loadPackSheetEjj+0x36e>
  3666ea:	9a01      	ldr	r2, [sp, #4]
  3666ec:	236c      	movs	r3, #108
  3666ee:	4648      	mov	r0, r9
  3666f0:	4645      	mov	r5, r8
  3666f2:	4651      	mov	r1, sl
  3666f4:	54e8      	strb	r0, [r5, r3]
  3666f6:	54c8      	strb	r0, [r1, r3]
  3666f8:	9d00      	ldr	r5, [sp, #0]
  3666fa:	6813      	ldr	r3, [r2, #0]
  3666fc:	4646      	mov	r6, r8
  3666fe:	366c      	adds	r6, #108
  366700:	882a      	ldrh	r2, [r5, #0]
  366702:	68db      	ldr	r3, [r3, #12]
  366704:	1c31      	adds	r1, r6, #0
  366706:	9801      	ldr	r0, [sp, #4]
  366708:	4798      	blx	r3
  36670a:	882b      	ldrh	r3, [r5, #0]
  36670c:	4648      	mov	r0, r9
  36670e:	9903      	ldr	r1, [sp, #12]
  366710:	4443      	add	r3, r8
  366712:	336c      	adds	r3, #108
  366714:	7018      	strb	r0, [r3, #0]
  366716:	1c30      	adds	r0, r6, #0
  366718:	f7ff fc06 	bl	365f28 <_Z7strchrsPcPKc>
  36671c:	1e05      	subs	r5, r0, #0
  36671e:	d100      	bne.n	366722 <_ZN13StringManager13loadPackSheetEjj+0x18e>
  366720:	e10d      	b.n	36693e <_ZN13StringManager13loadPackSheetEjj+0x3aa>
  366722:	9a03      	ldr	r2, [sp, #12]
  366724:	4657      	mov	r7, sl
  366726:	2400      	movs	r4, #0
  366728:	1c31      	adds	r1, r6, #0
  36672a:	4692      	mov	sl, r2
  36672c:	e00c      	b.n	366748 <_ZN13StringManager13loadPackSheetEjj+0x1b4>
  36672e:	2a21      	cmp	r2, #33
  366730:	d03a      	beq.n	3667a8 <_ZN13StringManager13loadPackSheetEjj+0x214>
  366732:	2a3b      	cmp	r2, #59
  366734:	d038      	beq.n	3667a8 <_ZN13StringManager13loadPackSheetEjj+0x214>
  366736:	1c6e      	adds	r6, r5, #1
  366738:	4651      	mov	r1, sl
  36673a:	1c30      	adds	r0, r6, #0
  36673c:	f7ff fbf4 	bl	365f28 <_Z7strchrsPcPKc>
  366740:	1c31      	adds	r1, r6, #0
  366742:	1c05      	adds	r5, r0, #0
  366744:	2800      	cmp	r0, #0
  366746:	d040      	beq.n	3667ca <_ZN13StringManager13loadPackSheetEjj+0x236>
  366748:	1a6e      	subs	r6, r5, r1
  36674a:	465b      	mov	r3, fp
  36674c:	1918      	adds	r0, r3, r4
  36674e:	19a4      	adds	r4, r4, r6
  366750:	1c32      	adds	r2, r6, #0
  366752:	193e      	adds	r6, r7, r4
  366754:	f718 eaaa 	blx	27ecac <_stack+0x1fecac>
  366758:	366c      	adds	r6, #108
  36675a:	4648      	mov	r0, r9
  36675c:	7030      	strb	r0, [r6, #0]
  36675e:	782b      	ldrb	r3, [r5, #0]
  366760:	061a      	lsls	r2, r3, #24
  366762:	1612      	asrs	r2, r2, #24
  366764:	2a3f      	cmp	r2, #63
  366766:	d01f      	beq.n	3667a8 <_ZN13StringManager13loadPackSheetEjj+0x214>
  366768:	2a3f      	cmp	r2, #63
  36676a:	dde0      	ble.n	36672e <_ZN13StringManager13loadPackSheetEjj+0x19a>
  36676c:	2a5c      	cmp	r2, #92
  36676e:	d006      	beq.n	36677e <_ZN13StringManager13loadPackSheetEjj+0x1ea>
  366770:	2a7c      	cmp	r2, #124
  366772:	d1e0      	bne.n	366736 <_ZN13StringManager13loadPackSheetEjj+0x1a2>
  366774:	f7ee f912 	bl	35499c <_ZN11MenuManager19getCharAutoLineFeedEv>
  366778:	3401      	adds	r4, #1
  36677a:	7030      	strb	r0, [r6, #0]
  36677c:	e7db      	b.n	366736 <_ZN13StringManager13loadPackSheetEjj+0x1a2>
  36677e:	3501      	adds	r5, #1
  366780:	782b      	ldrb	r3, [r5, #0]
  366782:	061b      	lsls	r3, r3, #24
  366784:	161b      	asrs	r3, r3, #24
  366786:	2b31      	cmp	r3, #49
  366788:	d066      	beq.n	366858 <_ZN13StringManager13loadPackSheetEjj+0x2c4>
  36678a:	2b5c      	cmp	r3, #92
  36678c:	d061      	beq.n	366852 <_ZN13StringManager13loadPackSheetEjj+0x2be>
  36678e:	2b30      	cmp	r3, #48
  366790:	d1d1      	bne.n	366736 <_ZN13StringManager13loadPackSheetEjj+0x1a2>
  366792:	4643      	mov	r3, r8
  366794:	4659      	mov	r1, fp
  366796:	1908      	adds	r0, r1, r4
  366798:	6d9a      	ldr	r2, [r3, #88]
  36679a:	990a      	ldr	r1, [sp, #40]
  36679c:	f718 ea86 	blx	27ecac <_stack+0x1fecac>
  3667a0:	4640      	mov	r0, r8
  3667a2:	6d83      	ldr	r3, [r0, #88]
  3667a4:	18e4      	adds	r4, r4, r3
  3667a6:	e7c6      	b.n	366736 <_ZN13StringManager13loadPackSheetEjj+0x1a2>
  3667a8:	2201      	movs	r2, #1
  3667aa:	2c00      	cmp	r4, #0
  3667ac:	d008      	beq.n	3667c0 <_ZN13StringManager13loadPackSheetEjj+0x22c>
  3667ae:	1e66      	subs	r6, r4, #1
  3667b0:	19ba      	adds	r2, r7, r6
  3667b2:	326c      	adds	r2, #108
  3667b4:	2100      	movs	r1, #0
  3667b6:	5651      	ldrsb	r1, [r2, r1]
  3667b8:	1c62      	adds	r2, r4, #1
  3667ba:	2920      	cmp	r1, #32
  3667bc:	d100      	bne.n	3667c0 <_ZN13StringManager13loadPackSheetEjj+0x22c>
  3667be:	e0b1      	b.n	366924 <_ZN13StringManager13loadPackSheetEjj+0x390>
  3667c0:	193c      	adds	r4, r7, r4
  3667c2:	346c      	adds	r4, #108
  3667c4:	7023      	strb	r3, [r4, #0]
  3667c6:	1c14      	adds	r4, r2, #0
  3667c8:	e7b5      	b.n	366736 <_ZN13StringManager13loadPackSheetEjj+0x1a2>
  3667ca:	4659      	mov	r1, fp
  3667cc:	1908      	adds	r0, r1, r4
  3667ce:	46ba      	mov	sl, r7
  3667d0:	1c31      	adds	r1, r6, #0
  3667d2:	4454      	add	r4, sl
  3667d4:	464a      	mov	r2, r9
  3667d6:	346c      	adds	r4, #108
  3667d8:	7022      	strb	r2, [r4, #0]
  3667da:	f718 ecde 	blx	27f198 <_stack+0x1ff198>
  3667de:	4658      	mov	r0, fp
  3667e0:	f717 ee56 	blx	27e490 <_stack+0x1fe490>
  3667e4:	9b02      	ldr	r3, [sp, #8]
  3667e6:	9d06      	ldr	r5, [sp, #24]
  3667e8:	9908      	ldr	r1, [sp, #32]
  3667ea:	009c      	lsls	r4, r3, #2
  3667ec:	192c      	adds	r4, r5, r4
  3667ee:	6021      	str	r1, [r4, #0]
  3667f0:	9a00      	ldr	r2, [sp, #0]
  3667f2:	8813      	ldrh	r3, [r2, #0]
  3667f4:	2b00      	cmp	r3, #0
  3667f6:	d13a      	bne.n	36686e <_ZN13StringManager13loadPackSheetEjj+0x2da>
  3667f8:	9b02      	ldr	r3, [sp, #8]
  3667fa:	9805      	ldr	r0, [sp, #20]
  3667fc:	3301      	adds	r3, #1
  3667fe:	041b      	lsls	r3, r3, #16
  366800:	0c1b      	lsrs	r3, r3, #16
  366802:	9302      	str	r3, [sp, #8]
  366804:	9902      	ldr	r1, [sp, #8]
  366806:	8803      	ldrh	r3, [r0, #0]
  366808:	428b      	cmp	r3, r1
  36680a:	d900      	bls.n	36680e <_ZN13StringManager13loadPackSheetEjj+0x27a>
  36680c:	e73d      	b.n	36668a <_ZN13StringManager13loadPackSheetEjj+0xf6>
  36680e:	9d06      	ldr	r5, [sp, #24]
  366810:	009b      	lsls	r3, r3, #2
  366812:	2200      	movs	r2, #0
  366814:	515a      	str	r2, [r3, r5]
  366816:	980b      	ldr	r0, [sp, #44]
  366818:	9910      	ldr	r1, [sp, #64]
  36681a:	9a11      	ldr	r2, [sp, #68]
  36681c:	0043      	lsls	r3, r0, #1
  36681e:	181b      	adds	r3, r3, r0
  366820:	009b      	lsls	r3, r3, #2
  366822:	181b      	adds	r3, r3, r0
  366824:	185b      	adds	r3, r3, r1
  366826:	3302      	adds	r3, #2
  366828:	009b      	lsls	r3, r3, #2
  36682a:	509d      	str	r5, [r3, r2]
  36682c:	9801      	ldr	r0, [sp, #4]
  36682e:	f71b fc5d 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  366832:	2001      	movs	r0, #1
  366834:	9d04      	ldr	r5, [sp, #16]
  366836:	990e      	ldr	r1, [sp, #56]
  366838:	9a2d      	ldr	r2, [sp, #180]
  36683a:	586b      	ldr	r3, [r5, r1]
  36683c:	681b      	ldr	r3, [r3, #0]
  36683e:	429a      	cmp	r2, r3
  366840:	d000      	beq.n	366844 <_ZN13StringManager13loadPackSheetEjj+0x2b0>
  366842:	e092      	b.n	36696a <_ZN13StringManager13loadPackSheetEjj+0x3d6>
  366844:	b02f      	add	sp, #188
  366846:	bc3c      	pop	{r2, r3, r4, r5}
  366848:	4690      	mov	r8, r2
  36684a:	4699      	mov	r9, r3
  36684c:	46a2      	mov	sl, r4
  36684e:	46ab      	mov	fp, r5
  366850:	bdf0      	pop	{r4, r5, r6, r7, pc}
  366852:	7033      	strb	r3, [r6, #0]
  366854:	3401      	adds	r4, #1
  366856:	e76e      	b.n	366736 <_ZN13StringManager13loadPackSheetEjj+0x1a2>
  366858:	4643      	mov	r3, r8
  36685a:	4659      	mov	r1, fp
  36685c:	1908      	adds	r0, r1, r4
  36685e:	6e1a      	ldr	r2, [r3, #96]
  366860:	9909      	ldr	r1, [sp, #36]
  366862:	f718 ea24 	blx	27ecac <_stack+0x1fecac>
  366866:	4640      	mov	r0, r8
  366868:	6e03      	ldr	r3, [r0, #96]
  36686a:	18e4      	adds	r4, r4, r3
  36686c:	e763      	b.n	366736 <_ZN13StringManager13loadPackSheetEjj+0x1a2>
  36686e:	9b04      	ldr	r3, [sp, #16]
  366870:	9d0c      	ldr	r5, [sp, #48]
  366872:	22f0      	movs	r2, #240
  366874:	3001      	adds	r0, #1
  366876:	1959      	adds	r1, r3, r5
  366878:	2302      	movs	r3, #2
  36687a:	f71a fe51 	bl	281520 <_Z11CustomAllocjPKcii>
  36687e:	4659      	mov	r1, fp
  366880:	6020      	str	r0, [r4, #0]
  366882:	f718 e8be 	blx	27ea00 <_stack+0x1fea00>
  366886:	e7b7      	b.n	3667f8 <_ZN13StringManager13loadPackSheetEjj+0x264>
  366888:	0030d5de 	.word	0x0030d5de
  36688c:	00002ec8 	.word	0x00002ec8
  366890:	000014e0 	.word	0x000014e0
  366894:	fff511ac 	.word	0xfff511ac
  366898:	00000da8 	.word	0x00000da8
  36689c:	000179bc 	.word	0x000179bc
  3668a0:	fff511b4 	.word	0xfff511b4
  3668a4:	fffc99e0 	.word	0xfffc99e0
  3668a8:	00434f54 	.word	0x00434f54
  3668ac:	00435354 	.word	0x00435354
  3668b0:	980d      	ldr	r0, [sp, #52]
  3668b2:	f718 e9ae 	blx	27ec10 <_stack+0x1fec10>
  3668b6:	2800      	cmp	r0, #0
  3668b8:	d100      	bne.n	3668bc <_ZN13StringManager13loadPackSheetEjj+0x328>
  3668ba:	e70a      	b.n	3666d2 <_ZN13StringManager13loadPackSheetEjj+0x13e>
  3668bc:	980a      	ldr	r0, [sp, #40]
  3668be:	f717 ede8 	blx	27e490 <_stack+0x1fe490>
  3668c2:	4642      	mov	r2, r8
  3668c4:	6590      	str	r0, [r2, #88]
  3668c6:	4645      	mov	r5, r8
  3668c8:	980d      	ldr	r0, [sp, #52]
  3668ca:	f718 eac2 	blx	27ee50 <_stack+0x1fee50>
  3668ce:	6deb      	ldr	r3, [r5, #92]
  3668d0:	2001      	movs	r0, #1
  3668d2:	4203      	tst	r3, r0
  3668d4:	d000      	beq.n	3668d8 <_ZN13StringManager13loadPackSheetEjj+0x344>
  3668d6:	e702      	b.n	3666de <_ZN13StringManager13loadPackSheetEjj+0x14a>
  3668d8:	4644      	mov	r4, r8
  3668da:	345c      	adds	r4, #92
  3668dc:	1c20      	adds	r0, r4, #0
  3668de:	f718 e998 	blx	27ec10 <_stack+0x1fec10>
  3668e2:	2800      	cmp	r0, #0
  3668e4:	d100      	bne.n	3668e8 <_ZN13StringManager13loadPackSheetEjj+0x354>
  3668e6:	e6fa      	b.n	3666de <_ZN13StringManager13loadPackSheetEjj+0x14a>
  3668e8:	9809      	ldr	r0, [sp, #36]
  3668ea:	f717 edd2 	blx	27e490 <_stack+0x1fe490>
  3668ee:	6628      	str	r0, [r5, #96]
  3668f0:	1c20      	adds	r0, r4, #0
  3668f2:	f718 eaae 	blx	27ee50 <_stack+0x1fee50>
  3668f6:	4641      	mov	r1, r8
  3668f8:	6e4b      	ldr	r3, [r1, #100]
  3668fa:	2201      	movs	r2, #1
  3668fc:	4213      	tst	r3, r2
  3668fe:	d000      	beq.n	366902 <_ZN13StringManager13loadPackSheetEjj+0x36e>
  366900:	e6f3      	b.n	3666ea <_ZN13StringManager13loadPackSheetEjj+0x156>
  366902:	4644      	mov	r4, r8
  366904:	3464      	adds	r4, #100
  366906:	1c20      	adds	r0, r4, #0
  366908:	f718 e982 	blx	27ec10 <_stack+0x1fec10>
  36690c:	2800      	cmp	r0, #0
  36690e:	d100      	bne.n	366912 <_ZN13StringManager13loadPackSheetEjj+0x37e>
  366910:	e6eb      	b.n	3666ea <_ZN13StringManager13loadPackSheetEjj+0x156>
  366912:	980f      	ldr	r0, [sp, #60]
  366914:	f717 edbc 	blx	27e490 <_stack+0x1fe490>
  366918:	4643      	mov	r3, r8
  36691a:	6698      	str	r0, [r3, #104]
  36691c:	1c20      	adds	r0, r4, #0
  36691e:	f718 ea98 	blx	27ee50 <_stack+0x1fee50>
  366922:	e6e2      	b.n	3666ea <_ZN13StringManager13loadPackSheetEjj+0x156>
  366924:	4643      	mov	r3, r8
  366926:	4659      	mov	r1, fp
  366928:	6e9a      	ldr	r2, [r3, #104]
  36692a:	1988      	adds	r0, r1, r6
  36692c:	990f      	ldr	r1, [sp, #60]
  36692e:	f718 e9be 	blx	27ecac <_stack+0x1fecac>
  366932:	4640      	mov	r0, r8
  366934:	6e84      	ldr	r4, [r0, #104]
  366936:	782b      	ldrb	r3, [r5, #0]
  366938:	1934      	adds	r4, r6, r4
  36693a:	1c62      	adds	r2, r4, #1
  36693c:	e740      	b.n	3667c0 <_ZN13StringManager13loadPackSheetEjj+0x22c>
  36693e:	4658      	mov	r0, fp
  366940:	2400      	movs	r4, #0
  366942:	1c31      	adds	r1, r6, #0
  366944:	e745      	b.n	3667d2 <_ZN13StringManager13loadPackSheetEjj+0x23e>
  366946:	9b05      	ldr	r3, [sp, #20]
  366948:	466a      	mov	r2, sp
  36694a:	324f      	adds	r2, #79
  36694c:	7810      	ldrb	r0, [r2, #0]
  36694e:	7819      	ldrb	r1, [r3, #0]
  366950:	4041      	eors	r1, r0
  366952:	7019      	strb	r1, [r3, #0]
  366954:	7810      	ldrb	r0, [r2, #0]
  366956:	4041      	eors	r1, r0
  366958:	7011      	strb	r1, [r2, #0]
  36695a:	7818      	ldrb	r0, [r3, #0]
  36695c:	3a01      	subs	r2, #1
  36695e:	4041      	eors	r1, r0
  366960:	7019      	strb	r1, [r3, #0]
  366962:	3301      	adds	r3, #1
  366964:	4293      	cmp	r3, r2
  366966:	d3f1      	bcc.n	36694c <_ZN13StringManager13loadPackSheetEjj+0x3b8>
  366968:	e657      	b.n	36661a <_ZN13StringManager13loadPackSheetEjj+0x86>
  36696a:	f717 ef72 	blx	27e850 <_stack+0x1fe850>
