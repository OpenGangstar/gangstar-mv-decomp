/* _ZN9Character11moveCoveredEff
 * Character::moveCovered(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67953
 * Address: 0x0030e6f5  Size: 0x6d0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67953
 * Status: analysis listing
 */

0030e6f4 <_ZN9Character11moveCoveredEff>:
  30e6f4:	b5f0      	push	{r4, r5, r6, r7, lr}
  30e6f6:	465f      	mov	r7, fp
  30e6f8:	4656      	mov	r6, sl
  30e6fa:	464d      	mov	r5, r9
  30e6fc:	4644      	mov	r4, r8
  30e6fe:	b4f0      	push	{r4, r5, r6, r7}
  30e700:	b0cf      	sub	sp, #316
  30e702:	1c05      	adds	r5, r0, #0
  30e704:	1c0f      	adds	r7, r1, #0
  30e706:	1c16      	adds	r6, r2, #0
  30e708:	f773 fe7e 	bl	282408 <_ZN11Application11GetInstanceEv>
  30e70c:	4ba7      	ldr	r3, [pc, #668]	(30e9ac <_ZN9Character11moveCoveredEff+0x2b8>)
  30e70e:	4ca8      	ldr	r4, [pc, #672]	(30e9b0 <_ZN9Character11moveCoveredEff+0x2bc>)
  30e710:	58c3      	ldr	r3, [r0, r3]
  30e712:	447c      	add	r4, pc
  30e714:	6a18      	ldr	r0, [r3, #32]
  30e716:	6803      	ldr	r3, [r0, #0]
  30e718:	691b      	ldr	r3, [r3, #16]
  30e71a:	4798      	blx	r3
  30e71c:	4ba5      	ldr	r3, [pc, #660]	(30e9b4 <_ZN9Character11moveCoveredEff+0x2c0>)
  30e71e:	58eb      	ldr	r3, [r5, r3]
  30e720:	332d      	adds	r3, #45
  30e722:	33ff      	adds	r3, #255
  30e724:	4298      	cmp	r0, r3
  30e726:	d206      	bcs.n	30e736 <_ZN9Character11moveCoveredEff+0x42>
  30e728:	b04f      	add	sp, #316
  30e72a:	bc3c      	pop	{r2, r3, r4, r5}
  30e72c:	4690      	mov	r8, r2
  30e72e:	4699      	mov	r9, r3
  30e730:	46a2      	mov	sl, r4
  30e732:	46ab      	mov	fp, r5
  30e734:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30e736:	212c      	movs	r1, #44
  30e738:	1949      	adds	r1, r1, r5
  30e73a:	4688      	mov	r8, r1
  30e73c:	1c08      	adds	r0, r1, #0
  30e73e:	2179      	movs	r1, #121
  30e740:	f026 ff6a 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30e744:	2800      	cmp	r0, #0
  30e746:	d1ef      	bne.n	30e728 <_ZN9Character11moveCoveredEff+0x34>
  30e748:	1c31      	adds	r1, r6, #0
  30e74a:	1c28      	adds	r0, r5, #0
  30e74c:	f7fe f904 	bl	30c958 <_ZN9Character14calculateScaleEf>
  30e750:	2101      	movs	r1, #1
  30e752:	4682      	mov	sl, r0
  30e754:	4640      	mov	r0, r8
  30e756:	f026 ff5f 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30e75a:	2800      	cmp	r0, #0
  30e75c:	d01a      	beq.n	30e794 <_ZN9Character11moveCoveredEff+0xa0>
  30e75e:	4b96      	ldr	r3, [pc, #600]	(30e9b8 <_ZN9Character11moveCoveredEff+0x2c4>)
  30e760:	2154      	movs	r1, #84
  30e762:	5ceb      	ldrb	r3, [r5, r3]
  30e764:	2b00      	cmp	r3, #0
  30e766:	d100      	bne.n	30e76a <_ZN9Character11moveCoveredEff+0x76>
  30e768:	e109      	b.n	30e97e <_ZN9Character11moveCoveredEff+0x28a>
  30e76a:	4b94      	ldr	r3, [pc, #592]	(30e9bc <_ZN9Character11moveCoveredEff+0x2c8>)
  30e76c:	2201      	movs	r2, #1
  30e76e:	54ea      	strb	r2, [r5, r3]
  30e770:	22fe      	movs	r2, #254
  30e772:	0592      	lsls	r2, r2, #22
  30e774:	4692      	mov	sl, r2
  30e776:	2001      	movs	r0, #1
  30e778:	682a      	ldr	r2, [r5, #0]
  30e77a:	9000      	str	r0, [sp, #0]
  30e77c:	207d      	movs	r0, #125
  30e77e:	9001      	str	r0, [sp, #4]
  30e780:	23c4      	movs	r3, #196
  30e782:	2000      	movs	r0, #0
  30e784:	9002      	str	r0, [sp, #8]
  30e786:	005b      	lsls	r3, r3, #1
  30e788:	58d4      	ldr	r4, [r2, r3]
  30e78a:	1c28      	adds	r0, r5, #0
  30e78c:	4652      	mov	r2, sl
  30e78e:	2301      	movs	r3, #1
  30e790:	47a0      	blx	r4
  30e792:	e7c9      	b.n	30e728 <_ZN9Character11moveCoveredEff+0x34>
  30e794:	21fe      	movs	r1, #254
  30e796:	1c30      	adds	r0, r6, #0
  30e798:	0589      	lsls	r1, r1, #22
  30e79a:	f770 e8f0 	blx	27e97c <_stack+0x1fe97c>
  30e79e:	2800      	cmp	r0, #0
  30e7a0:	d100      	bne.n	30e7a4 <_ZN9Character11moveCoveredEff+0xb0>
  30e7a2:	e0d9      	b.n	30e958 <_ZN9Character11moveCoveredEff+0x264>
  30e7a4:	466b      	mov	r3, sp
  30e7a6:	22fe      	movs	r2, #254
  30e7a8:	2100      	movs	r1, #0
  30e7aa:	3338      	adds	r3, #56
  30e7ac:	0592      	lsls	r2, r2, #22
  30e7ae:	6059      	str	r1, [r3, #4]
  30e7b0:	6099      	str	r1, [r3, #8]
  30e7b2:	60da      	str	r2, [r3, #12]
  30e7b4:	9307      	str	r3, [sp, #28]
  30e7b6:	2396      	movs	r3, #150
  30e7b8:	005b      	lsls	r3, r3, #1
  30e7ba:	446b      	add	r3, sp
  30e7bc:	4689      	mov	r9, r1
  30e7be:	6059      	str	r1, [r3, #4]
  30e7c0:	6099      	str	r1, [r3, #8]
  30e7c2:	910e      	str	r1, [sp, #56]
  30e7c4:	914b      	str	r1, [sp, #300]
  30e7c6:	1c38      	adds	r0, r7, #0
  30e7c8:	497d      	ldr	r1, [pc, #500]	(30e9c0 <_ZN9Character11moveCoveredEff+0x2cc>)
  30e7ca:	469b      	mov	fp, r3
  30e7cc:	f770 e86a 	blx	27e8a4 <_stack+0x1fe8a4>
  30e7d0:	2280      	movs	r2, #128
  30e7d2:	0612      	lsls	r2, r2, #24
  30e7d4:	1881      	adds	r1, r0, r2
  30e7d6:	464b      	mov	r3, r9
  30e7d8:	aa48      	add	r2, sp, #288
  30e7da:	6053      	str	r3, [r2, #4]
  30e7dc:	9348      	str	r3, [sp, #288]
  30e7de:	23fe      	movs	r3, #254
  30e7e0:	059b      	lsls	r3, r3, #22
  30e7e2:	6093      	str	r3, [r2, #8]
  30e7e4:	9807      	ldr	r0, [sp, #28]
  30e7e6:	f796 fc4d 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  30e7ea:	4669      	mov	r1, sp
  30e7ec:	3115      	adds	r1, #21
  30e7ee:	2383      	movs	r3, #131
  30e7f0:	31ff      	adds	r1, #255
  30e7f2:	00db      	lsls	r3, r3, #3
  30e7f4:	18ea      	adds	r2, r5, r3
  30e7f6:	1c08      	adds	r0, r1, #0
  30e7f8:	9108      	str	r1, [sp, #32]
  30e7fa:	9907      	ldr	r1, [sp, #28]
  30e7fc:	f77f fea2 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  30e800:	9b45      	ldr	r3, [sp, #276]
  30e802:	9908      	ldr	r1, [sp, #32]
  30e804:	465a      	mov	r2, fp
  30e806:	934b      	str	r3, [sp, #300]
  30e808:	684b      	ldr	r3, [r1, #4]
  30e80a:	4658      	mov	r0, fp
  30e80c:	6053      	str	r3, [r2, #4]
  30e80e:	464b      	mov	r3, r9
  30e810:	6093      	str	r3, [r2, #8]
  30e812:	f781 fb31 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  30e816:	2380      	movs	r3, #128
  30e818:	00db      	lsls	r3, r3, #3
  30e81a:	58eb      	ldr	r3, [r5, r3]
  30e81c:	994b      	ldr	r1, [sp, #300]
  30e81e:	9308      	str	r3, [sp, #32]
  30e820:	4b68      	ldr	r3, [pc, #416]	(30e9c4 <_ZN9Character11moveCoveredEff+0x2d0>)
  30e822:	9808      	ldr	r0, [sp, #32]
  30e824:	58eb      	ldr	r3, [r5, r3]
  30e826:	930a      	str	r3, [sp, #40]
  30e828:	2381      	movs	r3, #129
  30e82a:	00db      	lsls	r3, r3, #3
  30e82c:	58eb      	ldr	r3, [r5, r3]
  30e82e:	930b      	str	r3, [sp, #44]
  30e830:	f770 ecac 	blx	27f18c <_stack+0x1ff18c>
  30e834:	465a      	mov	r2, fp
  30e836:	6851      	ldr	r1, [r2, #4]
  30e838:	9009      	str	r0, [sp, #36]
  30e83a:	980a      	ldr	r0, [sp, #40]
  30e83c:	f770 eca6 	blx	27f18c <_stack+0x1ff18c>
  30e840:	1c01      	adds	r1, r0, #0
  30e842:	9809      	ldr	r0, [sp, #36]
  30e844:	f770 ebca 	blx	27efdc <_stack+0x1fefdc>
  30e848:	465b      	mov	r3, fp
  30e84a:	6899      	ldr	r1, [r3, #8]
  30e84c:	9009      	str	r0, [sp, #36]
  30e84e:	980b      	ldr	r0, [sp, #44]
  30e850:	f770 ec9c 	blx	27f18c <_stack+0x1ff18c>
  30e854:	1c01      	adds	r1, r0, #0
  30e856:	9809      	ldr	r0, [sp, #36]
  30e858:	f770 ebc0 	blx	27efdc <_stack+0x1fefdc>
  30e85c:	495a      	ldr	r1, [pc, #360]	(30e9c8 <_ZN9Character11moveCoveredEff+0x2d4>)
  30e85e:	4683      	mov	fp, r0
  30e860:	f76f efea 	blx	27e838 <_stack+0x1fe838>
  30e864:	2800      	cmp	r0, #0
  30e866:	d100      	bne.n	30e86a <_ZN9Character11moveCoveredEff+0x176>
  30e868:	e08b      	b.n	30e982 <_ZN9Character11moveCoveredEff+0x28e>
  30e86a:	23fe      	movs	r3, #254
  30e86c:	aa42      	add	r2, sp, #264
  30e86e:	059b      	lsls	r3, r3, #22
  30e870:	4649      	mov	r1, r9
  30e872:	6051      	str	r1, [r2, #4]
  30e874:	6093      	str	r3, [r2, #8]
  30e876:	9142      	str	r1, [sp, #264]
  30e878:	9807      	ldr	r0, [sp, #28]
  30e87a:	1c39      	adds	r1, r7, #0
  30e87c:	f796 fc02 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  30e880:	9007      	str	r0, [sp, #28]
  30e882:	f042 faf3 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  30e886:	f042 f82f 	bl	3508e8 <_ZNK13CameraManager9getLookAtEv>
  30e88a:	1c06      	adds	r6, r0, #0
  30e88c:	f042 faee 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  30e890:	f041 ffbc 	bl	35080c <_ZNK13CameraManager11getPositionEv>
  30e894:	1c07      	adds	r7, r0, #0
  30e896:	6879      	ldr	r1, [r7, #4]
  30e898:	6870      	ldr	r0, [r6, #4]
  30e89a:	f770 e804 	blx	27e8a4 <_stack+0x1fe8a4>
  30e89e:	68b9      	ldr	r1, [r7, #8]
  30e8a0:	4681      	mov	r9, r0
  30e8a2:	68b0      	ldr	r0, [r6, #8]
  30e8a4:	f76f effe 	blx	27e8a4 <_stack+0x1fe8a4>
  30e8a8:	a93f      	add	r1, sp, #252
  30e8aa:	468a      	mov	sl, r1
  30e8ac:	4683      	mov	fp, r0
  30e8ae:	6839      	ldr	r1, [r7, #0]
  30e8b0:	6830      	ldr	r0, [r6, #0]
  30e8b2:	f76f eff8 	blx	27e8a4 <_stack+0x1fe8a4>
  30e8b6:	4652      	mov	r2, sl
  30e8b8:	464b      	mov	r3, r9
  30e8ba:	4659      	mov	r1, fp
  30e8bc:	6053      	str	r3, [r2, #4]
  30e8be:	6091      	str	r1, [r2, #8]
  30e8c0:	903f      	str	r0, [sp, #252]
  30e8c2:	4650      	mov	r0, sl
  30e8c4:	f781 fad8 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  30e8c8:	ae3c      	add	r6, sp, #240
  30e8ca:	1c02      	adds	r2, r0, #0
  30e8cc:	9907      	ldr	r1, [sp, #28]
  30e8ce:	1c30      	adds	r0, r6, #0
  30e8d0:	f77f fe38 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  30e8d4:	6872      	ldr	r2, [r6, #4]
  30e8d6:	1c28      	adds	r0, r5, #0
  30e8d8:	9f3c      	ldr	r7, [sp, #240]
  30e8da:	4692      	mov	sl, r2
  30e8dc:	68b6      	ldr	r6, [r6, #8]
  30e8de:	f7fd fdc7 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  30e8e2:	2800      	cmp	r0, #0
  30e8e4:	d02b      	beq.n	30e93e <_ZN9Character11moveCoveredEff+0x24a>
  30e8e6:	9b08      	ldr	r3, [sp, #32]
  30e8e8:	2180      	movs	r1, #128
  30e8ea:	0609      	lsls	r1, r1, #24
  30e8ec:	1858      	adds	r0, r3, r1
  30e8ee:	1c39      	adds	r1, r7, #0
  30e8f0:	f770 ec4c 	blx	27f18c <_stack+0x1ff18c>
  30e8f4:	9a0a      	ldr	r2, [sp, #40]
  30e8f6:	2380      	movs	r3, #128
  30e8f8:	061b      	lsls	r3, r3, #24
  30e8fa:	1c07      	adds	r7, r0, #0
  30e8fc:	4651      	mov	r1, sl
  30e8fe:	18d0      	adds	r0, r2, r3
  30e900:	f770 ec44 	blx	27f18c <_stack+0x1ff18c>
  30e904:	1c01      	adds	r1, r0, #0
  30e906:	1c38      	adds	r0, r7, #0
  30e908:	f770 eb68 	blx	27efdc <_stack+0x1fefdc>
  30e90c:	990b      	ldr	r1, [sp, #44]
  30e90e:	2280      	movs	r2, #128
  30e910:	0612      	lsls	r2, r2, #24
  30e912:	1c07      	adds	r7, r0, #0
  30e914:	1888      	adds	r0, r1, r2
  30e916:	1c31      	adds	r1, r6, #0
  30e918:	f770 ec38 	blx	27f18c <_stack+0x1ff18c>
  30e91c:	1c01      	adds	r1, r0, #0
  30e91e:	1c38      	adds	r0, r7, #0
  30e920:	f770 eb5c 	blx	27efdc <_stack+0x1fefdc>
  30e924:	4929      	ldr	r1, [pc, #164]	(30e9cc <_ZN9Character11moveCoveredEff+0x2d8>)
  30e926:	f76f ef88 	blx	27e838 <_stack+0x1fe838>
  30e92a:	2800      	cmp	r0, #0
  30e92c:	d007      	beq.n	30e93e <_ZN9Character11moveCoveredEff+0x24a>
  30e92e:	4b28      	ldr	r3, [pc, #160]	(30e9d0 <_ZN9Character11moveCoveredEff+0x2dc>)
  30e930:	5ceb      	ldrb	r3, [r5, r3]
  30e932:	2b00      	cmp	r3, #0
  30e934:	d103      	bne.n	30e93e <_ZN9Character11moveCoveredEff+0x24a>
  30e936:	4b27      	ldr	r3, [pc, #156]	(30e9d4 <_ZN9Character11moveCoveredEff+0x2e0>)
  30e938:	5ceb      	ldrb	r3, [r5, r3]
  30e93a:	2b00      	cmp	r3, #0
  30e93c:	d050      	beq.n	30e9e0 <_ZN9Character11moveCoveredEff+0x2ec>
  30e93e:	4b1e      	ldr	r3, [pc, #120]	(30e9b8 <_ZN9Character11moveCoveredEff+0x2c4>)
  30e940:	2154      	movs	r1, #84
  30e942:	5ceb      	ldrb	r3, [r5, r3]
  30e944:	2b00      	cmp	r3, #0
  30e946:	d100      	bne.n	30e94a <_ZN9Character11moveCoveredEff+0x256>
  30e948:	2156      	movs	r1, #86
  30e94a:	4b23      	ldr	r3, [pc, #140]	(30e9d8 <_ZN9Character11moveCoveredEff+0x2e4>)
  30e94c:	2201      	movs	r2, #1
  30e94e:	54ea      	strb	r2, [r5, r3]
  30e950:	23fe      	movs	r3, #254
  30e952:	059b      	lsls	r3, r3, #22
  30e954:	469a      	mov	sl, r3
  30e956:	e70e      	b.n	30e776 <_ZN9Character11moveCoveredEff+0x82>
  30e958:	1c30      	adds	r0, r6, #0
  30e95a:	2100      	movs	r1, #0
  30e95c:	f76f ef6c 	blx	27e838 <_stack+0x1fe838>
  30e960:	2800      	cmp	r0, #0
  30e962:	d0ec      	beq.n	30e93e <_ZN9Character11moveCoveredEff+0x24a>
  30e964:	1c28      	adds	r0, r5, #0
  30e966:	f7fd fd83 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  30e96a:	2800      	cmp	r0, #0
  30e96c:	d119      	bne.n	30e9a2 <_ZN9Character11moveCoveredEff+0x2ae>
  30e96e:	4b12      	ldr	r3, [pc, #72]	(30e9b8 <_ZN9Character11moveCoveredEff+0x2c4>)
  30e970:	21a6      	movs	r1, #166
  30e972:	5ceb      	ldrb	r3, [r5, r3]
  30e974:	2b00      	cmp	r3, #0
  30e976:	d000      	beq.n	30e97a <_ZN9Character11moveCoveredEff+0x286>
  30e978:	e6fd      	b.n	30e776 <_ZN9Character11moveCoveredEff+0x82>
  30e97a:	21a8      	movs	r1, #168
  30e97c:	e6fb      	b.n	30e776 <_ZN9Character11moveCoveredEff+0x82>
  30e97e:	2156      	movs	r1, #86
  30e980:	e6f3      	b.n	30e76a <_ZN9Character11moveCoveredEff+0x76>
  30e982:	4658      	mov	r0, fp
  30e984:	4915      	ldr	r1, [pc, #84]	(30e9dc <_ZN9Character11moveCoveredEff+0x2e8>)
  30e986:	f770 e92c 	blx	27ebe0 <_stack+0x1febe0>
  30e98a:	2800      	cmp	r0, #0
  30e98c:	d0e4      	beq.n	30e958 <_ZN9Character11moveCoveredEff+0x264>
  30e98e:	1c28      	adds	r0, r5, #0
  30e990:	f7fd fd6e 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  30e994:	2800      	cmp	r0, #0
  30e996:	d0d2      	beq.n	30e93e <_ZN9Character11moveCoveredEff+0x24a>
  30e998:	1f28      	subs	r0, r5, #4
  30e99a:	6803      	ldr	r3, [r0, #0]
  30e99c:	6fdb      	ldr	r3, [r3, #124]
  30e99e:	4798      	blx	r3
  30e9a0:	e7cd      	b.n	30e93e <_ZN9Character11moveCoveredEff+0x24a>
  30e9a2:	1c28      	adds	r0, r5, #0
  30e9a4:	1c39      	adds	r1, r7, #0
  30e9a6:	f7ff fdfb 	bl	30e5a0 <_ZN9Character28updateCoverMovementDirectionEf>
  30e9aa:	e7e0      	b.n	30e96e <_ZN9Character11moveCoveredEff+0x27a>
  30e9ac:	000179bc 	.word	0x000179bc
  30e9b0:	00365472 	.word	0x00365472
  30e9b4:	0000068c 	.word	0x0000068c
  30e9b8:	000003d6 	.word	0x000003d6
  30e9bc:	000003d5 	.word	0x000003d5
  30e9c0:	40490fdb 	.word	0x40490fdb
  30e9c4:	00000404 	.word	0x00000404
  30e9c8:	3f708fb2 	.word	0x3f708fb2
  30e9cc:	3f34fdf4 	.word	0x3f34fdf4
  30e9d0:	00000455 	.word	0x00000455
  30e9d4:	00000456 	.word	0x00000456
  30e9d8:	000003d7 	.word	0x000003d7
  30e9dc:	bf708fb3 	.word	0xbf708fb3
  30e9e0:	4640      	mov	r0, r8
  30e9e2:	2179      	movs	r1, #121
  30e9e4:	f026 fe18 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30e9e8:	2800      	cmp	r0, #0
  30e9ea:	d1a8      	bne.n	30e93e <_ZN9Character11moveCoveredEff+0x24a>
  30e9ec:	4fe6      	ldr	r7, [pc, #920]	(30ed88 <_ZN9Character11moveCoveredEff+0x694>)
  30e9ee:	59eb      	ldr	r3, [r5, r7]
  30e9f0:	6859      	ldr	r1, [r3, #4]
  30e9f2:	9108      	str	r1, [sp, #32]
  30e9f4:	2901      	cmp	r1, #1
  30e9f6:	d1a2      	bne.n	30e93e <_ZN9Character11moveCoveredEff+0x24a>
  30e9f8:	68da      	ldr	r2, [r3, #12]
  30e9fa:	2390      	movs	r3, #144
  30e9fc:	ae39      	add	r6, sp, #228
  30e9fe:	58d3      	ldr	r3, [r2, r3]
  30ea00:	1c30      	adds	r0, r6, #0
  30ea02:	1c29      	adds	r1, r5, #0
  30ea04:	9307      	str	r3, [sp, #28]
  30ea06:	689a      	ldr	r2, [r3, #8]
  30ea08:	682b      	ldr	r3, [r5, #0]
  30ea0a:	4690      	mov	r8, r2
  30ea0c:	6ddb      	ldr	r3, [r3, #92]
  30ea0e:	4798      	blx	r3
  30ea10:	68b1      	ldr	r1, [r6, #8]
  30ea12:	4640      	mov	r0, r8
  30ea14:	f76f ef46 	blx	27e8a4 <_stack+0x1fe8a4>
  30ea18:	49dc      	ldr	r1, [pc, #880]	(30ed8c <_ZN9Character11moveCoveredEff+0x698>)
  30ea1a:	f770 e9d8 	blx	27edcc <_stack+0x1fedcc>
  30ea1e:	2800      	cmp	r0, #0
  30ea20:	d08d      	beq.n	30e93e <_ZN9Character11moveCoveredEff+0x24a>
  30ea22:	9b07      	ldr	r3, [sp, #28]
  30ea24:	ae36      	add	r6, sp, #216
  30ea26:	1c30      	adds	r0, r6, #0
  30ea28:	689b      	ldr	r3, [r3, #8]
  30ea2a:	1c29      	adds	r1, r5, #0
  30ea2c:	4698      	mov	r8, r3
  30ea2e:	682b      	ldr	r3, [r5, #0]
  30ea30:	6ddb      	ldr	r3, [r3, #92]
  30ea32:	4798      	blx	r3
  30ea34:	68b1      	ldr	r1, [r6, #8]
  30ea36:	4640      	mov	r0, r8
  30ea38:	f76f ef34 	blx	27e8a4 <_stack+0x1fe8a4>
  30ea3c:	49d4      	ldr	r1, [pc, #848]	(30ed90 <_ZN9Character11moveCoveredEff+0x69c>)
  30ea3e:	f76f ef9e 	blx	27e97c <_stack+0x1fe97c>
  30ea42:	2800      	cmp	r0, #0
  30ea44:	d100      	bne.n	30ea48 <_ZN9Character11moveCoveredEff+0x354>
  30ea46:	e77a      	b.n	30e93e <_ZN9Character11moveCoveredEff+0x24a>
  30ea48:	59eb      	ldr	r3, [r5, r7]
  30ea4a:	2680      	movs	r6, #128
  30ea4c:	00f6      	lsls	r6, r6, #3
  30ea4e:	6d59      	ldr	r1, [r3, #84]
  30ea50:	6d1a      	ldr	r2, [r3, #80]
  30ea52:	4689      	mov	r9, r1
  30ea54:	6c59      	ldr	r1, [r3, #68]
  30ea56:	4690      	mov	r8, r2
  30ea58:	4640      	mov	r0, r8
  30ea5a:	910b      	str	r1, [sp, #44]
  30ea5c:	6c1a      	ldr	r2, [r3, #64]
  30ea5e:	6bd9      	ldr	r1, [r3, #60]
  30ea60:	4693      	mov	fp, r2
  30ea62:	4acc      	ldr	r2, [pc, #816]	(30ed94 <_ZN9Character11moveCoveredEff+0x6a0>)
  30ea64:	910a      	str	r1, [sp, #40]
  30ea66:	6b99      	ldr	r1, [r3, #56]
  30ea68:	4692      	mov	sl, r2
  30ea6a:	58aa      	ldr	r2, [r5, r2]
  30ea6c:	9206      	str	r2, [sp, #24]
  30ea6e:	68df      	ldr	r7, [r3, #12]
  30ea70:	f770 eb8c 	blx	27f18c <_stack+0x1ff18c>
  30ea74:	4649      	mov	r1, r9
  30ea76:	900d      	str	r0, [sp, #52]
  30ea78:	4658      	mov	r0, fp
  30ea7a:	f770 eb88 	blx	27f18c <_stack+0x1ff18c>
  30ea7e:	1c01      	adds	r1, r0, #0
  30ea80:	980d      	ldr	r0, [sp, #52]
  30ea82:	f770 eaac 	blx	27efdc <_stack+0x1fefdc>
  30ea86:	990a      	ldr	r1, [sp, #40]
  30ea88:	4683      	mov	fp, r0
  30ea8a:	4640      	mov	r0, r8
  30ea8c:	f770 eb7e 	blx	27f18c <_stack+0x1ff18c>
  30ea90:	4649      	mov	r1, r9
  30ea92:	4680      	mov	r8, r0
  30ea94:	980b      	ldr	r0, [sp, #44]
  30ea96:	f770 eb7a 	blx	27f18c <_stack+0x1ff18c>
  30ea9a:	1c01      	adds	r1, r0, #0
  30ea9c:	4640      	mov	r0, r8
  30ea9e:	f770 ea9e 	blx	27efdc <_stack+0x1fefdc>
  30eaa2:	68f9      	ldr	r1, [r7, #12]
  30eaa4:	4680      	mov	r8, r0
  30eaa6:	4658      	mov	r0, fp
  30eaa8:	f770 eb70 	blx	27f18c <_stack+0x1ff18c>
  30eaac:	6979      	ldr	r1, [r7, #20]
  30eaae:	4681      	mov	r9, r0
  30eab0:	4640      	mov	r0, r8
  30eab2:	f770 eb6c 	blx	27f18c <_stack+0x1ff18c>
  30eab6:	1c01      	adds	r1, r0, #0
  30eab8:	4648      	mov	r0, r9
  30eaba:	f770 ea90 	blx	27efdc <_stack+0x1fefdc>
  30eabe:	1c01      	adds	r1, r0, #0
  30eac0:	59a8      	ldr	r0, [r5, r6]
  30eac2:	f770 eb64 	blx	27f18c <_stack+0x1ff18c>
  30eac6:	900a      	str	r0, [sp, #40]
  30eac8:	6939      	ldr	r1, [r7, #16]
  30eaca:	4658      	mov	r0, fp
  30eacc:	f770 eb5e 	blx	27f18c <_stack+0x1ff18c>
  30ead0:	69b9      	ldr	r1, [r7, #24]
  30ead2:	4681      	mov	r9, r0
  30ead4:	4640      	mov	r0, r8
  30ead6:	f770 eb5a 	blx	27f18c <_stack+0x1ff18c>
  30eada:	1c01      	adds	r1, r0, #0
  30eadc:	4648      	mov	r0, r9
  30eade:	f770 ea7e 	blx	27efdc <_stack+0x1fefdc>
  30eae2:	1c01      	adds	r1, r0, #0
  30eae4:	9806      	ldr	r0, [sp, #24]
  30eae6:	f770 eb52 	blx	27f18c <_stack+0x1ff18c>
  30eaea:	1c01      	adds	r1, r0, #0
  30eaec:	980a      	ldr	r0, [sp, #40]
  30eaee:	f770 ea76 	blx	27efdc <_stack+0x1fefdc>
  30eaf2:	49a9      	ldr	r1, [pc, #676]	(30ed98 <_ZN9Character11moveCoveredEff+0x6a4>)
  30eaf4:	4001      	ands	r1, r0
  30eaf6:	1c08      	adds	r0, r1, #0
  30eaf8:	f770 ea70 	blx	27efdc <_stack+0x1fefdc>
  30eafc:	49a7      	ldr	r1, [pc, #668]	(30ed9c <_ZN9Character11moveCoveredEff+0x6a8>)
  30eafe:	900c      	str	r0, [sp, #48]
  30eb00:	f76f ee9a 	blx	27e838 <_stack+0x1fe838>
  30eb04:	2800      	cmp	r0, #0
  30eb06:	d100      	bne.n	30eb0a <_ZN9Character11moveCoveredEff+0x416>
  30eb08:	e719      	b.n	30e93e <_ZN9Character11moveCoveredEff+0x24a>
  30eb0a:	2700      	movs	r7, #0
  30eb0c:	ab33      	add	r3, sp, #204
  30eb0e:	605f      	str	r7, [r3, #4]
  30eb10:	469b      	mov	fp, r3
  30eb12:	609f      	str	r7, [r3, #8]
  30eb14:	4ba2      	ldr	r3, [pc, #648]	(30eda0 <_ZN9Character11moveCoveredEff+0x6ac>)
  30eb16:	9733      	str	r7, [sp, #204]
  30eb18:	58e3      	ldr	r3, [r4, r3]
  30eb1a:	ac30      	add	r4, sp, #192
  30eb1c:	1c20      	adds	r0, r4, #0
  30eb1e:	4699      	mov	r9, r3
  30eb20:	681b      	ldr	r3, [r3, #0]
  30eb22:	1d19      	adds	r1, r3, #4
  30eb24:	9109      	str	r1, [sp, #36]
  30eb26:	685b      	ldr	r3, [r3, #4]
  30eb28:	6ddb      	ldr	r3, [r3, #92]
  30eb2a:	4798      	blx	r3
  30eb2c:	6860      	ldr	r0, [r4, #4]
  30eb2e:	1c39      	adds	r1, r7, #0
  30eb30:	f770 ea54 	blx	27efdc <_stack+0x1fefdc>
  30eb34:	499b      	ldr	r1, [pc, #620]	(30eda4 <_ZN9Character11moveCoveredEff+0x6b0>)
  30eb36:	4680      	mov	r8, r0
  30eb38:	68a0      	ldr	r0, [r4, #8]
  30eb3a:	f770 ea50 	blx	27efdc <_stack+0x1fefdc>
  30eb3e:	466a      	mov	r2, sp
  30eb40:	1c04      	adds	r4, r0, #0
  30eb42:	32b4      	adds	r2, #180
  30eb44:	1c39      	adds	r1, r7, #0
  30eb46:	9830      	ldr	r0, [sp, #192]
  30eb48:	920a      	str	r2, [sp, #40]
  30eb4a:	f770 ea48 	blx	27efdc <_stack+0x1fefdc>
  30eb4e:	9b0a      	ldr	r3, [sp, #40]
  30eb50:	4641      	mov	r1, r8
  30eb52:	4652      	mov	r2, sl
  30eb54:	6059      	str	r1, [r3, #4]
  30eb56:	902d      	str	r0, [sp, #180]
  30eb58:	58a8      	ldr	r0, [r5, r2]
  30eb5a:	609c      	str	r4, [r3, #8]
  30eb5c:	2380      	movs	r3, #128
  30eb5e:	061b      	lsls	r3, r3, #24
  30eb60:	18c0      	adds	r0, r0, r3
  30eb62:	4991      	ldr	r1, [pc, #580]	(30eda8 <_ZN9Character11moveCoveredEff+0x6b4>)
  30eb64:	f770 eb12 	blx	27f18c <_stack+0x1ff18c>
  30eb68:	2181      	movs	r1, #129
  30eb6a:	00ca      	lsls	r2, r1, #3
  30eb6c:	1c04      	adds	r4, r0, #0
  30eb6e:	58a8      	ldr	r0, [r5, r2]
  30eb70:	2380      	movs	r3, #128
  30eb72:	061b      	lsls	r3, r3, #24
  30eb74:	18c0      	adds	r0, r0, r3
  30eb76:	498c      	ldr	r1, [pc, #560]	(30eda8 <_ZN9Character11moveCoveredEff+0x6b4>)
  30eb78:	4690      	mov	r8, r2
  30eb7a:	f770 eb08 	blx	27f18c <_stack+0x1ff18c>
  30eb7e:	900d      	str	r0, [sp, #52]
  30eb80:	59a8      	ldr	r0, [r5, r6]
  30eb82:	4669      	mov	r1, sp
  30eb84:	2280      	movs	r2, #128
  30eb86:	0612      	lsls	r2, r2, #24
  30eb88:	31a8      	adds	r1, #168
  30eb8a:	910b      	str	r1, [sp, #44]
  30eb8c:	1880      	adds	r0, r0, r2
  30eb8e:	4986      	ldr	r1, [pc, #536]	(30eda8 <_ZN9Character11moveCoveredEff+0x6b4>)
  30eb90:	f770 eafc 	blx	27f18c <_stack+0x1ff18c>
  30eb94:	9b0b      	ldr	r3, [sp, #44]
  30eb96:	902a      	str	r0, [sp, #168]
  30eb98:	605c      	str	r4, [r3, #4]
  30eb9a:	990d      	ldr	r1, [sp, #52]
  30eb9c:	2400      	movs	r4, #0
  30eb9e:	6099      	str	r1, [r3, #8]
  30eba0:	9a08      	ldr	r2, [sp, #32]
  30eba2:	465b      	mov	r3, fp
  30eba4:	9302      	str	r3, [sp, #8]
  30eba6:	9200      	str	r2, [sp, #0]
  30eba8:	9809      	ldr	r0, [sp, #36]
  30ebaa:	990a      	ldr	r1, [sp, #40]
  30ebac:	9a0b      	ldr	r2, [sp, #44]
  30ebae:	2300      	movs	r3, #0
  30ebb0:	9401      	str	r4, [sp, #4]
  30ebb2:	9403      	str	r4, [sp, #12]
  30ebb4:	9404      	str	r4, [sp, #16]
  30ebb6:	9405      	str	r4, [sp, #20]
  30ebb8:	f791 f81c 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  30ebbc:	2800      	cmp	r0, #0
  30ebbe:	d151      	bne.n	30ec64 <_ZN9Character11moveCoveredEff+0x570>
  30ebc0:	4649      	mov	r1, r9
  30ebc2:	680b      	ldr	r3, [r1, #0]
  30ebc4:	ac27      	add	r4, sp, #156
  30ebc6:	1c20      	adds	r0, r4, #0
  30ebc8:	1d19      	adds	r1, r3, #4
  30ebca:	685b      	ldr	r3, [r3, #4]
  30ebcc:	6ddb      	ldr	r3, [r3, #92]
  30ebce:	4798      	blx	r3
  30ebd0:	1c39      	adds	r1, r7, #0
  30ebd2:	9827      	ldr	r0, [sp, #156]
  30ebd4:	f770 ea02 	blx	27efdc <_stack+0x1fefdc>
  30ebd8:	9933      	ldr	r1, [sp, #204]
  30ebda:	f76f ee64 	blx	27e8a4 <_stack+0x1fe8a4>
  30ebde:	1c39      	adds	r1, r7, #0
  30ebe0:	4681      	mov	r9, r0
  30ebe2:	6860      	ldr	r0, [r4, #4]
  30ebe4:	f770 e9fa 	blx	27efdc <_stack+0x1fefdc>
  30ebe8:	465a      	mov	r2, fp
  30ebea:	6851      	ldr	r1, [r2, #4]
  30ebec:	f76f ee5a 	blx	27e8a4 <_stack+0x1fe8a4>
  30ebf0:	496c      	ldr	r1, [pc, #432]	(30eda4 <_ZN9Character11moveCoveredEff+0x6b0>)
  30ebf2:	1c07      	adds	r7, r0, #0
  30ebf4:	68a0      	ldr	r0, [r4, #8]
  30ebf6:	f770 e9f2 	blx	27efdc <_stack+0x1fefdc>
  30ebfa:	465b      	mov	r3, fp
  30ebfc:	6899      	ldr	r1, [r3, #8]
  30ebfe:	f76f ee52 	blx	27e8a4 <_stack+0x1fe8a4>
  30ec02:	4649      	mov	r1, r9
  30ec04:	1c04      	adds	r4, r0, #0
  30ec06:	4648      	mov	r0, r9
  30ec08:	f770 eac0 	blx	27f18c <_stack+0x1ff18c>
  30ec0c:	1c39      	adds	r1, r7, #0
  30ec0e:	4681      	mov	r9, r0
  30ec10:	1c38      	adds	r0, r7, #0
  30ec12:	f770 eabc 	blx	27f18c <_stack+0x1ff18c>
  30ec16:	1c01      	adds	r1, r0, #0
  30ec18:	4648      	mov	r0, r9
  30ec1a:	f770 e9e0 	blx	27efdc <_stack+0x1fefdc>
  30ec1e:	1c21      	adds	r1, r4, #0
  30ec20:	1c07      	adds	r7, r0, #0
  30ec22:	1c20      	adds	r0, r4, #0
  30ec24:	f770 eab2 	blx	27f18c <_stack+0x1ff18c>
  30ec28:	1c01      	adds	r1, r0, #0
  30ec2a:	1c38      	adds	r0, r7, #0
  30ec2c:	f770 e9d6 	blx	27efdc <_stack+0x1fefdc>
  30ec30:	495e      	ldr	r1, [pc, #376]	(30edac <_ZN9Character11moveCoveredEff+0x6b8>)
  30ec32:	f76f ee02 	blx	27e838 <_stack+0x1fe838>
  30ec36:	2800      	cmp	r0, #0
  30ec38:	d100      	bne.n	30ec3c <_ZN9Character11moveCoveredEff+0x548>
  30ec3a:	e575      	b.n	30e728 <_ZN9Character11moveCoveredEff+0x34>
  30ec3c:	682a      	ldr	r2, [r5, #0]
  30ec3e:	238e      	movs	r3, #142
  30ec40:	005b      	lsls	r3, r3, #1
  30ec42:	58d3      	ldr	r3, [r2, r3]
  30ec44:	1c28      	adds	r0, r5, #0
  30ec46:	4798      	blx	r3
  30ec48:	59ab      	ldr	r3, [r5, r6]
  30ec4a:	4651      	mov	r1, sl
  30ec4c:	aa24      	add	r2, sp, #144
  30ec4e:	9324      	str	r3, [sp, #144]
  30ec50:	586b      	ldr	r3, [r5, r1]
  30ec52:	4641      	mov	r1, r8
  30ec54:	1c28      	adds	r0, r5, #0
  30ec56:	6053      	str	r3, [r2, #4]
  30ec58:	586b      	ldr	r3, [r5, r1]
  30ec5a:	6093      	str	r3, [r2, #8]
  30ec5c:	9907      	ldr	r1, [sp, #28]
  30ec5e:	f7fe fc23 	bl	30d4a8 <_ZN9Character5climbEP13Box2DUserInfoN6glitch4core8vector3dIfEE>
  30ec62:	e561      	b.n	30e728 <_ZN9Character11moveCoveredEff+0x34>
  30ec64:	682a      	ldr	r2, [r5, #0]
  30ec66:	238e      	movs	r3, #142
  30ec68:	005b      	lsls	r3, r3, #1
  30ec6a:	58d3      	ldr	r3, [r2, r3]
  30ec6c:	1c28      	adds	r0, r5, #0
  30ec6e:	4798      	blx	r3
  30ec70:	9a07      	ldr	r2, [sp, #28]
  30ec72:	ab21      	add	r3, sp, #132
  30ec74:	469b      	mov	fp, r3
  30ec76:	6892      	ldr	r2, [r2, #8]
  30ec78:	682b      	ldr	r3, [r5, #0]
  30ec7a:	4658      	mov	r0, fp
  30ec7c:	920a      	str	r2, [sp, #40]
  30ec7e:	6ddb      	ldr	r3, [r3, #92]
  30ec80:	1c29      	adds	r1, r5, #0
  30ec82:	4798      	blx	r3
  30ec84:	465a      	mov	r2, fp
  30ec86:	6891      	ldr	r1, [r2, #8]
  30ec88:	980a      	ldr	r0, [sp, #40]
  30ec8a:	f76f ee0c 	blx	27e8a4 <_stack+0x1fe8a4>
  30ec8e:	4948      	ldr	r1, [pc, #288]	(30edb0 <_ZN9Character11moveCoveredEff+0x6bc>)
  30ec90:	f76f ee74 	blx	27e97c <_stack+0x1fe97c>
  30ec94:	2800      	cmp	r0, #0
  30ec96:	d005      	beq.n	30eca4 <_ZN9Character11moveCoveredEff+0x5b0>
  30ec98:	980c      	ldr	r0, [sp, #48]
  30ec9a:	4946      	ldr	r1, [pc, #280]	(30edb4 <_ZN9Character11moveCoveredEff+0x6c0>)
  30ec9c:	f770 e896 	blx	27edcc <_stack+0x1fedcc>
  30eca0:	2800      	cmp	r0, #0
  30eca2:	d110      	bne.n	30ecc6 <_ZN9Character11moveCoveredEff+0x5d2>
  30eca4:	2380      	movs	r3, #128
  30eca6:	00db      	lsls	r3, r3, #3
  30eca8:	58eb      	ldr	r3, [r5, r3]
  30ecaa:	aa12      	add	r2, sp, #72
  30ecac:	1c28      	adds	r0, r5, #0
  30ecae:	9312      	str	r3, [sp, #72]
  30ecb0:	4b38      	ldr	r3, [pc, #224]	(30ed94 <_ZN9Character11moveCoveredEff+0x6a0>)
  30ecb2:	58eb      	ldr	r3, [r5, r3]
  30ecb4:	6053      	str	r3, [r2, #4]
  30ecb6:	2381      	movs	r3, #129
  30ecb8:	00db      	lsls	r3, r3, #3
  30ecba:	58eb      	ldr	r3, [r5, r3]
  30ecbc:	6093      	str	r3, [r2, #8]
  30ecbe:	9907      	ldr	r1, [sp, #28]
  30ecc0:	f7fe fbf2 	bl	30d4a8 <_ZN9Character5climbEP13Box2DUserInfoN6glitch4core8vector3dIfEE>
  30ecc4:	e530      	b.n	30e728 <_ZN9Character11moveCoveredEff+0x34>
  30ecc6:	4649      	mov	r1, r9
  30ecc8:	680b      	ldr	r3, [r1, #0]
  30ecca:	a91e      	add	r1, sp, #120
  30eccc:	4689      	mov	r9, r1
  30ecce:	1d1a      	adds	r2, r3, #4
  30ecd0:	685b      	ldr	r3, [r3, #4]
  30ecd2:	1c08      	adds	r0, r1, #0
  30ecd4:	1c11      	adds	r1, r2, #0
  30ecd6:	6ddb      	ldr	r3, [r3, #92]
  30ecd8:	4693      	mov	fp, r2
  30ecda:	4798      	blx	r3
  30ecdc:	464a      	mov	r2, r9
  30ecde:	6850      	ldr	r0, [r2, #4]
  30ece0:	1c39      	adds	r1, r7, #0
  30ece2:	f770 e97c 	blx	27efdc <_stack+0x1fefdc>
  30ece6:	4653      	mov	r3, sl
  30ece8:	900a      	str	r0, [sp, #40]
  30ecea:	492f      	ldr	r1, [pc, #188]	(30eda8 <_ZN9Character11moveCoveredEff+0x6b4>)
  30ecec:	58e8      	ldr	r0, [r5, r3]
  30ecee:	f770 ea4e 	blx	27f18c <_stack+0x1ff18c>
  30ecf2:	1c01      	adds	r1, r0, #0
  30ecf4:	980a      	ldr	r0, [sp, #40]
  30ecf6:	f76f edd6 	blx	27e8a4 <_stack+0x1fe8a4>
  30ecfa:	4649      	mov	r1, r9
  30ecfc:	900a      	str	r0, [sp, #40]
  30ecfe:	6888      	ldr	r0, [r1, #8]
  30ed00:	492d      	ldr	r1, [pc, #180]	(30edb8 <_ZN9Character11moveCoveredEff+0x6c4>)
  30ed02:	f770 e96c 	blx	27efdc <_stack+0x1fefdc>
  30ed06:	4642      	mov	r2, r8
  30ed08:	4681      	mov	r9, r0
  30ed0a:	4927      	ldr	r1, [pc, #156]	(30eda8 <_ZN9Character11moveCoveredEff+0x6b4>)
  30ed0c:	58a8      	ldr	r0, [r5, r2]
  30ed0e:	f770 ea3e 	blx	27f18c <_stack+0x1ff18c>
  30ed12:	1c01      	adds	r1, r0, #0
  30ed14:	4648      	mov	r0, r9
  30ed16:	f76f edc6 	blx	27e8a4 <_stack+0x1fe8a4>
  30ed1a:	ab1b      	add	r3, sp, #108
  30ed1c:	900b      	str	r0, [sp, #44]
  30ed1e:	1c39      	adds	r1, r7, #0
  30ed20:	981e      	ldr	r0, [sp, #120]
  30ed22:	4699      	mov	r9, r3
  30ed24:	f770 e95a 	blx	27efdc <_stack+0x1fefdc>
  30ed28:	491f      	ldr	r1, [pc, #124]	(30eda8 <_ZN9Character11moveCoveredEff+0x6b4>)
  30ed2a:	9009      	str	r0, [sp, #36]
  30ed2c:	59a8      	ldr	r0, [r5, r6]
  30ed2e:	f770 ea2e 	blx	27f18c <_stack+0x1ff18c>
  30ed32:	1c01      	adds	r1, r0, #0
  30ed34:	9809      	ldr	r0, [sp, #36]
  30ed36:	f76f edb6 	blx	27e8a4 <_stack+0x1fe8a4>
  30ed3a:	9a0a      	ldr	r2, [sp, #40]
  30ed3c:	4649      	mov	r1, r9
  30ed3e:	901b      	str	r0, [sp, #108]
  30ed40:	604a      	str	r2, [r1, #4]
  30ed42:	9b0b      	ldr	r3, [sp, #44]
  30ed44:	aa18      	add	r2, sp, #96
  30ed46:	6057      	str	r7, [r2, #4]
  30ed48:	608b      	str	r3, [r1, #8]
  30ed4a:	4b1c      	ldr	r3, [pc, #112]	(30edbc <_ZN9Character11moveCoveredEff+0x6c8>)
  30ed4c:	4658      	mov	r0, fp
  30ed4e:	9318      	str	r3, [sp, #96]
  30ed50:	4b1b      	ldr	r3, [pc, #108]	(30edc0 <_ZN9Character11moveCoveredEff+0x6cc>)
  30ed52:	6093      	str	r3, [r2, #8]
  30ed54:	9908      	ldr	r1, [sp, #32]
  30ed56:	2300      	movs	r3, #0
  30ed58:	9401      	str	r4, [sp, #4]
  30ed5a:	9100      	str	r1, [sp, #0]
  30ed5c:	4649      	mov	r1, r9
  30ed5e:	9402      	str	r4, [sp, #8]
  30ed60:	9403      	str	r4, [sp, #12]
  30ed62:	9404      	str	r4, [sp, #16]
  30ed64:	9405      	str	r4, [sp, #20]
  30ed66:	f790 ff45 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  30ed6a:	2800      	cmp	r0, #0
  30ed6c:	d19a      	bne.n	30eca4 <_ZN9Character11moveCoveredEff+0x5b0>
  30ed6e:	59ab      	ldr	r3, [r5, r6]
  30ed70:	4652      	mov	r2, sl
  30ed72:	a915      	add	r1, sp, #84
  30ed74:	9315      	str	r3, [sp, #84]
  30ed76:	58ab      	ldr	r3, [r5, r2]
  30ed78:	4642      	mov	r2, r8
  30ed7a:	1c28      	adds	r0, r5, #0
  30ed7c:	604b      	str	r3, [r1, #4]
  30ed7e:	58ab      	ldr	r3, [r5, r2]
  30ed80:	608b      	str	r3, [r1, #8]
  30ed82:	f7fe fbe7 	bl	30d554 <_ZN9Character6hurdleEN6glitch4core8vector3dIfEE>
  30ed86:	e4cf      	b.n	30e728 <_ZN9Character11moveCoveredEff+0x34>
  30ed88:	0000042c 	.word	0x0000042c
  30ed8c:	42dc0000 	.word	0x42dc0000
  30ed90:	42200000 	.word	0x42200000
  30ed94:	00000404 	.word	0x00000404
  30ed98:	7fffffff 	.word	0x7fffffff
  30ed9c:	3e19999a 	.word	0x3e19999a
  30eda0:	00002844 	.word	0x00002844
  30eda4:	42f00000 	.word	0x42f00000
  30eda8:	43200000 	.word	0x43200000
  30edac:	45c80000 	.word	0x45c80000
  30edb0:	42b40000 	.word	0x42b40000
  30edb4:	3f8ccccd 	.word	0x3f8ccccd
  30edb8:	42700000 	.word	0x42700000
  30edbc:	41f00000 	.word	0x41f00000
  30edc0:	c2f00000 	.word	0xc2f00000
