/* _ZN18BulletTraceManagerC2Ev
 * BulletTraceManager::BulletTraceManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58384
 * Address: 0x0030b649  Size: 0x3b6
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58384
 * Status: analysis listing
 */

0030b648 <_ZN18BulletTraceManagerC2Ev>:
  30b648:	b5f0      	push	{r4, r5, r6, r7, lr}
  30b64a:	465f      	mov	r7, fp
  30b64c:	4656      	mov	r6, sl
  30b64e:	464d      	mov	r5, r9
  30b650:	4644      	mov	r4, r8
  30b652:	b4f0      	push	{r4, r5, r6, r7}
  30b654:	4adb      	ldr	r2, [pc, #876]	(30b9c4 <_ZN18BulletTraceManagerC2Ev+0x37c>)
  30b656:	b0a3      	sub	sp, #140
  30b658:	1c07      	adds	r7, r0, #0
  30b65a:	20fe      	movs	r0, #254
  30b65c:	2400      	movs	r4, #0
  30b65e:	0580      	lsls	r0, r0, #22
  30b660:	ab16      	add	r3, sp, #88
  30b662:	ae13      	add	r6, sp, #76
  30b664:	4693      	mov	fp, r2
  30b666:	aa0f      	add	r2, sp, #60
  30b668:	60d0      	str	r0, [r2, #12]
  30b66a:	605c      	str	r4, [r3, #4]
  30b66c:	609c      	str	r4, [r3, #8]
  30b66e:	6054      	str	r4, [r2, #4]
  30b670:	6094      	str	r4, [r2, #8]
  30b672:	6070      	str	r0, [r6, #4]
  30b674:	60b0      	str	r0, [r6, #8]
  30b676:	9200      	str	r2, [sp, #0]
  30b678:	2201      	movs	r2, #1
  30b67a:	1c0d      	adds	r5, r1, #0
  30b67c:	9013      	str	r0, [sp, #76]
  30b67e:	3104      	adds	r1, #4
  30b680:	4252      	negs	r2, r2
  30b682:	1c38      	adds	r0, r7, #0
  30b684:	9416      	str	r4, [sp, #88]
  30b686:	940f      	str	r4, [sp, #60]
  30b688:	9601      	str	r6, [sp, #4]
  30b68a:	f0df fbc5 	bl	3eae18 <_ZN6glitch5scene10ISceneNodeC2EiRKNS_4core8vector3dIfEERKNS2_10quaternionES6_>
  30b68e:	682b      	ldr	r3, [r5, #0]
  30b690:	2196      	movs	r1, #150
  30b692:	0049      	lsls	r1, r1, #1
  30b694:	603b      	str	r3, [r7, #0]
  30b696:	3b1c      	subs	r3, #28
  30b698:	681b      	ldr	r3, [r3, #0]
  30b69a:	692a      	ldr	r2, [r5, #16]
  30b69c:	44fb      	add	fp, pc
  30b69e:	50fa      	str	r2, [r7, r3]
  30b6a0:	683b      	ldr	r3, [r7, #0]
  30b6a2:	696a      	ldr	r2, [r5, #20]
  30b6a4:	3b0c      	subs	r3, #12
  30b6a6:	681b      	ldr	r3, [r3, #0]
  30b6a8:	50fa      	str	r2, [r7, r3]
  30b6aa:	187b      	adds	r3, r7, r1
  30b6ac:	21e0      	movs	r1, #224
  30b6ae:	2200      	movs	r2, #0
  30b6b0:	0049      	lsls	r1, r1, #1
  30b6b2:	3238      	adds	r2, #56
  30b6b4:	601c      	str	r4, [r3, #0]
  30b6b6:	605c      	str	r4, [r3, #4]
  30b6b8:	609c      	str	r4, [r3, #8]
  30b6ba:	60dc      	str	r4, [r3, #12]
  30b6bc:	611c      	str	r4, [r3, #16]
  30b6be:	615c      	str	r4, [r3, #20]
  30b6c0:	619c      	str	r4, [r3, #24]
  30b6c2:	61dc      	str	r4, [r3, #28]
  30b6c4:	621c      	str	r4, [r3, #32]
  30b6c6:	3338      	adds	r3, #56
  30b6c8:	428a      	cmp	r2, r1
  30b6ca:	d1f2      	bne.n	30b6b2 <_ZN18BulletTraceManagerC2Ev+0x6a>
  30b6cc:	22bb      	movs	r2, #187
  30b6ce:	2300      	movs	r3, #0
  30b6d0:	0092      	lsls	r2, r2, #2
  30b6d2:	50bb      	str	r3, [r7, r2]
  30b6d4:	22bc      	movs	r2, #188
  30b6d6:	0092      	lsls	r2, r2, #2
  30b6d8:	50bb      	str	r3, [r7, r2]
  30b6da:	22bd      	movs	r2, #189
  30b6dc:	0092      	lsls	r2, r2, #2
  30b6de:	50bb      	str	r3, [r7, r2]
  30b6e0:	22be      	movs	r2, #190
  30b6e2:	0092      	lsls	r2, r2, #2
  30b6e4:	50bb      	str	r3, [r7, r2]
  30b6e6:	f776 fe99 	bl	28241c <_Z14GetVideoDriverv>
  30b6ea:	ac21      	add	r4, sp, #132
  30b6ec:	23dc      	movs	r3, #220
  30b6ee:	58c1      	ldr	r1, [r0, r3]
  30b6f0:	2202      	movs	r2, #2
  30b6f2:	1c20      	adds	r0, r4, #0
  30b6f4:	f134 fd68 	bl	4401c8 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEE>
  30b6f8:	9b21      	ldr	r3, [sp, #132]
  30b6fa:	2200      	movs	r2, #0
  30b6fc:	931b      	str	r3, [sp, #108]
  30b6fe:	2b00      	cmp	r3, #0
  30b700:	d003      	beq.n	30b70a <_ZN18BulletTraceManagerC2Ev+0xc2>
  30b702:	681a      	ldr	r2, [r3, #0]
  30b704:	3201      	adds	r2, #1
  30b706:	601a      	str	r2, [r3, #0]
  30b708:	9a1b      	ldr	r2, [sp, #108]
  30b70a:	23bc      	movs	r3, #188
  30b70c:	009b      	lsls	r3, r3, #2
  30b70e:	58f9      	ldr	r1, [r7, r3]
  30b710:	a81b      	add	r0, sp, #108
  30b712:	911b      	str	r1, [sp, #108]
  30b714:	50fa      	str	r2, [r7, r3]
  30b716:	f778 fa55 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  30b71a:	1c20      	adds	r0, r4, #0
  30b71c:	f778 fa52 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  30b720:	aa20      	add	r2, sp, #128
  30b722:	2301      	movs	r3, #1
  30b724:	425b      	negs	r3, r3
  30b726:	4691      	mov	r9, r2
  30b728:	4649      	mov	r1, r9
  30b72a:	7013      	strb	r3, [r2, #0]
  30b72c:	7053      	strb	r3, [r2, #1]
  30b72e:	2200      	movs	r2, #0
  30b730:	708a      	strb	r2, [r1, #2]
  30b732:	70cb      	strb	r3, [r1, #3]
  30b734:	a91f      	add	r1, sp, #124
  30b736:	708a      	strb	r2, [r1, #2]
  30b738:	700b      	strb	r3, [r1, #0]
  30b73a:	704b      	strb	r3, [r1, #1]
  30b73c:	70cb      	strb	r3, [r1, #3]
  30b73e:	4aa2      	ldr	r2, [pc, #648]	(30b9c8 <_ZN18BulletTraceManagerC2Ev+0x380>)
  30b740:	468a      	mov	sl, r1
  30b742:	a81e      	add	r0, sp, #120
  30b744:	2100      	movs	r1, #0
  30b746:	f11f fd29 	bl	42b19c <_ZN6glitch5video14CVertexStreams8allocateEhj>
  30b74a:	9a1e      	ldr	r2, [sp, #120]
  30b74c:	2a00      	cmp	r2, #0
  30b74e:	d002      	beq.n	30b756 <_ZN18BulletTraceManagerC2Ev+0x10e>
  30b750:	6813      	ldr	r3, [r2, #0]
  30b752:	3301      	adds	r3, #1
  30b754:	6013      	str	r3, [r2, #0]
  30b756:	23bd      	movs	r3, #189
  30b758:	009b      	lsls	r3, r3, #2
  30b75a:	58fc      	ldr	r4, [r7, r3]
  30b75c:	50fa      	str	r2, [r7, r3]
  30b75e:	2c00      	cmp	r4, #0
  30b760:	d005      	beq.n	30b76e <_ZN18BulletTraceManagerC2Ev+0x126>
  30b762:	6823      	ldr	r3, [r4, #0]
  30b764:	3b01      	subs	r3, #1
  30b766:	6023      	str	r3, [r4, #0]
  30b768:	2b00      	cmp	r3, #0
  30b76a:	d100      	bne.n	30b76e <_ZN18BulletTraceManagerC2Ev+0x126>
  30b76c:	e122      	b.n	30b9b4 <_ZN18BulletTraceManagerC2Ev+0x36c>
  30b76e:	9c1e      	ldr	r4, [sp, #120]
  30b770:	2c00      	cmp	r4, #0
  30b772:	d005      	beq.n	30b780 <_ZN18BulletTraceManagerC2Ev+0x138>
  30b774:	6823      	ldr	r3, [r4, #0]
  30b776:	3b01      	subs	r3, #1
  30b778:	6023      	str	r3, [r4, #0]
  30b77a:	2b00      	cmp	r3, #0
  30b77c:	d100      	bne.n	30b780 <_ZN18BulletTraceManagerC2Ev+0x138>
  30b77e:	e112      	b.n	30b9a6 <_ZN18BulletTraceManagerC2Ev+0x35e>
  30b780:	f776 fe4c 	bl	28241c <_Z14GetVideoDriverv>
  30b784:	2300      	movs	r3, #0
  30b786:	6802      	ldr	r2, [r0, #0]
  30b788:	9300      	str	r3, [sp, #0]
  30b78a:	9301      	str	r3, [sp, #4]
  30b78c:	2301      	movs	r3, #1
  30b78e:	9302      	str	r3, [sp, #8]
  30b790:	1c01      	adds	r1, r0, #0
  30b792:	6d94      	ldr	r4, [r2, #88]
  30b794:	a81d      	add	r0, sp, #116
  30b796:	2200      	movs	r2, #0
  30b798:	47a0      	blx	r4
  30b79a:	9a1d      	ldr	r2, [sp, #116]
  30b79c:	2a00      	cmp	r2, #0
  30b79e:	d002      	beq.n	30b7a6 <_ZN18BulletTraceManagerC2Ev+0x15e>
  30b7a0:	6853      	ldr	r3, [r2, #4]
  30b7a2:	3301      	adds	r3, #1
  30b7a4:	6053      	str	r3, [r2, #4]
  30b7a6:	23be      	movs	r3, #190
  30b7a8:	009b      	lsls	r3, r3, #2
  30b7aa:	58f8      	ldr	r0, [r7, r3]
  30b7ac:	50fa      	str	r2, [r7, r3]
  30b7ae:	2800      	cmp	r0, #0
  30b7b0:	d001      	beq.n	30b7b6 <_ZN18BulletTraceManagerC2Ev+0x16e>
  30b7b2:	f776 fc9b 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30b7b6:	981d      	ldr	r0, [sp, #116]
  30b7b8:	2800      	cmp	r0, #0
  30b7ba:	d001      	beq.n	30b7c0 <_ZN18BulletTraceManagerC2Ev+0x178>
  30b7bc:	f776 fc96 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30b7c0:	23be      	movs	r3, #190
  30b7c2:	009b      	lsls	r3, r3, #2
  30b7c4:	58fb      	ldr	r3, [r7, r3]
  30b7c6:	4698      	mov	r8, r3
  30b7c8:	2b00      	cmp	r3, #0
  30b7ca:	d100      	bne.n	30b7ce <_ZN18BulletTraceManagerC2Ev+0x186>
  30b7cc:	e111      	b.n	30b9f2 <_ZN18BulletTraceManagerC2Ev+0x3aa>
  30b7ce:	685b      	ldr	r3, [r3, #4]
  30b7d0:	4642      	mov	r2, r8
  30b7d2:	3301      	adds	r3, #1
  30b7d4:	6053      	str	r3, [r2, #4]
  30b7d6:	23bd      	movs	r3, #189
  30b7d8:	009b      	lsls	r3, r3, #2
  30b7da:	58f8      	ldr	r0, [r7, r3]
  30b7dc:	920b      	str	r2, [sp, #44]
  30b7de:	6853      	ldr	r3, [r2, #4]
  30b7e0:	3301      	adds	r3, #1
  30b7e2:	6053      	str	r3, [r2, #4]
  30b7e4:	aa0b      	add	r2, sp, #44
  30b7e6:	2300      	movs	r3, #0
  30b7e8:	6053      	str	r3, [r2, #4]
  30b7ea:	2306      	movs	r3, #6
  30b7ec:	6093      	str	r3, [r2, #8]
  30b7ee:	2303      	movs	r3, #3
  30b7f0:	1c01      	adds	r1, r0, #0
  30b7f2:	8193      	strh	r3, [r2, #12]
  30b7f4:	2310      	movs	r3, #16
  30b7f6:	81d3      	strh	r3, [r2, #14]
  30b7f8:	3114      	adds	r1, #20
  30b7fa:	f7ff fc61 	bl	30b0c0 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.3>
  30b7fe:	980b      	ldr	r0, [sp, #44]
  30b800:	2800      	cmp	r0, #0
  30b802:	d001      	beq.n	30b808 <_ZN18BulletTraceManagerC2Ev+0x1c0>
  30b804:	f776 fc72 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30b808:	23bd      	movs	r3, #189
  30b80a:	009b      	lsls	r3, r3, #2
  30b80c:	4641      	mov	r1, r8
  30b80e:	58f8      	ldr	r0, [r7, r3]
  30b810:	9107      	str	r1, [sp, #28]
  30b812:	2900      	cmp	r1, #0
  30b814:	d002      	beq.n	30b81c <_ZN18BulletTraceManagerC2Ev+0x1d4>
  30b816:	684b      	ldr	r3, [r1, #4]
  30b818:	3301      	adds	r3, #1
  30b81a:	604b      	str	r3, [r1, #4]
  30b81c:	aa07      	add	r2, sp, #28
  30b81e:	230c      	movs	r3, #12
  30b820:	6053      	str	r3, [r2, #4]
  30b822:	2301      	movs	r3, #1
  30b824:	6093      	str	r3, [r2, #8]
  30b826:	2304      	movs	r3, #4
  30b828:	1c01      	adds	r1, r0, #0
  30b82a:	8193      	strh	r3, [r2, #12]
  30b82c:	2310      	movs	r3, #16
  30b82e:	81d3      	strh	r3, [r2, #14]
  30b830:	3124      	adds	r1, #36
  30b832:	f7ff fc45 	bl	30b0c0 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.3>
  30b836:	9807      	ldr	r0, [sp, #28]
  30b838:	2800      	cmp	r0, #0
  30b83a:	d001      	beq.n	30b840 <_ZN18BulletTraceManagerC2Ev+0x1f8>
  30b83c:	f776 fc56 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30b840:	23bd      	movs	r3, #189
  30b842:	009b      	lsls	r3, r3, #2
  30b844:	58fb      	ldr	r3, [r7, r3]
  30b846:	2218      	movs	r2, #24
  30b848:	20c0      	movs	r0, #192
  30b84a:	609a      	str	r2, [r3, #8]
  30b84c:	4a5f      	ldr	r2, [pc, #380]	(30b9cc <_ZN18BulletTraceManagerC2Ev+0x384>)
  30b84e:	2302      	movs	r3, #2
  30b850:	0040      	lsls	r0, r0, #1
  30b852:	1c11      	adds	r1, r2, #0
  30b854:	9204      	str	r2, [sp, #16]
  30b856:	4459      	add	r1, fp
  30b858:	2231      	movs	r2, #49
  30b85a:	f775 fe61 	bl	281520 <_Z11CustomAllocjPKcii>
  30b85e:	21c0      	movs	r1, #192
  30b860:	1c02      	adds	r2, r0, #0
  30b862:	0049      	lsls	r1, r1, #1
  30b864:	4640      	mov	r0, r8
  30b866:	2301      	movs	r3, #1
  30b868:	f11f ff3e 	bl	42b6e8 <_ZN6glitch5video7IBuffer5resetEjPvb>
  30b86c:	4641      	mov	r1, r8
  30b86e:	9119      	str	r1, [sp, #100]
  30b870:	2900      	cmp	r1, #0
  30b872:	d002      	beq.n	30b87a <_ZN18BulletTraceManagerC2Ev+0x232>
  30b874:	684b      	ldr	r3, [r1, #4]
  30b876:	3301      	adds	r3, #1
  30b878:	604b      	str	r3, [r1, #4]
  30b87a:	4640      	mov	r0, r8
  30b87c:	2104      	movs	r1, #4
  30b87e:	f11f fe57 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  30b882:	466a      	mov	r2, sp
  30b884:	3264      	adds	r2, #100
  30b886:	4653      	mov	r3, sl
  30b888:	9205      	str	r2, [sp, #20]
  30b88a:	46c2      	mov	sl, r8
  30b88c:	6050      	str	r0, [r2, #4]
  30b88e:	46b8      	mov	r8, r7
  30b890:	1c04      	adds	r4, r0, #0
  30b892:	2500      	movs	r5, #0
  30b894:	2600      	movs	r6, #0
  30b896:	1c1f      	adds	r7, r3, #0
  30b898:	1c28      	adds	r0, r5, #0
  30b89a:	2103      	movs	r1, #3
  30b89c:	f773 ea48 	blx	27ed30 <_stack+0x1fed30>
  30b8a0:	6026      	str	r6, [r4, #0]
  30b8a2:	6066      	str	r6, [r4, #4]
  30b8a4:	60a6      	str	r6, [r4, #8]
  30b8a6:	1c3b      	adds	r3, r7, #0
  30b8a8:	2902      	cmp	r1, #2
  30b8aa:	d000      	beq.n	30b8ae <_ZN18BulletTraceManagerC2Ev+0x266>
  30b8ac:	464b      	mov	r3, r9
  30b8ae:	1c20      	adds	r0, r4, #0
  30b8b0:	300c      	adds	r0, #12
  30b8b2:	1c19      	adds	r1, r3, #0
  30b8b4:	2204      	movs	r2, #4
  30b8b6:	3501      	adds	r5, #1
  30b8b8:	f773 e9f8 	blx	27ecac <_stack+0x1fecac>
  30b8bc:	3410      	adds	r4, #16
  30b8be:	2d18      	cmp	r5, #24
  30b8c0:	d1ea      	bne.n	30b898 <_ZN18BulletTraceManagerC2Ev+0x250>
  30b8c2:	9b04      	ldr	r3, [sp, #16]
  30b8c4:	223e      	movs	r2, #62
  30b8c6:	2020      	movs	r0, #32
  30b8c8:	1c19      	adds	r1, r3, #0
  30b8ca:	4459      	add	r1, fp
  30b8cc:	2302      	movs	r3, #2
  30b8ce:	f775 fe27 	bl	281520 <_Z11CustomAllocjPKcii>
  30b8d2:	4b3f      	ldr	r3, [pc, #252]	(30b9d0 <_ZN18BulletTraceManagerC2Ev+0x388>)
  30b8d4:	493f      	ldr	r1, [pc, #252]	(30b9d4 <_ZN18BulletTraceManagerC2Ev+0x38c>)
  30b8d6:	4a40      	ldr	r2, [pc, #256]	(30b9d8 <_ZN18BulletTraceManagerC2Ev+0x390>)
  30b8d8:	25bf      	movs	r5, #191
  30b8da:	4647      	mov	r7, r8
  30b8dc:	00ad      	lsls	r5, r5, #2
  30b8de:	445b      	add	r3, fp
  30b8e0:	46d0      	mov	r8, sl
  30b8e2:	5178      	str	r0, [r7, r5]
  30b8e4:	1c06      	adds	r6, r0, #0
  30b8e6:	2400      	movs	r4, #0
  30b8e8:	4689      	mov	r9, r1
  30b8ea:	4692      	mov	sl, r2
  30b8ec:	9304      	str	r3, [sp, #16]
  30b8ee:	e000      	b.n	30b8f2 <_ZN18BulletTraceManagerC2Ev+0x2aa>
  30b8f0:	597e      	ldr	r6, [r7, r5]
  30b8f2:	f776 fd89 	bl	282408 <_ZN11Application11GetInstanceEv>
  30b8f6:	4652      	mov	r2, sl
  30b8f8:	5883      	ldr	r3, [r0, r2]
  30b8fa:	4659      	mov	r1, fp
  30b8fc:	4449      	add	r1, r9
  30b8fe:	2201      	movs	r2, #1
  30b900:	6918      	ldr	r0, [r3, #16]
  30b902:	680b      	ldr	r3, [r1, #0]
  30b904:	9904      	ldr	r1, [sp, #16]
  30b906:	f16a f8a1 	bl	475a4c <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcbPNS0_15CColladaFactoryE>
  30b90a:	5130      	str	r0, [r6, r4]
  30b90c:	597b      	ldr	r3, [r7, r5]
  30b90e:	2100      	movs	r1, #0
  30b910:	5918      	ldr	r0, [r3, r4]
  30b912:	6803      	ldr	r3, [r0, #0]
  30b914:	6c9b      	ldr	r3, [r3, #72]
  30b916:	4798      	blx	r3
  30b918:	f776 fd76 	bl	282408 <_ZN11Application11GetInstanceEv>
  30b91c:	4652      	mov	r2, sl
  30b91e:	5883      	ldr	r3, [r0, r2]
  30b920:	597a      	ldr	r2, [r7, r5]
  30b922:	69db      	ldr	r3, [r3, #28]
  30b924:	5911      	ldr	r1, [r2, r4]
  30b926:	3404      	adds	r4, #4
  30b928:	6858      	ldr	r0, [r3, #4]
  30b92a:	6803      	ldr	r3, [r0, #0]
  30b92c:	6ddb      	ldr	r3, [r3, #92]
  30b92e:	4798      	blx	r3
  30b930:	2c20      	cmp	r4, #32
  30b932:	d1dd      	bne.n	30b8f0 <_ZN18BulletTraceManagerC2Ev+0x2a8>
  30b934:	2300      	movs	r3, #0
  30b936:	9805      	ldr	r0, [sp, #20]
  30b938:	a91c      	add	r1, sp, #112
  30b93a:	931c      	str	r3, [sp, #112]
  30b93c:	f7ff fbde 	bl	30b0fc <_ZN6glitch5video6detail14SMapBufferBaseINS0_19E_BUFFER_MAP_ACCESSELS3_4EE5resetERKN5boost13intrusive_ptrINS0_7IBufferEEES3_.clone.0>
  30b940:	981c      	ldr	r0, [sp, #112]
  30b942:	2800      	cmp	r0, #0
  30b944:	d001      	beq.n	30b94a <_ZN18BulletTraceManagerC2Ev+0x302>
  30b946:	f776 fbd1 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30b94a:	4641      	mov	r1, r8
  30b94c:	7d8b      	ldrb	r3, [r1, #22]
  30b94e:	071a      	lsls	r2, r3, #28
  30b950:	d501      	bpl.n	30b956 <_ZN18BulletTraceManagerC2Ev+0x30e>
  30b952:	0799      	lsls	r1, r3, #30
  30b954:	d508      	bpl.n	30b968 <_ZN18BulletTraceManagerC2Ev+0x320>
  30b956:	4642      	mov	r2, r8
  30b958:	7d53      	ldrb	r3, [r2, #21]
  30b95a:	2b04      	cmp	r3, #4
  30b95c:	d004      	beq.n	30b968 <_ZN18BulletTraceManagerC2Ev+0x320>
  30b95e:	6813      	ldr	r3, [r2, #0]
  30b960:	4640      	mov	r0, r8
  30b962:	2100      	movs	r1, #0
  30b964:	699b      	ldr	r3, [r3, #24]
  30b966:	4798      	blx	r3
  30b968:	9905      	ldr	r1, [sp, #20]
  30b96a:	684b      	ldr	r3, [r1, #4]
  30b96c:	2b00      	cmp	r3, #0
  30b96e:	d00a      	beq.n	30b986 <_ZN18BulletTraceManagerC2Ev+0x33e>
  30b970:	9c19      	ldr	r4, [sp, #100]
  30b972:	221f      	movs	r2, #31
  30b974:	7de3      	ldrb	r3, [r4, #23]
  30b976:	1c19      	adds	r1, r3, #0
  30b978:	4011      	ands	r1, r2
  30b97a:	2901      	cmp	r1, #1
  30b97c:	d92e      	bls.n	30b9dc <_ZN18BulletTraceManagerC2Ev+0x394>
  30b97e:	3901      	subs	r1, #1
  30b980:	4393      	bics	r3, r2
  30b982:	430b      	orrs	r3, r1
  30b984:	75e3      	strb	r3, [r4, #23]
  30b986:	9819      	ldr	r0, [sp, #100]
  30b988:	2800      	cmp	r0, #0
  30b98a:	d001      	beq.n	30b990 <_ZN18BulletTraceManagerC2Ev+0x348>
  30b98c:	f776 fbae 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30b990:	4640      	mov	r0, r8
  30b992:	f776 fbab 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30b996:	b023      	add	sp, #140
  30b998:	1c38      	adds	r0, r7, #0
  30b99a:	bc3c      	pop	{r2, r3, r4, r5}
  30b99c:	4690      	mov	r8, r2
  30b99e:	4699      	mov	r9, r3
  30b9a0:	46a2      	mov	sl, r4
  30b9a2:	46ab      	mov	fp, r5
  30b9a4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30b9a6:	1c20      	adds	r0, r4, #0
  30b9a8:	f11f f8a0 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  30b9ac:	1c20      	adds	r0, r4, #0
  30b9ae:	f775 fd39 	bl	281424 <_ZdlPv>
  30b9b2:	e6e5      	b.n	30b780 <_ZN18BulletTraceManagerC2Ev+0x138>
  30b9b4:	1c20      	adds	r0, r4, #0
  30b9b6:	f11f f899 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  30b9ba:	1c20      	adds	r0, r4, #0
  30b9bc:	f775 fd32 	bl	281424 <_ZdlPv>
  30b9c0:	e6d5      	b.n	30b76e <_ZN18BulletTraceManagerC2Ev+0x126>
  30b9c2:	46c0      	nop			(mov r8, r8)
  30b9c4:	003684e8 	.word	0x003684e8
  30b9c8:	00040001 	.word	0x00040001
  30b9cc:	fff48f2c 	.word	0xfff48f2c
  30b9d0:	fff46a58 	.word	0xfff46a58
  30b9d4:	00003310 	.word	0x00003310
  30b9d8:	000179bc 	.word	0x000179bc
  30b9dc:	7da3      	ldrb	r3, [r4, #22]
  30b9de:	069a      	lsls	r2, r3, #26
  30b9e0:	d402      	bmi.n	30b9e8 <_ZN18BulletTraceManagerC2Ev+0x3a0>
  30b9e2:	2300      	movs	r3, #0
  30b9e4:	75e3      	strb	r3, [r4, #23]
  30b9e6:	e7ce      	b.n	30b986 <_ZN18BulletTraceManagerC2Ev+0x33e>
  30b9e8:	6823      	ldr	r3, [r4, #0]
  30b9ea:	1c20      	adds	r0, r4, #0
  30b9ec:	6a5b      	ldr	r3, [r3, #36]
  30b9ee:	4798      	blx	r3
  30b9f0:	e7f7      	b.n	30b9e2 <_ZN18BulletTraceManagerC2Ev+0x39a>
  30b9f2:	23bd      	movs	r3, #189
  30b9f4:	009b      	lsls	r3, r3, #2
  30b9f6:	58f8      	ldr	r0, [r7, r3]
  30b9f8:	4643      	mov	r3, r8
  30b9fa:	930b      	str	r3, [sp, #44]
  30b9fc:	e6f2      	b.n	30b7e4 <_ZN18BulletTraceManagerC2Ev+0x19c>
