/* _ZN7Widgets7Mission18UpdateLocalizationEv
 * Widgets::Mission::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58276
 * Address: 0x0036181d  Size: 0x36c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58276
 * Status: analysis listing
 */

0036181c <_ZN7Widgets7Mission18UpdateLocalizationEv>:
  36181c:	b5f0      	push	{r4, r5, r6, r7, lr}
  36181e:	465f      	mov	r7, fp
  361820:	4656      	mov	r6, sl
  361822:	464d      	mov	r5, r9
  361824:	4644      	mov	r4, r8
  361826:	b4f0      	push	{r4, r5, r6, r7}
  361828:	b089      	sub	sp, #36
  36182a:	1c04      	adds	r4, r0, #0
  36182c:	f7fc fbfe 	bl	35e02c <_ZN10MenuWidget18UpdateLocalizationEv>
  361830:	f720 fdea 	bl	282408 <_ZN11Application11GetInstanceEv>
  361834:	4bb8      	ldr	r3, [pc, #736]	(361b18 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x2fc>)
  361836:	4db9      	ldr	r5, [pc, #740]	(361b1c <_ZN7Widgets7Mission18UpdateLocalizationEv+0x300>)
  361838:	58c7      	ldr	r7, [r0, r3]
  36183a:	f76c fa8d 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  36183e:	6846      	ldr	r6, [r0, #4]
  361840:	447d      	add	r5, pc
  361842:	1c30      	adds	r0, r6, #0
  361844:	f783 fa84 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  361848:	49b5      	ldr	r1, [pc, #724]	(361b20 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x304>)
  36184a:	3804      	subs	r0, #4
  36184c:	4242      	negs	r2, r0
  36184e:	4142      	adcs	r2, r0
  361850:	1869      	adds	r1, r5, r1
  361852:	68a0      	ldr	r0, [r4, #8]
  361854:	4691      	mov	r9, r2
  361856:	2200      	movs	r2, #0
  361858:	f050 f86c 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  36185c:	ab06      	add	r3, sp, #24
  36185e:	1c18      	adds	r0, r3, #0
  361860:	4698      	mov	r8, r3
  361862:	f76a faf1 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  361866:	1c30      	adds	r0, r6, #0
  361868:	f783 fa72 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  36186c:	4640      	mov	r0, r8
  36186e:	f769 fd17 	bl	2cb2a0 <_ZNK8SaveGame14MiniSaveExistsEv>
  361872:	2800      	cmp	r0, #0
  361874:	d000      	beq.n	361878 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x5c>
  361876:	e116      	b.n	361aa6 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x28a>
  361878:	69a3      	ldr	r3, [r4, #24]
  36187a:	6960      	ldr	r0, [r4, #20]
  36187c:	4283      	cmp	r3, r0
  36187e:	d100      	bne.n	361882 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x66>
  361880:	e131      	b.n	361ae6 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x2ca>
  361882:	2800      	cmp	r0, #0
  361884:	d100      	bne.n	361888 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x6c>
  361886:	e100      	b.n	361a8a <_ZN7Widgets7Mission18UpdateLocalizationEv+0x26e>
  361888:	f786 fa12 	bl	2e7cb0 <_ZNK6Script12getMissionIDEv>
  36188c:	1c01      	adds	r1, r0, #0
  36188e:	1c30      	adds	r0, r6, #0
  361890:	f783 f9fc 	bl	2e4c8c <_ZNK7Mission7missionEi>
  361894:	4ba3      	ldr	r3, [pc, #652]	(361b24 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x308>)
  361896:	1c06      	adds	r6, r0, #0
  361898:	9305      	str	r3, [sp, #20]
  36189a:	2300      	movs	r3, #0
  36189c:	2e00      	cmp	r6, #0
  36189e:	d100      	bne.n	3618a2 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x86>
  3618a0:	e0f6      	b.n	361a90 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x274>
  3618a2:	4ba1      	ldr	r3, [pc, #644]	(361b28 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x30c>)
  3618a4:	2201      	movs	r2, #1
  3618a6:	68a0      	ldr	r0, [r4, #8]
  3618a8:	18e9      	adds	r1, r5, r3
  3618aa:	469a      	mov	sl, r3
  3618ac:	f051 ff3c 	bl	3b3728 <_ZN8RenderFX10SetEnabledEPKcb>
  3618b0:	6973      	ldr	r3, [r6, #20]
  3618b2:	6a72      	ldr	r2, [r6, #36]
  3618b4:	9304      	str	r3, [sp, #16]
  3618b6:	4693      	mov	fp, r2
  3618b8:	6832      	ldr	r2, [r6, #0]
  3618ba:	9203      	str	r2, [sp, #12]
  3618bc:	6ab3      	ldr	r3, [r6, #40]
  3618be:	4a9b      	ldr	r2, [pc, #620]	(361b2c <_ZN7Widgets7Mission18UpdateLocalizationEv+0x310>)
  3618c0:	9301      	str	r3, [sp, #4]
  3618c2:	68f6      	ldr	r6, [r6, #12]
  3618c4:	1c13      	adds	r3, r2, #0
  3618c6:	445b      	add	r3, fp
  3618c8:	9602      	str	r6, [sp, #8]
  3618ca:	1e5a      	subs	r2, r3, #1
  3618cc:	4193      	sbcs	r3, r2
  3618ce:	4998      	ldr	r1, [pc, #608]	(361b30 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x314>)
  3618d0:	7723      	strb	r3, [r4, #28]
  3618d2:	68a0      	ldr	r0, [r4, #8]
  3618d4:	1869      	adds	r1, r5, r1
  3618d6:	464a      	mov	r2, r9
  3618d8:	f050 f82c 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  3618dc:	4653      	mov	r3, sl
  3618de:	18e9      	adds	r1, r5, r3
  3618e0:	68a0      	ldr	r0, [r4, #8]
  3618e2:	7f22      	ldrb	r2, [r4, #28]
  3618e4:	f050 f826 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  3618e8:	4e92      	ldr	r6, [pc, #584]	(361b34 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x318>)
  3618ea:	4a93      	ldr	r2, [pc, #588]	(361b38 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x31c>)
  3618ec:	68a0      	ldr	r0, [r4, #8]
  3618ee:	19ae      	adds	r6, r5, r6
  3618f0:	18a9      	adds	r1, r5, r2
  3618f2:	4692      	mov	sl, r2
  3618f4:	7f22      	ldrb	r2, [r4, #28]
  3618f6:	f050 f81d 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  3618fa:	68a0      	ldr	r0, [r4, #8]
  3618fc:	7f22      	ldrb	r2, [r4, #28]
  3618fe:	1c31      	adds	r1, r6, #0
  361900:	f050 f818 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  361904:	68a0      	ldr	r0, [r4, #8]
  361906:	7f22      	ldrb	r2, [r4, #28]
  361908:	1c31      	adds	r1, r6, #0
  36190a:	f050 f813 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  36190e:	7f23      	ldrb	r3, [r4, #28]
  361910:	2b00      	cmp	r3, #0
  361912:	d109      	bne.n	361928 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x10c>
  361914:	4640      	mov	r0, r8
  361916:	f76a fa6d 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  36191a:	b009      	add	sp, #36
  36191c:	bc3c      	pop	{r2, r3, r4, r5}
  36191e:	4690      	mov	r8, r2
  361920:	4699      	mov	r9, r3
  361922:	46a2      	mov	sl, r4
  361924:	46ab      	mov	fp, r5
  361926:	bdf0      	pop	{r4, r5, r6, r7, pc}
  361928:	68a3      	ldr	r3, [r4, #8]
  36192a:	9905      	ldr	r1, [sp, #20]
  36192c:	1c38      	adds	r0, r7, #0
  36192e:	4699      	mov	r9, r3
  361930:	f005 f81e 	bl	366970 <_ZNK13StringManager9getStringEi>
  361934:	4981      	ldr	r1, [pc, #516]	(361b3c <_ZN7Widgets7Mission18UpdateLocalizationEv+0x320>)
  361936:	1c02      	adds	r2, r0, #0
  361938:	2301      	movs	r3, #1
  36193a:	4648      	mov	r0, r9
  36193c:	1869      	adds	r1, r5, r1
  36193e:	f050 f84b 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  361942:	68a2      	ldr	r2, [r4, #8]
  361944:	497e      	ldr	r1, [pc, #504]	(361b40 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x324>)
  361946:	1c38      	adds	r0, r7, #0
  361948:	4691      	mov	r9, r2
  36194a:	f005 f811 	bl	366970 <_ZNK13StringManager9getStringEi>
  36194e:	497d      	ldr	r1, [pc, #500]	(361b44 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x328>)
  361950:	1c02      	adds	r2, r0, #0
  361952:	2301      	movs	r3, #1
  361954:	4648      	mov	r0, r9
  361956:	1869      	adds	r1, r5, r1
  361958:	f050 f83e 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  36195c:	68a3      	ldr	r3, [r4, #8]
  36195e:	4659      	mov	r1, fp
  361960:	1c38      	adds	r0, r7, #0
  361962:	4699      	mov	r9, r3
  361964:	f005 f804 	bl	366970 <_ZNK13StringManager9getStringEi>
  361968:	1c31      	adds	r1, r6, #0
  36196a:	1c02      	adds	r2, r0, #0
  36196c:	2301      	movs	r3, #1
  36196e:	4648      	mov	r0, r9
  361970:	f050 f832 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  361974:	68a2      	ldr	r2, [r4, #8]
  361976:	4974      	ldr	r1, [pc, #464]	(361b48 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x32c>)
  361978:	1c38      	adds	r0, r7, #0
  36197a:	4691      	mov	r9, r2
  36197c:	f004 fff8 	bl	366970 <_ZNK13StringManager9getStringEi>
  361980:	4e72      	ldr	r6, [pc, #456]	(361b4c <_ZN7Widgets7Mission18UpdateLocalizationEv+0x330>)
  361982:	2301      	movs	r3, #1
  361984:	1c02      	adds	r2, r0, #0
  361986:	19ae      	adds	r6, r5, r6
  361988:	4648      	mov	r0, r9
  36198a:	1c31      	adds	r1, r6, #0
  36198c:	f050 f824 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  361990:	1c31      	adds	r1, r6, #0
  361992:	4e6f      	ldr	r6, [pc, #444]	(361b50 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x334>)
  361994:	68a0      	ldr	r0, [r4, #8]
  361996:	2201      	movs	r2, #1
  361998:	19ae      	adds	r6, r5, r6
  36199a:	f04f ffcb 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  36199e:	1c31      	adds	r1, r6, #0
  3619a0:	2201      	movs	r2, #1
  3619a2:	68a0      	ldr	r0, [r4, #8]
  3619a4:	f04f ffc6 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  3619a8:	68a3      	ldr	r3, [r4, #8]
  3619aa:	9904      	ldr	r1, [sp, #16]
  3619ac:	1c38      	adds	r0, r7, #0
  3619ae:	4699      	mov	r9, r3
  3619b0:	f004 ffde 	bl	366970 <_ZNK13StringManager9getStringEi>
  3619b4:	1c31      	adds	r1, r6, #0
  3619b6:	4e67      	ldr	r6, [pc, #412]	(361b54 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x338>)
  3619b8:	2301      	movs	r3, #1
  3619ba:	1c02      	adds	r2, r0, #0
  3619bc:	19ae      	adds	r6, r5, r6
  3619be:	4648      	mov	r0, r9
  3619c0:	f050 f80a 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  3619c4:	1c31      	adds	r1, r6, #0
  3619c6:	68a0      	ldr	r0, [r4, #8]
  3619c8:	2201      	movs	r2, #1
  3619ca:	f04f ffb3 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  3619ce:	68a2      	ldr	r2, [r4, #8]
  3619d0:	4961      	ldr	r1, [pc, #388]	(361b58 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x33c>)
  3619d2:	1c38      	adds	r0, r7, #0
  3619d4:	4691      	mov	r9, r2
  3619d6:	f004 ffcb 	bl	366970 <_ZNK13StringManager9getStringEi>
  3619da:	1c31      	adds	r1, r6, #0
  3619dc:	4e5f      	ldr	r6, [pc, #380]	(361b5c <_ZN7Widgets7Mission18UpdateLocalizationEv+0x340>)
  3619de:	1c02      	adds	r2, r0, #0
  3619e0:	2301      	movs	r3, #1
  3619e2:	4648      	mov	r0, r9
  3619e4:	19ae      	adds	r6, r5, r6
  3619e6:	f04f fff7 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  3619ea:	1c31      	adds	r1, r6, #0
  3619ec:	2201      	movs	r2, #1
  3619ee:	68a0      	ldr	r0, [r4, #8]
  3619f0:	f04f ffa0 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  3619f4:	68a3      	ldr	r3, [r4, #8]
  3619f6:	9901      	ldr	r1, [sp, #4]
  3619f8:	1c38      	adds	r0, r7, #0
  3619fa:	4699      	mov	r9, r3
  3619fc:	f004 ffb8 	bl	366970 <_ZNK13StringManager9getStringEi>
  361a00:	1c31      	adds	r1, r6, #0
  361a02:	4e57      	ldr	r6, [pc, #348]	(361b60 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x344>)
  361a04:	2301      	movs	r3, #1
  361a06:	1c02      	adds	r2, r0, #0
  361a08:	19ae      	adds	r6, r5, r6
  361a0a:	4648      	mov	r0, r9
  361a0c:	f04f ffe4 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  361a10:	1c31      	adds	r1, r6, #0
  361a12:	68a0      	ldr	r0, [r4, #8]
  361a14:	2201      	movs	r2, #1
  361a16:	f04f ff8d 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  361a1a:	68a2      	ldr	r2, [r4, #8]
  361a1c:	4951      	ldr	r1, [pc, #324]	(361b64 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x348>)
  361a1e:	1c38      	adds	r0, r7, #0
  361a20:	4691      	mov	r9, r2
  361a22:	f004 ffa5 	bl	366970 <_ZNK13StringManager9getStringEi>
  361a26:	1c31      	adds	r1, r6, #0
  361a28:	4e4f      	ldr	r6, [pc, #316]	(361b68 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x34c>)
  361a2a:	1c02      	adds	r2, r0, #0
  361a2c:	2301      	movs	r3, #1
  361a2e:	4648      	mov	r0, r9
  361a30:	19ae      	adds	r6, r5, r6
  361a32:	f04f ffd1 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  361a36:	68a0      	ldr	r0, [r4, #8]
  361a38:	1c31      	adds	r1, r6, #0
  361a3a:	2201      	movs	r2, #1
  361a3c:	f04f ff7a 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  361a40:	68a3      	ldr	r3, [r4, #8]
  361a42:	9903      	ldr	r1, [sp, #12]
  361a44:	2200      	movs	r2, #0
  361a46:	4699      	mov	r9, r3
  361a48:	1c38      	adds	r0, r7, #0
  361a4a:	2301      	movs	r3, #1
  361a4c:	f004 fa94 	bl	365f78 <_ZNK13StringManager12formatAmountEibb>
  361a50:	1c31      	adds	r1, r6, #0
  361a52:	1c02      	adds	r2, r0, #0
  361a54:	2301      	movs	r3, #1
  361a56:	4648      	mov	r0, r9
  361a58:	f04f ffbe 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  361a5c:	4943      	ldr	r1, [pc, #268]	(361b6c <_ZN7Widgets7Mission18UpdateLocalizationEv+0x350>)
  361a5e:	9802      	ldr	r0, [sp, #8]
  361a60:	1869      	adds	r1, r5, r1
  361a62:	f71c eefc 	blx	27e85c <_stack+0x1fe85c>
  361a66:	2800      	cmp	r0, #0
  361a68:	d034      	beq.n	361ad4 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x2b8>
  361a6a:	4941      	ldr	r1, [pc, #260]	(361b70 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x354>)
  361a6c:	4a41      	ldr	r2, [pc, #260]	(361b74 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x358>)
  361a6e:	68a0      	ldr	r0, [r4, #8]
  361a70:	1869      	adds	r1, r5, r1
  361a72:	18aa      	adds	r2, r5, r2
  361a74:	2300      	movs	r3, #0
  361a76:	f04f ffaf 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  361a7a:	4652      	mov	r2, sl
  361a7c:	18a9      	adds	r1, r5, r2
  361a7e:	68a0      	ldr	r0, [r4, #8]
  361a80:	9a02      	ldr	r2, [sp, #8]
  361a82:	2300      	movs	r3, #0
  361a84:	f051 fe5c 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  361a88:	e744      	b.n	361914 <_ZN7Widgets7Mission18UpdateLocalizationEv+0xf8>
  361a8a:	4a26      	ldr	r2, [pc, #152]	(361b24 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x308>)
  361a8c:	2300      	movs	r3, #0
  361a8e:	9205      	str	r2, [sp, #20]
  361a90:	4a38      	ldr	r2, [pc, #224]	(361b74 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x358>)
  361a92:	9303      	str	r3, [sp, #12]
  361a94:	18aa      	adds	r2, r5, r2
  361a96:	9202      	str	r2, [sp, #8]
  361a98:	4a37      	ldr	r2, [pc, #220]	(361b78 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x35c>)
  361a9a:	9201      	str	r2, [sp, #4]
  361a9c:	9204      	str	r2, [sp, #16]
  361a9e:	4693      	mov	fp, r2
  361aa0:	4a21      	ldr	r2, [pc, #132]	(361b28 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x30c>)
  361aa2:	4692      	mov	sl, r2
  361aa4:	e713      	b.n	3618ce <_ZN7Widgets7Mission18UpdateLocalizationEv+0xb2>
  361aa6:	6962      	ldr	r2, [r4, #20]
  361aa8:	4640      	mov	r0, r8
  361aaa:	4692      	mov	sl, r2
  361aac:	f769 fbee 	bl	2cb28c <_ZN8SaveGame11GetMiniSaveEv>
  361ab0:	69c3      	ldr	r3, [r0, #28]
  361ab2:	459a      	cmp	sl, r3
  361ab4:	d000      	beq.n	361ab8 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x29c>
  361ab6:	e6df      	b.n	361878 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x5c>
  361ab8:	4640      	mov	r0, r8
  361aba:	f769 fbe7 	bl	2cb28c <_ZN8SaveGame11GetMiniSaveEv>
  361abe:	69c0      	ldr	r0, [r0, #28]
  361ac0:	f786 f8f6 	bl	2e7cb0 <_ZNK6Script12getMissionIDEv>
  361ac4:	1c01      	adds	r1, r0, #0
  361ac6:	1c30      	adds	r0, r6, #0
  361ac8:	f783 f8e0 	bl	2e4c8c <_ZNK7Mission7missionEi>
  361acc:	4b2b      	ldr	r3, [pc, #172]	(361b7c <_ZN7Widgets7Mission18UpdateLocalizationEv+0x360>)
  361ace:	1c06      	adds	r6, r0, #0
  361ad0:	9305      	str	r3, [sp, #20]
  361ad2:	e6e2      	b.n	36189a <_ZN7Widgets7Mission18UpdateLocalizationEv+0x7e>
  361ad4:	4926      	ldr	r1, [pc, #152]	(361b70 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x354>)
  361ad6:	4a2a      	ldr	r2, [pc, #168]	(361b80 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x364>)
  361ad8:	68a0      	ldr	r0, [r4, #8]
  361ada:	1869      	adds	r1, r5, r1
  361adc:	18aa      	adds	r2, r5, r2
  361ade:	2300      	movs	r3, #0
  361ae0:	f04f ff7a 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  361ae4:	e7c9      	b.n	361a7a <_ZN7Widgets7Mission18UpdateLocalizationEv+0x25e>
  361ae6:	2800      	cmp	r0, #0
  361ae8:	d0cf      	beq.n	361a8a <_ZN7Widgets7Mission18UpdateLocalizationEv+0x26e>
  361aea:	1c30      	adds	r0, r6, #0
  361aec:	f783 f934 	bl	2e4d58 <_ZNK7Mission12failureCountEv>
  361af0:	2800      	cmp	r0, #0
  361af2:	dd0a      	ble.n	361b0a <_ZN7Widgets7Mission18UpdateLocalizationEv+0x2ee>
  361af4:	6960      	ldr	r0, [r4, #20]
  361af6:	f786 f8db 	bl	2e7cb0 <_ZNK6Script12getMissionIDEv>
  361afa:	1c01      	adds	r1, r0, #0
  361afc:	1c30      	adds	r0, r6, #0
  361afe:	f783 f8c5 	bl	2e4c8c <_ZNK7Mission7missionEi>
  361b02:	4a20      	ldr	r2, [pc, #128]	(361b84 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x368>)
  361b04:	1c06      	adds	r6, r0, #0
  361b06:	9205      	str	r2, [sp, #20]
  361b08:	e6c7      	b.n	36189a <_ZN7Widgets7Mission18UpdateLocalizationEv+0x7e>
  361b0a:	1c30      	adds	r0, r6, #0
  361b0c:	f783 f920 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  361b10:	2804      	cmp	r0, #4
  361b12:	d0ef      	beq.n	361af4 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x2d8>
  361b14:	6960      	ldr	r0, [r4, #20]
  361b16:	e6b4      	b.n	361882 <_ZN7Widgets7Mission18UpdateLocalizationEv+0x66>
  361b18:	000179e0 	.word	0x000179e0
  361b1c:	00312344 	.word	0x00312344
  361b20:	fff4f984 	.word	0xfff4f984
  361b24:	00001043 	.word	0x00001043
  361b28:	fff50d0c 	.word	0xfff50d0c
  361b2c:	ffffefac 	.word	0xffffefac
  361b30:	fff50d2c 	.word	0xfff50d2c
  361b34:	fff50d64 	.word	0xfff50d64
  361b38:	fff50d4c 	.word	0xfff50d4c
  361b3c:	fff50d80 	.word	0xfff50d80
  361b40:	00001045 	.word	0x00001045
  361b44:	fff50da4 	.word	0xfff50da4
  361b48:	00001047 	.word	0x00001047
  361b4c:	fff4f9ac 	.word	0xfff4f9ac
  361b50:	fff50dc8 	.word	0xfff50dc8
  361b54:	fff50de8 	.word	0xfff50de8
  361b58:	00001048 	.word	0x00001048
  361b5c:	fff50e04 	.word	0xfff50e04
  361b60:	fff50e20 	.word	0xfff50e20
  361b64:	0000104b 	.word	0x0000104b
  361b68:	fff50e44 	.word	0xfff50e44
  361b6c:	fff50e68 	.word	0xfff50e68
  361b70:	fff50e70 	.word	0xfff50e70
  361b74:	fff87614 	.word	0xfff87614
  361b78:	00001054 	.word	0x00001054
  361b7c:	00001046 	.word	0x00001046
  361b80:	fff60d90 	.word	0xfff60d90
  361b84:	00001044 	.word	0x00001044
