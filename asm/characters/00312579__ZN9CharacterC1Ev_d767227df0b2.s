/* _ZN9CharacterC1Ev
 * Character::Character()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60595
 * Address: 0x00312579  Size: 0x5b0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60595
 * Status: analysis listing
 */

00312578 <_ZN9CharacterC1Ev>:
  312578:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  31257a:	465f      	mov	r7, fp
  31257c:	4656      	mov	r6, sl
  31257e:	464d      	mov	r5, r9
  312580:	4644      	mov	r4, r8
  312582:	b4f0      	push	{r4, r5, r6, r7}
  312584:	49fc      	ldr	r1, [pc, #1008]	(312978 <_ZN9CharacterC1Ev+0x400>)
  312586:	1c04      	adds	r4, r0, #0
  312588:	2600      	movs	r6, #0
  31258a:	468a      	mov	sl, r1
  31258c:	f78d f842 	bl	29f614 <_ZN11LevelObjectC2Ev>
  312590:	1c20      	adds	r0, r4, #0
  312592:	302c      	adds	r0, #44
  312594:	f022 f954 	bl	334840 <_ZN17CharacterAnimatorC2Ev>
  312598:	4bf8      	ldr	r3, [pc, #992]	(31297c <_ZN9CharacterC1Ev+0x404>)
  31259a:	44fa      	add	sl, pc
  31259c:	4651      	mov	r1, sl
  31259e:	58cb      	ldr	r3, [r1, r3]
  3125a0:	22f4      	movs	r2, #244
  3125a2:	0092      	lsls	r2, r2, #2
  3125a4:	1c19      	adds	r1, r3, #0
  3125a6:	33a9      	adds	r3, #169
  3125a8:	33ff      	adds	r3, #255
  3125aa:	50a3      	str	r3, [r4, r2]
  3125ac:	23fa      	movs	r3, #250
  3125ae:	009b      	lsls	r3, r3, #2
  3125b0:	50e6      	str	r6, [r4, r3]
  3125b2:	23fb      	movs	r3, #251
  3125b4:	009b      	lsls	r3, r3, #2
  3125b6:	50e6      	str	r6, [r4, r3]
  3125b8:	23fc      	movs	r3, #252
  3125ba:	009b      	lsls	r3, r3, #2
  3125bc:	50e6      	str	r6, [r4, r3]
  3125be:	23fd      	movs	r3, #253
  3125c0:	009b      	lsls	r3, r3, #2
  3125c2:	50e6      	str	r6, [r4, r3]
  3125c4:	23fe      	movs	r3, #254
  3125c6:	009b      	lsls	r3, r3, #2
  3125c8:	50e6      	str	r6, [r4, r3]
  3125ca:	23ff      	movs	r3, #255
  3125cc:	009b      	lsls	r3, r3, #2
  3125ce:	50e6      	str	r6, [r4, r3]
  3125d0:	2380      	movs	r3, #128
  3125d2:	00db      	lsls	r3, r3, #3
  3125d4:	50e6      	str	r6, [r4, r3]
  3125d6:	4bea      	ldr	r3, [pc, #936]	(312980 <_ZN9CharacterC1Ev+0x408>)
  3125d8:	2500      	movs	r5, #0
  3125da:	2701      	movs	r7, #1
  3125dc:	50e6      	str	r6, [r4, r3]
  3125de:	2381      	movs	r3, #129
  3125e0:	00db      	lsls	r3, r3, #3
  3125e2:	50e6      	str	r6, [r4, r3]
  3125e4:	4be7      	ldr	r3, [pc, #924]	(312984 <_ZN9CharacterC1Ev+0x40c>)
  3125e6:	427f      	negs	r7, r7
  3125e8:	2201      	movs	r2, #1
  3125ea:	50e6      	str	r6, [r4, r3]
  3125ec:	2382      	movs	r3, #130
  3125ee:	00db      	lsls	r3, r3, #3
  3125f0:	50e6      	str	r6, [r4, r3]
  3125f2:	4be5      	ldr	r3, [pc, #916]	(312988 <_ZN9CharacterC1Ev+0x410>)
  3125f4:	3108      	adds	r1, #8
  3125f6:	4690      	mov	r8, r2
  3125f8:	50e6      	str	r6, [r4, r3]
  3125fa:	2383      	movs	r3, #131
  3125fc:	00db      	lsls	r3, r3, #3
  3125fe:	50e6      	str	r6, [r4, r3]
  312600:	4be2      	ldr	r3, [pc, #904]	(31298c <_ZN9CharacterC1Ev+0x414>)
  312602:	6021      	str	r1, [r4, #0]
  312604:	1c11      	adds	r1, r2, #0
  312606:	50e6      	str	r6, [r4, r3]
  312608:	2384      	movs	r3, #132
  31260a:	00db      	lsls	r3, r3, #3
  31260c:	50e6      	str	r6, [r4, r3]
  31260e:	2386      	movs	r3, #134
  312610:	00db      	lsls	r3, r3, #3
  312612:	54e5      	strb	r5, [r4, r3]
  312614:	4bde      	ldr	r3, [pc, #888]	(312990 <_ZN9CharacterC1Ev+0x418>)
  312616:	50e5      	str	r5, [r4, r3]
  312618:	2387      	movs	r3, #135
  31261a:	00db      	lsls	r3, r3, #3
  31261c:	50e7      	str	r7, [r4, r3]
  31261e:	4bdd      	ldr	r3, [pc, #884]	(312994 <_ZN9CharacterC1Ev+0x41c>)
  312620:	50e7      	str	r7, [r4, r3]
  312622:	2388      	movs	r3, #136
  312624:	00db      	lsls	r3, r3, #3
  312626:	50e7      	str	r7, [r4, r3]
  312628:	4bdb      	ldr	r3, [pc, #876]	(312998 <_ZN9CharacterC1Ev+0x420>)
  31262a:	54e2      	strb	r2, [r4, r3]
  31262c:	3301      	adds	r3, #1
  31262e:	54e5      	strb	r5, [r4, r3]
  312630:	2280      	movs	r2, #128
  312632:	2389      	movs	r3, #137
  312634:	00db      	lsls	r3, r3, #3
  312636:	05d2      	lsls	r2, r2, #23
  312638:	50e2      	str	r2, [r4, r3]
  31263a:	4bd8      	ldr	r3, [pc, #864]	(31299c <_ZN9CharacterC1Ev+0x424>)
  31263c:	2202      	movs	r2, #2
  31263e:	50e6      	str	r6, [r4, r3]
  312640:	238a      	movs	r3, #138
  312642:	00db      	lsls	r3, r3, #3
  312644:	54e5      	strb	r5, [r4, r3]
  312646:	4bd6      	ldr	r3, [pc, #856]	(3129a0 <_ZN9CharacterC1Ev+0x428>)
  312648:	54e5      	strb	r5, [r4, r3]
  31264a:	3301      	adds	r3, #1
  31264c:	54e5      	strb	r5, [r4, r3]
  31264e:	3301      	adds	r3, #1
  312650:	54e5      	strb	r5, [r4, r3]
  312652:	3301      	adds	r3, #1
  312654:	54e1      	strb	r1, [r4, r3]
  312656:	3301      	adds	r3, #1
  312658:	54e5      	strb	r5, [r4, r3]
  31265a:	3301      	adds	r3, #1
  31265c:	54e5      	strb	r5, [r4, r3]
  31265e:	3301      	adds	r3, #1
  312660:	54e5      	strb	r5, [r4, r3]
  312662:	238b      	movs	r3, #139
  312664:	00db      	lsls	r3, r3, #3
  312666:	54e5      	strb	r5, [r4, r3]
  312668:	4bce      	ldr	r3, [pc, #824]	(3129a4 <_ZN9CharacterC1Ev+0x42c>)
  31266a:	54e5      	strb	r5, [r4, r3]
  31266c:	3301      	adds	r3, #1
  31266e:	54e5      	strb	r5, [r4, r3]
  312670:	3301      	adds	r3, #1
  312672:	54e5      	strb	r5, [r4, r3]
  312674:	3301      	adds	r3, #1
  312676:	54e5      	strb	r5, [r4, r3]
  312678:	3301      	adds	r3, #1
  31267a:	54e5      	strb	r5, [r4, r3]
  31267c:	3302      	adds	r3, #2
  31267e:	54e1      	strb	r1, [r4, r3]
  312680:	238c      	movs	r3, #140
  312682:	00db      	lsls	r3, r3, #3
  312684:	50e5      	str	r5, [r4, r3]
  312686:	4bc8      	ldr	r3, [pc, #800]	(3129a8 <_ZN9CharacterC1Ev+0x430>)
  312688:	50e7      	str	r7, [r4, r3]
  31268a:	238d      	movs	r3, #141
  31268c:	00db      	lsls	r3, r3, #3
  31268e:	50e6      	str	r6, [r4, r3]
  312690:	4bc6      	ldr	r3, [pc, #792]	(3129ac <_ZN9CharacterC1Ev+0x434>)
  312692:	50e6      	str	r6, [r4, r3]
  312694:	238e      	movs	r3, #142
  312696:	00db      	lsls	r3, r3, #3
  312698:	50e6      	str	r6, [r4, r3]
  31269a:	238f      	movs	r3, #143
  31269c:	00db      	lsls	r3, r3, #3
  31269e:	50e6      	str	r6, [r4, r3]
  3126a0:	4bc3      	ldr	r3, [pc, #780]	(3129b0 <_ZN9CharacterC1Ev+0x438>)
  3126a2:	54e5      	strb	r5, [r4, r3]
  3126a4:	3301      	adds	r3, #1
  3126a6:	54e5      	strb	r5, [r4, r3]
  3126a8:	3301      	adds	r3, #1
  3126aa:	54e5      	strb	r5, [r4, r3]
  3126ac:	2390      	movs	r3, #144
  3126ae:	00db      	lsls	r3, r3, #3
  3126b0:	50e5      	str	r5, [r4, r3]
  3126b2:	4bc0      	ldr	r3, [pc, #768]	(3129b4 <_ZN9CharacterC1Ev+0x43c>)
  3126b4:	50e5      	str	r5, [r4, r3]
  3126b6:	2391      	movs	r3, #145
  3126b8:	00db      	lsls	r3, r3, #3
  3126ba:	50e6      	str	r6, [r4, r3]
  3126bc:	4bbe      	ldr	r3, [pc, #760]	(3129b8 <_ZN9CharacterC1Ev+0x440>)
  3126be:	50e5      	str	r5, [r4, r3]
  3126c0:	2392      	movs	r3, #146
  3126c2:	00db      	lsls	r3, r3, #3
  3126c4:	50e6      	str	r6, [r4, r3]
  3126c6:	4bbd      	ldr	r3, [pc, #756]	(3129bc <_ZN9CharacterC1Ev+0x444>)
  3126c8:	54e1      	strb	r1, [r4, r3]
  3126ca:	2393      	movs	r3, #147
  3126cc:	00db      	lsls	r3, r3, #3
  3126ce:	50e2      	str	r2, [r4, r3]
  3126d0:	4bbb      	ldr	r3, [pc, #748]	(3129c0 <_ZN9CharacterC1Ev+0x448>)
  3126d2:	4abc      	ldr	r2, [pc, #752]	(3129c4 <_ZN9CharacterC1Ev+0x44c>)
  3126d4:	50e5      	str	r5, [r4, r3]
  3126d6:	2394      	movs	r3, #148
  3126d8:	00db      	lsls	r3, r3, #3
  3126da:	54e5      	strb	r5, [r4, r3]
  3126dc:	4bba      	ldr	r3, [pc, #744]	(3129c8 <_ZN9CharacterC1Ev+0x450>)
  3126de:	54e5      	strb	r5, [r4, r3]
  3126e0:	3301      	adds	r3, #1
  3126e2:	54e5      	strb	r5, [r4, r3]
  3126e4:	3302      	adds	r3, #2
  3126e6:	50e2      	str	r2, [r4, r3]
  3126e8:	2395      	movs	r3, #149
  3126ea:	00db      	lsls	r3, r3, #3
  3126ec:	54e5      	strb	r5, [r4, r3]
  3126ee:	4bb7      	ldr	r3, [pc, #732]	(3129cc <_ZN9CharacterC1Ev+0x454>)
  3126f0:	229d      	movs	r2, #157
  3126f2:	54e5      	strb	r5, [r4, r3]
  3126f4:	3301      	adds	r3, #1
  3126f6:	54e5      	strb	r5, [r4, r3]
  3126f8:	3301      	adds	r3, #1
  3126fa:	54e5      	strb	r5, [r4, r3]
  3126fc:	3301      	adds	r3, #1
  3126fe:	54e5      	strb	r5, [r4, r3]
  312700:	2396      	movs	r3, #150
  312702:	00db      	lsls	r3, r3, #3
  312704:	50e5      	str	r5, [r4, r3]
  312706:	4bb2      	ldr	r3, [pc, #712]	(3129d0 <_ZN9CharacterC1Ev+0x458>)
  312708:	50e7      	str	r7, [r4, r3]
  31270a:	2397      	movs	r3, #151
  31270c:	00db      	lsls	r3, r3, #3
  31270e:	50e5      	str	r5, [r4, r3]
  312710:	4bb0      	ldr	r3, [pc, #704]	(3129d4 <_ZN9CharacterC1Ev+0x45c>)
  312712:	50e5      	str	r5, [r4, r3]
  312714:	2398      	movs	r3, #152
  312716:	00db      	lsls	r3, r3, #3
  312718:	54e5      	strb	r5, [r4, r3]
  31271a:	4baf      	ldr	r3, [pc, #700]	(3129d8 <_ZN9CharacterC1Ev+0x460>)
  31271c:	50e5      	str	r5, [r4, r3]
  31271e:	2399      	movs	r3, #153
  312720:	00db      	lsls	r3, r3, #3
  312722:	50e5      	str	r5, [r4, r3]
  312724:	4bad      	ldr	r3, [pc, #692]	(3129dc <_ZN9CharacterC1Ev+0x464>)
  312726:	50e5      	str	r5, [r4, r3]
  312728:	239a      	movs	r3, #154
  31272a:	00db      	lsls	r3, r3, #3
  31272c:	50e5      	str	r5, [r4, r3]
  31272e:	4bac      	ldr	r3, [pc, #688]	(3129e0 <_ZN9CharacterC1Ev+0x468>)
  312730:	50e5      	str	r5, [r4, r3]
  312732:	239b      	movs	r3, #155
  312734:	00db      	lsls	r3, r3, #3
  312736:	50e5      	str	r5, [r4, r3]
  312738:	4baa      	ldr	r3, [pc, #680]	(3129e4 <_ZN9CharacterC1Ev+0x46c>)
  31273a:	50e5      	str	r5, [r4, r3]
  31273c:	239c      	movs	r3, #156
  31273e:	00db      	lsls	r3, r3, #3
  312740:	50e5      	str	r5, [r4, r3]
  312742:	4ba9      	ldr	r3, [pc, #676]	(3129e8 <_ZN9CharacterC1Ev+0x470>)
  312744:	50e5      	str	r5, [r4, r3]
  312746:	00d3      	lsls	r3, r2, #3
  312748:	4699      	mov	r9, r3
  31274a:	50e5      	str	r5, [r4, r3]
  31274c:	239e      	movs	r3, #158
  31274e:	00db      	lsls	r3, r3, #3
  312750:	50e5      	str	r5, [r4, r3]
  312752:	4ba6      	ldr	r3, [pc, #664]	(3129ec <_ZN9CharacterC1Ev+0x474>)
  312754:	4aa6      	ldr	r2, [pc, #664]	(3129f0 <_ZN9CharacterC1Ev+0x478>)
  312756:	50e6      	str	r6, [r4, r3]
  312758:	23a0      	movs	r3, #160
  31275a:	00db      	lsls	r3, r3, #3
  31275c:	50e6      	str	r6, [r4, r3]
  31275e:	4ba5      	ldr	r3, [pc, #660]	(3129f4 <_ZN9CharacterC1Ev+0x47c>)
  312760:	50e6      	str	r6, [r4, r3]
  312762:	23a1      	movs	r3, #161
  312764:	00db      	lsls	r3, r3, #3
  312766:	50e6      	str	r6, [r4, r3]
  312768:	4ba3      	ldr	r3, [pc, #652]	(3129f8 <_ZN9CharacterC1Ev+0x480>)
  31276a:	50e6      	str	r6, [r4, r3]
  31276c:	23a2      	movs	r3, #162
  31276e:	00db      	lsls	r3, r3, #3
  312770:	50e6      	str	r6, [r4, r3]
  312772:	4ba2      	ldr	r3, [pc, #648]	(3129fc <_ZN9CharacterC1Ev+0x484>)
  312774:	50e6      	str	r6, [r4, r3]
  312776:	23a3      	movs	r3, #163
  312778:	00db      	lsls	r3, r3, #3
  31277a:	50e6      	str	r6, [r4, r3]
  31277c:	4ba0      	ldr	r3, [pc, #640]	(312a00 <_ZN9CharacterC1Ev+0x488>)
  31277e:	50e6      	str	r6, [r4, r3]
  312780:	23a4      	movs	r3, #164
  312782:	00db      	lsls	r3, r3, #3
  312784:	50e6      	str	r6, [r4, r3]
  312786:	4b9f      	ldr	r3, [pc, #636]	(312a04 <_ZN9CharacterC1Ev+0x48c>)
  312788:	50e6      	str	r6, [r4, r3]
  31278a:	23a5      	movs	r3, #165
  31278c:	00db      	lsls	r3, r3, #3
  31278e:	50e6      	str	r6, [r4, r3]
  312790:	4b9d      	ldr	r3, [pc, #628]	(312a08 <_ZN9CharacterC1Ev+0x490>)
  312792:	50e6      	str	r6, [r4, r3]
  312794:	23a6      	movs	r3, #166
  312796:	00db      	lsls	r3, r3, #3
  312798:	50e6      	str	r6, [r4, r3]
  31279a:	4b9c      	ldr	r3, [pc, #624]	(312a0c <_ZN9CharacterC1Ev+0x494>)
  31279c:	50e6      	str	r6, [r4, r3]
  31279e:	23a7      	movs	r3, #167
  3127a0:	00db      	lsls	r3, r3, #3
  3127a2:	50e5      	str	r5, [r4, r3]
  3127a4:	4b9a      	ldr	r3, [pc, #616]	(312a10 <_ZN9CharacterC1Ev+0x498>)
  3127a6:	50e2      	str	r2, [r4, r3]
  3127a8:	23a8      	movs	r3, #168
  3127aa:	00db      	lsls	r3, r3, #3
  3127ac:	50e6      	str	r6, [r4, r3]
  3127ae:	4b99      	ldr	r3, [pc, #612]	(312a14 <_ZN9CharacterC1Ev+0x49c>)
  3127b0:	2264      	movs	r2, #100
  3127b2:	50e6      	str	r6, [r4, r3]
  3127b4:	23a9      	movs	r3, #169
  3127b6:	00db      	lsls	r3, r3, #3
  3127b8:	50e6      	str	r6, [r4, r3]
  3127ba:	4b97      	ldr	r3, [pc, #604]	(312a18 <_ZN9CharacterC1Ev+0x4a0>)
  3127bc:	50e6      	str	r6, [r4, r3]
  3127be:	23aa      	movs	r3, #170
  3127c0:	00db      	lsls	r3, r3, #3
  3127c2:	50e5      	str	r5, [r4, r3]
  3127c4:	23ab      	movs	r3, #171
  3127c6:	00db      	lsls	r3, r3, #3
  3127c8:	50e5      	str	r5, [r4, r3]
  3127ca:	4b94      	ldr	r3, [pc, #592]	(312a1c <_ZN9CharacterC1Ev+0x4a4>)
  3127cc:	50e5      	str	r5, [r4, r3]
  3127ce:	23ac      	movs	r3, #172
  3127d0:	00db      	lsls	r3, r3, #3
  3127d2:	50e5      	str	r5, [r4, r3]
  3127d4:	4b92      	ldr	r3, [pc, #584]	(312a20 <_ZN9CharacterC1Ev+0x4a8>)
  3127d6:	50e5      	str	r5, [r4, r3]
  3127d8:	3310      	adds	r3, #16
  3127da:	50e2      	str	r2, [r4, r3]
  3127dc:	23af      	movs	r3, #175
  3127de:	00db      	lsls	r3, r3, #3
  3127e0:	50e2      	str	r2, [r4, r3]
  3127e2:	4b90      	ldr	r3, [pc, #576]	(312a24 <_ZN9CharacterC1Ev+0x4ac>)
  3127e4:	22be      	movs	r2, #190
  3127e6:	00d2      	lsls	r2, r2, #3
  3127e8:	50e5      	str	r5, [r4, r3]
  3127ea:	23b0      	movs	r3, #176
  3127ec:	00db      	lsls	r3, r3, #3
  3127ee:	50e5      	str	r5, [r4, r3]
  3127f0:	4b8d      	ldr	r3, [pc, #564]	(312a28 <_ZN9CharacterC1Ev+0x4b0>)
  3127f2:	18a0      	adds	r0, r4, r2
  3127f4:	50e5      	str	r5, [r4, r3]
  3127f6:	3318      	adds	r3, #24
  3127f8:	50e5      	str	r5, [r4, r3]
  3127fa:	23b4      	movs	r3, #180
  3127fc:	00db      	lsls	r3, r3, #3
  3127fe:	50e7      	str	r7, [r4, r3]
  312800:	4b8a      	ldr	r3, [pc, #552]	(312a2c <_ZN9CharacterC1Ev+0x4b4>)
  312802:	54e5      	strb	r5, [r4, r3]
  312804:	3301      	adds	r3, #1
  312806:	54e5      	strb	r5, [r4, r3]
  312808:	3301      	adds	r3, #1
  31280a:	54e5      	strb	r5, [r4, r3]
  31280c:	3301      	adds	r3, #1
  31280e:	54e5      	strb	r5, [r4, r3]
  312810:	23b5      	movs	r3, #181
  312812:	00db      	lsls	r3, r3, #3
  312814:	54e5      	strb	r5, [r4, r3]
  312816:	4b86      	ldr	r3, [pc, #536]	(312a30 <_ZN9CharacterC1Ev+0x4b8>)
  312818:	54e5      	strb	r5, [r4, r3]
  31281a:	3301      	adds	r3, #1
  31281c:	54e5      	strb	r5, [r4, r3]
  31281e:	3302      	adds	r3, #2
  312820:	50e5      	str	r5, [r4, r3]
  312822:	23b6      	movs	r3, #182
  312824:	00db      	lsls	r3, r3, #3
  312826:	50e5      	str	r5, [r4, r3]
  312828:	4b82      	ldr	r3, [pc, #520]	(312a34 <_ZN9CharacterC1Ev+0x4bc>)
  31282a:	50e5      	str	r5, [r4, r3]
  31282c:	23b7      	movs	r3, #183
  31282e:	00db      	lsls	r3, r3, #3
  312830:	50e5      	str	r5, [r4, r3]
  312832:	4b81      	ldr	r3, [pc, #516]	(312a38 <_ZN9CharacterC1Ev+0x4c0>)
  312834:	50e7      	str	r7, [r4, r3]
  312836:	23b8      	movs	r3, #184
  312838:	00db      	lsls	r3, r3, #3
  31283a:	50e6      	str	r6, [r4, r3]
  31283c:	4b7f      	ldr	r3, [pc, #508]	(312a3c <_ZN9CharacterC1Ev+0x4c4>)
  31283e:	50e6      	str	r6, [r4, r3]
  312840:	23b9      	movs	r3, #185
  312842:	00db      	lsls	r3, r3, #3
  312844:	50e6      	str	r6, [r4, r3]
  312846:	23ba      	movs	r3, #186
  312848:	00db      	lsls	r3, r3, #3
  31284a:	50e5      	str	r5, [r4, r3]
  31284c:	4b7c      	ldr	r3, [pc, #496]	(312a40 <_ZN9CharacterC1Ev+0x4c8>)
  31284e:	54e1      	strb	r1, [r4, r3]
  312850:	3301      	adds	r3, #1
  312852:	54e1      	strb	r1, [r4, r3]
  312854:	23bc      	movs	r3, #188
  312856:	00db      	lsls	r3, r3, #3
  312858:	50e5      	str	r5, [r4, r3]
  31285a:	4b7a      	ldr	r3, [pc, #488]	(312a44 <_ZN9CharacterC1Ev+0x4cc>)
  31285c:	54e5      	strb	r5, [r4, r3]
  31285e:	23bd      	movs	r3, #189
  312860:	00db      	lsls	r3, r3, #3
  312862:	50e5      	str	r5, [r4, r3]
  312864:	4b78      	ldr	r3, [pc, #480]	(312a48 <_ZN9CharacterC1Ev+0x4d0>)
  312866:	50e7      	str	r7, [r4, r3]
  312868:	f01d fa1e 	bl	32fca8 <_ZN14TransformationC1Ev>
  31286c:	4b77      	ldr	r3, [pc, #476]	(312a4c <_ZN9CharacterC1Ev+0x4d4>)
  31286e:	4a78      	ldr	r2, [pc, #480]	(312a50 <_ZN9CharacterC1Ev+0x4d8>)
  312870:	4641      	mov	r1, r8
  312872:	50e6      	str	r6, [r4, r3]
  312874:	23c8      	movs	r3, #200
  312876:	00db      	lsls	r3, r3, #3
  312878:	50e6      	str	r6, [r4, r3]
  31287a:	4b76      	ldr	r3, [pc, #472]	(312a54 <_ZN9CharacterC1Ev+0x4dc>)
  31287c:	20c4      	movs	r0, #196
  31287e:	0040      	lsls	r0, r0, #1
  312880:	50e6      	str	r6, [r4, r3]
  312882:	2366      	movs	r3, #102
  312884:	425b      	negs	r3, r3
  312886:	54a3      	strb	r3, [r4, r2]
  312888:	23c9      	movs	r3, #201
  31288a:	00db      	lsls	r3, r3, #3
  31288c:	54e5      	strb	r5, [r4, r3]
  31288e:	4b72      	ldr	r3, [pc, #456]	(312a58 <_ZN9CharacterC1Ev+0x4e0>)
  312890:	22cc      	movs	r2, #204
  312892:	00d2      	lsls	r2, r2, #3
  312894:	54e5      	strb	r5, [r4, r3]
  312896:	3303      	adds	r3, #3
  312898:	50e5      	str	r5, [r4, r3]
  31289a:	3308      	adds	r3, #8
  31289c:	50e6      	str	r6, [r4, r3]
  31289e:	23cb      	movs	r3, #203
  3128a0:	00db      	lsls	r3, r3, #3
  3128a2:	50e6      	str	r6, [r4, r3]
  3128a4:	4b6d      	ldr	r3, [pc, #436]	(312a5c <_ZN9CharacterC1Ev+0x4e4>)
  3128a6:	50e6      	str	r6, [r4, r3]
  3128a8:	23fe      	movs	r3, #254
  3128aa:	059b      	lsls	r3, r3, #22
  3128ac:	50a3      	str	r3, [r4, r2]
  3128ae:	4a6c      	ldr	r2, [pc, #432]	(312a60 <_ZN9CharacterC1Ev+0x4e8>)
  3128b0:	54a5      	strb	r5, [r4, r2]
  3128b2:	3201      	adds	r2, #1
  3128b4:	54a5      	strb	r5, [r4, r2]
  3128b6:	3201      	adds	r2, #1
  3128b8:	54a5      	strb	r5, [r4, r2]
  3128ba:	3201      	adds	r2, #1
  3128bc:	54a5      	strb	r5, [r4, r2]
  3128be:	22cd      	movs	r2, #205
  3128c0:	00d2      	lsls	r2, r2, #3
  3128c2:	50a5      	str	r5, [r4, r2]
  3128c4:	22ce      	movs	r2, #206
  3128c6:	00d2      	lsls	r2, r2, #3
  3128c8:	50a5      	str	r5, [r4, r2]
  3128ca:	4a66      	ldr	r2, [pc, #408]	(312a64 <_ZN9CharacterC1Ev+0x4ec>)
  3128cc:	54a1      	strb	r1, [r4, r2]
  3128ce:	3201      	adds	r2, #1
  3128d0:	54a5      	strb	r5, [r4, r2]
  3128d2:	3201      	adds	r2, #1
  3128d4:	54a5      	strb	r5, [r4, r2]
  3128d6:	3201      	adds	r2, #1
  3128d8:	54a5      	strb	r5, [r4, r2]
  3128da:	22cf      	movs	r2, #207
  3128dc:	00d2      	lsls	r2, r2, #3
  3128de:	54a5      	strb	r5, [r4, r2]
  3128e0:	4a61      	ldr	r2, [pc, #388]	(312a68 <_ZN9CharacterC1Ev+0x4f0>)
  3128e2:	4962      	ldr	r1, [pc, #392]	(312a6c <_ZN9CharacterC1Ev+0x4f4>)
  3128e4:	54a5      	strb	r5, [r4, r2]
  3128e6:	3203      	adds	r2, #3
  3128e8:	50a6      	str	r6, [r4, r2]
  3128ea:	22d0      	movs	r2, #208
  3128ec:	00d2      	lsls	r2, r2, #3
  3128ee:	50a5      	str	r5, [r4, r2]
  3128f0:	4a5f      	ldr	r2, [pc, #380]	(312a70 <_ZN9CharacterC1Ev+0x4f8>)
  3128f2:	50a5      	str	r5, [r4, r2]
  3128f4:	22d1      	movs	r2, #209
  3128f6:	00d2      	lsls	r2, r2, #3
  3128f8:	50a5      	str	r5, [r4, r2]
  3128fa:	4a5e      	ldr	r2, [pc, #376]	(312a74 <_ZN9CharacterC1Ev+0x4fc>)
  3128fc:	50a5      	str	r5, [r4, r2]
  3128fe:	22d2      	movs	r2, #210
  312900:	00d2      	lsls	r2, r2, #3
  312902:	50a5      	str	r5, [r4, r2]
  312904:	4a5c      	ldr	r2, [pc, #368]	(312a78 <_ZN9CharacterC1Ev+0x500>)
  312906:	50a5      	str	r5, [r4, r2]
  312908:	22d3      	movs	r2, #211
  31290a:	00d2      	lsls	r2, r2, #3
  31290c:	50a5      	str	r5, [r4, r2]
  31290e:	4a5b      	ldr	r2, [pc, #364]	(312a7c <_ZN9CharacterC1Ev+0x504>)
  312910:	50a5      	str	r5, [r4, r2]
  312912:	22d4      	movs	r2, #212
  312914:	00d2      	lsls	r2, r2, #3
  312916:	50a5      	str	r5, [r4, r2]
  312918:	4a59      	ldr	r2, [pc, #356]	(312a80 <_ZN9CharacterC1Ev+0x508>)
  31291a:	50a1      	str	r1, [r4, r2]
  31291c:	22d5      	movs	r2, #213
  31291e:	00d2      	lsls	r2, r2, #3
  312920:	54a5      	strb	r5, [r4, r2]
  312922:	4a58      	ldr	r2, [pc, #352]	(312a84 <_ZN9CharacterC1Ev+0x50c>)
  312924:	4641      	mov	r1, r8
  312926:	54a5      	strb	r5, [r4, r2]
  312928:	3201      	adds	r2, #1
  31292a:	54a1      	strb	r1, [r4, r2]
  31292c:	3201      	adds	r2, #1
  31292e:	54a5      	strb	r5, [r4, r2]
  312930:	3201      	adds	r2, #1
  312932:	54a5      	strb	r5, [r4, r2]
  312934:	3201      	adds	r2, #1
  312936:	54a5      	strb	r5, [r4, r2]
  312938:	22d6      	movs	r2, #214
  31293a:	00d2      	lsls	r2, r2, #3
  31293c:	50a5      	str	r5, [r4, r2]
  31293e:	4a52      	ldr	r2, [pc, #328]	(312a88 <_ZN9CharacterC1Ev+0x510>)
  312940:	50a3      	str	r3, [r4, r2]
  312942:	22da      	movs	r2, #218
  312944:	00d2      	lsls	r2, r2, #3
  312946:	50a6      	str	r6, [r4, r2]
  312948:	4a50      	ldr	r2, [pc, #320]	(312a8c <_ZN9CharacterC1Ev+0x514>)
  31294a:	50a3      	str	r3, [r4, r2]
  31294c:	23db      	movs	r3, #219
  31294e:	00db      	lsls	r3, r3, #3
  312950:	50e5      	str	r5, [r4, r3]
  312952:	23dc      	movs	r3, #220
  312954:	00db      	lsls	r3, r3, #3
  312956:	50e7      	str	r7, [r4, r3]
  312958:	4b4d      	ldr	r3, [pc, #308]	(312a90 <_ZN9CharacterC1Ev+0x518>)
  31295a:	4a4e      	ldr	r2, [pc, #312]	(312a94 <_ZN9CharacterC1Ev+0x51c>)
  31295c:	54e5      	strb	r5, [r4, r3]
  31295e:	3301      	adds	r3, #1
  312960:	54e5      	strb	r5, [r4, r3]
  312962:	23dd      	movs	r3, #221
  312964:	00db      	lsls	r3, r3, #3
  312966:	50e5      	str	r5, [r4, r3]
  312968:	4b4b      	ldr	r3, [pc, #300]	(312a98 <_ZN9CharacterC1Ev+0x520>)
  31296a:	50e5      	str	r5, [r4, r3]
  31296c:	23de      	movs	r3, #222
  31296e:	00db      	lsls	r3, r3, #3
  312970:	54e5      	strb	r5, [r4, r3]
  312972:	4b4a      	ldr	r3, [pc, #296]	(312a9c <_ZN9CharacterC1Ev+0x524>)
  312974:	54e5      	strb	r5, [r4, r3]
  312976:	e093      	b.n	312aa0 <_ZN9CharacterC1Ev+0x528>
  312978:	003615ea 	.word	0x003615ea
  31297c:	00002168 	.word	0x00002168
  312980:	00000404 	.word	0x00000404
  312984:	0000040c 	.word	0x0000040c
  312988:	00000414 	.word	0x00000414
  31298c:	0000041c 	.word	0x0000041c
  312990:	00000434 	.word	0x00000434
  312994:	0000043c 	.word	0x0000043c
  312998:	00000444 	.word	0x00000444
  31299c:	0000044c 	.word	0x0000044c
  3129a0:	00000451 	.word	0x00000451
  3129a4:	00000459 	.word	0x00000459
  3129a8:	00000464 	.word	0x00000464
  3129ac:	0000046c 	.word	0x0000046c
  3129b0:	0000047c 	.word	0x0000047c
  3129b4:	00000484 	.word	0x00000484
  3129b8:	0000048c 	.word	0x0000048c
  3129bc:	00000494 	.word	0x00000494
  3129c0:	0000049c 	.word	0x0000049c
  3129c4:	ffffec78 	.word	0xffffec78
  3129c8:	000004a1 	.word	0x000004a1
  3129cc:	000004a9 	.word	0x000004a9
  3129d0:	000004b4 	.word	0x000004b4
  3129d4:	000004bc 	.word	0x000004bc
  3129d8:	000004c4 	.word	0x000004c4
  3129dc:	000004cc 	.word	0x000004cc
  3129e0:	000004d4 	.word	0x000004d4
  3129e4:	000004dc 	.word	0x000004dc
  3129e8:	000004e4 	.word	0x000004e4
  3129ec:	000004fc 	.word	0x000004fc
  3129f0:	00002710 	.word	0x00002710
  3129f4:	00000504 	.word	0x00000504
  3129f8:	0000050c 	.word	0x0000050c
  3129fc:	00000514 	.word	0x00000514
  312a00:	0000051c 	.word	0x0000051c
  312a04:	00000524 	.word	0x00000524
  312a08:	0000052c 	.word	0x0000052c
  312a0c:	00000534 	.word	0x00000534
  312a10:	0000053c 	.word	0x0000053c
  312a14:	00000544 	.word	0x00000544
  312a18:	0000054c 	.word	0x0000054c
  312a1c:	0000055c 	.word	0x0000055c
  312a20:	00000564 	.word	0x00000564
  312a24:	0000057c 	.word	0x0000057c
  312a28:	00000584 	.word	0x00000584
  312a2c:	000005a4 	.word	0x000005a4
  312a30:	000005a9 	.word	0x000005a9
  312a34:	000005b4 	.word	0x000005b4
  312a38:	000005bc 	.word	0x000005bc
  312a3c:	000005c4 	.word	0x000005c4
  312a40:	000005d4 	.word	0x000005d4
  312a44:	000005e4 	.word	0x000005e4
  312a48:	000005ec 	.word	0x000005ec
  312a4c:	0000063c 	.word	0x0000063c
  312a50:	00000614 	.word	0x00000614
  312a54:	00000644 	.word	0x00000644
  312a58:	00000649 	.word	0x00000649
  312a5c:	0000065c 	.word	0x0000065c
  312a60:	00000664 	.word	0x00000664
  312a64:	00000674 	.word	0x00000674
  312a68:	00000679 	.word	0x00000679
  312a6c:	bf800000 	.word	0xbf800000
  312a70:	00000684 	.word	0x00000684
  312a74:	0000068c 	.word	0x0000068c
  312a78:	00000694 	.word	0x00000694
  312a7c:	0000069c 	.word	0x0000069c
  312a80:	000006a4 	.word	0x000006a4
  312a84:	000006a9 	.word	0x000006a9
  312a88:	000006c4 	.word	0x000006c4
  312a8c:	000006d4 	.word	0x000006d4
  312a90:	000006e4 	.word	0x000006e4
  312a94:	00000326 	.word	0x00000326
  312a98:	000006ec 	.word	0x000006ec
  312a9c:	000006f1 	.word	0x000006f1
  312aa0:	4b1b      	ldr	r3, [pc, #108]	(312b10 <_ZN9CharacterC1Ev+0x598>)
  312aa2:	469b      	mov	fp, r3
  312aa4:	44d3      	add	fp, sl
  312aa6:	4659      	mov	r1, fp
  312aa8:	2301      	movs	r3, #1
  312aaa:	f76e fd39 	bl	281520 <_Z11CustomAllocjPKcii>
  312aae:	1c21      	adds	r1, r4, #0
  312ab0:	4682      	mov	sl, r0
  312ab2:	f7b5 fd5b 	bl	2c856c <_ZN12AIControllerC1EP11LevelObject>
  312ab6:	4651      	mov	r1, sl
  312ab8:	464b      	mov	r3, r9
  312aba:	50e1      	str	r1, [r4, r3]
  312abc:	23f5      	movs	r3, #245
  312abe:	009b      	lsls	r3, r3, #2
  312ac0:	54e5      	strb	r5, [r4, r3]
  312ac2:	4b14      	ldr	r3, [pc, #80]	(312b14 <_ZN9CharacterC1Ev+0x59c>)
  312ac4:	4642      	mov	r2, r8
  312ac6:	4659      	mov	r1, fp
  312ac8:	54e2      	strb	r2, [r4, r3]
  312aca:	23f6      	movs	r3, #246
  312acc:	009b      	lsls	r3, r3, #2
  312ace:	54e5      	strb	r5, [r4, r3]
  312ad0:	4b11      	ldr	r3, [pc, #68]	(312b18 <_ZN9CharacterC1Ev+0x5a0>)
  312ad2:	2204      	movs	r2, #4
  312ad4:	209c      	movs	r0, #156
  312ad6:	54e5      	strb	r5, [r4, r3]
  312ad8:	23f7      	movs	r3, #247
  312ada:	009b      	lsls	r3, r3, #2
  312adc:	50e2      	str	r2, [r4, r3]
  312ade:	23f8      	movs	r3, #248
  312ae0:	009b      	lsls	r3, r3, #2
  312ae2:	50e7      	str	r7, [r4, r3]
  312ae4:	23f9      	movs	r3, #249
  312ae6:	009b      	lsls	r3, r3, #2
  312ae8:	50e6      	str	r6, [r4, r3]
  312aea:	4b0c      	ldr	r3, [pc, #48]	(312b1c <_ZN9CharacterC1Ev+0x5a4>)
  312aec:	4a0c      	ldr	r2, [pc, #48]	(312b20 <_ZN9CharacterC1Ev+0x5a8>)
  312aee:	50e5      	str	r5, [r4, r3]
  312af0:	23b9      	movs	r3, #185
  312af2:	009b      	lsls	r3, r3, #2
  312af4:	50e4      	str	r4, [r4, r3]
  312af6:	2302      	movs	r3, #2
  312af8:	f76e fd12 	bl	281520 <_Z11CustomAllocjPKcii>
  312afc:	4b09      	ldr	r3, [pc, #36]	(312b24 <_ZN9CharacterC1Ev+0x5ac>)
  312afe:	50e0      	str	r0, [r4, r3]
  312b00:	1c20      	adds	r0, r4, #0
  312b02:	bc3c      	pop	{r2, r3, r4, r5}
  312b04:	4690      	mov	r8, r2
  312b06:	4699      	mov	r9, r3
  312b08:	46a2      	mov	sl, r4
  312b0a:	46ab      	mov	fp, r5
  312b0c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  312b0e:	46c0      	nop			(mov r8, r8)
  312b10:	fff49878 	.word	0xfff49878
  312b14:	000003d7 	.word	0x000003d7
  312b18:	000003d9 	.word	0x000003d9
  312b1c:	0000042c 	.word	0x0000042c
  312b20:	0000032b 	.word	0x0000032b
  312b24:	000005dc 	.word	0x000005dc
