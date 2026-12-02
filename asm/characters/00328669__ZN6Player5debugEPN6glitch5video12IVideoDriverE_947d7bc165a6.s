/* _ZN6Player5debugEPN6glitch5video12IVideoDriverE
 * Player::debug(glitch::video::IVideoDriver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66251
 * Address: 0x00328669  Size: 0x260
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66251
 * Status: analysis listing
 */

00328668 <_ZN6Player5debugEPN6glitch5video12IVideoDriverE>:
  328668:	b5f0      	push	{r4, r5, r6, r7, lr}
  32866a:	465f      	mov	r7, fp
  32866c:	4656      	mov	r6, sl
  32866e:	464d      	mov	r5, r9
  328670:	4644      	mov	r4, r8
  328672:	b4f0      	push	{r4, r5, r6, r7}
  328674:	1d05      	adds	r5, r0, #4
  328676:	b0b7      	sub	sp, #220
  328678:	4c8e      	ldr	r4, [pc, #568]	(3288b4 <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x24c>)
  32867a:	1c06      	adds	r6, r0, #0
  32867c:	1c28      	adds	r0, r5, #0
  32867e:	f7ec fb11 	bl	314ca4 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE>
  328682:	4b8d      	ldr	r3, [pc, #564]	(3288b8 <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x250>)
  328684:	447c      	add	r4, pc
  328686:	58e3      	ldr	r3, [r4, r3]
  328688:	781b      	ldrb	r3, [r3, #0]
  32868a:	2b00      	cmp	r3, #0
  32868c:	d100      	bne.n	328690 <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x28>
  32868e:	e0a8      	b.n	3287e2 <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x17a>
  328690:	2400      	movs	r4, #0
  328692:	aa2d      	add	r2, sp, #180
  328694:	af30      	add	r7, sp, #192
  328696:	6054      	str	r4, [r2, #4]
  328698:	6094      	str	r4, [r2, #8]
  32869a:	9430      	str	r4, [sp, #192]
  32869c:	607c      	str	r4, [r7, #4]
  32869e:	60bc      	str	r4, [r7, #8]
  3286a0:	942d      	str	r4, [sp, #180]
  3286a2:	ab2a      	add	r3, sp, #168
  3286a4:	469a      	mov	sl, r3
  3286a6:	6873      	ldr	r3, [r6, #4]
  3286a8:	4650      	mov	r0, sl
  3286aa:	1c29      	adds	r1, r5, #0
  3286ac:	6ddb      	ldr	r3, [r3, #92]
  3286ae:	4690      	mov	r8, r2
  3286b0:	4798      	blx	r3
  3286b2:	4652      	mov	r2, sl
  3286b4:	6850      	ldr	r0, [r2, #4]
  3286b6:	1c21      	adds	r1, r4, #0
  3286b8:	f756 ec90 	blx	27efdc <_stack+0x1fefdc>
  3286bc:	4653      	mov	r3, sl
  3286be:	4683      	mov	fp, r0
  3286c0:	497e      	ldr	r1, [pc, #504]	(3288bc <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x254>)
  3286c2:	6898      	ldr	r0, [r3, #8]
  3286c4:	f756 ec8a 	blx	27efdc <_stack+0x1fefdc>
  3286c8:	aa27      	add	r2, sp, #156
  3286ca:	4682      	mov	sl, r0
  3286cc:	1c21      	adds	r1, r4, #0
  3286ce:	982a      	ldr	r0, [sp, #168]
  3286d0:	4691      	mov	r9, r2
  3286d2:	f756 ec84 	blx	27efdc <_stack+0x1fefdc>
  3286d6:	465a      	mov	r2, fp
  3286d8:	464b      	mov	r3, r9
  3286da:	605a      	str	r2, [r3, #4]
  3286dc:	4652      	mov	r2, sl
  3286de:	9027      	str	r0, [sp, #156]
  3286e0:	609a      	str	r2, [r3, #8]
  3286e2:	ab24      	add	r3, sp, #144
  3286e4:	469a      	mov	sl, r3
  3286e6:	6873      	ldr	r3, [r6, #4]
  3286e8:	4650      	mov	r0, sl
  3286ea:	1c29      	adds	r1, r5, #0
  3286ec:	6e9b      	ldr	r3, [r3, #104]
  3286ee:	4798      	blx	r3
  3286f0:	4652      	mov	r2, sl
  3286f2:	6850      	ldr	r0, [r2, #4]
  3286f4:	4972      	ldr	r1, [pc, #456]	(3288c0 <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x258>)
  3286f6:	f756 ed4a 	blx	27f18c <_stack+0x1ff18c>
  3286fa:	4653      	mov	r3, sl
  3286fc:	9007      	str	r0, [sp, #28]
  3286fe:	6898      	ldr	r0, [r3, #8]
  328700:	496f      	ldr	r1, [pc, #444]	(3288c0 <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x258>)
  328702:	f756 ed44 	blx	27f18c <_stack+0x1ff18c>
  328706:	aa21      	add	r2, sp, #132
  328708:	4683      	mov	fp, r0
  32870a:	496d      	ldr	r1, [pc, #436]	(3288c0 <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x258>)
  32870c:	9824      	ldr	r0, [sp, #144]
  32870e:	4692      	mov	sl, r2
  328710:	f756 ed3c 	blx	27f18c <_stack+0x1ff18c>
  328714:	9a07      	ldr	r2, [sp, #28]
  328716:	4653      	mov	r3, sl
  328718:	9021      	str	r0, [sp, #132]
  32871a:	605a      	str	r2, [r3, #4]
  32871c:	465a      	mov	r2, fp
  32871e:	609a      	str	r2, [r3, #8]
  328720:	2301      	movs	r3, #1
  328722:	4642      	mov	r2, r8
  328724:	9300      	str	r3, [sp, #0]
  328726:	2300      	movs	r3, #0
  328728:	9301      	str	r3, [sp, #4]
  32872a:	9203      	str	r2, [sp, #12]
  32872c:	9304      	str	r3, [sp, #16]
  32872e:	9305      	str	r3, [sp, #20]
  328730:	1c28      	adds	r0, r5, #0
  328732:	4649      	mov	r1, r9
  328734:	4652      	mov	r2, sl
  328736:	2301      	movs	r3, #1
  328738:	9702      	str	r7, [sp, #8]
  32873a:	f777 fa5b 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  32873e:	2800      	cmp	r0, #0
  328740:	d156      	bne.n	3287f0 <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x188>
  328742:	ab1e      	add	r3, sp, #120
  328744:	469a      	mov	sl, r3
  328746:	6873      	ldr	r3, [r6, #4]
  328748:	4650      	mov	r0, sl
  32874a:	1c29      	adds	r1, r5, #0
  32874c:	6ddb      	ldr	r3, [r3, #92]
  32874e:	4798      	blx	r3
  328750:	4652      	mov	r2, sl
  328752:	6850      	ldr	r0, [r2, #4]
  328754:	1c21      	adds	r1, r4, #0
  328756:	f756 ec42 	blx	27efdc <_stack+0x1fefdc>
  32875a:	4653      	mov	r3, sl
  32875c:	4681      	mov	r9, r0
  32875e:	4957      	ldr	r1, [pc, #348]	(3288bc <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x254>)
  328760:	6898      	ldr	r0, [r3, #8]
  328762:	f756 ec3c 	blx	27efdc <_stack+0x1fefdc>
  328766:	1c21      	adds	r1, r4, #0
  328768:	1c06      	adds	r6, r0, #0
  32876a:	981e      	ldr	r0, [sp, #120]
  32876c:	f756 ec36 	blx	27efdc <_stack+0x1fefdc>
  328770:	2401      	movs	r4, #1
  328772:	4264      	negs	r4, r4
  328774:	ab35      	add	r3, sp, #212
  328776:	ad1b      	add	r5, sp, #108
  328778:	701c      	strb	r4, [r3, #0]
  32877a:	705c      	strb	r4, [r3, #1]
  32877c:	709c      	strb	r4, [r3, #2]
  32877e:	70dc      	strb	r4, [r3, #3]
  328780:	464a      	mov	r2, r9
  328782:	606a      	str	r2, [r5, #4]
  328784:	60ae      	str	r6, [r5, #8]
  328786:	9a35      	ldr	r2, [sp, #212]
  328788:	901b      	str	r0, [sp, #108]
  32878a:	1c39      	adds	r1, r7, #0
  32878c:	1c28      	adds	r0, r5, #0
  32878e:	f769 ffe5 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  328792:	4643      	mov	r3, r8
  328794:	6858      	ldr	r0, [r3, #4]
  328796:	494b      	ldr	r1, [pc, #300]	(3288c4 <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x25c>)
  328798:	f756 ecf8 	blx	27f18c <_stack+0x1ff18c>
  32879c:	6879      	ldr	r1, [r7, #4]
  32879e:	f756 ec1e 	blx	27efdc <_stack+0x1fefdc>
  3287a2:	4642      	mov	r2, r8
  3287a4:	4682      	mov	sl, r0
  3287a6:	4947      	ldr	r1, [pc, #284]	(3288c4 <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x25c>)
  3287a8:	6890      	ldr	r0, [r2, #8]
  3287aa:	f756 ecf0 	blx	27f18c <_stack+0x1ff18c>
  3287ae:	68b9      	ldr	r1, [r7, #8]
  3287b0:	f756 ec14 	blx	27efdc <_stack+0x1fefdc>
  3287b4:	4943      	ldr	r1, [pc, #268]	(3288c4 <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x25c>)
  3287b6:	1c06      	adds	r6, r0, #0
  3287b8:	982d      	ldr	r0, [sp, #180]
  3287ba:	f756 ece8 	blx	27f18c <_stack+0x1ff18c>
  3287be:	9930      	ldr	r1, [sp, #192]
  3287c0:	f756 ec0c 	blx	27efdc <_stack+0x1fefdc>
  3287c4:	ad18      	add	r5, sp, #96
  3287c6:	4653      	mov	r3, sl
  3287c8:	606b      	str	r3, [r5, #4]
  3287ca:	ab34      	add	r3, sp, #208
  3287cc:	701c      	strb	r4, [r3, #0]
  3287ce:	705c      	strb	r4, [r3, #1]
  3287d0:	709c      	strb	r4, [r3, #2]
  3287d2:	70dc      	strb	r4, [r3, #3]
  3287d4:	9018      	str	r0, [sp, #96]
  3287d6:	60ae      	str	r6, [r5, #8]
  3287d8:	1c38      	adds	r0, r7, #0
  3287da:	1c29      	adds	r1, r5, #0
  3287dc:	9a34      	ldr	r2, [sp, #208]
  3287de:	f769 ffbd 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3287e2:	b037      	add	sp, #220
  3287e4:	bc3c      	pop	{r2, r3, r4, r5}
  3287e6:	4690      	mov	r8, r2
  3287e8:	4699      	mov	r9, r3
  3287ea:	46a2      	mov	sl, r4
  3287ec:	46ab      	mov	fp, r5
  3287ee:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3287f0:	6873      	ldr	r3, [r6, #4]
  3287f2:	af15      	add	r7, sp, #84
  3287f4:	1c38      	adds	r0, r7, #0
  3287f6:	6ddb      	ldr	r3, [r3, #92]
  3287f8:	1c29      	adds	r1, r5, #0
  3287fa:	4798      	blx	r3
  3287fc:	6878      	ldr	r0, [r7, #4]
  3287fe:	1c21      	adds	r1, r4, #0
  328800:	f756 ebec 	blx	27efdc <_stack+0x1fefdc>
  328804:	492d      	ldr	r1, [pc, #180]	(3288bc <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x254>)
  328806:	4682      	mov	sl, r0
  328808:	68b8      	ldr	r0, [r7, #8]
  32880a:	f756 ebe8 	blx	27efdc <_stack+0x1fefdc>
  32880e:	aa12      	add	r2, sp, #72
  328810:	1c07      	adds	r7, r0, #0
  328812:	1c21      	adds	r1, r4, #0
  328814:	9815      	ldr	r0, [sp, #84]
  328816:	4690      	mov	r8, r2
  328818:	f756 ebe0 	blx	27efdc <_stack+0x1fefdc>
  32881c:	4652      	mov	r2, sl
  32881e:	4643      	mov	r3, r8
  328820:	605a      	str	r2, [r3, #4]
  328822:	9012      	str	r0, [sp, #72]
  328824:	609f      	str	r7, [r3, #8]
  328826:	6873      	ldr	r3, [r6, #4]
  328828:	af0f      	add	r7, sp, #60
  32882a:	1c38      	adds	r0, r7, #0
  32882c:	6ddb      	ldr	r3, [r3, #92]
  32882e:	1c29      	adds	r1, r5, #0
  328830:	4798      	blx	r3
  328832:	980f      	ldr	r0, [sp, #60]
  328834:	1c21      	adds	r1, r4, #0
  328836:	f756 ebd2 	blx	27efdc <_stack+0x1fefdc>
  32883a:	1c21      	adds	r1, r4, #0
  32883c:	4681      	mov	r9, r0
  32883e:	6878      	ldr	r0, [r7, #4]
  328840:	f756 ebcc 	blx	27efdc <_stack+0x1fefdc>
  328844:	491d      	ldr	r1, [pc, #116]	(3288bc <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x254>)
  328846:	4682      	mov	sl, r0
  328848:	68b8      	ldr	r0, [r7, #8]
  32884a:	f756 ebc8 	blx	27efdc <_stack+0x1fefdc>
  32884e:	6873      	ldr	r3, [r6, #4]
  328850:	ac0c      	add	r4, sp, #48
  328852:	1c07      	adds	r7, r0, #0
  328854:	6e9b      	ldr	r3, [r3, #104]
  328856:	1c20      	adds	r0, r4, #0
  328858:	1c29      	adds	r1, r5, #0
  32885a:	4798      	blx	r3
  32885c:	6860      	ldr	r0, [r4, #4]
  32885e:	4918      	ldr	r1, [pc, #96]	(3288c0 <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x258>)
  328860:	f756 ec94 	blx	27f18c <_stack+0x1ff18c>
  328864:	1c01      	adds	r1, r0, #0
  328866:	4650      	mov	r0, sl
  328868:	f756 ebb8 	blx	27efdc <_stack+0x1fefdc>
  32886c:	4914      	ldr	r1, [pc, #80]	(3288c0 <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x258>)
  32886e:	1c06      	adds	r6, r0, #0
  328870:	68a0      	ldr	r0, [r4, #8]
  328872:	f756 ec8c 	blx	27f18c <_stack+0x1ff18c>
  328876:	1c01      	adds	r1, r0, #0
  328878:	1c38      	adds	r0, r7, #0
  32887a:	f756 ebb0 	blx	27efdc <_stack+0x1fefdc>
  32887e:	4910      	ldr	r1, [pc, #64]	(3288c0 <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x258>)
  328880:	1c05      	adds	r5, r0, #0
  328882:	980c      	ldr	r0, [sp, #48]
  328884:	f756 ec82 	blx	27f18c <_stack+0x1ff18c>
  328888:	1c01      	adds	r1, r0, #0
  32888a:	4648      	mov	r0, r9
  32888c:	f756 eba6 	blx	27efdc <_stack+0x1fefdc>
  328890:	2301      	movs	r3, #1
  328892:	aa33      	add	r2, sp, #204
  328894:	425b      	negs	r3, r3
  328896:	ac09      	add	r4, sp, #36
  328898:	7013      	strb	r3, [r2, #0]
  32889a:	7053      	strb	r3, [r2, #1]
  32889c:	7093      	strb	r3, [r2, #2]
  32889e:	70d3      	strb	r3, [r2, #3]
  3288a0:	9009      	str	r0, [sp, #36]
  3288a2:	6066      	str	r6, [r4, #4]
  3288a4:	60a5      	str	r5, [r4, #8]
  3288a6:	4640      	mov	r0, r8
  3288a8:	1c21      	adds	r1, r4, #0
  3288aa:	9a33      	ldr	r2, [sp, #204]
  3288ac:	f769 ff56 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3288b0:	e797      	b.n	3287e2 <_ZN6Player5debugEPN6glitch5video12IVideoDriverE+0x17a>
  3288b2:	46c0      	nop			(mov r8, r8)
  3288b4:	0034b500 	.word	0x0034b500
  3288b8:	00002300 	.word	0x00002300
  3288bc:	42480000 	.word	0x42480000
  3288c0:	44fa0000 	.word	0x44fa0000
  3288c4:	43960000 	.word	0x43960000
