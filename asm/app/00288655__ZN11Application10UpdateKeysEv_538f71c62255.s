/* _ZN11Application10UpdateKeysEv
 * Application::UpdateKeys()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61526
 * Address: 0x00288655  Size: 0x3a4
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61526
 * Status: analysis listing
 */

00288654 <_ZN11Application10UpdateKeysEv>:
  288654:	b5f0      	push	{r4, r5, r6, r7, lr}
  288656:	4657      	mov	r7, sl
  288658:	464e      	mov	r6, r9
  28865a:	4645      	mov	r5, r8
  28865c:	b4e0      	push	{r5, r6, r7}
  28865e:	b08e      	sub	sp, #56
  288660:	1c06      	adds	r6, r0, #0
  288662:	f28c fd83 	bl	51516c <_ZN3glf3App11GetInputMgrEv>
  288666:	2100      	movs	r1, #0
  288668:	4680      	mov	r8, r0
  28866a:	f289 fe97 	bl	51239c <_ZN3glf12InputManager11GetKeyboardEj>
  28866e:	2100      	movs	r1, #0
  288670:	1c07      	adds	r7, r0, #0
  288672:	4640      	mov	r0, r8
  288674:	f289 fe98 	bl	5123a8 <_ZN3glf12InputManager8GetMouseEj>
  288678:	4cb7      	ldr	r4, [pc, #732]	(288958 <_ZN11Application10UpdateKeysEv+0x304>)
  28867a:	4bb8      	ldr	r3, [pc, #736]	(28895c <_ZN11Application10UpdateKeysEv+0x308>)
  28867c:	2201      	movs	r2, #1
  28867e:	447c      	add	r4, pc
  288680:	58e3      	ldr	r3, [r4, r3]
  288682:	1c05      	adds	r5, r0, #0
  288684:	681b      	ldr	r3, [r3, #0]
  288686:	469a      	mov	sl, r3
  288688:	236a      	movs	r3, #106
  28868a:	5cc3      	ldrb	r3, [r0, r3]
  28868c:	4213      	tst	r3, r2
  28868e:	d03a      	beq.n	288706 <_ZN11Application10UpdateKeysEv+0xb2>
  288690:	0798      	lsls	r0, r3, #30
  288692:	d438      	bmi.n	288706 <_ZN11Application10UpdateKeysEv+0xb2>
  288694:	a90b      	add	r1, sp, #44
  288696:	2303      	movs	r3, #3
  288698:	604b      	str	r3, [r1, #4]
  28869a:	4bb1      	ldr	r3, [pc, #708]	(288960 <_ZN11Application10UpdateKeysEv+0x30c>)
  28869c:	608a      	str	r2, [r1, #8]
  28869e:	4650      	mov	r0, sl
  2886a0:	58e3      	ldr	r3, [r4, r3]
  2886a2:	3308      	adds	r3, #8
  2886a4:	930b      	str	r3, [sp, #44]
  2886a6:	f0e8 fca9 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2886aa:	4bae      	ldr	r3, [pc, #696]	(288964 <_ZN11Application10UpdateKeysEv+0x310>)
  2886ac:	58e3      	ldr	r3, [r4, r3]
  2886ae:	3308      	adds	r3, #8
  2886b0:	930b      	str	r3, [sp, #44]
  2886b2:	696b      	ldr	r3, [r5, #20]
  2886b4:	2b00      	cmp	r3, #0
  2886b6:	d140      	bne.n	28873a <_ZN11Application10UpdateKeysEv+0xe6>
  2886b8:	4bab      	ldr	r3, [pc, #684]	(288968 <_ZN11Application10UpdateKeysEv+0x314>)
  2886ba:	58e3      	ldr	r3, [r4, r3]
  2886bc:	4699      	mov	r9, r3
  2886be:	781b      	ldrb	r3, [r3, #0]
  2886c0:	2b00      	cmp	r3, #0
  2886c2:	d100      	bne.n	2886c6 <_ZN11Application10UpdateKeysEv+0x72>
  2886c4:	e0ab      	b.n	28881e <_ZN11Application10UpdateKeysEv+0x1ca>
  2886c6:	69aa      	ldr	r2, [r5, #24]
  2886c8:	88d0      	ldrh	r0, [r2, #6]
  2886ca:	1c13      	adds	r3, r2, #0
  2886cc:	891b      	ldrh	r3, [r3, #8]
  2886ce:	469c      	mov	ip, r3
  2886d0:	2362      	movs	r3, #98
  2886d2:	5cea      	ldrb	r2, [r5, r3]
  2886d4:	2301      	movs	r3, #1
  2886d6:	421a      	tst	r2, r3
  2886d8:	d138      	bne.n	28874c <_ZN11Application10UpdateKeysEv+0xf8>
  2886da:	4650      	mov	r0, sl
  2886dc:	4641      	mov	r1, r8
  2886de:	f0e8 fdc1 	bl	371264 <_ZN12EventManager12updateEventsERN3glf12InputManagerE>
  2886e2:	23bd      	movs	r3, #189
  2886e4:	005b      	lsls	r3, r3, #1
  2886e6:	5cfb      	ldrb	r3, [r7, r3]
  2886e8:	07d8      	lsls	r0, r3, #31
  2886ea:	d545      	bpl.n	288778 <_ZN11Application10UpdateKeysEv+0x124>
  2886ec:	0799      	lsls	r1, r3, #30
  2886ee:	d443      	bmi.n	288778 <_ZN11Application10UpdateKeysEv+0x124>
  2886f0:	6833      	ldr	r3, [r6, #0]
  2886f2:	1c30      	adds	r0, r6, #0
  2886f4:	6adb      	ldr	r3, [r3, #44]
  2886f6:	4798      	blx	r3
  2886f8:	2001      	movs	r0, #1
  2886fa:	b00e      	add	sp, #56
  2886fc:	bc1c      	pop	{r2, r3, r4}
  2886fe:	4690      	mov	r8, r2
  288700:	4699      	mov	r9, r3
  288702:	46a2      	mov	sl, r4
  288704:	bdf0      	pop	{r4, r5, r6, r7, pc}
  288706:	2366      	movs	r3, #102
  288708:	5ceb      	ldrb	r3, [r5, r3]
  28870a:	07d8      	lsls	r0, r3, #31
  28870c:	d5d1      	bpl.n	2886b2 <_ZN11Application10UpdateKeysEv+0x5e>
  28870e:	0799      	lsls	r1, r3, #30
  288710:	d4cf      	bmi.n	2886b2 <_ZN11Application10UpdateKeysEv+0x5e>
  288712:	a908      	add	r1, sp, #32
  288714:	2303      	movs	r3, #3
  288716:	604b      	str	r3, [r1, #4]
  288718:	4b91      	ldr	r3, [pc, #580]	(288960 <_ZN11Application10UpdateKeysEv+0x30c>)
  28871a:	4650      	mov	r0, sl
  28871c:	58e3      	ldr	r3, [r4, r3]
  28871e:	3308      	adds	r3, #8
  288720:	9308      	str	r3, [sp, #32]
  288722:	2301      	movs	r3, #1
  288724:	425b      	negs	r3, r3
  288726:	608b      	str	r3, [r1, #8]
  288728:	f0e8 fc68 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  28872c:	4b8d      	ldr	r3, [pc, #564]	(288964 <_ZN11Application10UpdateKeysEv+0x310>)
  28872e:	58e3      	ldr	r3, [r4, r3]
  288730:	3308      	adds	r3, #8
  288732:	9308      	str	r3, [sp, #32]
  288734:	696b      	ldr	r3, [r5, #20]
  288736:	2b00      	cmp	r3, #0
  288738:	d0be      	beq.n	2886b8 <_ZN11Application10UpdateKeysEv+0x64>
  28873a:	69ab      	ldr	r3, [r5, #24]
  28873c:	88d8      	ldrh	r0, [r3, #6]
  28873e:	891b      	ldrh	r3, [r3, #8]
  288740:	469c      	mov	ip, r3
  288742:	2362      	movs	r3, #98
  288744:	5cea      	ldrb	r2, [r5, r3]
  288746:	2301      	movs	r3, #1
  288748:	421a      	tst	r2, r3
  28874a:	d0c6      	beq.n	2886da <_ZN11Application10UpdateKeysEv+0x86>
  28874c:	2502      	movs	r5, #2
  28874e:	422a      	tst	r2, r5
  288750:	d1c3      	bne.n	2886da <_ZN11Application10UpdateKeysEv+0x86>
  288752:	4a86      	ldr	r2, [pc, #536]	(28896c <_ZN11Application10UpdateKeysEv+0x318>)
  288754:	a903      	add	r1, sp, #12
  288756:	608b      	str	r3, [r1, #8]
  288758:	58a2      	ldr	r2, [r4, r2]
  28875a:	730b      	strb	r3, [r1, #12]
  28875c:	4663      	mov	r3, ip
  28875e:	3208      	adds	r2, #8
  288760:	81c8      	strh	r0, [r1, #14]
  288762:	820b      	strh	r3, [r1, #16]
  288764:	604d      	str	r5, [r1, #4]
  288766:	4650      	mov	r0, sl
  288768:	9203      	str	r2, [sp, #12]
  28876a:	f0e8 fc47 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  28876e:	4b7d      	ldr	r3, [pc, #500]	(288964 <_ZN11Application10UpdateKeysEv+0x310>)
  288770:	58e3      	ldr	r3, [r4, r3]
  288772:	3308      	adds	r3, #8
  288774:	9303      	str	r3, [sp, #12]
  288776:	e7b0      	b.n	2886da <_ZN11Application10UpdateKeysEv+0x86>
  288778:	23d1      	movs	r3, #209
  28877a:	005b      	lsls	r3, r3, #1
  28877c:	5cfb      	ldrb	r3, [r7, r3]
  28877e:	07d9      	lsls	r1, r3, #31
  288780:	d507      	bpl.n	288792 <_ZN11Application10UpdateKeysEv+0x13e>
  288782:	079a      	lsls	r2, r3, #30
  288784:	d405      	bmi.n	288792 <_ZN11Application10UpdateKeysEv+0x13e>
  288786:	6833      	ldr	r3, [r6, #0]
  288788:	1c30      	adds	r0, r6, #0
  28878a:	6b1b      	ldr	r3, [r3, #48]
  28878c:	4798      	blx	r3
  28878e:	2001      	movs	r0, #1
  288790:	e7b3      	b.n	2886fa <_ZN11Application10UpdateKeysEv+0xa6>
  288792:	23d5      	movs	r3, #213
  288794:	005b      	lsls	r3, r3, #1
  288796:	5cfb      	ldrb	r3, [r7, r3]
  288798:	2201      	movs	r2, #1
  28879a:	401a      	ands	r2, r3
  28879c:	4694      	mov	ip, r2
  28879e:	d10f      	bne.n	2887c0 <_ZN11Application10UpdateKeysEv+0x16c>
  2887a0:	22d7      	movs	r2, #215
  2887a2:	0052      	lsls	r2, r2, #1
  2887a4:	5cb9      	ldrb	r1, [r7, r2]
  2887a6:	2001      	movs	r0, #1
  2887a8:	4008      	ands	r0, r1
  2887aa:	4680      	mov	r8, r0
  2887ac:	d011      	beq.n	2887d2 <_ZN11Application10UpdateKeysEv+0x17e>
  2887ae:	078a      	lsls	r2, r1, #30
  2887b0:	d40f      	bmi.n	2887d2 <_ZN11Application10UpdateKeysEv+0x17e>
  2887b2:	6833      	ldr	r3, [r6, #0]
  2887b4:	1c30      	adds	r0, r6, #0
  2887b6:	2152      	movs	r1, #82
  2887b8:	6a9b      	ldr	r3, [r3, #40]
  2887ba:	4798      	blx	r3
  2887bc:	2001      	movs	r0, #1
  2887be:	e79c      	b.n	2886fa <_ZN11Application10UpdateKeysEv+0xa6>
  2887c0:	0798      	lsls	r0, r3, #30
  2887c2:	d4ed      	bmi.n	2887a0 <_ZN11Application10UpdateKeysEv+0x14c>
  2887c4:	6833      	ldr	r3, [r6, #0]
  2887c6:	1c30      	adds	r0, r6, #0
  2887c8:	2104      	movs	r1, #4
  2887ca:	6a9b      	ldr	r3, [r3, #40]
  2887cc:	4798      	blx	r3
  2887ce:	2001      	movs	r0, #1
  2887d0:	e793      	b.n	2886fa <_ZN11Application10UpdateKeysEv+0xa6>
  2887d2:	2095      	movs	r0, #149
  2887d4:	0040      	lsls	r0, r0, #1
  2887d6:	5c3d      	ldrb	r5, [r7, r0]
  2887d8:	07ea      	lsls	r2, r5, #31
  2887da:	d50a      	bpl.n	2887f2 <_ZN11Application10UpdateKeysEv+0x19e>
  2887dc:	07a8      	lsls	r0, r5, #30
  2887de:	d408      	bmi.n	2887f2 <_ZN11Application10UpdateKeysEv+0x19e>
  2887e0:	f7f9 fe12 	bl	282408 <_ZN11Application11GetInstanceEv>
  2887e4:	4b62      	ldr	r3, [pc, #392]	(288970 <_ZN11Application10UpdateKeysEv+0x31c>)
  2887e6:	58c0      	ldr	r0, [r0, r3]
  2887e8:	6803      	ldr	r3, [r0, #0]
  2887ea:	6b5b      	ldr	r3, [r3, #52]
  2887ec:	4798      	blx	r3
  2887ee:	2001      	movs	r0, #1
  2887f0:	e783      	b.n	2886fa <_ZN11Application10UpdateKeysEv+0xa6>
  2887f2:	25af      	movs	r5, #175
  2887f4:	006d      	lsls	r5, r5, #1
  2887f6:	5d7a      	ldrb	r2, [r7, r5]
  2887f8:	07d0      	lsls	r0, r2, #31
  2887fa:	d507      	bpl.n	28880c <_ZN11Application10UpdateKeysEv+0x1b8>
  2887fc:	0790      	lsls	r0, r2, #30
  2887fe:	d405      	bmi.n	28880c <_ZN11Application10UpdateKeysEv+0x1b8>
  288800:	f02b f892 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  288804:	f02a fe18 	bl	2b3438 <_ZNK16SceneNodeManager6reportEv>
  288808:	2001      	movs	r0, #1
  28880a:	e776      	b.n	2886fa <_ZN11Application10UpdateKeysEv+0xa6>
  28880c:	25ad      	movs	r5, #173
  28880e:	006d      	lsls	r5, r5, #1
  288810:	5d7a      	ldrb	r2, [r7, r5]
  288812:	07d0      	lsls	r0, r2, #31
  288814:	d51d      	bpl.n	288852 <_ZN11Application10UpdateKeysEv+0x1fe>
  288816:	0790      	lsls	r0, r2, #30
  288818:	d41b      	bmi.n	288852 <_ZN11Application10UpdateKeysEv+0x1fe>
  28881a:	2001      	movs	r0, #1
  28881c:	e76d      	b.n	2886fa <_ZN11Application10UpdateKeysEv+0xa6>
  28881e:	4a55      	ldr	r2, [pc, #340]	(288974 <_ZN11Application10UpdateKeysEv+0x320>)
  288820:	4b55      	ldr	r3, [pc, #340]	(288978 <_ZN11Application10UpdateKeysEv+0x324>)
  288822:	4856      	ldr	r0, [pc, #344]	(28897c <_ZN11Application10UpdateKeysEv+0x328>)
  288824:	4956      	ldr	r1, [pc, #344]	(288980 <_ZN11Application10UpdateKeysEv+0x32c>)
  288826:	18a2      	adds	r2, r4, r2
  288828:	9200      	str	r2, [sp, #0]
  28882a:	18e3      	adds	r3, r4, r3
  28882c:	2281      	movs	r2, #129
  28882e:	1820      	adds	r0, r4, r0
  288830:	1861      	adds	r1, r4, r1
  288832:	3340      	adds	r3, #64
  288834:	0052      	lsls	r2, r2, #1
  288836:	f289 fa8d 	bl	511d54 <_ZN3glf7Console7PrintlnEPKcz>
  28883a:	2301      	movs	r3, #1
  28883c:	464a      	mov	r2, r9
  28883e:	7013      	strb	r3, [r2, #0]
  288840:	69aa      	ldr	r2, [r5, #24]
  288842:	6969      	ldr	r1, [r5, #20]
  288844:	1c13      	adds	r3, r2, #0
  288846:	88d0      	ldrh	r0, [r2, #6]
  288848:	2900      	cmp	r1, #0
  28884a:	d000      	beq.n	28884e <_ZN11Application10UpdateKeysEv+0x1fa>
  28884c:	e777      	b.n	28873e <_ZN11Application10UpdateKeysEv+0xea>
  28884e:	1c13      	adds	r3, r2, #0
  288850:	e73c      	b.n	2886cc <_ZN11Application10UpdateKeysEv+0x78>
  288852:	4662      	mov	r2, ip
  288854:	2a00      	cmp	r2, #0
  288856:	d00e      	beq.n	288876 <_ZN11Application10UpdateKeysEv+0x222>
  288858:	079a      	lsls	r2, r3, #30
  28885a:	d40c      	bmi.n	288876 <_ZN11Application10UpdateKeysEv+0x222>
  28885c:	f7ff fede 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  288860:	6844      	ldr	r4, [r0, #4]
  288862:	3401      	adds	r4, #1
  288864:	2c05      	cmp	r4, #5
  288866:	dcd8      	bgt.n	28881a <_ZN11Application10UpdateKeysEv+0x1c6>
  288868:	f7ff fed8 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  28886c:	1c21      	adds	r1, r4, #0
  28886e:	f041 fb09 	bl	2c9e84 <_ZN18WantedLevelManager14setWantedLevelEi>
  288872:	2001      	movs	r0, #1
  288874:	e741      	b.n	2886fa <_ZN11Application10UpdateKeysEv+0xa6>
  288876:	4643      	mov	r3, r8
  288878:	2b00      	cmp	r3, #0
  28887a:	d00d      	beq.n	288898 <_ZN11Application10UpdateKeysEv+0x244>
  28887c:	078b      	lsls	r3, r1, #30
  28887e:	d40b      	bmi.n	288898 <_ZN11Application10UpdateKeysEv+0x244>
  288880:	f7ff fecc 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  288884:	6844      	ldr	r4, [r0, #4]
  288886:	3c01      	subs	r4, #1
  288888:	d4c7      	bmi.n	28881a <_ZN11Application10UpdateKeysEv+0x1c6>
  28888a:	f7ff fec7 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  28888e:	1c21      	adds	r1, r4, #0
  288890:	f041 fb04 	bl	2c9e9c <_ZN18WantedLevelManager16forceWantedLevelEi>
  288894:	2001      	movs	r0, #1
  288896:	e730      	b.n	2886fa <_ZN11Application10UpdateKeysEv+0xa6>
  288898:	23d3      	movs	r3, #211
  28889a:	005b      	lsls	r3, r3, #1
  28889c:	5cfb      	ldrb	r3, [r7, r3]
  28889e:	07d8      	lsls	r0, r3, #31
  2888a0:	d530      	bpl.n	288904 <_ZN11Application10UpdateKeysEv+0x2b0>
  2888a2:	0798      	lsls	r0, r3, #30
  2888a4:	d42e      	bmi.n	288904 <_ZN11Application10UpdateKeysEv+0x2b0>
  2888a6:	f080 fa6f 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2888aa:	f07e fe81 	bl	3075b0 <_ZNK13ScriptManager27getFirstAvailableCheckpointEv>
  2888ae:	1c05      	adds	r5, r0, #0
  2888b0:	f080 fa6a 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2888b4:	f07e fe50 	bl	307558 <_ZNK13ScriptManager17getVehicleToStealEv>
  2888b8:	4b32      	ldr	r3, [pc, #200]	(288984 <_ZN11Application10UpdateKeysEv+0x330>)
  2888ba:	1c01      	adds	r1, r0, #0
  2888bc:	58e3      	ldr	r3, [r4, r3]
  2888be:	681c      	ldr	r4, [r3, #0]
  2888c0:	1c23      	adds	r3, r4, #0
  2888c2:	1e5a      	subs	r2, r3, #1
  2888c4:	4193      	sbcs	r3, r2
  2888c6:	2d00      	cmp	r5, #0
  2888c8:	d05e      	beq.n	288988 <_ZN11Application10UpdateKeysEv+0x334>
  2888ca:	2b00      	cmp	r3, #0
  2888cc:	d05c      	beq.n	288988 <_ZN11Application10UpdateKeysEv+0x334>
  2888ce:	6823      	ldr	r3, [r4, #0]
  2888d0:	1c20      	adds	r0, r4, #0
  2888d2:	6c5b      	ldr	r3, [r3, #68]
  2888d4:	4798      	blx	r3
  2888d6:	2800      	cmp	r0, #0
  2888d8:	d100      	bne.n	2888dc <_ZN11Application10UpdateKeysEv+0x288>
  2888da:	e085      	b.n	2889e8 <_ZN11Application10UpdateKeysEv+0x394>
  2888dc:	6823      	ldr	r3, [r4, #0]
  2888de:	1c20      	adds	r0, r4, #0
  2888e0:	6c5b      	ldr	r3, [r3, #68]
  2888e2:	4798      	blx	r3
  2888e4:	6803      	ldr	r3, [r0, #0]
  2888e6:	1c29      	adds	r1, r5, #0
  2888e8:	6f9b      	ldr	r3, [r3, #120]
  2888ea:	4798      	blx	r3
  2888ec:	6823      	ldr	r3, [r4, #0]
  2888ee:	1c20      	adds	r0, r4, #0
  2888f0:	6c5b      	ldr	r3, [r3, #68]
  2888f2:	4798      	blx	r3
  2888f4:	6803      	ldr	r3, [r0, #0]
  2888f6:	69db      	ldr	r3, [r3, #28]
  2888f8:	2100      	movs	r1, #0
  2888fa:	4798      	blx	r3
  2888fc:	f006 f9de 	bl	28ecbc <_ZN9GS3DStuff13streamingInitEv>
  288900:	2001      	movs	r0, #1
  288902:	e6fa      	b.n	2886fa <_ZN11Application10UpdateKeysEv+0xa6>
  288904:	23cd      	movs	r3, #205
  288906:	005b      	lsls	r3, r3, #1
  288908:	5cfb      	ldrb	r3, [r7, r3]
  28890a:	07d9      	lsls	r1, r3, #31
  28890c:	d40e      	bmi.n	28892c <_ZN11Application10UpdateKeysEv+0x2d8>
  28890e:	23cf      	movs	r3, #207
  288910:	005b      	lsls	r3, r3, #1
  288912:	5cfb      	ldrb	r3, [r7, r3]
  288914:	07da      	lsls	r2, r3, #31
  288916:	d512      	bpl.n	28893e <_ZN11Application10UpdateKeysEv+0x2ea>
  288918:	079a      	lsls	r2, r3, #30
  28891a:	d410      	bmi.n	28893e <_ZN11Application10UpdateKeysEv+0x2ea>
  28891c:	f080 fa34 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  288920:	2101      	movs	r1, #1
  288922:	4249      	negs	r1, r1
  288924:	f07e ffe6 	bl	3078f4 <_ZN13ScriptManager20rewindRunningScriptsEi>
  288928:	2001      	movs	r0, #1
  28892a:	e6e6      	b.n	2886fa <_ZN11Application10UpdateKeysEv+0xa6>
  28892c:	0799      	lsls	r1, r3, #30
  28892e:	d4ee      	bmi.n	28890e <_ZN11Application10UpdateKeysEv+0x2ba>
  288930:	f080 fa2a 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  288934:	2183      	movs	r1, #131
  288936:	f07e fe73 	bl	307620 <_ZN13ScriptManager19reachRunningCommandEi>
  28893a:	2001      	movs	r0, #1
  28893c:	e6dd      	b.n	2886fa <_ZN11Application10UpdateKeysEv+0xa6>
  28893e:	239f      	movs	r3, #159
  288940:	005b      	lsls	r3, r3, #1
  288942:	5cfb      	ldrb	r3, [r7, r3]
  288944:	2201      	movs	r2, #1
  288946:	2000      	movs	r0, #0
  288948:	4213      	tst	r3, r2
  28894a:	d100      	bne.n	28894e <_ZN11Application10UpdateKeysEv+0x2fa>
  28894c:	e6d5      	b.n	2886fa <_ZN11Application10UpdateKeysEv+0xa6>
  28894e:	0858      	lsrs	r0, r3, #1
  288950:	2101      	movs	r1, #1
  288952:	4048      	eors	r0, r1
  288954:	4010      	ands	r0, r2
  288956:	e6d0      	b.n	2886fa <_ZN11Application10UpdateKeysEv+0xa6>
  288958:	003eb506 	.word	0x003eb506
  28895c:	00000504 	.word	0x00000504
  288960:	00000fb8 	.word	0x00000fb8
  288964:	0000092c 	.word	0x0000092c
  288968:	00002fe8 	.word	0x00002fe8
  28896c:	000008c8 	.word	0x000008c8
  288970:	000179bc 	.word	0x000179bc
  288974:	fff43b00 	.word	0xfff43b00
  288978:	fff4387c 	.word	0xfff4387c
  28897c:	fff43aac 	.word	0xfff43aac
  288980:	fff43abc 	.word	0xfff43abc
  288984:	00002844 	.word	0x00002844
  288988:	2900      	cmp	r1, #0
  28898a:	d008      	beq.n	28899e <_ZN11Application10UpdateKeysEv+0x34a>
  28898c:	2b00      	cmp	r3, #0
  28898e:	d006      	beq.n	28899e <_ZN11Application10UpdateKeysEv+0x34a>
  288990:	6823      	ldr	r3, [r4, #0]
  288992:	1c20      	adds	r0, r4, #0
  288994:	6e5b      	ldr	r3, [r3, #100]
  288996:	4798      	blx	r3
  288998:	1d20      	adds	r0, r4, #4
  28899a:	6863      	ldr	r3, [r4, #4]
  28899c:	e7ab      	b.n	2888f6 <_ZN11Application10UpdateKeysEv+0x2a2>
  28899e:	6823      	ldr	r3, [r4, #0]
  2889a0:	1c20      	adds	r0, r4, #0
  2889a2:	6c5b      	ldr	r3, [r3, #68]
  2889a4:	4798      	blx	r3
  2889a6:	2800      	cmp	r0, #0
  2889a8:	d100      	bne.n	2889ac <_ZN11Application10UpdateKeysEv+0x358>
  2889aa:	e736      	b.n	28881a <_ZN11Application10UpdateKeysEv+0x1c6>
  2889ac:	f045 f9d4 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2889b0:	6883      	ldr	r3, [r0, #8]
  2889b2:	2b00      	cmp	r3, #0
  2889b4:	d100      	bne.n	2889b8 <_ZN11Application10UpdateKeysEv+0x364>
  2889b6:	e730      	b.n	28881a <_ZN11Application10UpdateKeysEv+0x1c6>
  2889b8:	f045 f9ce 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2889bc:	6880      	ldr	r0, [r0, #8]
  2889be:	f05e fba3 	bl	2e7108 <_ZNK4Race13getCheckpointEv>
  2889c2:	2800      	cmp	r0, #0
  2889c4:	d100      	bne.n	2889c8 <_ZN11Application10UpdateKeysEv+0x374>
  2889c6:	e728      	b.n	28881a <_ZN11Application10UpdateKeysEv+0x1c6>
  2889c8:	6823      	ldr	r3, [r4, #0]
  2889ca:	1c20      	adds	r0, r4, #0
  2889cc:	6c5b      	ldr	r3, [r3, #68]
  2889ce:	4798      	blx	r3
  2889d0:	6803      	ldr	r3, [r0, #0]
  2889d2:	1c05      	adds	r5, r0, #0
  2889d4:	6f9e      	ldr	r6, [r3, #120]
  2889d6:	f045 f9bf 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2889da:	6880      	ldr	r0, [r0, #8]
  2889dc:	f05e fb94 	bl	2e7108 <_ZNK4Race13getCheckpointEv>
  2889e0:	1c01      	adds	r1, r0, #0
  2889e2:	1c28      	adds	r0, r5, #0
  2889e4:	47b0      	blx	r6
  2889e6:	e781      	b.n	2888ec <_ZN11Application10UpdateKeysEv+0x298>
  2889e8:	6823      	ldr	r3, [r4, #0]
  2889ea:	1c20      	adds	r0, r4, #0
  2889ec:	1c29      	adds	r1, r5, #0
  2889ee:	6e5b      	ldr	r3, [r3, #100]
  2889f0:	4798      	blx	r3
  2889f2:	1d20      	adds	r0, r4, #4
  2889f4:	6863      	ldr	r3, [r4, #4]
  2889f6:	e77e      	b.n	2888f6 <_ZN11Application10UpdateKeysEv+0x2a2>
