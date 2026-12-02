/* _ZN10Helicopter4stepEv
 * Helicopter::step()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66837
 * Address: 0x0033e705  Size: 0x2bc
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66837
 * Status: analysis listing
 */

0033e704 <_ZN10Helicopter4stepEv>:
  33e704:	b5f0      	push	{r4, r5, r6, r7, lr}
  33e706:	465f      	mov	r7, fp
  33e708:	4656      	mov	r6, sl
  33e70a:	464d      	mov	r5, r9
  33e70c:	4644      	mov	r4, r8
  33e70e:	b4f0      	push	{r4, r5, r6, r7}
  33e710:	b0a7      	sub	sp, #156
  33e712:	1c04      	adds	r4, r0, #0
  33e714:	f761 f804 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  33e718:	2800      	cmp	r0, #0
  33e71a:	d100      	bne.n	33e71e <_ZN10Helicopter4stepEv+0x1a>
  33e71c:	e132      	b.n	33e984 <_ZN10Helicopter4stepEv+0x280>
  33e71e:	23c0      	movs	r3, #192
  33e720:	005b      	lsls	r3, r3, #1
  33e722:	58e2      	ldr	r2, [r4, r3]
  33e724:	210f      	movs	r1, #15
  33e726:	438a      	bics	r2, r1
  33e728:	219a      	movs	r1, #154
  33e72a:	0049      	lsls	r1, r1, #1
  33e72c:	50e2      	str	r2, [r4, r3]
  33e72e:	5862      	ldr	r2, [r4, r1]
  33e730:	2394      	movs	r3, #148
  33e732:	005b      	lsls	r3, r3, #1
  33e734:	50e2      	str	r2, [r4, r3]
  33e736:	229c      	movs	r2, #156
  33e738:	0052      	lsls	r2, r2, #1
  33e73a:	58a0      	ldr	r0, [r4, r2]
  33e73c:	2396      	movs	r3, #150
  33e73e:	005b      	lsls	r3, r3, #1
  33e740:	50e0      	str	r0, [r4, r3]
  33e742:	239e      	movs	r3, #158
  33e744:	005b      	lsls	r3, r3, #1
  33e746:	58e5      	ldr	r5, [r4, r3]
  33e748:	2098      	movs	r0, #152
  33e74a:	0040      	lsls	r0, r0, #1
  33e74c:	5025      	str	r5, [r4, r0]
  33e74e:	2094      	movs	r0, #148
  33e750:	0080      	lsls	r0, r0, #2
  33e752:	5820      	ldr	r0, [r4, r0]
  33e754:	6c07      	ldr	r7, [r0, #64]
  33e756:	6c46      	ldr	r6, [r0, #68]
  33e758:	5067      	str	r7, [r4, r1]
  33e75a:	50a6      	str	r6, [r4, r2]
  33e75c:	6b80      	ldr	r0, [r0, #56]
  33e75e:	4992      	ldr	r1, [pc, #584]	(33e9a8 <_ZN10Helicopter4stepEv+0x2a4>)
  33e760:	f740 ed14 	blx	27f18c <_stack+0x1ff18c>
  33e764:	4991      	ldr	r1, [pc, #580]	(33e9ac <_ZN10Helicopter4stepEv+0x2a8>)
  33e766:	67a0      	str	r0, [r4, #120]
  33e768:	f740 ed10 	blx	27f18c <_stack+0x1ff18c>
  33e76c:	1c01      	adds	r1, r0, #0
  33e76e:	1c20      	adds	r0, r4, #0
  33e770:	f009 feb0 	bl	3484d4 <_ZN7Vehicle7_setYawEf>
  33e774:	2388      	movs	r3, #136
  33e776:	58e6      	ldr	r6, [r4, r3]
  33e778:	22d8      	movs	r2, #216
  33e77a:	af23      	add	r7, sp, #140
  33e77c:	1c35      	adds	r5, r6, #0
  33e77e:	3548      	adds	r5, #72
  33e780:	1992      	adds	r2, r2, r6
  33e782:	6911      	ldr	r1, [r2, #16]
  33e784:	6928      	ldr	r0, [r5, #16]
  33e786:	4690      	mov	r8, r2
  33e788:	f740 e88c 	blx	27e8a4 <_stack+0x1fe8a4>
  33e78c:	4643      	mov	r3, r8
  33e78e:	6959      	ldr	r1, [r3, #20]
  33e790:	4682      	mov	sl, r0
  33e792:	6968      	ldr	r0, [r5, #20]
  33e794:	f740 e886 	blx	27e8a4 <_stack+0x1fe8a4>
  33e798:	4642      	mov	r2, r8
  33e79a:	68d1      	ldr	r1, [r2, #12]
  33e79c:	4681      	mov	r9, r0
  33e79e:	68e8      	ldr	r0, [r5, #12]
  33e7a0:	f740 e880 	blx	27e8a4 <_stack+0x1fe8a4>
  33e7a4:	4653      	mov	r3, sl
  33e7a6:	607b      	str	r3, [r7, #4]
  33e7a8:	464a      	mov	r2, r9
  33e7aa:	60ba      	str	r2, [r7, #8]
  33e7ac:	6931      	ldr	r1, [r6, #16]
  33e7ae:	9023      	str	r0, [sp, #140]
  33e7b0:	6928      	ldr	r0, [r5, #16]
  33e7b2:	f740 e878 	blx	27e8a4 <_stack+0x1fe8a4>
  33e7b6:	6971      	ldr	r1, [r6, #20]
  33e7b8:	4682      	mov	sl, r0
  33e7ba:	6968      	ldr	r0, [r5, #20]
  33e7bc:	f740 e872 	blx	27e8a4 <_stack+0x1fe8a4>
  33e7c0:	68f1      	ldr	r1, [r6, #12]
  33e7c2:	4681      	mov	r9, r0
  33e7c4:	ab20      	add	r3, sp, #128
  33e7c6:	68e8      	ldr	r0, [r5, #12]
  33e7c8:	4698      	mov	r8, r3
  33e7ca:	f740 e86c 	blx	27e8a4 <_stack+0x1fe8a4>
  33e7ce:	4642      	mov	r2, r8
  33e7d0:	4653      	mov	r3, sl
  33e7d2:	6053      	str	r3, [r2, #4]
  33e7d4:	464b      	mov	r3, r9
  33e7d6:	6093      	str	r3, [r2, #8]
  33e7d8:	9020      	str	r0, [sp, #128]
  33e7da:	1c38      	adds	r0, r7, #0
  33e7dc:	f751 fb4c 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33e7e0:	4640      	mov	r0, r8
  33e7e2:	f751 fb49 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33e7e6:	687a      	ldr	r2, [r7, #4]
  33e7e8:	4643      	mov	r3, r8
  33e7ea:	689b      	ldr	r3, [r3, #8]
  33e7ec:	4691      	mov	r9, r2
  33e7ee:	4642      	mov	r2, r8
  33e7f0:	6856      	ldr	r6, [r2, #4]
  33e7f2:	2280      	movs	r2, #128
  33e7f4:	0612      	lsls	r2, r2, #24
  33e7f6:	469a      	mov	sl, r3
  33e7f8:	9b23      	ldr	r3, [sp, #140]
  33e7fa:	1c10      	adds	r0, r2, #0
  33e7fc:	4651      	mov	r1, sl
  33e7fe:	4448      	add	r0, r9
  33e800:	469b      	mov	fp, r3
  33e802:	f740 ecc4 	blx	27f18c <_stack+0x1ff18c>
  33e806:	68bf      	ldr	r7, [r7, #8]
  33e808:	4680      	mov	r8, r0
  33e80a:	1c31      	adds	r1, r6, #0
  33e80c:	1c38      	adds	r0, r7, #0
  33e80e:	f740 ecbe 	blx	27f18c <_stack+0x1ff18c>
  33e812:	1c01      	adds	r1, r0, #0
  33e814:	4640      	mov	r0, r8
  33e816:	f740 ebe2 	blx	27efdc <_stack+0x1fefdc>
  33e81a:	2380      	movs	r3, #128
  33e81c:	061b      	lsls	r3, r3, #24
  33e81e:	9920      	ldr	r1, [sp, #128]
  33e820:	901d      	str	r0, [sp, #116]
  33e822:	18f8      	adds	r0, r7, r3
  33e824:	f740 ecb2 	blx	27f18c <_stack+0x1ff18c>
  33e828:	4659      	mov	r1, fp
  33e82a:	1c07      	adds	r7, r0, #0
  33e82c:	4650      	mov	r0, sl
  33e82e:	f740 ecae 	blx	27f18c <_stack+0x1ff18c>
  33e832:	1c01      	adds	r1, r0, #0
  33e834:	1c38      	adds	r0, r7, #0
  33e836:	f740 ebd2 	blx	27efdc <_stack+0x1fefdc>
  33e83a:	2280      	movs	r2, #128
  33e83c:	0612      	lsls	r2, r2, #24
  33e83e:	1c11      	adds	r1, r2, #0
  33e840:	ad1d      	add	r5, sp, #116
  33e842:	6068      	str	r0, [r5, #4]
  33e844:	4459      	add	r1, fp
  33e846:	1c30      	adds	r0, r6, #0
  33e848:	f740 eca0 	blx	27f18c <_stack+0x1ff18c>
  33e84c:	9920      	ldr	r1, [sp, #128]
  33e84e:	1c06      	adds	r6, r0, #0
  33e850:	4648      	mov	r0, r9
  33e852:	f740 ec9c 	blx	27f18c <_stack+0x1ff18c>
  33e856:	1c01      	adds	r1, r0, #0
  33e858:	1c30      	adds	r0, r6, #0
  33e85a:	f740 ebc0 	blx	27efdc <_stack+0x1fefdc>
  33e85e:	60a8      	str	r0, [r5, #8]
  33e860:	1c28      	adds	r0, r5, #0
  33e862:	f751 fb09 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33e866:	6823      	ldr	r3, [r4, #0]
  33e868:	ae1a      	add	r6, sp, #104
  33e86a:	1c30      	adds	r0, r6, #0
  33e86c:	6ddb      	ldr	r3, [r3, #92]
  33e86e:	1c21      	adds	r1, r4, #0
  33e870:	4798      	blx	r3
  33e872:	9b1a      	ldr	r3, [sp, #104]
  33e874:	ad17      	add	r5, sp, #92
  33e876:	494e      	ldr	r1, [pc, #312]	(33e9b0 <_ZN10Helicopter4stepEv+0x2ac>)
  33e878:	9317      	str	r3, [sp, #92]
  33e87a:	6873      	ldr	r3, [r6, #4]
  33e87c:	af06      	add	r7, sp, #24
  33e87e:	606b      	str	r3, [r5, #4]
  33e880:	239b      	movs	r3, #155
  33e882:	009b      	lsls	r3, r3, #2
  33e884:	58e0      	ldr	r0, [r4, r3]
  33e886:	f740 ebaa 	blx	27efdc <_stack+0x1fefdc>
  33e88a:	239c      	movs	r3, #156
  33e88c:	60a8      	str	r0, [r5, #8]
  33e88e:	009b      	lsls	r3, r3, #2
  33e890:	58e0      	ldr	r0, [r4, r3]
  33e892:	23a4      	movs	r3, #164
  33e894:	1c29      	adds	r1, r5, #0
  33e896:	6802      	ldr	r2, [r0, #0]
  33e898:	2500      	movs	r5, #0
  33e89a:	58d3      	ldr	r3, [r2, r3]
  33e89c:	4798      	blx	r3
  33e89e:	69a6      	ldr	r6, [r4, #24]
  33e8a0:	1c29      	adds	r1, r5, #0
  33e8a2:	6b33      	ldr	r3, [r6, #48]
  33e8a4:	6ada      	ldr	r2, [r3, #44]
  33e8a6:	6a98      	ldr	r0, [r3, #40]
  33e8a8:	6b1b      	ldr	r3, [r3, #48]
  33e8aa:	4691      	mov	r9, r2
  33e8ac:	22fe      	movs	r2, #254
  33e8ae:	0592      	lsls	r2, r2, #22
  33e8b0:	9301      	str	r3, [sp, #4]
  33e8b2:	ab0a      	add	r3, sp, #40
  33e8b4:	605d      	str	r5, [r3, #4]
  33e8b6:	609d      	str	r5, [r3, #8]
  33e8b8:	60da      	str	r2, [r3, #12]
  33e8ba:	60fa      	str	r2, [r7, #12]
  33e8bc:	607d      	str	r5, [r7, #4]
  33e8be:	60bd      	str	r5, [r7, #8]
  33e8c0:	4698      	mov	r8, r3
  33e8c2:	4692      	mov	sl, r2
  33e8c4:	950a      	str	r5, [sp, #40]
  33e8c6:	9506      	str	r5, [sp, #24]
  33e8c8:	f740 ec60 	blx	27f18c <_stack+0x1ff18c>
  33e8cc:	1c29      	adds	r1, r5, #0
  33e8ce:	4683      	mov	fp, r0
  33e8d0:	4648      	mov	r0, r9
  33e8d2:	f740 ec5c 	blx	27f18c <_stack+0x1ff18c>
  33e8d6:	1c01      	adds	r1, r0, #0
  33e8d8:	4658      	mov	r0, fp
  33e8da:	f740 eb80 	blx	27efdc <_stack+0x1fefdc>
  33e8de:	1c01      	adds	r1, r0, #0
  33e8e0:	9801      	ldr	r0, [sp, #4]
  33e8e2:	f740 eb7c 	blx	27efdc <_stack+0x1fefdc>
  33e8e6:	4933      	ldr	r1, [pc, #204]	(33e9b4 <_ZN10Helicopter4stepEv+0x2b0>)
  33e8e8:	f740 ea70 	blx	27edcc <_stack+0x1fedcc>
  33e8ec:	2800      	cmp	r0, #0
  33e8ee:	d150      	bne.n	33e992 <_ZN10Helicopter4stepEv+0x28e>
  33e8f0:	6b31      	ldr	r1, [r6, #48]
  33e8f2:	aa11      	add	r2, sp, #68
  33e8f4:	4653      	mov	r3, sl
  33e8f6:	3128      	adds	r1, #40
  33e8f8:	6055      	str	r5, [r2, #4]
  33e8fa:	6093      	str	r3, [r2, #8]
  33e8fc:	1c38      	adds	r0, r7, #0
  33e8fe:	9511      	str	r5, [sp, #68]
  33e900:	f76a f83a 	bl	2a8978 <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  33e904:	6fa0      	ldr	r0, [r4, #120]
  33e906:	4929      	ldr	r1, [pc, #164]	(33e9ac <_ZN10Helicopter4stepEv+0x2a8>)
  33e908:	f740 ec40 	blx	27f18c <_stack+0x1ff18c>
  33e90c:	aa0e      	add	r2, sp, #56
  33e90e:	2300      	movs	r3, #0
  33e910:	6053      	str	r3, [r2, #4]
  33e912:	930e      	str	r3, [sp, #56]
  33e914:	469a      	mov	sl, r3
  33e916:	23fe      	movs	r3, #254
  33e918:	059b      	lsls	r3, r3, #22
  33e91a:	1c01      	adds	r1, r0, #0
  33e91c:	6093      	str	r3, [r2, #8]
  33e91e:	4640      	mov	r0, r8
  33e920:	f766 fbb0 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  33e924:	239c      	movs	r3, #156
  33e926:	009b      	lsls	r3, r3, #2
  33e928:	58e6      	ldr	r6, [r4, r3]
  33e92a:	239c      	movs	r3, #156
  33e92c:	ad02      	add	r5, sp, #8
  33e92e:	6832      	ldr	r2, [r6, #0]
  33e930:	1c28      	adds	r0, r5, #0
  33e932:	1c39      	adds	r1, r7, #0
  33e934:	58d3      	ldr	r3, [r2, r3]
  33e936:	4642      	mov	r2, r8
  33e938:	4699      	mov	r9, r3
  33e93a:	f7cd fa71 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  33e93e:	1c30      	adds	r0, r6, #0
  33e940:	1c29      	adds	r1, r5, #0
  33e942:	47c8      	blx	r9
  33e944:	2384      	movs	r3, #132
  33e946:	58e3      	ldr	r3, [r4, r3]
  33e948:	2b00      	cmp	r3, #0
  33e94a:	dd0c      	ble.n	33e966 <_ZN10Helicopter4stepEv+0x262>
  33e94c:	2200      	movs	r2, #0
  33e94e:	2300      	movs	r3, #0
  33e950:	2688      	movs	r6, #136
  33e952:	4655      	mov	r5, sl
  33e954:	2084      	movs	r0, #132
  33e956:	59a1      	ldr	r1, [r4, r6]
  33e958:	3301      	adds	r3, #1
  33e95a:	1889      	adds	r1, r1, r2
  33e95c:	624d      	str	r5, [r1, #36]
  33e95e:	5821      	ldr	r1, [r4, r0]
  33e960:	3248      	adds	r2, #72
  33e962:	4299      	cmp	r1, r3
  33e964:	dcf7      	bgt.n	33e956 <_ZN10Helicopter4stepEv+0x252>
  33e966:	22bc      	movs	r2, #188
  33e968:	2300      	movs	r3, #0
  33e96a:	0052      	lsls	r2, r2, #1
  33e96c:	50a3      	str	r3, [r4, r2]
  33e96e:	4a12      	ldr	r2, [pc, #72]	(33e9b8 <_ZN10Helicopter4stepEv+0x2b4>)
  33e970:	50a3      	str	r3, [r4, r2]
  33e972:	2287      	movs	r2, #135
  33e974:	00d2      	lsls	r2, r2, #3
  33e976:	50a3      	str	r3, [r4, r2]
  33e978:	22c6      	movs	r2, #198
  33e97a:	0052      	lsls	r2, r2, #1
  33e97c:	50a3      	str	r3, [r4, r2]
  33e97e:	22c8      	movs	r2, #200
  33e980:	0052      	lsls	r2, r2, #1
  33e982:	50a3      	str	r3, [r4, r2]
  33e984:	b027      	add	sp, #156
  33e986:	bc3c      	pop	{r2, r3, r4, r5}
  33e988:	4690      	mov	r8, r2
  33e98a:	4699      	mov	r9, r3
  33e98c:	46a2      	mov	sl, r4
  33e98e:	46ab      	mov	fp, r5
  33e990:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33e992:	aa14      	add	r2, sp, #80
  33e994:	4653      	mov	r3, sl
  33e996:	6055      	str	r5, [r2, #4]
  33e998:	6093      	str	r3, [r2, #8]
  33e99a:	1c38      	adds	r0, r7, #0
  33e99c:	4907      	ldr	r1, [pc, #28]	(33e9bc <_ZN10Helicopter4stepEv+0x2b8>)
  33e99e:	9514      	str	r5, [sp, #80]
  33e9a0:	f766 fb70 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  33e9a4:	e7ae      	b.n	33e904 <_ZN10Helicopter4stepEv+0x200>
  33e9a6:	46c0      	nop			(mov r8, r8)
  33e9a8:	c2652ee0 	.word	0xc2652ee0
  33e9ac:	3c8efa35 	.word	0x3c8efa35
  33e9b0:	40400000 	.word	0x40400000
  33e9b4:	bf800000 	.word	0xbf800000
  33e9b8:	00000434 	.word	0x00000434
  33e9bc:	40490fdb 	.word	0x40490fdb
