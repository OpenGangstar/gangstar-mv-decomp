/* _Z14buildBatchMeshv
 * buildBatchMesh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61178
 * Address: 0x0028783d  Size: 0x314
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:buildBatchMesh; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61178
 * Status: analysis listing
 */

0028783c <_Z14buildBatchMeshv>:
  28783c:	b5f0      	push	{r4, r5, r6, r7, lr}
  28783e:	465f      	mov	r7, fp
  287840:	4656      	mov	r6, sl
  287842:	464d      	mov	r5, r9
  287844:	4644      	mov	r4, r8
  287846:	b4f0      	push	{r4, r5, r6, r7}
  287848:	b093      	sub	sp, #76
  28784a:	f7fa fddd 	bl	282408 <_ZN11Application11GetInstanceEv>
  28784e:	4bae      	ldr	r3, [pc, #696]	(287b08 <_Z14buildBatchMeshv+0x2cc>)
  287850:	2480      	movs	r4, #128
  287852:	4fae      	ldr	r7, [pc, #696]	(287b0c <_Z14buildBatchMeshv+0x2d0>)
  287854:	58c3      	ldr	r3, [r0, r3]
  287856:	ad09      	add	r5, sp, #36
  287858:	447f      	add	r7, pc
  28785a:	691a      	ldr	r2, [r3, #16]
  28785c:	4699      	mov	r9, r3
  28785e:	69de      	ldr	r6, [r3, #28]
  287860:	4690      	mov	r8, r2
  287862:	f02c f861 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  287866:	f02b fdb5 	bl	2b33d4 <_ZN16SceneNodeManager5setupEv>
  28786a:	4642      	mov	r2, r8
  28786c:	6813      	ldr	r3, [r2, #0]
  28786e:	2180      	movs	r1, #128
  287870:	4640      	mov	r0, r8
  287872:	591b      	ldr	r3, [r3, r4]
  287874:	0049      	lsls	r1, r1, #1
  287876:	2201      	movs	r2, #1
  287878:	4798      	blx	r3
  28787a:	4642      	mov	r2, r8
  28787c:	6813      	ldr	r3, [r2, #0]
  28787e:	4640      	mov	r0, r8
  287880:	2110      	movs	r1, #16
  287882:	591b      	ldr	r3, [r3, r4]
  287884:	2201      	movs	r2, #1
  287886:	4798      	blx	r3
  287888:	4642      	mov	r2, r8
  28788a:	23e0      	movs	r3, #224
  28788c:	58d3      	ldr	r3, [r2, r3]
  28788e:	2101      	movs	r1, #1
  287890:	2004      	movs	r0, #4
  287892:	6f5a      	ldr	r2, [r3, #116]
  287894:	438a      	bics	r2, r1
  287896:	675a      	str	r2, [r3, #116]
  287898:	4b9d      	ldr	r3, [pc, #628]	(287b10 <_Z14buildBatchMeshv+0x2d4>)
  28789a:	4a9e      	ldr	r2, [pc, #632]	(287b14 <_Z14buildBatchMeshv+0x2d8>)
  28789c:	18f9      	adds	r1, r7, r3
  28789e:	469b      	mov	fp, r3
  2878a0:	2301      	movs	r3, #1
  2878a2:	f7f9 fe3d 	bl	281520 <_Z11CustomAllocjPKcii>
  2878a6:	4b9c      	ldr	r3, [pc, #624]	(287b18 <_Z14buildBatchMeshv+0x2dc>)
  2878a8:	58fb      	ldr	r3, [r7, r3]
  2878aa:	3308      	adds	r3, #8
  2878ac:	6003      	str	r3, [r0, #0]
  2878ae:	4b9b      	ldr	r3, [pc, #620]	(287b1c <_Z14buildBatchMeshv+0x2e0>)
  2878b0:	58fb      	ldr	r3, [r7, r3]
  2878b2:	681b      	ldr	r3, [r3, #0]
  2878b4:	6258      	str	r0, [r3, #36]
  2878b6:	f059 ff93 	bl	2e17e0 <_ZN21CStreamTextureManager3GetEv>
  2878ba:	f059 fdb3 	bl	2e1424 <_ZN21CStreamTextureManager4InitEv>
  2878be:	4b98      	ldr	r3, [pc, #608]	(287b20 <_Z14buildBatchMeshv+0x2e4>)
  2878c0:	58fb      	ldr	r3, [r7, r3]
  2878c2:	681c      	ldr	r4, [r3, #0]
  2878c4:	f7fd fbb2 	bl	28502c <_ZN12CGameFactory11getInstanceEv>
  2878c8:	1c21      	adds	r1, r4, #0
  2878ca:	1c02      	adds	r2, r0, #0
  2878cc:	4640      	mov	r0, r8
  2878ce:	f1ee f879 	bl	4759c4 <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcPNS0_15CColladaFactoryE>
  2878d2:	2300      	movs	r3, #0
  2878d4:	606b      	str	r3, [r5, #4]
  2878d6:	60ab      	str	r3, [r5, #8]
  2878d8:	1c2a      	adds	r2, r5, #0
  2878da:	4992      	ldr	r1, [pc, #584]	(287b24 <_Z14buildBatchMeshv+0x2e8>)
  2878dc:	9309      	str	r3, [sp, #36]
  2878de:	4682      	mov	sl, r0
  2878e0:	f163 f856 	bl	3ea990 <_ZN6glitch5scene10ISceneNode21getSceneNodesFromTypeENS0_17E_SCENE_NODE_TYPEERSt6vectorIPS1_NS_4core10SAllocatorIS4_LNS_6memory13E_MEMORY_HINTE0EEEE>
  2878e4:	9b09      	ldr	r3, [sp, #36]
  2878e6:	686a      	ldr	r2, [r5, #4]
  2878e8:	1ad2      	subs	r2, r2, r3
  2878ea:	1092      	asrs	r2, r2, #2
  2878ec:	2a00      	cmp	r2, #0
  2878ee:	d00f      	beq.n	287910 <_Z14buildBatchMeshv+0xd4>
  2878f0:	2200      	movs	r2, #0
  2878f2:	2400      	movs	r4, #0
  2878f4:	0092      	lsls	r2, r2, #2
  2878f6:	58d0      	ldr	r0, [r2, r3]
  2878f8:	2100      	movs	r1, #0
  2878fa:	3401      	adds	r4, #1
  2878fc:	6803      	ldr	r3, [r0, #0]
  2878fe:	6c9b      	ldr	r3, [r3, #72]
  287900:	4798      	blx	r3
  287902:	682b      	ldr	r3, [r5, #0]
  287904:	6869      	ldr	r1, [r5, #4]
  287906:	1c22      	adds	r2, r4, #0
  287908:	1ac9      	subs	r1, r1, r3
  28790a:	1089      	asrs	r1, r1, #2
  28790c:	42a1      	cmp	r1, r4
  28790e:	d8f1      	bhi.n	2878f4 <_Z14buildBatchMeshv+0xb8>
  287910:	465a      	mov	r2, fp
  287912:	18bd      	adds	r5, r7, r2
  287914:	20c8      	movs	r0, #200
  287916:	22be      	movs	r2, #190
  287918:	2301      	movs	r3, #1
  28791a:	1c29      	adds	r1, r5, #0
  28791c:	0092      	lsls	r2, r2, #2
  28791e:	0040      	lsls	r0, r0, #1
  287920:	f7f9 fdfe 	bl	281520 <_Z11CustomAllocjPKcii>
  287924:	2100      	movs	r1, #0
  287926:	1c04      	adds	r4, r0, #0
  287928:	f15f ffb0 	bl	3e788c <_ZN6glitch5scene29CDummyTransformationSceneNodeC1Ei>
  28792c:	4b7e      	ldr	r3, [pc, #504]	(287b28 <_Z14buildBatchMeshv+0x2ec>)
  28792e:	58fb      	ldr	r3, [r7, r3]
  287930:	781b      	ldrb	r3, [r3, #0]
  287932:	2b00      	cmp	r3, #0
  287934:	d100      	bne.n	287938 <_Z14buildBatchMeshv+0xfc>
  287936:	e0e1      	b.n	287afc <_Z14buildBatchMeshv+0x2c0>
  287938:	f7fd ff72 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  28793c:	497b      	ldr	r1, [pc, #492]	(287b2c <_Z14buildBatchMeshv+0x2f0>)
  28793e:	1c03      	adds	r3, r0, #0
  287940:	2201      	movs	r2, #1
  287942:	1879      	adds	r1, r7, r1
  287944:	4640      	mov	r0, r8
  287946:	f1ee f881 	bl	475a4c <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcbPNS0_15CColladaFactoryE>
  28794a:	9005      	str	r0, [sp, #20]
  28794c:	20ac      	movs	r0, #172
  28794e:	4a78      	ldr	r2, [pc, #480]	(287b30 <_Z14buildBatchMeshv+0x2f4>)
  287950:	1c29      	adds	r1, r5, #0
  287952:	2301      	movs	r3, #1
  287954:	0040      	lsls	r0, r0, #1
  287956:	f7f9 fde3 	bl	281520 <_Z11CustomAllocjPKcii>
  28795a:	2101      	movs	r1, #1
  28795c:	1c05      	adds	r5, r0, #0
  28795e:	f160 fbe7 	bl	3e8130 <_ZN6glitch5scene15CLightSceneNodeC1Eb>
  287962:	6870      	ldr	r0, [r6, #4]
  287964:	9905      	ldr	r1, [sp, #20]
  287966:	6803      	ldr	r3, [r0, #0]
  287968:	6ddb      	ldr	r3, [r3, #92]
  28796a:	4798      	blx	r3
  28796c:	6870      	ldr	r0, [r6, #4]
  28796e:	1c29      	adds	r1, r5, #0
  287970:	6803      	ldr	r3, [r0, #0]
  287972:	6ddb      	ldr	r3, [r3, #92]
  287974:	4798      	blx	r3
  287976:	496f      	ldr	r1, [pc, #444]	(287b34 <_Z14buildBatchMeshv+0x2f8>)
  287978:	9805      	ldr	r0, [sp, #20]
  28797a:	1879      	adds	r1, r7, r1
  28797c:	f162 feba 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  287980:	2800      	cmp	r0, #0
  287982:	d003      	beq.n	28798c <_Z14buildBatchMeshv+0x150>
  287984:	6803      	ldr	r3, [r0, #0]
  287986:	1c21      	adds	r1, r4, #0
  287988:	6ddb      	ldr	r3, [r3, #92]
  28798a:	4798      	blx	r3
  28798c:	465b      	mov	r3, fp
  28798e:	18fb      	adds	r3, r7, r3
  287990:	1c19      	adds	r1, r3, #0
  287992:	4a69      	ldr	r2, [pc, #420]	(287b38 <_Z14buildBatchMeshv+0x2fc>)
  287994:	9305      	str	r3, [sp, #20]
  287996:	2088      	movs	r0, #136
  287998:	2301      	movs	r3, #1
  28799a:	f7f9 fdc1 	bl	281520 <_Z11CustomAllocjPKcii>
  28799e:	2130      	movs	r1, #48
  2879a0:	1c04      	adds	r4, r0, #0
  2879a2:	f167 fa2f 	bl	3eee04 <_ZN6glitch5scene10CBatchMeshC2Ej>
  2879a6:	4b65      	ldr	r3, [pc, #404]	(287b3c <_Z14buildBatchMeshv+0x300>)
  2879a8:	2500      	movs	r5, #0
  2879aa:	67e5      	str	r5, [r4, #124]
  2879ac:	58fb      	ldr	r3, [r7, r3]
  2879ae:	aa0e      	add	r2, sp, #56
  2879b0:	2086      	movs	r0, #134
  2879b2:	3308      	adds	r3, #8
  2879b4:	6023      	str	r3, [r4, #0]
  2879b6:	2380      	movs	r3, #128
  2879b8:	50e5      	str	r5, [r4, r3]
  2879ba:	2384      	movs	r3, #132
  2879bc:	50e5      	str	r5, [r4, r3]
  2879be:	9411      	str	r4, [sp, #68]
  2879c0:	6863      	ldr	r3, [r4, #4]
  2879c2:	4693      	mov	fp, r2
  2879c4:	0080      	lsls	r0, r0, #2
  2879c6:	3301      	adds	r3, #1
  2879c8:	6063      	str	r3, [r4, #4]
  2879ca:	2330      	movs	r3, #48
  2879cc:	6053      	str	r3, [r2, #4]
  2879ce:	930e      	str	r3, [sp, #56]
  2879d0:	9905      	ldr	r1, [sp, #20]
  2879d2:	4a5b      	ldr	r2, [pc, #364]	(287b40 <_Z14buildBatchMeshv+0x304>)
  2879d4:	2301      	movs	r3, #1
  2879d6:	f7f9 fda3 	bl	281520 <_Z11CustomAllocjPKcii>
  2879da:	ab11      	add	r3, sp, #68
  2879dc:	9300      	str	r3, [sp, #0]
  2879de:	2301      	movs	r3, #1
  2879e0:	2202      	movs	r2, #2
  2879e2:	4659      	mov	r1, fp
  2879e4:	425b      	negs	r3, r3
  2879e6:	1c04      	adds	r4, r0, #0
  2879e8:	f04d fa66 	bl	2d4eb8 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE>
  2879ec:	6870      	ldr	r0, [r6, #4]
  2879ee:	1c21      	adds	r1, r4, #0
  2879f0:	6803      	ldr	r3, [r0, #0]
  2879f2:	6ddb      	ldr	r3, [r3, #92]
  2879f4:	4798      	blx	r3
  2879f6:	ab0c      	add	r3, sp, #48
  2879f8:	1c18      	adds	r0, r3, #0
  2879fa:	1c31      	adds	r1, r6, #0
  2879fc:	469b      	mov	fp, r3
  2879fe:	f007 f8a9 	bl	28eb54 <_ZN27SCustomBatchCompileCallbackC1EPN6glitch5scene13CSceneManagerE>
  287a02:	6870      	ldr	r0, [r6, #4]
  287a04:	2394      	movs	r3, #148
  287a06:	009b      	lsls	r3, r3, #2
  287a08:	54f5      	strb	r5, [r6, r3]
  287a0a:	6803      	ldr	r3, [r0, #0]
  287a0c:	4651      	mov	r1, sl
  287a0e:	6ddb      	ldr	r3, [r3, #92]
  287a10:	4798      	blx	r3
  287a12:	4652      	mov	r2, sl
  287a14:	6813      	ldr	r3, [r2, #0]
  287a16:	3b0c      	subs	r3, #12
  287a18:	6818      	ldr	r0, [r3, #0]
  287a1a:	4450      	add	r0, sl
  287a1c:	f7fa fb66 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  287a20:	6833      	ldr	r3, [r6, #0]
  287a22:	2200      	movs	r2, #0
  287a24:	6871      	ldr	r1, [r6, #4]
  287a26:	6d9b      	ldr	r3, [r3, #88]
  287a28:	9206      	str	r2, [sp, #24]
  287a2a:	1c30      	adds	r0, r6, #0
  287a2c:	469c      	mov	ip, r3
  287a2e:	ab06      	add	r3, sp, #24
  287a30:	605a      	str	r2, [r3, #4]
  287a32:	609a      	str	r2, [r3, #8]
  287a34:	465a      	mov	r2, fp
  287a36:	9200      	str	r2, [sp, #0]
  287a38:	9302      	str	r3, [sp, #8]
  287a3a:	9501      	str	r5, [sp, #4]
  287a3c:	2300      	movs	r3, #0
  287a3e:	1c22      	adds	r2, r4, #0
  287a40:	47e0      	blx	ip
  287a42:	9b11      	ldr	r3, [sp, #68]
  287a44:	9310      	str	r3, [sp, #64]
  287a46:	2b00      	cmp	r3, #0
  287a48:	d002      	beq.n	287a50 <_Z14buildBatchMeshv+0x214>
  287a4a:	685a      	ldr	r2, [r3, #4]
  287a4c:	3201      	adds	r2, #1
  287a4e:	605a      	str	r2, [r3, #4]
  287a50:	a810      	add	r0, sp, #64
  287a52:	f00e fb75 	bl	296140 <_Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE>
  287a56:	9810      	ldr	r0, [sp, #64]
  287a58:	2800      	cmp	r0, #0
  287a5a:	d001      	beq.n	287a60 <_Z14buildBatchMeshv+0x224>
  287a5c:	f7fa fb46 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  287a60:	2394      	movs	r3, #148
  287a62:	009b      	lsls	r3, r3, #2
  287a64:	2201      	movs	r2, #1
  287a66:	54f2      	strb	r2, [r6, r3]
  287a68:	4652      	mov	r2, sl
  287a6a:	6813      	ldr	r3, [r2, #0]
  287a6c:	4650      	mov	r0, sl
  287a6e:	4d35      	ldr	r5, [pc, #212]	(287b44 <_Z14buildBatchMeshv+0x308>)
  287a70:	6e9b      	ldr	r3, [r3, #104]
  287a72:	4798      	blx	r3
  287a74:	2100      	movs	r1, #0
  287a76:	9811      	ldr	r0, [sp, #68]
  287a78:	2200      	movs	r2, #0
  287a7a:	4643      	mov	r3, r8
  287a7c:	f168 ff9a 	bl	3f09b4 <_ZN6glitch5scene10CBatchMesh18quantizeComponentsEbbPNS_5video12IVideoDriverE>
  287a80:	6823      	ldr	r3, [r4, #0]
  287a82:	3b0c      	subs	r3, #12
  287a84:	6818      	ldr	r0, [r3, #0]
  287a86:	1820      	adds	r0, r4, r0
  287a88:	f7fa fb30 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  287a8c:	597c      	ldr	r4, [r7, r5]
  287a8e:	492e      	ldr	r1, [pc, #184]	(287b48 <_Z14buildBatchMeshv+0x30c>)
  287a90:	6820      	ldr	r0, [r4, #0]
  287a92:	1879      	adds	r1, r7, r1
  287a94:	f7f6 efa2 	blx	27e9dc <_stack+0x1fe9dc>
  287a98:	2800      	cmp	r0, #0
  287a9a:	d004      	beq.n	287aa6 <_Z14buildBatchMeshv+0x26a>
  287a9c:	f7f7 ea4a 	blx	27ef34 <_stack+0x1fef34>
  287aa0:	6820      	ldr	r0, [r4, #0]
  287aa2:	f7f6 ee2e 	blx	27e700 <_stack+0x1fe700>
  287aa6:	464b      	mov	r3, r9
  287aa8:	6b58      	ldr	r0, [r3, #52]
  287aaa:	597a      	ldr	r2, [r7, r5]
  287aac:	6803      	ldr	r3, [r0, #0]
  287aae:	6811      	ldr	r1, [r2, #0]
  287ab0:	2200      	movs	r2, #0
  287ab2:	695b      	ldr	r3, [r3, #20]
  287ab4:	4798      	blx	r3
  287ab6:	1c04      	adds	r4, r0, #0
  287ab8:	9811      	ldr	r0, [sp, #68]
  287aba:	2301      	movs	r3, #1
  287abc:	1c21      	adds	r1, r4, #0
  287abe:	6802      	ldr	r2, [r0, #0]
  287ac0:	9300      	str	r3, [sp, #0]
  287ac2:	9301      	str	r3, [sp, #4]
  287ac4:	6b55      	ldr	r5, [r2, #52]
  287ac6:	2300      	movs	r3, #0
  287ac8:	4642      	mov	r2, r8
  287aca:	47a8      	blx	r5
  287acc:	1c20      	adds	r0, r4, #0
  287ace:	f7fa fb0d 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  287ad2:	4b1e      	ldr	r3, [pc, #120]	(287b4c <_Z14buildBatchMeshv+0x310>)
  287ad4:	9811      	ldr	r0, [sp, #68]
  287ad6:	58fb      	ldr	r3, [r7, r3]
  287ad8:	3308      	adds	r3, #8
  287ada:	930c      	str	r3, [sp, #48]
  287adc:	2800      	cmp	r0, #0
  287ade:	d001      	beq.n	287ae4 <_Z14buildBatchMeshv+0x2a8>
  287ae0:	f7fa fb04 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  287ae4:	9809      	ldr	r0, [sp, #36]
  287ae6:	2800      	cmp	r0, #0
  287ae8:	d001      	beq.n	287aee <_Z14buildBatchMeshv+0x2b2>
  287aea:	f7f9 fcb3 	bl	281454 <_Z10GlitchFreePv>
  287aee:	b013      	add	sp, #76
  287af0:	bc3c      	pop	{r2, r3, r4, r5}
  287af2:	4690      	mov	r8, r2
  287af4:	4699      	mov	r9, r3
  287af6:	46a2      	mov	sl, r4
  287af8:	46ab      	mov	fp, r5
  287afa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  287afc:	490d      	ldr	r1, [pc, #52]	(287b34 <_Z14buildBatchMeshv+0x2f8>)
  287afe:	4650      	mov	r0, sl
  287b00:	1879      	adds	r1, r7, r1
  287b02:	f162 fdf7 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  287b06:	e73b      	b.n	287980 <_Z14buildBatchMeshv+0x144>
  287b08:	000179bc 	.word	0x000179bc
  287b0c:	003ec32c 	.word	0x003ec32c
  287b10:	fff43c5c 	.word	0xfff43c5c
  287b14:	000002e1 	.word	0x000002e1
  287b18:	00000824 	.word	0x00000824
  287b1c:	000030f8 	.word	0x000030f8
  287b20:	00001b84 	.word	0x00001b84
  287b24:	7468676c 	.word	0x7468676c
  287b28:	00000b2c 	.word	0x00000b2c
  287b2c:	fff43cc0 	.word	0xfff43cc0
  287b30:	000002fe 	.word	0x000002fe
  287b34:	fff43ccc 	.word	0xfff43ccc
  287b38:	00000313 	.word	0x00000313
  287b3c:	00002abc 	.word	0x00002abc
  287b40:	00000315 	.word	0x00000315
  287b44:	00000c8c 	.word	0x00000c8c
  287b48:	fff43cdc 	.word	0xfff43cdc
  287b4c:	0000150c 	.word	0x0000150c
