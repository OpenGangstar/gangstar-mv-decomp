/* _ZN4Boat10stepPhysicEv
 * Boat::stepPhysic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63351
 * Address: 0x0033768d  Size: 0x8b0
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63351
 * Status: analysis listing
 */

0033768c <_ZN4Boat10stepPhysicEv>:
  33768c:	b5f0      	push	{r4, r5, r6, r7, lr}
  33768e:	465f      	mov	r7, fp
  337690:	4656      	mov	r6, sl
  337692:	464d      	mov	r5, r9
  337694:	4644      	mov	r4, r8
  337696:	b4f0      	push	{r4, r5, r6, r7}
  337698:	49fd      	ldr	r1, [pc, #1012]	(337a90 <_ZN4Boat10stepPhysicEv+0x404>)
  33769a:	b0b9      	sub	sp, #228
  33769c:	2288      	movs	r2, #136
  33769e:	4479      	add	r1, pc
  3376a0:	9104      	str	r1, [sp, #16]
  3376a2:	5887      	ldr	r7, [r0, r2]
  3376a4:	1c04      	adds	r4, r0, #0
  3376a6:	6900      	ldr	r0, [r0, #16]
  3376a8:	2348      	movs	r3, #72
  3376aa:	19db      	adds	r3, r3, r7
  3376ac:	4698      	mov	r8, r3
  3376ae:	6803      	ldr	r3, [r0, #0]
  3376b0:	2190      	movs	r1, #144
  3376b2:	22d8      	movs	r2, #216
  3376b4:	19d2      	adds	r2, r2, r7
  3376b6:	19c9      	adds	r1, r1, r7
  3376b8:	6b9b      	ldr	r3, [r3, #56]
  3376ba:	4692      	mov	sl, r2
  3376bc:	4689      	mov	r9, r1
  3376be:	4798      	blx	r3
  3376c0:	2391      	movs	r3, #145
  3376c2:	009b      	lsls	r3, r3, #2
  3376c4:	268e      	movs	r6, #142
  3376c6:	1c05      	adds	r5, r0, #0
  3376c8:	9302      	str	r3, [sp, #8]
  3376ca:	00b6      	lsls	r6, r6, #2
  3376cc:	6829      	ldr	r1, [r5, #0]
  3376ce:	59a0      	ldr	r0, [r4, r6]
  3376d0:	f747 ed5c 	blx	27f18c <_stack+0x1ff18c>
  3376d4:	218f      	movs	r1, #143
  3376d6:	008a      	lsls	r2, r1, #2
  3376d8:	9001      	str	r0, [sp, #4]
  3376da:	6929      	ldr	r1, [r5, #16]
  3376dc:	58a0      	ldr	r0, [r4, r2]
  3376de:	4693      	mov	fp, r2
  3376e0:	f747 ed54 	blx	27f18c <_stack+0x1ff18c>
  3376e4:	1c01      	adds	r1, r0, #0
  3376e6:	9801      	ldr	r0, [sp, #4]
  3376e8:	f747 ec78 	blx	27efdc <_stack+0x1fefdc>
  3376ec:	2390      	movs	r3, #144
  3376ee:	009b      	lsls	r3, r3, #2
  3376f0:	9301      	str	r3, [sp, #4]
  3376f2:	9003      	str	r0, [sp, #12]
  3376f4:	6a29      	ldr	r1, [r5, #32]
  3376f6:	58e0      	ldr	r0, [r4, r3]
  3376f8:	f747 ed48 	blx	27f18c <_stack+0x1ff18c>
  3376fc:	1c01      	adds	r1, r0, #0
  3376fe:	9803      	ldr	r0, [sp, #12]
  337700:	f747 ec6c 	blx	27efdc <_stack+0x1fefdc>
  337704:	9902      	ldr	r1, [sp, #8]
  337706:	2292      	movs	r2, #146
  337708:	0092      	lsls	r2, r2, #2
  33770a:	9202      	str	r2, [sp, #8]
  33770c:	5060      	str	r0, [r4, r1]
  33770e:	6869      	ldr	r1, [r5, #4]
  337710:	59a0      	ldr	r0, [r4, r6]
  337712:	f747 ed3c 	blx	27f18c <_stack+0x1ff18c>
  337716:	465b      	mov	r3, fp
  337718:	9003      	str	r0, [sp, #12]
  33771a:	6969      	ldr	r1, [r5, #20]
  33771c:	58e0      	ldr	r0, [r4, r3]
  33771e:	f747 ed36 	blx	27f18c <_stack+0x1ff18c>
  337722:	1c01      	adds	r1, r0, #0
  337724:	9803      	ldr	r0, [sp, #12]
  337726:	f747 ec5a 	blx	27efdc <_stack+0x1fefdc>
  33772a:	9901      	ldr	r1, [sp, #4]
  33772c:	9003      	str	r0, [sp, #12]
  33772e:	5860      	ldr	r0, [r4, r1]
  337730:	6a69      	ldr	r1, [r5, #36]
  337732:	f747 ed2c 	blx	27f18c <_stack+0x1ff18c>
  337736:	1c01      	adds	r1, r0, #0
  337738:	9803      	ldr	r0, [sp, #12]
  33773a:	f747 ec50 	blx	27efdc <_stack+0x1fefdc>
  33773e:	9a02      	ldr	r2, [sp, #8]
  337740:	50a0      	str	r0, [r4, r2]
  337742:	68a9      	ldr	r1, [r5, #8]
  337744:	59a0      	ldr	r0, [r4, r6]
  337746:	f747 ed22 	blx	27f18c <_stack+0x1ff18c>
  33774a:	465b      	mov	r3, fp
  33774c:	69a9      	ldr	r1, [r5, #24]
  33774e:	1c06      	adds	r6, r0, #0
  337750:	58e0      	ldr	r0, [r4, r3]
  337752:	f747 ed1c 	blx	27f18c <_stack+0x1ff18c>
  337756:	1c01      	adds	r1, r0, #0
  337758:	1c30      	adds	r0, r6, #0
  33775a:	f747 ec40 	blx	27efdc <_stack+0x1fefdc>
  33775e:	9901      	ldr	r1, [sp, #4]
  337760:	1c06      	adds	r6, r0, #0
  337762:	5860      	ldr	r0, [r4, r1]
  337764:	6aa9      	ldr	r1, [r5, #40]
  337766:	f747 ed12 	blx	27f18c <_stack+0x1ff18c>
  33776a:	1c01      	adds	r1, r0, #0
  33776c:	1c30      	adds	r0, r6, #0
  33776e:	f747 ec36 	blx	27efdc <_stack+0x1fefdc>
  337772:	2393      	movs	r3, #147
  337774:	009b      	lsls	r3, r3, #2
  337776:	50e0      	str	r0, [r4, r3]
  337778:	2394      	movs	r3, #148
  33777a:	009b      	lsls	r3, r3, #2
  33777c:	58e6      	ldr	r6, [r4, r3]
  33777e:	1c05      	adds	r5, r0, #0
  337780:	49c4      	ldr	r1, [pc, #784]	(337a94 <_ZN4Boat10stepPhysicEv+0x408>)
  337782:	68b0      	ldr	r0, [r6, #8]
  337784:	f747 ed02 	blx	27f18c <_stack+0x1ff18c>
  337788:	4642      	mov	r2, r8
  33778a:	9001      	str	r0, [sp, #4]
  33778c:	6951      	ldr	r1, [r2, #20]
  33778e:	6978      	ldr	r0, [r7, #20]
  337790:	f747 ec24 	blx	27efdc <_stack+0x1fefdc>
  337794:	464b      	mov	r3, r9
  337796:	6959      	ldr	r1, [r3, #20]
  337798:	f747 ec20 	blx	27efdc <_stack+0x1fefdc>
  33779c:	4652      	mov	r2, sl
  33779e:	6951      	ldr	r1, [r2, #20]
  3377a0:	f747 ec1c 	blx	27efdc <_stack+0x1fefdc>
  3377a4:	2384      	movs	r3, #132
  3377a6:	4683      	mov	fp, r0
  3377a8:	58e0      	ldr	r0, [r4, r3]
  3377aa:	f747 eaf2 	blx	27ed90 <_stack+0x1fed90>
  3377ae:	1c01      	adds	r1, r0, #0
  3377b0:	4658      	mov	r0, fp
  3377b2:	f747 ec80 	blx	27f0b4 <_stack+0x1ff0b4>
  3377b6:	1c29      	adds	r1, r5, #0
  3377b8:	f747 e874 	blx	27e8a4 <_stack+0x1fe8a4>
  3377bc:	ab35      	add	r3, sp, #212
  3377be:	1c05      	adds	r5, r0, #0
  3377c0:	49b4      	ldr	r1, [pc, #720]	(337a94 <_ZN4Boat10stepPhysicEv+0x408>)
  3377c2:	6870      	ldr	r0, [r6, #4]
  3377c4:	469b      	mov	fp, r3
  3377c6:	f747 ece2 	blx	27f18c <_stack+0x1ff18c>
  3377ca:	9a01      	ldr	r2, [sp, #4]
  3377cc:	4659      	mov	r1, fp
  3377ce:	4643      	mov	r3, r8
  3377d0:	604a      	str	r2, [r1, #4]
  3377d2:	608d      	str	r5, [r1, #8]
  3377d4:	9035      	str	r0, [sp, #212]
  3377d6:	6939      	ldr	r1, [r7, #16]
  3377d8:	6918      	ldr	r0, [r3, #16]
  3377da:	f747 ec00 	blx	27efdc <_stack+0x1fefdc>
  3377de:	21fc      	movs	r1, #252
  3377e0:	0589      	lsls	r1, r1, #22
  3377e2:	f747 ecd4 	blx	27f18c <_stack+0x1ff18c>
  3377e6:	464a      	mov	r2, r9
  3377e8:	4651      	mov	r1, sl
  3377ea:	1c05      	adds	r5, r0, #0
  3377ec:	6908      	ldr	r0, [r1, #16]
  3377ee:	6911      	ldr	r1, [r2, #16]
  3377f0:	f747 ebf4 	blx	27efdc <_stack+0x1fefdc>
  3377f4:	21fc      	movs	r1, #252
  3377f6:	0589      	lsls	r1, r1, #22
  3377f8:	f747 ecc8 	blx	27f18c <_stack+0x1ff18c>
  3377fc:	1c01      	adds	r1, r0, #0
  3377fe:	1c28      	adds	r0, r5, #0
  337800:	f747 e850 	blx	27e8a4 <_stack+0x1fe8a4>
  337804:	4643      	mov	r3, r8
  337806:	9001      	str	r0, [sp, #4]
  337808:	6958      	ldr	r0, [r3, #20]
  33780a:	6979      	ldr	r1, [r7, #20]
  33780c:	f747 ebe6 	blx	27efdc <_stack+0x1fefdc>
  337810:	21fc      	movs	r1, #252
  337812:	0589      	lsls	r1, r1, #22
  337814:	f747 ecba 	blx	27f18c <_stack+0x1ff18c>
  337818:	464a      	mov	r2, r9
  33781a:	4651      	mov	r1, sl
  33781c:	1c05      	adds	r5, r0, #0
  33781e:	6948      	ldr	r0, [r1, #20]
  337820:	6951      	ldr	r1, [r2, #20]
  337822:	f747 ebdc 	blx	27efdc <_stack+0x1fefdc>
  337826:	21fc      	movs	r1, #252
  337828:	0589      	lsls	r1, r1, #22
  33782a:	f747 ecb0 	blx	27f18c <_stack+0x1ff18c>
  33782e:	1c01      	adds	r1, r0, #0
  337830:	1c28      	adds	r0, r5, #0
  337832:	f747 e838 	blx	27e8a4 <_stack+0x1fe8a4>
  337836:	4643      	mov	r3, r8
  337838:	9002      	str	r0, [sp, #8]
  33783a:	68d8      	ldr	r0, [r3, #12]
  33783c:	68f9      	ldr	r1, [r7, #12]
  33783e:	f747 ebce 	blx	27efdc <_stack+0x1fefdc>
  337842:	21fc      	movs	r1, #252
  337844:	0589      	lsls	r1, r1, #22
  337846:	f747 eca2 	blx	27f18c <_stack+0x1ff18c>
  33784a:	464a      	mov	r2, r9
  33784c:	4651      	mov	r1, sl
  33784e:	1c06      	adds	r6, r0, #0
  337850:	68c8      	ldr	r0, [r1, #12]
  337852:	68d1      	ldr	r1, [r2, #12]
  337854:	f747 ebc2 	blx	27efdc <_stack+0x1fefdc>
  337858:	21fc      	movs	r1, #252
  33785a:	0589      	lsls	r1, r1, #22
  33785c:	f747 ec96 	blx	27f18c <_stack+0x1ff18c>
  337860:	1c01      	adds	r1, r0, #0
  337862:	1c30      	adds	r0, r6, #0
  337864:	f747 e81e 	blx	27e8a4 <_stack+0x1fe8a4>
  337868:	9b01      	ldr	r3, [sp, #4]
  33786a:	9902      	ldr	r1, [sp, #8]
  33786c:	ad32      	add	r5, sp, #200
  33786e:	4642      	mov	r2, r8
  337870:	606b      	str	r3, [r5, #4]
  337872:	4653      	mov	r3, sl
  337874:	9032      	str	r0, [sp, #200]
  337876:	60a9      	str	r1, [r5, #8]
  337878:	6910      	ldr	r0, [r2, #16]
  33787a:	6919      	ldr	r1, [r3, #16]
  33787c:	f747 ebae 	blx	27efdc <_stack+0x1fefdc>
  337880:	21fc      	movs	r1, #252
  337882:	0589      	lsls	r1, r1, #22
  337884:	f747 ec82 	blx	27f18c <_stack+0x1ff18c>
  337888:	464a      	mov	r2, r9
  33788a:	6911      	ldr	r1, [r2, #16]
  33788c:	1c06      	adds	r6, r0, #0
  33788e:	6938      	ldr	r0, [r7, #16]
  337890:	f747 eba4 	blx	27efdc <_stack+0x1fefdc>
  337894:	21fc      	movs	r1, #252
  337896:	0589      	lsls	r1, r1, #22
  337898:	f747 ec78 	blx	27f18c <_stack+0x1ff18c>
  33789c:	1c01      	adds	r1, r0, #0
  33789e:	1c30      	adds	r0, r6, #0
  3378a0:	f747 e800 	blx	27e8a4 <_stack+0x1fe8a4>
  3378a4:	4652      	mov	r2, sl
  3378a6:	4643      	mov	r3, r8
  3378a8:	9001      	str	r0, [sp, #4]
  3378aa:	6951      	ldr	r1, [r2, #20]
  3378ac:	6958      	ldr	r0, [r3, #20]
  3378ae:	f747 eb96 	blx	27efdc <_stack+0x1fefdc>
  3378b2:	21fc      	movs	r1, #252
  3378b4:	0589      	lsls	r1, r1, #22
  3378b6:	f747 ec6a 	blx	27f18c <_stack+0x1ff18c>
  3378ba:	464b      	mov	r3, r9
  3378bc:	6959      	ldr	r1, [r3, #20]
  3378be:	1c06      	adds	r6, r0, #0
  3378c0:	6978      	ldr	r0, [r7, #20]
  3378c2:	f747 eb8c 	blx	27efdc <_stack+0x1fefdc>
  3378c6:	21fc      	movs	r1, #252
  3378c8:	0589      	lsls	r1, r1, #22
  3378ca:	f747 ec60 	blx	27f18c <_stack+0x1ff18c>
  3378ce:	1c01      	adds	r1, r0, #0
  3378d0:	1c30      	adds	r0, r6, #0
  3378d2:	f746 efe8 	blx	27e8a4 <_stack+0x1fe8a4>
  3378d6:	4652      	mov	r2, sl
  3378d8:	9002      	str	r0, [sp, #8]
  3378da:	4641      	mov	r1, r8
  3378dc:	68c8      	ldr	r0, [r1, #12]
  3378de:	68d1      	ldr	r1, [r2, #12]
  3378e0:	f747 eb7c 	blx	27efdc <_stack+0x1fefdc>
  3378e4:	21fc      	movs	r1, #252
  3378e6:	0589      	lsls	r1, r1, #22
  3378e8:	f747 ec50 	blx	27f18c <_stack+0x1ff18c>
  3378ec:	464b      	mov	r3, r9
  3378ee:	68d9      	ldr	r1, [r3, #12]
  3378f0:	4680      	mov	r8, r0
  3378f2:	68f8      	ldr	r0, [r7, #12]
  3378f4:	f747 eb72 	blx	27efdc <_stack+0x1fefdc>
  3378f8:	21fc      	movs	r1, #252
  3378fa:	0589      	lsls	r1, r1, #22
  3378fc:	f747 ec46 	blx	27f18c <_stack+0x1ff18c>
  337900:	1c01      	adds	r1, r0, #0
  337902:	4640      	mov	r0, r8
  337904:	f746 efce 	blx	27e8a4 <_stack+0x1fe8a4>
  337908:	902f      	str	r0, [sp, #188]
  33790a:	9901      	ldr	r1, [sp, #4]
  33790c:	9a02      	ldr	r2, [sp, #8]
  33790e:	ae2f      	add	r6, sp, #188
  337910:	6071      	str	r1, [r6, #4]
  337912:	60b2      	str	r2, [r6, #8]
  337914:	1c28      	adds	r0, r5, #0
  337916:	f758 faaf 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33791a:	1c30      	adds	r0, r6, #0
  33791c:	f758 faac 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  337920:	68b3      	ldr	r3, [r6, #8]
  337922:	686a      	ldr	r2, [r5, #4]
  337924:	68a9      	ldr	r1, [r5, #8]
  337926:	4699      	mov	r9, r3
  337928:	2380      	movs	r3, #128
  33792a:	061b      	lsls	r3, r3, #24
  33792c:	18d0      	adds	r0, r2, r3
  33792e:	468a      	mov	sl, r1
  337930:	4649      	mov	r1, r9
  337932:	f747 ec2c 	blx	27f18c <_stack+0x1ff18c>
  337936:	6871      	ldr	r1, [r6, #4]
  337938:	4680      	mov	r8, r0
  33793a:	4650      	mov	r0, sl
  33793c:	f747 ec26 	blx	27f18c <_stack+0x1ff18c>
  337940:	1c01      	adds	r1, r0, #0
  337942:	4640      	mov	r0, r8
  337944:	f747 eb4a 	blx	27efdc <_stack+0x1fefdc>
  337948:	2180      	movs	r1, #128
  33794a:	0609      	lsls	r1, r1, #24
  33794c:	902c      	str	r0, [sp, #176]
  33794e:	1c08      	adds	r0, r1, #0
  337950:	4450      	add	r0, sl
  337952:	992f      	ldr	r1, [sp, #188]
  337954:	f747 ec1a 	blx	27f18c <_stack+0x1ff18c>
  337958:	9932      	ldr	r1, [sp, #200]
  33795a:	4680      	mov	r8, r0
  33795c:	4648      	mov	r0, r9
  33795e:	f747 ec16 	blx	27f18c <_stack+0x1ff18c>
  337962:	1c01      	adds	r1, r0, #0
  337964:	4640      	mov	r0, r8
  337966:	f747 eb3a 	blx	27efdc <_stack+0x1fefdc>
  33796a:	9a32      	ldr	r2, [sp, #200]
  33796c:	2380      	movs	r3, #128
  33796e:	061b      	lsls	r3, r3, #24
  337970:	af2c      	add	r7, sp, #176
  337972:	18d1      	adds	r1, r2, r3
  337974:	6078      	str	r0, [r7, #4]
  337976:	6870      	ldr	r0, [r6, #4]
  337978:	f747 ec08 	blx	27f18c <_stack+0x1ff18c>
  33797c:	992f      	ldr	r1, [sp, #188]
  33797e:	4680      	mov	r8, r0
  337980:	6868      	ldr	r0, [r5, #4]
  337982:	f747 ec04 	blx	27f18c <_stack+0x1ff18c>
  337986:	1c01      	adds	r1, r0, #0
  337988:	4640      	mov	r0, r8
  33798a:	f747 eb28 	blx	27efdc <_stack+0x1fefdc>
  33798e:	60b8      	str	r0, [r7, #8]
  337990:	1c38      	adds	r0, r7, #0
  337992:	f758 fa71 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  337996:	68ab      	ldr	r3, [r5, #8]
  337998:	483f      	ldr	r0, [pc, #252]	(337a98 <_ZN4Boat10stepPhysicEv+0x40c>)
  33799a:	4940      	ldr	r1, [pc, #256]	(337a9c <_ZN4Boat10stepPhysicEv+0x410>)
  33799c:	4018      	ands	r0, r3
  33799e:	f746 ef4c 	blx	27e838 <_stack+0x1fe838>
  3379a2:	2800      	cmp	r0, #0
  3379a4:	d014      	beq.n	3379d0 <_ZN4Boat10stepPhysicEv+0x344>
  3379a6:	2288      	movs	r2, #136
  3379a8:	58a1      	ldr	r1, [r4, r2]
  3379aa:	2300      	movs	r3, #0
  3379ac:	2234      	movs	r2, #52
  3379ae:	548b      	strb	r3, [r1, r2]
  3379b0:	2288      	movs	r2, #136
  3379b2:	58a1      	ldr	r1, [r4, r2]
  3379b4:	227c      	movs	r2, #124
  3379b6:	548b      	strb	r3, [r1, r2]
  3379b8:	2188      	movs	r1, #136
  3379ba:	5862      	ldr	r2, [r4, r1]
  3379bc:	32c4      	adds	r2, #196
  3379be:	7013      	strb	r3, [r2, #0]
  3379c0:	5862      	ldr	r2, [r4, r1]
  3379c2:	320d      	adds	r2, #13
  3379c4:	32ff      	adds	r2, #255
  3379c6:	7013      	strb	r3, [r2, #0]
  3379c8:	4a35      	ldr	r2, [pc, #212]	(337aa0 <_ZN4Boat10stepPhysicEv+0x414>)
  3379ca:	23ff      	movs	r3, #255
  3379cc:	009b      	lsls	r3, r3, #2
  3379ce:	50e2      	str	r2, [r4, r3]
  3379d0:	9b32      	ldr	r3, [sp, #200]
  3379d2:	aa29      	add	r2, sp, #164
  3379d4:	af26      	add	r7, sp, #152
  3379d6:	9329      	str	r3, [sp, #164]
  3379d8:	686b      	ldr	r3, [r5, #4]
  3379da:	1c10      	adds	r0, r2, #0
  3379dc:	4690      	mov	r8, r2
  3379de:	6053      	str	r3, [r2, #4]
  3379e0:	9b2f      	ldr	r3, [sp, #188]
  3379e2:	9326      	str	r3, [sp, #152]
  3379e4:	6873      	ldr	r3, [r6, #4]
  3379e6:	607b      	str	r3, [r7, #4]
  3379e8:	2300      	movs	r3, #0
  3379ea:	6093      	str	r3, [r2, #8]
  3379ec:	60bb      	str	r3, [r7, #8]
  3379ee:	f758 fa43 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3379f2:	1c38      	adds	r0, r7, #0
  3379f4:	f758 fa40 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3379f8:	9932      	ldr	r1, [sp, #200]
  3379fa:	9829      	ldr	r0, [sp, #164]
  3379fc:	f747 ebc6 	blx	27f18c <_stack+0x1ff18c>
  337a00:	4643      	mov	r3, r8
  337a02:	4682      	mov	sl, r0
  337a04:	6869      	ldr	r1, [r5, #4]
  337a06:	6858      	ldr	r0, [r3, #4]
  337a08:	f747 ebc0 	blx	27f18c <_stack+0x1ff18c>
  337a0c:	1c01      	adds	r1, r0, #0
  337a0e:	4650      	mov	r0, sl
  337a10:	f747 eae4 	blx	27efdc <_stack+0x1fefdc>
  337a14:	4641      	mov	r1, r8
  337a16:	4682      	mov	sl, r0
  337a18:	6888      	ldr	r0, [r1, #8]
  337a1a:	68a9      	ldr	r1, [r5, #8]
  337a1c:	f747 ebb6 	blx	27f18c <_stack+0x1ff18c>
  337a20:	1c01      	adds	r1, r0, #0
  337a22:	4650      	mov	r0, sl
  337a24:	f747 eada 	blx	27efdc <_stack+0x1fefdc>
  337a28:	491e      	ldr	r1, [pc, #120]	(337aa4 <_ZN4Boat10stepPhysicEv+0x418>)
  337a2a:	4680      	mov	r8, r0
  337a2c:	f747 e8d8 	blx	27ebe0 <_stack+0x1febe0>
  337a30:	2800      	cmp	r0, #0
  337a32:	d100      	bne.n	337a36 <_ZN4Boat10stepPhysicEv+0x3aa>
  337a34:	e1ba      	b.n	337dac <_ZN4Boat10stepPhysicEv+0x720>
  337a36:	4a1b      	ldr	r2, [pc, #108]	(337aa4 <_ZN4Boat10stepPhysicEv+0x418>)
  337a38:	4690      	mov	r8, r2
  337a3a:	4640      	mov	r0, r8
  337a3c:	f746 ef4a 	blx	27e8d4 <_stack+0x1fe8d4>
  337a40:	992f      	ldr	r1, [sp, #188]
  337a42:	4680      	mov	r8, r0
  337a44:	9826      	ldr	r0, [sp, #152]
  337a46:	f747 eba2 	blx	27f18c <_stack+0x1ff18c>
  337a4a:	6871      	ldr	r1, [r6, #4]
  337a4c:	4682      	mov	sl, r0
  337a4e:	6878      	ldr	r0, [r7, #4]
  337a50:	f747 eb9c 	blx	27f18c <_stack+0x1ff18c>
  337a54:	1c01      	adds	r1, r0, #0
  337a56:	4650      	mov	r0, sl
  337a58:	f747 eac0 	blx	27efdc <_stack+0x1fefdc>
  337a5c:	68b1      	ldr	r1, [r6, #8]
  337a5e:	4682      	mov	sl, r0
  337a60:	68b8      	ldr	r0, [r7, #8]
  337a62:	f747 eb94 	blx	27f18c <_stack+0x1ff18c>
  337a66:	1c01      	adds	r1, r0, #0
  337a68:	4650      	mov	r0, sl
  337a6a:	f747 eab8 	blx	27efdc <_stack+0x1fefdc>
  337a6e:	490d      	ldr	r1, [pc, #52]	(337aa4 <_ZN4Boat10stepPhysicEv+0x418>)
  337a70:	4682      	mov	sl, r0
  337a72:	f747 e8b6 	blx	27ebe0 <_stack+0x1febe0>
  337a76:	2800      	cmp	r0, #0
  337a78:	d100      	bne.n	337a7c <_ZN4Boat10stepPhysicEv+0x3f0>
  337a7a:	e18b      	b.n	337d94 <_ZN4Boat10stepPhysicEv+0x708>
  337a7c:	4909      	ldr	r1, [pc, #36]	(337aa4 <_ZN4Boat10stepPhysicEv+0x418>)
  337a7e:	468a      	mov	sl, r1
  337a80:	4650      	mov	r0, sl
  337a82:	f746 ef28 	blx	27e8d4 <_stack+0x1fe8d4>
  337a86:	4b08      	ldr	r3, [pc, #32]	(337aa8 <_ZN4Boat10stepPhysicEv+0x41c>)
  337a88:	4682      	mov	sl, r0
  337a8a:	5ce3      	ldrb	r3, [r4, r3]
  337a8c:	e00e      	b.n	337aac <_ZN4Boat10stepPhysicEv+0x420>
  337a8e:	46c0      	nop			(mov r8, r8)
  337a90:	0033c4e6 	.word	0x0033c4e6
  337a94:	42c80000 	.word	0x42c80000
  337a98:	7fffffff 	.word	0x7fffffff
  337a9c:	3f733333 	.word	0x3f733333
  337aa0:	447a0000 	.word	0x447a0000
  337aa4:	bf800000 	.word	0xbf800000
  337aa8:	0000043c 	.word	0x0000043c
  337aac:	2b00      	cmp	r3, #0
  337aae:	d000      	beq.n	337ab2 <_ZN4Boat10stepPhysicEv+0x426>
  337ab0:	e082      	b.n	337bb8 <_ZN4Boat10stepPhysicEv+0x52c>
  337ab2:	239a      	movs	r3, #154
  337ab4:	005b      	lsls	r3, r3, #1
  337ab6:	58e3      	ldr	r3, [r4, r3]
  337ab8:	4699      	mov	r9, r3
  337aba:	239c      	movs	r3, #156
  337abc:	005b      	lsls	r3, r3, #1
  337abe:	58e3      	ldr	r3, [r4, r3]
  337ac0:	4649      	mov	r1, r9
  337ac2:	4648      	mov	r0, r9
  337ac4:	9301      	str	r3, [sp, #4]
  337ac6:	239e      	movs	r3, #158
  337ac8:	005b      	lsls	r3, r3, #1
  337aca:	58e3      	ldr	r3, [r4, r3]
  337acc:	9302      	str	r3, [sp, #8]
  337ace:	f747 eb5e 	blx	27f18c <_stack+0x1ff18c>
  337ad2:	9003      	str	r0, [sp, #12]
  337ad4:	9801      	ldr	r0, [sp, #4]
  337ad6:	1c01      	adds	r1, r0, #0
  337ad8:	f747 eb58 	blx	27f18c <_stack+0x1ff18c>
  337adc:	1c01      	adds	r1, r0, #0
  337ade:	9803      	ldr	r0, [sp, #12]
  337ae0:	f747 ea7c 	blx	27efdc <_stack+0x1fefdc>
  337ae4:	9003      	str	r0, [sp, #12]
  337ae6:	9802      	ldr	r0, [sp, #8]
  337ae8:	1c01      	adds	r1, r0, #0
  337aea:	f747 eb50 	blx	27f18c <_stack+0x1ff18c>
  337aee:	1c01      	adds	r1, r0, #0
  337af0:	9803      	ldr	r0, [sp, #12]
  337af2:	f747 ea74 	blx	27efdc <_stack+0x1fefdc>
  337af6:	2100      	movs	r1, #0
  337af8:	9003      	str	r0, [sp, #12]
  337afa:	f746 ed42 	blx	27e580 <_stack+0x1fe580>
  337afe:	2800      	cmp	r0, #0
  337b00:	d000      	beq.n	337b04 <_ZN4Boat10stepPhysicEv+0x478>
  337b02:	e15f      	b.n	337dc4 <_ZN4Boat10stepPhysicEv+0x738>
  337b04:	6879      	ldr	r1, [r7, #4]
  337b06:	9b26      	ldr	r3, [sp, #152]
  337b08:	9803      	ldr	r0, [sp, #12]
  337b0a:	9107      	str	r1, [sp, #28]
  337b0c:	49db      	ldr	r1, [pc, #876]	(337e7c <_ZN4Boat10stepPhysicEv+0x7f0>)
  337b0e:	9306      	str	r3, [sp, #24]
  337b10:	f746 ee92 	blx	27e838 <_stack+0x1fe838>
  337b14:	2200      	movs	r2, #0
  337b16:	68bf      	ldr	r7, [r7, #8]
  337b18:	9205      	str	r2, [sp, #20]
  337b1a:	2800      	cmp	r0, #0
  337b1c:	d000      	beq.n	337b20 <_ZN4Boat10stepPhysicEv+0x494>
  337b1e:	e1c1      	b.n	337ea4 <_ZN4Boat10stepPhysicEv+0x818>
  337b20:	22f5      	movs	r2, #245
  337b22:	23a8      	movs	r3, #168
  337b24:	009b      	lsls	r3, r3, #2
  337b26:	0092      	lsls	r2, r2, #2
  337b28:	58e1      	ldr	r1, [r4, r3]
  337b2a:	58a0      	ldr	r0, [r4, r2]
  337b2c:	f747 eac2 	blx	27f0b4 <_stack+0x1ff0b4>
  337b30:	23ba      	movs	r3, #186
  337b32:	005b      	lsls	r3, r3, #1
  337b34:	5ce3      	ldrb	r3, [r4, r3]
  337b36:	4681      	mov	r9, r0
  337b38:	2b00      	cmp	r3, #0
  337b3a:	d000      	beq.n	337b3e <_ZN4Boat10stepPhysicEv+0x4b2>
  337b3c:	e19a      	b.n	337e74 <_ZN4Boat10stepPhysicEv+0x7e8>
  337b3e:	4fd0      	ldr	r7, [pc, #832]	(337e80 <_ZN4Boat10stepPhysicEv+0x7f4>)
  337b40:	20fe      	movs	r0, #254
  337b42:	9905      	ldr	r1, [sp, #20]
  337b44:	0580      	lsls	r0, r0, #22
  337b46:	f746 eeae 	blx	27e8a4 <_stack+0x1fe8a4>
  337b4a:	1c01      	adds	r1, r0, #0
  337b4c:	1c38      	adds	r0, r7, #0
  337b4e:	f747 eb1e 	blx	27f18c <_stack+0x1ff18c>
  337b52:	49cc      	ldr	r1, [pc, #816]	(337e84 <_ZN4Boat10stepPhysicEv+0x7f8>)
  337b54:	f747 eb1a 	blx	27f18c <_stack+0x1ff18c>
  337b58:	23bc      	movs	r3, #188
  337b5a:	005b      	lsls	r3, r3, #1
  337b5c:	58e1      	ldr	r1, [r4, r3]
  337b5e:	f747 eb16 	blx	27f18c <_stack+0x1ff18c>
  337b62:	4649      	mov	r1, r9
  337b64:	f747 eb12 	blx	27f18c <_stack+0x1ff18c>
  337b68:	49c7      	ldr	r1, [pc, #796]	(337e88 <_ZN4Boat10stepPhysicEv+0x7fc>)
  337b6a:	1c07      	adds	r7, r0, #0
  337b6c:	f747 e838 	blx	27ebe0 <_stack+0x1febe0>
  337b70:	2800      	cmp	r0, #0
  337b72:	d100      	bne.n	337b76 <_ZN4Boat10stepPhysicEv+0x4ea>
  337b74:	e1c4      	b.n	337f00 <_ZN4Boat10stepPhysicEv+0x874>
  337b76:	4fc4      	ldr	r7, [pc, #784]	(337e88 <_ZN4Boat10stepPhysicEv+0x7fc>)
  337b78:	2380      	movs	r3, #128
  337b7a:	58e3      	ldr	r3, [r4, r3]
  337b7c:	1c38      	adds	r0, r7, #0
  337b7e:	9301      	str	r3, [sp, #4]
  337b80:	2388      	movs	r3, #136
  337b82:	00d9      	lsls	r1, r3, #3
  337b84:	4689      	mov	r9, r1
  337b86:	9901      	ldr	r1, [sp, #4]
  337b88:	f746 ee8c 	blx	27e8a4 <_stack+0x1fe8a4>
  337b8c:	21fd      	movs	r1, #253
  337b8e:	0589      	lsls	r1, r1, #22
  337b90:	f747 ea90 	blx	27f0b4 <_stack+0x1ff0b4>
  337b94:	464a      	mov	r2, r9
  337b96:	58a1      	ldr	r1, [r4, r2]
  337b98:	f747 eaf8 	blx	27f18c <_stack+0x1ff18c>
  337b9c:	1c01      	adds	r1, r0, #0
  337b9e:	9801      	ldr	r0, [sp, #4]
  337ba0:	f747 ea1c 	blx	27efdc <_stack+0x1fefdc>
  337ba4:	49b9      	ldr	r1, [pc, #740]	(337e8c <_ZN4Boat10stepPhysicEv+0x800>)
  337ba6:	1c07      	adds	r7, r0, #0
  337ba8:	f747 e81a 	blx	27ebe0 <_stack+0x1febe0>
  337bac:	2800      	cmp	r0, #0
  337bae:	d100      	bne.n	337bb2 <_ZN4Boat10stepPhysicEv+0x526>
  337bb0:	e19d      	b.n	337eee <_ZN4Boat10stepPhysicEv+0x862>
  337bb2:	4fb6      	ldr	r7, [pc, #728]	(337e8c <_ZN4Boat10stepPhysicEv+0x800>)
  337bb4:	2380      	movs	r3, #128
  337bb6:	50e7      	str	r7, [r4, r3]
  337bb8:	2100      	movs	r1, #0
  337bba:	982f      	ldr	r0, [sp, #188]
  337bbc:	f747 eae6 	blx	27f18c <_stack+0x1ff18c>
  337bc0:	2100      	movs	r1, #0
  337bc2:	1c07      	adds	r7, r0, #0
  337bc4:	6870      	ldr	r0, [r6, #4]
  337bc6:	f747 eae2 	blx	27f18c <_stack+0x1ff18c>
  337bca:	1c01      	adds	r1, r0, #0
  337bcc:	1c38      	adds	r0, r7, #0
  337bce:	f747 ea06 	blx	27efdc <_stack+0x1fefdc>
  337bd2:	68b1      	ldr	r1, [r6, #8]
  337bd4:	f747 ea02 	blx	27efdc <_stack+0x1fefdc>
  337bd8:	2100      	movs	r1, #0
  337bda:	f746 ee2e 	blx	27e838 <_stack+0x1fe838>
  337bde:	2800      	cmp	r0, #0
  337be0:	d004      	beq.n	337bec <_ZN4Boat10stepPhysicEv+0x560>
  337be2:	2280      	movs	r2, #128
  337be4:	0612      	lsls	r2, r2, #24
  337be6:	1c13      	adds	r3, r2, #0
  337be8:	4453      	add	r3, sl
  337bea:	469a      	mov	sl, r3
  337bec:	2100      	movs	r1, #0
  337bee:	9832      	ldr	r0, [sp, #200]
  337bf0:	f747 eacc 	blx	27f18c <_stack+0x1ff18c>
  337bf4:	2100      	movs	r1, #0
  337bf6:	1c06      	adds	r6, r0, #0
  337bf8:	6868      	ldr	r0, [r5, #4]
  337bfa:	f747 eac8 	blx	27f18c <_stack+0x1ff18c>
  337bfe:	1c01      	adds	r1, r0, #0
  337c00:	1c30      	adds	r0, r6, #0
  337c02:	f747 e9ec 	blx	27efdc <_stack+0x1fefdc>
  337c06:	68a9      	ldr	r1, [r5, #8]
  337c08:	f747 e9e8 	blx	27efdc <_stack+0x1fefdc>
  337c0c:	2100      	movs	r1, #0
  337c0e:	f746 efe8 	blx	27ebe0 <_stack+0x1febe0>
  337c12:	2800      	cmp	r0, #0
  337c14:	d004      	beq.n	337c20 <_ZN4Boat10stepPhysicEv+0x594>
  337c16:	2180      	movs	r1, #128
  337c18:	0609      	lsls	r1, r1, #24
  337c1a:	1c0b      	adds	r3, r1, #0
  337c1c:	4443      	add	r3, r8
  337c1e:	4698      	mov	r8, r3
  337c20:	4650      	mov	r0, sl
  337c22:	499b      	ldr	r1, [pc, #620]	(337e90 <_ZN4Boat10stepPhysicEv+0x804>)
  337c24:	f746 efdc 	blx	27ebe0 <_stack+0x1febe0>
  337c28:	2800      	cmp	r0, #0
  337c2a:	d100      	bne.n	337c2e <_ZN4Boat10stepPhysicEv+0x5a2>
  337c2c:	e0a6      	b.n	337d7c <_ZN4Boat10stepPhysicEv+0x6f0>
  337c2e:	4a98      	ldr	r2, [pc, #608]	(337e90 <_ZN4Boat10stepPhysicEv+0x804>)
  337c30:	9201      	str	r2, [sp, #4]
  337c32:	4640      	mov	r0, r8
  337c34:	4996      	ldr	r1, [pc, #600]	(337e90 <_ZN4Boat10stepPhysicEv+0x804>)
  337c36:	f746 efd4 	blx	27ebe0 <_stack+0x1febe0>
  337c3a:	2800      	cmp	r0, #0
  337c3c:	d100      	bne.n	337c40 <_ZN4Boat10stepPhysicEv+0x5b4>
  337c3e:	e092      	b.n	337d66 <_ZN4Boat10stepPhysicEv+0x6da>
  337c40:	4b93      	ldr	r3, [pc, #588]	(337e90 <_ZN4Boat10stepPhysicEv+0x804>)
  337c42:	4699      	mov	r9, r3
  337c44:	4640      	mov	r0, r8
  337c46:	4649      	mov	r1, r9
  337c48:	f746 ec9a 	blx	27e580 <_stack+0x1fe580>
  337c4c:	2800      	cmp	r0, #0
  337c4e:	d005      	beq.n	337c5c <_ZN4Boat10stepPhysicEv+0x5d0>
  337c50:	4650      	mov	r0, sl
  337c52:	9901      	ldr	r1, [sp, #4]
  337c54:	f746 ec94 	blx	27e580 <_stack+0x1fe580>
  337c58:	2800      	cmp	r0, #0
  337c5a:	d110      	bne.n	337c7e <_ZN4Boat10stepPhysicEv+0x5f2>
  337c5c:	2384      	movs	r3, #132
  337c5e:	58e3      	ldr	r3, [r4, r3]
  337c60:	2b00      	cmp	r3, #0
  337c62:	dd0c      	ble.n	337c7e <_ZN4Boat10stepPhysicEv+0x5f2>
  337c64:	2200      	movs	r2, #0
  337c66:	2300      	movs	r3, #0
  337c68:	2688      	movs	r6, #136
  337c6a:	2500      	movs	r5, #0
  337c6c:	2084      	movs	r0, #132
  337c6e:	59a1      	ldr	r1, [r4, r6]
  337c70:	3301      	adds	r3, #1
  337c72:	1889      	adds	r1, r1, r2
  337c74:	630d      	str	r5, [r1, #48]
  337c76:	5821      	ldr	r1, [r4, r0]
  337c78:	3248      	adds	r2, #72
  337c7a:	4299      	cmp	r1, r3
  337c7c:	dcf7      	bgt.n	337c6e <_ZN4Boat10stepPhysicEv+0x5e2>
  337c7e:	26fe      	movs	r6, #254
  337c80:	2500      	movs	r5, #0
  337c82:	ab11      	add	r3, sp, #68
  337c84:	05b6      	lsls	r6, r6, #22
  337c86:	aa15      	add	r2, sp, #84
  337c88:	af19      	add	r7, sp, #100
  337c8a:	605d      	str	r5, [r3, #4]
  337c8c:	609d      	str	r5, [r3, #8]
  337c8e:	60de      	str	r6, [r3, #12]
  337c90:	6055      	str	r5, [r2, #4]
  337c92:	6095      	str	r5, [r2, #8]
  337c94:	60d6      	str	r6, [r2, #12]
  337c96:	607d      	str	r5, [r7, #4]
  337c98:	60bd      	str	r5, [r7, #8]
  337c9a:	60fe      	str	r6, [r7, #12]
  337c9c:	6fa0      	ldr	r0, [r4, #120]
  337c9e:	497d      	ldr	r1, [pc, #500]	(337e94 <_ZN4Boat10stepPhysicEv+0x808>)
  337ca0:	469a      	mov	sl, r3
  337ca2:	4690      	mov	r8, r2
  337ca4:	9519      	str	r5, [sp, #100]
  337ca6:	9515      	str	r5, [sp, #84]
  337ca8:	9511      	str	r5, [sp, #68]
  337caa:	f747 ea70 	blx	27f18c <_stack+0x1ff18c>
  337cae:	aa23      	add	r2, sp, #140
  337cb0:	1c01      	adds	r1, r0, #0
  337cb2:	6055      	str	r5, [r2, #4]
  337cb4:	6096      	str	r6, [r2, #8]
  337cb6:	1c38      	adds	r0, r7, #0
  337cb8:	9523      	str	r5, [sp, #140]
  337cba:	f76d f9e3 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  337cbe:	aa20      	add	r2, sp, #128
  337cc0:	6055      	str	r5, [r2, #4]
  337cc2:	6095      	str	r5, [r2, #8]
  337cc4:	4649      	mov	r1, r9
  337cc6:	4640      	mov	r0, r8
  337cc8:	9620      	str	r6, [sp, #128]
  337cca:	f76d f9db 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  337cce:	aa1d      	add	r2, sp, #116
  337cd0:	6056      	str	r6, [r2, #4]
  337cd2:	6095      	str	r5, [r2, #8]
  337cd4:	9901      	ldr	r1, [sp, #4]
  337cd6:	4650      	mov	r0, sl
  337cd8:	951d      	str	r5, [sp, #116]
  337cda:	f76d f9d3 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  337cde:	6925      	ldr	r5, [r4, #16]
  337ce0:	239c      	movs	r3, #156
  337ce2:	a90d      	add	r1, sp, #52
  337ce4:	682a      	ldr	r2, [r5, #0]
  337ce6:	1c08      	adds	r0, r1, #0
  337ce8:	ae09      	add	r6, sp, #36
  337cea:	58d3      	ldr	r3, [r2, r3]
  337cec:	4689      	mov	r9, r1
  337cee:	4642      	mov	r2, r8
  337cf0:	1c39      	adds	r1, r7, #0
  337cf2:	9301      	str	r3, [sp, #4]
  337cf4:	f7d4 f894 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  337cf8:	1c30      	adds	r0, r6, #0
  337cfa:	4649      	mov	r1, r9
  337cfc:	4652      	mov	r2, sl
  337cfe:	f7d4 f88f 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  337d02:	1c28      	adds	r0, r5, #0
  337d04:	1c31      	adds	r1, r6, #0
  337d06:	9a01      	ldr	r2, [sp, #4]
  337d08:	4790      	blx	r2
  337d0a:	6920      	ldr	r0, [r4, #16]
  337d0c:	23a4      	movs	r3, #164
  337d0e:	4659      	mov	r1, fp
  337d10:	6802      	ldr	r2, [r0, #0]
  337d12:	4e61      	ldr	r6, [pc, #388]	(337e98 <_ZN4Boat10stepPhysicEv+0x80c>)
  337d14:	58d3      	ldr	r3, [r2, r3]
  337d16:	4798      	blx	r3
  337d18:	6920      	ldr	r0, [r4, #16]
  337d1a:	23b8      	movs	r3, #184
  337d1c:	2100      	movs	r1, #0
  337d1e:	6802      	ldr	r2, [r0, #0]
  337d20:	58d3      	ldr	r3, [r2, r3]
  337d22:	4798      	blx	r3
  337d24:	23a0      	movs	r3, #160
  337d26:	009b      	lsls	r3, r3, #2
  337d28:	58e1      	ldr	r1, [r4, r3]
  337d2a:	9b04      	ldr	r3, [sp, #16]
  337d2c:	599d      	ldr	r5, [r3, r6]
  337d2e:	682a      	ldr	r2, [r5, #0]
  337d30:	1d13      	adds	r3, r2, #4
  337d32:	1e50      	subs	r0, r2, #1
  337d34:	4182      	sbcs	r2, r0
  337d36:	4252      	negs	r2, r2
  337d38:	4013      	ands	r3, r2
  337d3a:	428b      	cmp	r3, r1
  337d3c:	d046      	beq.n	337dcc <_ZN4Boat10stepPhysicEv+0x740>
  337d3e:	9a35      	ldr	r2, [sp, #212]
  337d40:	2384      	movs	r3, #132
  337d42:	4659      	mov	r1, fp
  337d44:	009b      	lsls	r3, r3, #2
  337d46:	50e2      	str	r2, [r4, r3]
  337d48:	684a      	ldr	r2, [r1, #4]
  337d4a:	2385      	movs	r3, #133
  337d4c:	009b      	lsls	r3, r3, #2
  337d4e:	50e2      	str	r2, [r4, r3]
  337d50:	688a      	ldr	r2, [r1, #8]
  337d52:	2386      	movs	r3, #134
  337d54:	009b      	lsls	r3, r3, #2
  337d56:	b039      	add	sp, #228
  337d58:	50e2      	str	r2, [r4, r3]
  337d5a:	bc3c      	pop	{r2, r3, r4, r5}
  337d5c:	4690      	mov	r8, r2
  337d5e:	4699      	mov	r9, r3
  337d60:	46a2      	mov	sl, r4
  337d62:	46ab      	mov	fp, r5
  337d64:	bdf0      	pop	{r4, r5, r6, r7, pc}
  337d66:	4640      	mov	r0, r8
  337d68:	494c      	ldr	r1, [pc, #304]	(337e9c <_ZN4Boat10stepPhysicEv+0x810>)
  337d6a:	f746 ef3a 	blx	27ebe0 <_stack+0x1febe0>
  337d6e:	46c1      	mov	r9, r8
  337d70:	2800      	cmp	r0, #0
  337d72:	d000      	beq.n	337d76 <_ZN4Boat10stepPhysicEv+0x6ea>
  337d74:	e766      	b.n	337c44 <_ZN4Boat10stepPhysicEv+0x5b8>
  337d76:	4949      	ldr	r1, [pc, #292]	(337e9c <_ZN4Boat10stepPhysicEv+0x810>)
  337d78:	4689      	mov	r9, r1
  337d7a:	e763      	b.n	337c44 <_ZN4Boat10stepPhysicEv+0x5b8>
  337d7c:	4947      	ldr	r1, [pc, #284]	(337e9c <_ZN4Boat10stepPhysicEv+0x810>)
  337d7e:	4650      	mov	r0, sl
  337d80:	f746 ef2e 	blx	27ebe0 <_stack+0x1febe0>
  337d84:	4651      	mov	r1, sl
  337d86:	9101      	str	r1, [sp, #4]
  337d88:	2800      	cmp	r0, #0
  337d8a:	d000      	beq.n	337d8e <_ZN4Boat10stepPhysicEv+0x702>
  337d8c:	e751      	b.n	337c32 <_ZN4Boat10stepPhysicEv+0x5a6>
  337d8e:	4a43      	ldr	r2, [pc, #268]	(337e9c <_ZN4Boat10stepPhysicEv+0x810>)
  337d90:	9201      	str	r2, [sp, #4]
  337d92:	e74e      	b.n	337c32 <_ZN4Boat10stepPhysicEv+0x5a6>
  337d94:	21fe      	movs	r1, #254
  337d96:	4650      	mov	r0, sl
  337d98:	0589      	lsls	r1, r1, #22
  337d9a:	f746 ef22 	blx	27ebe0 <_stack+0x1febe0>
  337d9e:	2800      	cmp	r0, #0
  337da0:	d000      	beq.n	337da4 <_ZN4Boat10stepPhysicEv+0x718>
  337da2:	e66d      	b.n	337a80 <_ZN4Boat10stepPhysicEv+0x3f4>
  337da4:	22fe      	movs	r2, #254
  337da6:	0592      	lsls	r2, r2, #22
  337da8:	4692      	mov	sl, r2
  337daa:	e669      	b.n	337a80 <_ZN4Boat10stepPhysicEv+0x3f4>
  337dac:	21fe      	movs	r1, #254
  337dae:	4640      	mov	r0, r8
  337db0:	0589      	lsls	r1, r1, #22
  337db2:	f746 ef16 	blx	27ebe0 <_stack+0x1febe0>
  337db6:	2800      	cmp	r0, #0
  337db8:	d000      	beq.n	337dbc <_ZN4Boat10stepPhysicEv+0x730>
  337dba:	e63e      	b.n	337a3a <_ZN4Boat10stepPhysicEv+0x3ae>
  337dbc:	23fe      	movs	r3, #254
  337dbe:	059b      	lsls	r3, r3, #22
  337dc0:	4698      	mov	r8, r3
  337dc2:	e63a      	b.n	337a3a <_ZN4Boat10stepPhysicEv+0x3ae>
  337dc4:	2380      	movs	r3, #128
  337dc6:	2100      	movs	r1, #0
  337dc8:	50e1      	str	r1, [r4, r3]
  337dca:	e6f5      	b.n	337bb8 <_ZN4Boat10stepPhysicEv+0x52c>
  337dcc:	2384      	movs	r3, #132
  337dce:	009b      	lsls	r3, r3, #2
  337dd0:	58e1      	ldr	r1, [r4, r3]
  337dd2:	9835      	ldr	r0, [sp, #212]
  337dd4:	f746 ed66 	blx	27e8a4 <_stack+0x1fe8a4>
  337dd8:	2385      	movs	r3, #133
  337dda:	009b      	lsls	r3, r3, #2
  337ddc:	4659      	mov	r1, fp
  337dde:	1c07      	adds	r7, r0, #0
  337de0:	6848      	ldr	r0, [r1, #4]
  337de2:	58e1      	ldr	r1, [r4, r3]
  337de4:	f746 ed5e 	blx	27e8a4 <_stack+0x1fe8a4>
  337de8:	2386      	movs	r3, #134
  337dea:	009b      	lsls	r3, r3, #2
  337dec:	465a      	mov	r2, fp
  337dee:	58e1      	ldr	r1, [r4, r3]
  337df0:	4680      	mov	r8, r0
  337df2:	6890      	ldr	r0, [r2, #8]
  337df4:	f746 ed56 	blx	27e8a4 <_stack+0x1fe8a4>
  337df8:	1c39      	adds	r1, r7, #0
  337dfa:	4682      	mov	sl, r0
  337dfc:	1c38      	adds	r0, r7, #0
  337dfe:	f747 e9c6 	blx	27f18c <_stack+0x1ff18c>
  337e02:	4641      	mov	r1, r8
  337e04:	1c07      	adds	r7, r0, #0
  337e06:	4640      	mov	r0, r8
  337e08:	f747 e9c0 	blx	27f18c <_stack+0x1ff18c>
  337e0c:	1c01      	adds	r1, r0, #0
  337e0e:	1c38      	adds	r0, r7, #0
  337e10:	f747 e8e4 	blx	27efdc <_stack+0x1fefdc>
  337e14:	4651      	mov	r1, sl
  337e16:	1c07      	adds	r7, r0, #0
  337e18:	4650      	mov	r0, sl
  337e1a:	f747 e9b8 	blx	27f18c <_stack+0x1ff18c>
  337e1e:	1c01      	adds	r1, r0, #0
  337e20:	1c38      	adds	r0, r7, #0
  337e22:	f747 e8dc 	blx	27efdc <_stack+0x1fefdc>
  337e26:	f746 ef5a 	blx	27ecdc <_stack+0x1fecdc>
  337e2a:	f746 ec82 	blx	27e730 <_stack+0x1fe730>
  337e2e:	f746 eeba 	blx	27eba4 <_stack+0x1feba4>
  337e32:	1c07      	adds	r7, r0, #0
  337e34:	1c20      	adds	r0, r4, #0
  337e36:	f769 ff33 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  337e3a:	2860      	cmp	r0, #96
  337e3c:	d069      	beq.n	337f12 <_ZN4Boat10stepPhysicEv+0x886>
  337e3e:	9a04      	ldr	r2, [sp, #16]
  337e40:	1c39      	adds	r1, r7, #0
  337e42:	5993      	ldr	r3, [r2, r6]
  337e44:	2203      	movs	r2, #3
  337e46:	6818      	ldr	r0, [r3, #0]
  337e48:	f7f0 f9a8 	bl	32819c <_ZN6Player20addDistanceTravelledEfi>
  337e4c:	2399      	movs	r3, #153
  337e4e:	009b      	lsls	r3, r3, #2
  337e50:	58e0      	ldr	r0, [r4, r3]
  337e52:	2100      	movs	r1, #0
  337e54:	f746 ecf0 	blx	27e838 <_stack+0x1fe838>
  337e58:	2800      	cmp	r0, #0
  337e5a:	d141      	bne.n	337ee0 <_ZN4Boat10stepPhysicEv+0x854>
  337e5c:	4b10      	ldr	r3, [pc, #64]	(337ea0 <_ZN4Boat10stepPhysicEv+0x814>)
  337e5e:	5ce3      	ldrb	r3, [r4, r3]
  337e60:	2b00      	cmp	r3, #0
  337e62:	d100      	bne.n	337e66 <_ZN4Boat10stepPhysicEv+0x7da>
  337e64:	e76b      	b.n	337d3e <_ZN4Boat10stepPhysicEv+0x6b2>
  337e66:	9a04      	ldr	r2, [sp, #16]
  337e68:	1c39      	adds	r1, r7, #0
  337e6a:	5993      	ldr	r3, [r2, r6]
  337e6c:	6818      	ldr	r0, [r3, #0]
  337e6e:	f7ef fc25 	bl	3276bc <_ZN6Player22addCurrentJumpDistanceEf>
  337e72:	e764      	b.n	337d3e <_ZN4Boat10stepPhysicEv+0x6b2>
  337e74:	27fe      	movs	r7, #254
  337e76:	05bf      	lsls	r7, r7, #22
  337e78:	e662      	b.n	337b40 <_ZN4Boat10stepPhysicEv+0x4b4>
  337e7a:	46c0      	nop			(mov r8, r8)
  337e7c:	3c23d70a 	.word	0x3c23d70a
  337e80:	bf800000 	.word	0xbf800000
  337e84:	3eb33333 	.word	0x3eb33333
  337e88:	bfa00000 	.word	0xbfa00000
  337e8c:	be666666 	.word	0xbe666666
  337e90:	bf490fdb 	.word	0xbf490fdb
  337e94:	3c8efa35 	.word	0x3c8efa35
  337e98:	00002844 	.word	0x00002844
  337e9c:	3f490fdb 	.word	0x3f490fdb
  337ea0:	0000021d 	.word	0x0000021d
  337ea4:	4648      	mov	r0, r9
  337ea6:	9906      	ldr	r1, [sp, #24]
  337ea8:	f747 e970 	blx	27f18c <_stack+0x1ff18c>
  337eac:	9907      	ldr	r1, [sp, #28]
  337eae:	4681      	mov	r9, r0
  337eb0:	9801      	ldr	r0, [sp, #4]
  337eb2:	f747 e96c 	blx	27f18c <_stack+0x1ff18c>
  337eb6:	1c01      	adds	r1, r0, #0
  337eb8:	4648      	mov	r0, r9
  337eba:	f747 e890 	blx	27efdc <_stack+0x1fefdc>
  337ebe:	1c39      	adds	r1, r7, #0
  337ec0:	4681      	mov	r9, r0
  337ec2:	9802      	ldr	r0, [sp, #8]
  337ec4:	f747 e962 	blx	27f18c <_stack+0x1ff18c>
  337ec8:	1c01      	adds	r1, r0, #0
  337eca:	4648      	mov	r0, r9
  337ecc:	f747 e886 	blx	27efdc <_stack+0x1fefdc>
  337ed0:	1c01      	adds	r1, r0, #0
  337ed2:	f747 e95c 	blx	27f18c <_stack+0x1ff18c>
  337ed6:	9903      	ldr	r1, [sp, #12]
  337ed8:	f747 e8ec 	blx	27f0b4 <_stack+0x1ff0b4>
  337edc:	9005      	str	r0, [sp, #20]
  337ede:	e61f      	b.n	337b20 <_ZN4Boat10stepPhysicEv+0x494>
  337ee0:	9904      	ldr	r1, [sp, #16]
  337ee2:	598b      	ldr	r3, [r1, r6]
  337ee4:	1c39      	adds	r1, r7, #0
  337ee6:	6818      	ldr	r0, [r3, #0]
  337ee8:	f7ef fbd8 	bl	32769c <_ZN6Player23addCurrentDriftDistanceEf>
  337eec:	e7b6      	b.n	337e5c <_ZN4Boat10stepPhysicEv+0x7d0>
  337eee:	1c38      	adds	r0, r7, #0
  337ef0:	4910      	ldr	r1, [pc, #64]	(337f34 <_ZN4Boat10stepPhysicEv+0x8a8>)
  337ef2:	f746 ee76 	blx	27ebe0 <_stack+0x1febe0>
  337ef6:	2800      	cmp	r0, #0
  337ef8:	d000      	beq.n	337efc <_ZN4Boat10stepPhysicEv+0x870>
  337efa:	e65b      	b.n	337bb4 <_ZN4Boat10stepPhysicEv+0x528>
  337efc:	4f0d      	ldr	r7, [pc, #52]	(337f34 <_ZN4Boat10stepPhysicEv+0x8a8>)
  337efe:	e659      	b.n	337bb4 <_ZN4Boat10stepPhysicEv+0x528>
  337f00:	1c38      	adds	r0, r7, #0
  337f02:	490d      	ldr	r1, [pc, #52]	(337f38 <_ZN4Boat10stepPhysicEv+0x8ac>)
  337f04:	f746 ee6c 	blx	27ebe0 <_stack+0x1febe0>
  337f08:	2800      	cmp	r0, #0
  337f0a:	d000      	beq.n	337f0e <_ZN4Boat10stepPhysicEv+0x882>
  337f0c:	e634      	b.n	337b78 <_ZN4Boat10stepPhysicEv+0x4ec>
  337f0e:	4f0a      	ldr	r7, [pc, #40]	(337f38 <_ZN4Boat10stepPhysicEv+0x8ac>)
  337f10:	e632      	b.n	337b78 <_ZN4Boat10stepPhysicEv+0x4ec>
  337f12:	1c20      	adds	r0, r4, #0
  337f14:	f00f fd1e 	bl	347954 <_ZNK7Vehicle9isInWaterEv>
  337f18:	2800      	cmp	r0, #0
  337f1a:	d190      	bne.n	337e3e <_ZN4Boat10stepPhysicEv+0x7b2>
  337f1c:	1c20      	adds	r0, r4, #0
  337f1e:	f00e fb53 	bl	3465c8 <_ZNK7Vehicle9isOnWaterEv>
  337f22:	2800      	cmp	r0, #0
  337f24:	d18b      	bne.n	337e3e <_ZN4Boat10stepPhysicEv+0x7b2>
  337f26:	6828      	ldr	r0, [r5, #0]
  337f28:	1c39      	adds	r1, r7, #0
  337f2a:	2201      	movs	r2, #1
  337f2c:	f7f0 f936 	bl	32819c <_ZN6Player20addDistanceTravelledEfi>
  337f30:	e78c      	b.n	337e4c <_ZN4Boat10stepPhysicEv+0x7c0>
  337f32:	46c0      	nop			(mov r8, r8)
  337f34:	3e666666 	.word	0x3e666666
  337f38:	3fa00000 	.word	0x3fa00000
