/* _ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE
 * SCustomBatchCompileCallback::operator()(glitch::scene::CBatchMesh*, void*, glitch::scene::SCompileInfo const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62713
 * Address: 0x00296b0d  Size: 0xa60
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SCustomBatchCompileCallback
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62713
 * Status: analysis listing
 */

00296b0c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE>:
  296b0c:	b5f0      	push	{r4, r5, r6, r7, lr}
  296b0e:	465f      	mov	r7, fp
  296b10:	4656      	mov	r6, sl
  296b12:	464d      	mov	r5, r9
  296b14:	4644      	mov	r4, r8
  296b16:	b4f0      	push	{r4, r5, r6, r7}
  296b18:	b0c3      	sub	sp, #268
  296b1a:	4cd0      	ldr	r4, [pc, #832]	(296e5c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x350>)
  296b1c:	9201      	str	r2, [sp, #4]
  296b1e:	4ad0      	ldr	r2, [pc, #832]	(296e60 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x354>)
  296b20:	447c      	add	r4, pc
  296b22:	9304      	str	r3, [sp, #16]
  296b24:	58a3      	ldr	r3, [r4, r2]
  296b26:	9200      	str	r2, [sp, #0]
  296b28:	9a01      	ldr	r2, [sp, #4]
  296b2a:	681b      	ldr	r3, [r3, #0]
  296b2c:	4680      	mov	r8, r0
  296b2e:	1c0f      	adds	r7, r1, #0
  296b30:	9341      	str	r3, [sp, #260]
  296b32:	6f0b      	ldr	r3, [r1, #112]
  296b34:	4353      	muls	r3, r2
  296b36:	688a      	ldr	r2, [r1, #8]
  296b38:	2100      	movs	r1, #0
  296b3a:	18d3      	adds	r3, r2, r3
  296b3c:	2200      	movs	r2, #0
  296b3e:	62da      	str	r2, [r3, #44]
  296b40:	6840      	ldr	r0, [r0, #4]
  296b42:	f144 f911 	bl	3dad68 <_ZNK6glitch5scene13CSceneManager22getCurrentRenderedNodeEPPvPi>
  296b46:	1c05      	adds	r5, r0, #0
  296b48:	f152 fd92 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  296b4c:	682b      	ldr	r3, [r5, #0]
  296b4e:	1c28      	adds	r0, r5, #0
  296b50:	6d5b      	ldr	r3, [r3, #84]
  296b52:	4798      	blx	r3
  296b54:	4bc3      	ldr	r3, [pc, #780]	(296e64 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x358>)
  296b56:	1c06      	adds	r6, r0, #0
  296b58:	900b      	str	r0, [sp, #44]
  296b5a:	18e1      	adds	r1, r4, r3
  296b5c:	9303      	str	r3, [sp, #12]
  296b5e:	f7e8 ea56 	blx	27f00c <_stack+0x1ff00c>
  296b62:	2800      	cmp	r0, #0
  296b64:	d100      	bne.n	296b68 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x5c>
  296b66:	e08f      	b.n	296c88 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x17c>
  296b68:	4abf      	ldr	r2, [pc, #764]	(296e68 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x35c>)
  296b6a:	a90b      	add	r1, sp, #44
  296b6c:	58a6      	ldr	r6, [r4, r2]
  296b6e:	9202      	str	r2, [sp, #8]
  296b70:	1c30      	adds	r0, r6, #0
  296b72:	f7ff fb3b 	bl	2961ec <_ZNK9stlp_priv8_Rb_treeISsSt4lessISsESt4pairIKSsjENS_10_Select1stIS5_EENS_11_MapTraitsTIS5_EESaIS5_EE14_M_lower_boundIPKcEEPNS_18_Rb_tree_node_baseERKT_>
  296b76:	4682      	mov	sl, r0
  296b78:	45b2      	cmp	sl, r6
  296b7a:	d012      	beq.n	296ba2 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x96>
  296b7c:	ab3b      	add	r3, sp, #236
  296b7e:	1c18      	adds	r0, r3, #0
  296b80:	990b      	ldr	r1, [sp, #44]
  296b82:	aa0f      	add	r2, sp, #60
  296b84:	469b      	mov	fp, r3
  296b86:	f7f3 fa9b 	bl	28a0c0 <_ZNSsC1EPKcRKSaIcE>
  296b8a:	4651      	mov	r1, sl
  296b8c:	3110      	adds	r1, #16
  296b8e:	4658      	mov	r0, fp
  296b90:	f7ed f8c4 	bl	283d1c <_ZStltIcSt11char_traitsIcESaIcEEbRKSbIT_T0_T1_ES8_>
  296b94:	1c06      	adds	r6, r0, #0
  296b96:	4658      	mov	r0, fp
  296b98:	46d1      	mov	r9, sl
  296b9a:	f7ed f825 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  296b9e:	2e00      	cmp	r6, #0
  296ba0:	d01f      	beq.n	296be2 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0xd6>
  296ba2:	aa35      	add	r2, sp, #212
  296ba4:	4691      	mov	r9, r2
  296ba6:	ae1c      	add	r6, sp, #112
  296ba8:	1c10      	adds	r0, r2, #0
  296baa:	990b      	ldr	r1, [sp, #44]
  296bac:	aa0e      	add	r2, sp, #56
  296bae:	f7f3 fa87 	bl	28a0c0 <_ZNSsC1EPKcRKSaIcE>
  296bb2:	4649      	mov	r1, r9
  296bb4:	1c30      	adds	r0, r6, #0
  296bb6:	f7f3 f815 	bl	289be4 <_ZNSsC1ERKSs>
  296bba:	2300      	movs	r3, #0
  296bbc:	61b3      	str	r3, [r6, #24]
  296bbe:	9a02      	ldr	r2, [sp, #8]
  296bc0:	4653      	mov	r3, sl
  296bc2:	9308      	str	r3, [sp, #32]
  296bc4:	58a1      	ldr	r1, [r4, r2]
  296bc6:	a809      	add	r0, sp, #36
  296bc8:	aa08      	add	r2, sp, #32
  296bca:	1c33      	adds	r3, r6, #0
  296bcc:	f7fe ff8a 	bl	295ae4 <_ZN9stlp_priv8_Rb_treeISsSt4lessISsESt4pairIKSsjENS_10_Select1stIS5_EENS_11_MapTraitsTIS5_EESaIS5_EE13insert_uniqueENS_17_Rb_tree_iteratorIS5_S9_EERKS5_>
  296bd0:	9b09      	ldr	r3, [sp, #36]
  296bd2:	1c30      	adds	r0, r6, #0
  296bd4:	469a      	mov	sl, r3
  296bd6:	f7ed f807 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  296bda:	4648      	mov	r0, r9
  296bdc:	f7ed f804 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  296be0:	46d1      	mov	r9, sl
  296be2:	9a01      	ldr	r2, [sp, #4]
  296be4:	464b      	mov	r3, r9
  296be6:	629a      	str	r2, [r3, #40]
  296be8:	682b      	ldr	r3, [r5, #0]
  296bea:	1c28      	adds	r0, r5, #0
  296bec:	6d5b      	ldr	r3, [r3, #84]
  296bee:	4798      	blx	r3
  296bf0:	4a9e      	ldr	r2, [pc, #632]	(296e6c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x360>)
  296bf2:	18a1      	adds	r1, r4, r2
  296bf4:	4692      	mov	sl, r2
  296bf6:	f7e8 ea0a 	blx	27f00c <_stack+0x1ff00c>
  296bfa:	2800      	cmp	r0, #0
  296bfc:	d100      	bne.n	296c00 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0xf4>
  296bfe:	e07f      	b.n	296d00 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x1f4>
  296c00:	f7f8 fe34 	bl	28f86c <_ZN11SSegmentExt5AllocEv>
  296c04:	1c06      	adds	r6, r0, #0
  296c06:	f7f7 ffc5 	bl	28eb94 <_ZN11SSegmentExtC1Ev>
  296c0a:	9a01      	ldr	r2, [sp, #4]
  296c0c:	6f3b      	ldr	r3, [r7, #112]
  296c0e:	4353      	muls	r3, r2
  296c10:	68ba      	ldr	r2, [r7, #8]
  296c12:	18d3      	adds	r3, r2, r3
  296c14:	62de      	str	r6, [r3, #44]
  296c16:	2200      	movs	r2, #0
  296c18:	5eb3      	ldrsh	r3, [r6, r2]
  296c1a:	2b04      	cmp	r3, #4
  296c1c:	d031      	beq.n	296c82 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x176>
  296c1e:	2303      	movs	r3, #3
  296c20:	8033      	strh	r3, [r6, #0]
  296c22:	1c28      	adds	r0, r5, #0
  296c24:	f152 fd24 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  296c28:	6803      	ldr	r3, [r0, #0]
  296c2a:	6d5b      	ldr	r3, [r3, #84]
  296c2c:	4798      	blx	r3
  296c2e:	4990      	ldr	r1, [pc, #576]	(296e70 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x364>)
  296c30:	1861      	adds	r1, r4, r1
  296c32:	f7e8 e9ec 	blx	27f00c <_stack+0x1ff00c>
  296c36:	2800      	cmp	r0, #0
  296c38:	d047      	beq.n	296cca <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x1be>
  296c3a:	1c28      	adds	r0, r5, #0
  296c3c:	f152 fd18 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  296c40:	f152 fd16 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  296c44:	4f8b      	ldr	r7, [pc, #556]	(296e74 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x368>)
  296c46:	498c      	ldr	r1, [pc, #560]	(296e78 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x36c>)
  296c48:	19e7      	adds	r7, r4, r7
  296c4a:	1861      	adds	r1, r4, r1
  296c4c:	f7f8 ff74 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  296c50:	1c39      	adds	r1, r7, #0
  296c52:	f7f8 ff71 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  296c56:	1e01      	subs	r1, r0, #0
  296c58:	d100      	bne.n	296c5c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x150>
  296c5a:	e0fb      	b.n	296e54 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x348>
  296c5c:	4640      	mov	r0, r8
  296c5e:	9a01      	ldr	r2, [sp, #4]
  296c60:	f7fe fa66 	bl	295130 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv>
  296c64:	6070      	str	r0, [r6, #4]
  296c66:	9a00      	ldr	r2, [sp, #0]
  296c68:	58a3      	ldr	r3, [r4, r2]
  296c6a:	9a41      	ldr	r2, [sp, #260]
  296c6c:	681b      	ldr	r3, [r3, #0]
  296c6e:	429a      	cmp	r2, r3
  296c70:	d000      	beq.n	296c74 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x168>
  296c72:	e2bd      	b.n	2971f0 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x6e4>
  296c74:	b043      	add	sp, #268
  296c76:	bc3c      	pop	{r2, r3, r4, r5}
  296c78:	4690      	mov	r8, r2
  296c7a:	4699      	mov	r9, r3
  296c7c:	46a2      	mov	sl, r4
  296c7e:	46ab      	mov	fp, r5
  296c80:	bdf0      	pop	{r4, r5, r6, r7, pc}
  296c82:	2305      	movs	r3, #5
  296c84:	8033      	strh	r3, [r6, #0]
  296c86:	e7ee      	b.n	296c66 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x15a>
  296c88:	497c      	ldr	r1, [pc, #496]	(296e7c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x370>)
  296c8a:	1c30      	adds	r0, r6, #0
  296c8c:	1861      	adds	r1, r4, r1
  296c8e:	f7e8 e9be 	blx	27f00c <_stack+0x1ff00c>
  296c92:	2800      	cmp	r0, #0
  296c94:	d000      	beq.n	296c98 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x18c>
  296c96:	e767      	b.n	296b68 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x5c>
  296c98:	4979      	ldr	r1, [pc, #484]	(296e80 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x374>)
  296c9a:	1c30      	adds	r0, r6, #0
  296c9c:	1861      	adds	r1, r4, r1
  296c9e:	f7e8 e9b6 	blx	27f00c <_stack+0x1ff00c>
  296ca2:	2800      	cmp	r0, #0
  296ca4:	d000      	beq.n	296ca8 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x19c>
  296ca6:	e75f      	b.n	296b68 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x5c>
  296ca8:	4976      	ldr	r1, [pc, #472]	(296e84 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x378>)
  296caa:	1c30      	adds	r0, r6, #0
  296cac:	1861      	adds	r1, r4, r1
  296cae:	f7e8 e9ae 	blx	27f00c <_stack+0x1ff00c>
  296cb2:	2800      	cmp	r0, #0
  296cb4:	d000      	beq.n	296cb8 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x1ac>
  296cb6:	e757      	b.n	296b68 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x5c>
  296cb8:	4973      	ldr	r1, [pc, #460]	(296e88 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x37c>)
  296cba:	1c30      	adds	r0, r6, #0
  296cbc:	1861      	adds	r1, r4, r1
  296cbe:	f7e8 e9a6 	blx	27f00c <_stack+0x1ff00c>
  296cc2:	2800      	cmp	r0, #0
  296cc4:	d000      	beq.n	296cc8 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x1bc>
  296cc6:	e74f      	b.n	296b68 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x5c>
  296cc8:	e78e      	b.n	296be8 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0xdc>
  296cca:	1c28      	adds	r0, r5, #0
  296ccc:	f152 fcd0 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  296cd0:	4f68      	ldr	r7, [pc, #416]	(296e74 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x368>)
  296cd2:	4969      	ldr	r1, [pc, #420]	(296e78 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x36c>)
  296cd4:	19e7      	adds	r7, r4, r7
  296cd6:	1861      	adds	r1, r4, r1
  296cd8:	f7f8 ff2e 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  296cdc:	1c39      	adds	r1, r7, #0
  296cde:	f7f8 ff2b 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  296ce2:	1e01      	subs	r1, r0, #0
  296ce4:	d1ba      	bne.n	296c5c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x150>
  296ce6:	1c28      	adds	r0, r5, #0
  296ce8:	f152 fcc2 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  296cec:	4967      	ldr	r1, [pc, #412]	(296e8c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x380>)
  296cee:	1861      	adds	r1, r4, r1
  296cf0:	f7f8 ff22 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  296cf4:	1c39      	adds	r1, r7, #0
  296cf6:	f7f8 ff1f 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  296cfa:	1e01      	subs	r1, r0, #0
  296cfc:	d0b3      	beq.n	296c66 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x15a>
  296cfe:	e7ad      	b.n	296c5c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x150>
  296d00:	682b      	ldr	r3, [r5, #0]
  296d02:	1c28      	adds	r0, r5, #0
  296d04:	6d5b      	ldr	r3, [r3, #84]
  296d06:	4798      	blx	r3
  296d08:	4b61      	ldr	r3, [pc, #388]	(296e90 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x384>)
  296d0a:	18e1      	adds	r1, r4, r3
  296d0c:	469b      	mov	fp, r3
  296d0e:	f7e8 e97e 	blx	27f00c <_stack+0x1ff00c>
  296d12:	2800      	cmp	r0, #0
  296d14:	d000      	beq.n	296d18 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x20c>
  296d16:	e773      	b.n	296c00 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0xf4>
  296d18:	682b      	ldr	r3, [r5, #0]
  296d1a:	1c28      	adds	r0, r5, #0
  296d1c:	6d5b      	ldr	r3, [r3, #84]
  296d1e:	4798      	blx	r3
  296d20:	4a5c      	ldr	r2, [pc, #368]	(296e94 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x388>)
  296d22:	18a1      	adds	r1, r4, r2
  296d24:	9205      	str	r2, [sp, #20]
  296d26:	f7e8 e972 	blx	27f00c <_stack+0x1ff00c>
  296d2a:	2800      	cmp	r0, #0
  296d2c:	d010      	beq.n	296d50 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x244>
  296d2e:	f7f8 fd9d 	bl	28f86c <_ZN11SSegmentExt5AllocEv>
  296d32:	1c06      	adds	r6, r0, #0
  296d34:	f7f7 ff2e 	bl	28eb94 <_ZN11SSegmentExtC1Ev>
  296d38:	9a01      	ldr	r2, [sp, #4]
  296d3a:	6f3b      	ldr	r3, [r7, #112]
  296d3c:	4353      	muls	r3, r2
  296d3e:	68ba      	ldr	r2, [r7, #8]
  296d40:	18d3      	adds	r3, r2, r3
  296d42:	62de      	str	r6, [r3, #44]
  296d44:	2200      	movs	r2, #0
  296d46:	5eb3      	ldrsh	r3, [r6, r2]
  296d48:	2b03      	cmp	r3, #3
  296d4a:	d09a      	beq.n	296c82 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x176>
  296d4c:	2304      	movs	r3, #4
  296d4e:	e767      	b.n	296c20 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x114>
  296d50:	682b      	ldr	r3, [r5, #0]
  296d52:	1c28      	adds	r0, r5, #0
  296d54:	6d5b      	ldr	r3, [r3, #84]
  296d56:	4798      	blx	r3
  296d58:	4b4f      	ldr	r3, [pc, #316]	(296e98 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x38c>)
  296d5a:	18e1      	adds	r1, r4, r3
  296d5c:	9302      	str	r3, [sp, #8]
  296d5e:	f7e8 e956 	blx	27f00c <_stack+0x1ff00c>
  296d62:	2800      	cmp	r0, #0
  296d64:	d1e3      	bne.n	296d2e <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x222>
  296d66:	682b      	ldr	r3, [r5, #0]
  296d68:	4e43      	ldr	r6, [pc, #268]	(296e78 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x36c>)
  296d6a:	1c28      	adds	r0, r5, #0
  296d6c:	6d5b      	ldr	r3, [r3, #84]
  296d6e:	4798      	blx	r3
  296d70:	19a1      	adds	r1, r4, r6
  296d72:	f7e8 e94c 	blx	27f00c <_stack+0x1ff00c>
  296d76:	2800      	cmp	r0, #0
  296d78:	d100      	bne.n	296d7c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x270>
  296d7a:	e093      	b.n	296ea4 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x398>
  296d7c:	4b47      	ldr	r3, [pc, #284]	(296e9c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x390>)
  296d7e:	46a1      	mov	r9, r4
  296d80:	44d1      	add	r9, sl
  296d82:	18e3      	adds	r3, r4, r3
  296d84:	9303      	str	r3, [sp, #12]
  296d86:	4b46      	ldr	r3, [pc, #280]	(296ea0 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x394>)
  296d88:	1c2e      	adds	r6, r5, #0
  296d8a:	44a3      	add	fp, r4
  296d8c:	18e3      	adds	r3, r4, r3
  296d8e:	9304      	str	r3, [sp, #16]
  296d90:	9b05      	ldr	r3, [sp, #20]
  296d92:	46aa      	mov	sl, r5
  296d94:	18e3      	adds	r3, r4, r3
  296d96:	9305      	str	r3, [sp, #20]
  296d98:	6833      	ldr	r3, [r6, #0]
  296d9a:	1c30      	adds	r0, r6, #0
  296d9c:	6d5b      	ldr	r3, [r3, #84]
  296d9e:	4798      	blx	r3
  296da0:	4649      	mov	r1, r9
  296da2:	f7e8 e934 	blx	27f00c <_stack+0x1ff00c>
  296da6:	2800      	cmp	r0, #0
  296da8:	d024      	beq.n	296df4 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x2e8>
  296daa:	2501      	movs	r5, #1
  296dac:	1c30      	adds	r0, r6, #0
  296dae:	f152 fc5f 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  296db2:	1e06      	subs	r6, r0, #0
  296db4:	d100      	bne.n	296db8 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x2ac>
  296db6:	e346      	b.n	297446 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x93a>
  296db8:	2d00      	cmp	r5, #0
  296dba:	d0ed      	beq.n	296d98 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x28c>
  296dbc:	9a01      	ldr	r2, [sp, #4]
  296dbe:	6f3b      	ldr	r3, [r7, #112]
  296dc0:	4353      	muls	r3, r2
  296dc2:	68ba      	ldr	r2, [r7, #8]
  296dc4:	18d3      	adds	r3, r2, r3
  296dc6:	2200      	movs	r2, #0
  296dc8:	62da      	str	r2, [r3, #44]
  296dca:	9a01      	ldr	r2, [sp, #4]
  296dcc:	6a39      	ldr	r1, [r7, #32]
  296dce:	00d3      	lsls	r3, r2, #3
  296dd0:	697a      	ldr	r2, [r7, #20]
  296dd2:	18d3      	adds	r3, r2, r3
  296dd4:	681a      	ldr	r2, [r3, #0]
  296dd6:	685b      	ldr	r3, [r3, #4]
  296dd8:	0090      	lsls	r0, r2, #2
  296dda:	1882      	adds	r2, r0, r2
  296ddc:	0092      	lsls	r2, r2, #2
  296dde:	188a      	adds	r2, r1, r2
  296de0:	8992      	ldrh	r2, [r2, #12]
  296de2:	18d3      	adds	r3, r2, r3
  296de4:	6f3a      	ldr	r2, [r7, #112]
  296de6:	4353      	muls	r3, r2
  296de8:	68ba      	ldr	r2, [r7, #8]
  296dea:	18d3      	adds	r3, r2, r3
  296dec:	3320      	adds	r3, #32
  296dee:	2200      	movs	r2, #0
  296df0:	701a      	strb	r2, [r3, #0]
  296df2:	e738      	b.n	296c66 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x15a>
  296df4:	6833      	ldr	r3, [r6, #0]
  296df6:	1c30      	adds	r0, r6, #0
  296df8:	6d5b      	ldr	r3, [r3, #84]
  296dfa:	4798      	blx	r3
  296dfc:	4659      	mov	r1, fp
  296dfe:	f7e8 e906 	blx	27f00c <_stack+0x1ff00c>
  296e02:	2800      	cmp	r0, #0
  296e04:	d1d1      	bne.n	296daa <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x29e>
  296e06:	6833      	ldr	r3, [r6, #0]
  296e08:	1c30      	adds	r0, r6, #0
  296e0a:	6d5b      	ldr	r3, [r3, #84]
  296e0c:	4798      	blx	r3
  296e0e:	9903      	ldr	r1, [sp, #12]
  296e10:	f7e8 e8fc 	blx	27f00c <_stack+0x1ff00c>
  296e14:	2800      	cmp	r0, #0
  296e16:	d1c8      	bne.n	296daa <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x29e>
  296e18:	6833      	ldr	r3, [r6, #0]
  296e1a:	1c30      	adds	r0, r6, #0
  296e1c:	6d5b      	ldr	r3, [r3, #84]
  296e1e:	4798      	blx	r3
  296e20:	9904      	ldr	r1, [sp, #16]
  296e22:	f7e8 e8f4 	blx	27f00c <_stack+0x1ff00c>
  296e26:	2800      	cmp	r0, #0
  296e28:	d1bf      	bne.n	296daa <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x29e>
  296e2a:	6833      	ldr	r3, [r6, #0]
  296e2c:	1c30      	adds	r0, r6, #0
  296e2e:	6d5b      	ldr	r3, [r3, #84]
  296e30:	4798      	blx	r3
  296e32:	9905      	ldr	r1, [sp, #20]
  296e34:	f7e8 e8ea 	blx	27f00c <_stack+0x1ff00c>
  296e38:	2800      	cmp	r0, #0
  296e3a:	d1b6      	bne.n	296daa <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x29e>
  296e3c:	6833      	ldr	r3, [r6, #0]
  296e3e:	1c30      	adds	r0, r6, #0
  296e40:	2500      	movs	r5, #0
  296e42:	6d5b      	ldr	r3, [r3, #84]
  296e44:	4798      	blx	r3
  296e46:	9a02      	ldr	r2, [sp, #8]
  296e48:	18a1      	adds	r1, r4, r2
  296e4a:	f7e8 e8e0 	blx	27f00c <_stack+0x1ff00c>
  296e4e:	2800      	cmp	r0, #0
  296e50:	d1ab      	bne.n	296daa <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x29e>
  296e52:	e7ab      	b.n	296dac <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x2a0>
  296e54:	1c28      	adds	r0, r5, #0
  296e56:	f152 fc0b 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  296e5a:	e745      	b.n	296ce8 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x1dc>
  296e5c:	003dd064 	.word	0x003dd064
  296e60:	00002ec8 	.word	0x00002ec8
  296e64:	fff44994 	.word	0xfff44994
  296e68:	000034e4 	.word	0x000034e4
  296e6c:	fff449c4 	.word	0xfff449c4
  296e70:	fff449cc 	.word	0xfff449cc
  296e74:	fff47a0c 	.word	0xfff47a0c
  296e78:	fff44844 	.word	0xfff44844
  296e7c:	fff449a0 	.word	0xfff449a0
  296e80:	fff449ac 	.word	0xfff449ac
  296e84:	fff449b4 	.word	0xfff449b4
  296e88:	fff449bc 	.word	0xfff449bc
  296e8c:	fff5cd98 	.word	0xfff5cd98
  296e90:	fff55920 	.word	0xfff55920
  296e94:	fff440dc 	.word	0xfff440dc
  296e98:	fff449d4 	.word	0xfff449d4
  296e9c:	fff449dc 	.word	0xfff449dc
  296ea0:	fff449e8 	.word	0xfff449e8
  296ea4:	682b      	ldr	r3, [r5, #0]
  296ea6:	1c28      	adds	r0, r5, #0
  296ea8:	6d5b      	ldr	r3, [r3, #84]
  296eaa:	4798      	blx	r3
  296eac:	49d1      	ldr	r1, [pc, #836]	(2971f4 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x6e8>)
  296eae:	1861      	adds	r1, r4, r1
  296eb0:	f7e8 e8ac 	blx	27f00c <_stack+0x1ff00c>
  296eb4:	2800      	cmp	r0, #0
  296eb6:	d000      	beq.n	296eba <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x3ae>
  296eb8:	e760      	b.n	296d7c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x270>
  296eba:	682b      	ldr	r3, [r5, #0]
  296ebc:	1c28      	adds	r0, r5, #0
  296ebe:	6d5b      	ldr	r3, [r3, #84]
  296ec0:	4798      	blx	r3
  296ec2:	4bcd      	ldr	r3, [pc, #820]	(2971f8 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x6ec>)
  296ec4:	18e1      	adds	r1, r4, r3
  296ec6:	4699      	mov	r9, r3
  296ec8:	f7e8 e8a0 	blx	27f00c <_stack+0x1ff00c>
  296ecc:	2800      	cmp	r0, #0
  296ece:	d000      	beq.n	296ed2 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x3c6>
  296ed0:	e754      	b.n	296d7c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x270>
  296ed2:	682b      	ldr	r3, [r5, #0]
  296ed4:	1c28      	adds	r0, r5, #0
  296ed6:	6d5b      	ldr	r3, [r3, #84]
  296ed8:	4798      	blx	r3
  296eda:	49c8      	ldr	r1, [pc, #800]	(2971fc <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x6f0>)
  296edc:	1861      	adds	r1, r4, r1
  296ede:	f7e8 e896 	blx	27f00c <_stack+0x1ff00c>
  296ee2:	2800      	cmp	r0, #0
  296ee4:	d000      	beq.n	296ee8 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x3dc>
  296ee6:	e749      	b.n	296d7c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x270>
  296ee8:	682b      	ldr	r3, [r5, #0]
  296eea:	1c28      	adds	r0, r5, #0
  296eec:	6d5b      	ldr	r3, [r3, #84]
  296eee:	4798      	blx	r3
  296ef0:	49c3      	ldr	r1, [pc, #780]	(297200 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x6f4>)
  296ef2:	1861      	adds	r1, r4, r1
  296ef4:	f7e8 e88a 	blx	27f00c <_stack+0x1ff00c>
  296ef8:	2800      	cmp	r0, #0
  296efa:	d04c      	beq.n	296f96 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x48a>
  296efc:	f7f8 fcb6 	bl	28f86c <_ZN11SSegmentExt5AllocEv>
  296f00:	4682      	mov	sl, r0
  296f02:	f7f7 fe47 	bl	28eb94 <_ZN11SSegmentExtC1Ev>
  296f06:	9a01      	ldr	r2, [sp, #4]
  296f08:	6f3b      	ldr	r3, [r7, #112]
  296f0a:	1c28      	adds	r0, r5, #0
  296f0c:	4353      	muls	r3, r2
  296f0e:	68ba      	ldr	r2, [r7, #8]
  296f10:	18d3      	adds	r3, r2, r3
  296f12:	4652      	mov	r2, sl
  296f14:	62da      	str	r2, [r3, #44]
  296f16:	2302      	movs	r3, #2
  296f18:	8013      	strh	r3, [r2, #0]
  296f1a:	f152 fba9 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  296f1e:	6803      	ldr	r3, [r0, #0]
  296f20:	6d5b      	ldr	r3, [r3, #84]
  296f22:	4798      	blx	r3
  296f24:	49b7      	ldr	r1, [pc, #732]	(297204 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x6f8>)
  296f26:	1861      	adds	r1, r4, r1
  296f28:	f7e8 e870 	blx	27f00c <_stack+0x1ff00c>
  296f2c:	2800      	cmp	r0, #0
  296f2e:	d016      	beq.n	296f5e <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x452>
  296f30:	1c28      	adds	r0, r5, #0
  296f32:	f152 fb9d 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  296f36:	f152 fb9b 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  296f3a:	19a1      	adds	r1, r4, r6
  296f3c:	4eb2      	ldr	r6, [pc, #712]	(297208 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x6fc>)
  296f3e:	f7f8 fdfb 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  296f42:	19a6      	adds	r6, r4, r6
  296f44:	1c31      	adds	r1, r6, #0
  296f46:	f7f8 fdf7 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  296f4a:	1e01      	subs	r1, r0, #0
  296f4c:	d100      	bne.n	296f50 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x444>
  296f4e:	e0cf      	b.n	2970f0 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x5e4>
  296f50:	4640      	mov	r0, r8
  296f52:	9a01      	ldr	r2, [sp, #4]
  296f54:	f7fe f8ec 	bl	295130 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv>
  296f58:	4653      	mov	r3, sl
  296f5a:	6058      	str	r0, [r3, #4]
  296f5c:	e683      	b.n	296c66 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x15a>
  296f5e:	1c28      	adds	r0, r5, #0
  296f60:	f152 fb86 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  296f64:	19a1      	adds	r1, r4, r6
  296f66:	4ea8      	ldr	r6, [pc, #672]	(297208 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x6fc>)
  296f68:	f7f8 fde6 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  296f6c:	19a6      	adds	r6, r4, r6
  296f6e:	1c31      	adds	r1, r6, #0
  296f70:	f7f8 fde2 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  296f74:	1e01      	subs	r1, r0, #0
  296f76:	d1eb      	bne.n	296f50 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x444>
  296f78:	1c28      	adds	r0, r5, #0
  296f7a:	f152 fb79 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  296f7e:	464a      	mov	r2, r9
  296f80:	18a1      	adds	r1, r4, r2
  296f82:	f7f8 fdd9 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  296f86:	1c31      	adds	r1, r6, #0
  296f88:	f7f8 fdd6 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  296f8c:	1c01      	adds	r1, r0, #0
  296f8e:	2900      	cmp	r1, #0
  296f90:	d100      	bne.n	296f94 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x488>
  296f92:	e668      	b.n	296c66 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x15a>
  296f94:	e7dc      	b.n	296f50 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x444>
  296f96:	682b      	ldr	r3, [r5, #0]
  296f98:	1c28      	adds	r0, r5, #0
  296f9a:	6d5b      	ldr	r3, [r3, #84]
  296f9c:	4798      	blx	r3
  296f9e:	499b      	ldr	r1, [pc, #620]	(29720c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x700>)
  296fa0:	1861      	adds	r1, r4, r1
  296fa2:	f7e8 e834 	blx	27f00c <_stack+0x1ff00c>
  296fa6:	2800      	cmp	r0, #0
  296fa8:	d1a8      	bne.n	296efc <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x3f0>
  296faa:	682b      	ldr	r3, [r5, #0]
  296fac:	1c28      	adds	r0, r5, #0
  296fae:	6d5b      	ldr	r3, [r3, #84]
  296fb0:	4798      	blx	r3
  296fb2:	4997      	ldr	r1, [pc, #604]	(297210 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x704>)
  296fb4:	1861      	adds	r1, r4, r1
  296fb6:	f7e8 e82a 	blx	27f00c <_stack+0x1ff00c>
  296fba:	2800      	cmp	r0, #0
  296fbc:	d042      	beq.n	297044 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x538>
  296fbe:	4b95      	ldr	r3, [pc, #596]	(297214 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x708>)
  296fc0:	2018      	movs	r0, #24
  296fc2:	58e3      	ldr	r3, [r4, r3]
  296fc4:	681a      	ldr	r2, [r3, #0]
  296fc6:	3201      	adds	r2, #1
  296fc8:	601a      	str	r2, [r3, #0]
  296fca:	4b93      	ldr	r3, [pc, #588]	(297218 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x70c>)
  296fcc:	4a93      	ldr	r2, [pc, #588]	(29721c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x710>)
  296fce:	191b      	adds	r3, r3, r4
  296fd0:	1c19      	adds	r1, r3, #0
  296fd2:	4698      	mov	r8, r3
  296fd4:	2300      	movs	r3, #0
  296fd6:	f7ea faa3 	bl	281520 <_Z11CustomAllocjPKcii>
  296fda:	1c06      	adds	r6, r0, #0
  296fdc:	f7f7 fdda 	bl	28eb94 <_ZN11SSegmentExtC1Ev>
  296fe0:	9a01      	ldr	r2, [sp, #4]
  296fe2:	6f3b      	ldr	r3, [r7, #112]
  296fe4:	4641      	mov	r1, r8
  296fe6:	2080      	movs	r0, #128
  296fe8:	4353      	muls	r3, r2
  296fea:	68ba      	ldr	r2, [r7, #8]
  296fec:	18d3      	adds	r3, r2, r3
  296fee:	62de      	str	r6, [r3, #44]
  296ff0:	2306      	movs	r3, #6
  296ff2:	4a8b      	ldr	r2, [pc, #556]	(297220 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x714>)
  296ff4:	8033      	strh	r3, [r6, #0]
  296ff6:	2300      	movs	r3, #0
  296ff8:	f7ea fa92 	bl	281520 <_Z11CustomAllocjPKcii>
  296ffc:	4680      	mov	r8, r0
  296ffe:	f7fa fa6f 	bl	2914e0 <_ZN16CollisionBodyDefC1Ev>
  297002:	4643      	mov	r3, r8
  297004:	6073      	str	r3, [r6, #4]
  297006:	9a01      	ldr	r2, [sp, #4]
  297008:	6a39      	ldr	r1, [r7, #32]
  29700a:	00d3      	lsls	r3, r2, #3
  29700c:	697a      	ldr	r2, [r7, #20]
  29700e:	18d3      	adds	r3, r2, r3
  297010:	681a      	ldr	r2, [r3, #0]
  297012:	0090      	lsls	r0, r2, #2
  297014:	1882      	adds	r2, r0, r2
  297016:	0092      	lsls	r2, r2, #2
  297018:	188a      	adds	r2, r1, r2
  29701a:	8992      	ldrh	r2, [r2, #12]
  29701c:	685b      	ldr	r3, [r3, #4]
  29701e:	1c28      	adds	r0, r5, #0
  297020:	18d3      	adds	r3, r2, r3
  297022:	6f3a      	ldr	r2, [r7, #112]
  297024:	68bf      	ldr	r7, [r7, #8]
  297026:	4353      	muls	r3, r2
  297028:	18ff      	adds	r7, r7, r3
  29702a:	682b      	ldr	r3, [r5, #0]
  29702c:	6b9b      	ldr	r3, [r3, #56]
  29702e:	4798      	blx	r3
  297030:	1c32      	adds	r2, r6, #0
  297032:	1c03      	adds	r3, r0, #0
  297034:	1c39      	adds	r1, r7, #0
  297036:	9804      	ldr	r0, [sp, #16]
  297038:	f03a faf0 	bl	2d161c <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE>
  29703c:	2201      	movs	r2, #1
  29703e:	2320      	movs	r3, #32
  297040:	54fa      	strb	r2, [r7, r3]
  297042:	e610      	b.n	296c66 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x15a>
  297044:	682b      	ldr	r3, [r5, #0]
  297046:	1c28      	adds	r0, r5, #0
  297048:	6d5b      	ldr	r3, [r3, #84]
  29704a:	4798      	blx	r3
  29704c:	4975      	ldr	r1, [pc, #468]	(297224 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x718>)
  29704e:	1861      	adds	r1, r4, r1
  297050:	f7e7 efdc 	blx	27f00c <_stack+0x1ff00c>
  297054:	2800      	cmp	r0, #0
  297056:	d1b2      	bne.n	296fbe <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x4b2>
  297058:	682b      	ldr	r3, [r5, #0]
  29705a:	1c28      	adds	r0, r5, #0
  29705c:	6d5b      	ldr	r3, [r3, #84]
  29705e:	4798      	blx	r3
  297060:	4971      	ldr	r1, [pc, #452]	(297228 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x71c>)
  297062:	1861      	adds	r1, r4, r1
  297064:	f7e7 efd2 	blx	27f00c <_stack+0x1ff00c>
  297068:	2800      	cmp	r0, #0
  29706a:	d04f      	beq.n	29710c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x600>
  29706c:	4b69      	ldr	r3, [pc, #420]	(297214 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x708>)
  29706e:	2018      	movs	r0, #24
  297070:	58e3      	ldr	r3, [r4, r3]
  297072:	681a      	ldr	r2, [r3, #0]
  297074:	3201      	adds	r2, #1
  297076:	601a      	str	r2, [r3, #0]
  297078:	4b67      	ldr	r3, [pc, #412]	(297218 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x70c>)
  29707a:	4a6c      	ldr	r2, [pc, #432]	(29722c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x720>)
  29707c:	191b      	adds	r3, r3, r4
  29707e:	1c19      	adds	r1, r3, #0
  297080:	4698      	mov	r8, r3
  297082:	2300      	movs	r3, #0
  297084:	f7ea fa4c 	bl	281520 <_Z11CustomAllocjPKcii>
  297088:	1c06      	adds	r6, r0, #0
  29708a:	f7f7 fd83 	bl	28eb94 <_ZN11SSegmentExtC1Ev>
  29708e:	9a01      	ldr	r2, [sp, #4]
  297090:	6f3b      	ldr	r3, [r7, #112]
  297092:	2080      	movs	r0, #128
  297094:	4641      	mov	r1, r8
  297096:	4353      	muls	r3, r2
  297098:	68ba      	ldr	r2, [r7, #8]
  29709a:	18d3      	adds	r3, r2, r3
  29709c:	4a64      	ldr	r2, [pc, #400]	(297230 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x724>)
  29709e:	62de      	str	r6, [r3, #44]
  2970a0:	2309      	movs	r3, #9
  2970a2:	8033      	strh	r3, [r6, #0]
  2970a4:	2300      	movs	r3, #0
  2970a6:	f7ea fa3b 	bl	281520 <_Z11CustomAllocjPKcii>
  2970aa:	4680      	mov	r8, r0
  2970ac:	f7fa fa18 	bl	2914e0 <_ZN16CollisionBodyDefC1Ev>
  2970b0:	4643      	mov	r3, r8
  2970b2:	6073      	str	r3, [r6, #4]
  2970b4:	9a01      	ldr	r2, [sp, #4]
  2970b6:	2014      	movs	r0, #20
  2970b8:	6a39      	ldr	r1, [r7, #32]
  2970ba:	00d3      	lsls	r3, r2, #3
  2970bc:	697a      	ldr	r2, [r7, #20]
  2970be:	18d3      	adds	r3, r2, r3
  2970c0:	681a      	ldr	r2, [r3, #0]
  2970c2:	685b      	ldr	r3, [r3, #4]
  2970c4:	4342      	muls	r2, r0
  2970c6:	1c28      	adds	r0, r5, #0
  2970c8:	188a      	adds	r2, r1, r2
  2970ca:	8992      	ldrh	r2, [r2, #12]
  2970cc:	18d3      	adds	r3, r2, r3
  2970ce:	6f3a      	ldr	r2, [r7, #112]
  2970d0:	68bf      	ldr	r7, [r7, #8]
  2970d2:	4353      	muls	r3, r2
  2970d4:	18ff      	adds	r7, r7, r3
  2970d6:	682b      	ldr	r3, [r5, #0]
  2970d8:	6b9b      	ldr	r3, [r3, #56]
  2970da:	4798      	blx	r3
  2970dc:	1c32      	adds	r2, r6, #0
  2970de:	1c03      	adds	r3, r0, #0
  2970e0:	1c39      	adds	r1, r7, #0
  2970e2:	9804      	ldr	r0, [sp, #16]
  2970e4:	f03a fa9a 	bl	2d161c <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE>
  2970e8:	2200      	movs	r2, #0
  2970ea:	2320      	movs	r3, #32
  2970ec:	54fa      	strb	r2, [r7, r3]
  2970ee:	e5ba      	b.n	296c66 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x15a>
  2970f0:	1c28      	adds	r0, r5, #0
  2970f2:	f152 fabd 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  2970f6:	f152 fabb 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  2970fa:	464b      	mov	r3, r9
  2970fc:	18e1      	adds	r1, r4, r3
  2970fe:	f7f8 fd1b 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  297102:	1c31      	adds	r1, r6, #0
  297104:	f7f8 fd18 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  297108:	1c01      	adds	r1, r0, #0
  29710a:	e740      	b.n	296f8e <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x482>
  29710c:	682b      	ldr	r3, [r5, #0]
  29710e:	1c28      	adds	r0, r5, #0
  297110:	6d5b      	ldr	r3, [r3, #84]
  297112:	4798      	blx	r3
  297114:	4947      	ldr	r1, [pc, #284]	(297234 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x728>)
  297116:	1861      	adds	r1, r4, r1
  297118:	f7e7 ef78 	blx	27f00c <_stack+0x1ff00c>
  29711c:	2800      	cmp	r0, #0
  29711e:	d1a5      	bne.n	29706c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x560>
  297120:	682b      	ldr	r3, [r5, #0]
  297122:	1c28      	adds	r0, r5, #0
  297124:	6d5b      	ldr	r3, [r3, #84]
  297126:	4798      	blx	r3
  297128:	4943      	ldr	r1, [pc, #268]	(297238 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x72c>)
  29712a:	1861      	adds	r1, r4, r1
  29712c:	f7e7 ef6e 	blx	27f00c <_stack+0x1ff00c>
  297130:	2800      	cmp	r0, #0
  297132:	d02c      	beq.n	29718e <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x682>
  297134:	4b37      	ldr	r3, [pc, #220]	(297214 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x708>)
  297136:	2018      	movs	r0, #24
  297138:	58e3      	ldr	r3, [r4, r3]
  29713a:	681a      	ldr	r2, [r3, #0]
  29713c:	3201      	adds	r2, #1
  29713e:	601a      	str	r2, [r3, #0]
  297140:	4b35      	ldr	r3, [pc, #212]	(297218 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x70c>)
  297142:	4a3e      	ldr	r2, [pc, #248]	(29723c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x730>)
  297144:	191b      	adds	r3, r3, r4
  297146:	1c19      	adds	r1, r3, #0
  297148:	4698      	mov	r8, r3
  29714a:	2300      	movs	r3, #0
  29714c:	f7ea f9e8 	bl	281520 <_Z11CustomAllocjPKcii>
  297150:	1c06      	adds	r6, r0, #0
  297152:	f7f7 fd1f 	bl	28eb94 <_ZN11SSegmentExtC1Ev>
  297156:	9a01      	ldr	r2, [sp, #4]
  297158:	6f3b      	ldr	r3, [r7, #112]
  29715a:	4641      	mov	r1, r8
  29715c:	2080      	movs	r0, #128
  29715e:	4353      	muls	r3, r2
  297160:	68ba      	ldr	r2, [r7, #8]
  297162:	18d3      	adds	r3, r2, r3
  297164:	62de      	str	r6, [r3, #44]
  297166:	2309      	movs	r3, #9
  297168:	4a35      	ldr	r2, [pc, #212]	(297240 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x734>)
  29716a:	8033      	strh	r3, [r6, #0]
  29716c:	2300      	movs	r3, #0
  29716e:	f7ea f9d7 	bl	281520 <_Z11CustomAllocjPKcii>
  297172:	4680      	mov	r8, r0
  297174:	f7fa f9b4 	bl	2914e0 <_ZN16CollisionBodyDefC1Ev>
  297178:	4643      	mov	r3, r8
  29717a:	6073      	str	r3, [r6, #4]
  29717c:	9a01      	ldr	r2, [sp, #4]
  29717e:	2014      	movs	r0, #20
  297180:	6a39      	ldr	r1, [r7, #32]
  297182:	00d3      	lsls	r3, r2, #3
  297184:	697a      	ldr	r2, [r7, #20]
  297186:	18d3      	adds	r3, r2, r3
  297188:	681a      	ldr	r2, [r3, #0]
  29718a:	4342      	muls	r2, r0
  29718c:	e744      	b.n	297018 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x50c>
  29718e:	682b      	ldr	r3, [r5, #0]
  297190:	1c28      	adds	r0, r5, #0
  297192:	6d5b      	ldr	r3, [r3, #84]
  297194:	4798      	blx	r3
  297196:	492b      	ldr	r1, [pc, #172]	(297244 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x738>)
  297198:	1861      	adds	r1, r4, r1
  29719a:	f7e7 ef38 	blx	27f00c <_stack+0x1ff00c>
  29719e:	2800      	cmp	r0, #0
  2971a0:	d1c8      	bne.n	297134 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x628>
  2971a2:	682b      	ldr	r3, [r5, #0]
  2971a4:	1c28      	adds	r0, r5, #0
  2971a6:	6d5b      	ldr	r3, [r3, #84]
  2971a8:	4798      	blx	r3
  2971aa:	4927      	ldr	r1, [pc, #156]	(297248 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x73c>)
  2971ac:	1861      	adds	r1, r4, r1
  2971ae:	f7e7 ef2e 	blx	27f00c <_stack+0x1ff00c>
  2971b2:	2800      	cmp	r0, #0
  2971b4:	d04e      	beq.n	297254 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x748>
  2971b6:	4b17      	ldr	r3, [pc, #92]	(297214 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x708>)
  2971b8:	2018      	movs	r0, #24
  2971ba:	58e3      	ldr	r3, [r4, r3]
  2971bc:	681a      	ldr	r2, [r3, #0]
  2971be:	3201      	adds	r2, #1
  2971c0:	601a      	str	r2, [r3, #0]
  2971c2:	4b15      	ldr	r3, [pc, #84]	(297218 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x70c>)
  2971c4:	4a21      	ldr	r2, [pc, #132]	(29724c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x740>)
  2971c6:	191b      	adds	r3, r3, r4
  2971c8:	1c19      	adds	r1, r3, #0
  2971ca:	4698      	mov	r8, r3
  2971cc:	2300      	movs	r3, #0
  2971ce:	f7ea f9a7 	bl	281520 <_Z11CustomAllocjPKcii>
  2971d2:	1c06      	adds	r6, r0, #0
  2971d4:	f7f7 fcde 	bl	28eb94 <_ZN11SSegmentExtC1Ev>
  2971d8:	9a01      	ldr	r2, [sp, #4]
  2971da:	6f3b      	ldr	r3, [r7, #112]
  2971dc:	2080      	movs	r0, #128
  2971de:	4641      	mov	r1, r8
  2971e0:	4353      	muls	r3, r2
  2971e2:	68ba      	ldr	r2, [r7, #8]
  2971e4:	18d3      	adds	r3, r2, r3
  2971e6:	62de      	str	r6, [r3, #44]
  2971e8:	230a      	movs	r3, #10
  2971ea:	8033      	strh	r3, [r6, #0]
  2971ec:	4a18      	ldr	r2, [pc, #96]	(297250 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x744>)
  2971ee:	e759      	b.n	2970a4 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x598>
  2971f0:	f7e7 eb2e 	blx	27e850 <_stack+0x1fe850>
  2971f4:	fff4484c 	.word	0xfff4484c
  2971f8:	fff5cd98 	.word	0xfff5cd98
  2971fc:	fff44854 	.word	0xfff44854
  297200:	fff449dc 	.word	0xfff449dc
  297204:	fff449cc 	.word	0xfff449cc
  297208:	fff47a0c 	.word	0xfff47a0c
  29720c:	fff449e8 	.word	0xfff449e8
  297210:	fff44a20 	.word	0xfff44a20
  297214:	000026c8 	.word	0x000026c8
  297218:	fff44804 	.word	0xfff44804
  29721c:	00001222 	.word	0x00001222
  297220:	00001225 	.word	0x00001225
  297224:	fff449f4 	.word	0xfff449f4
  297228:	fff44a28 	.word	0xfff44a28
  29722c:	00001231 	.word	0x00001231
  297230:	00001234 	.word	0x00001234
  297234:	fff449fc 	.word	0xfff449fc
  297238:	fff44a34 	.word	0xfff44a34
  29723c:	0000123f 	.word	0x0000123f
  297240:	00001242 	.word	0x00001242
  297244:	fff44a08 	.word	0xfff44a08
  297248:	fff44a40 	.word	0xfff44a40
  29724c:	0000124d 	.word	0x0000124d
  297250:	00001250 	.word	0x00001250
  297254:	682b      	ldr	r3, [r5, #0]
  297256:	1c28      	adds	r0, r5, #0
  297258:	6d5b      	ldr	r3, [r3, #84]
  29725a:	4798      	blx	r3
  29725c:	49ba      	ldr	r1, [pc, #744]	(297548 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0xa3c>)
  29725e:	1861      	adds	r1, r4, r1
  297260:	f7e7 eed4 	blx	27f00c <_stack+0x1ff00c>
  297264:	2800      	cmp	r0, #0
  297266:	d1a6      	bne.n	2971b6 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x6aa>
  297268:	682b      	ldr	r3, [r5, #0]
  29726a:	1c28      	adds	r0, r5, #0
  29726c:	6d5b      	ldr	r3, [r3, #84]
  29726e:	4798      	blx	r3
  297270:	4bb6      	ldr	r3, [pc, #728]	(29754c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0xa40>)
  297272:	18e1      	adds	r1, r4, r3
  297274:	469a      	mov	sl, r3
  297276:	f7e7 eeca 	blx	27f00c <_stack+0x1ff00c>
  29727a:	2800      	cmp	r0, #0
  29727c:	d100      	bne.n	297280 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x774>
  29727e:	e089      	b.n	297394 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x888>
  297280:	682b      	ldr	r3, [r5, #0]
  297282:	1c28      	adds	r0, r5, #0
  297284:	6d5b      	ldr	r3, [r3, #84]
  297286:	4798      	blx	r3
  297288:	4ab1      	ldr	r2, [pc, #708]	(297550 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0xa44>)
  29728a:	18a1      	adds	r1, r4, r2
  29728c:	4690      	mov	r8, r2
  29728e:	f7e7 eebe 	blx	27f00c <_stack+0x1ff00c>
  297292:	2800      	cmp	r0, #0
  297294:	d100      	bne.n	297298 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x78c>
  297296:	e09b      	b.n	2973d0 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x8c4>
  297298:	49ae      	ldr	r1, [pc, #696]	(297554 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0xa48>)
  29729a:	4aaf      	ldr	r2, [pc, #700]	(297558 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0xa4c>)
  29729c:	2300      	movs	r3, #0
  29729e:	1861      	adds	r1, r4, r1
  2972a0:	2018      	movs	r0, #24
  2972a2:	f7ea f93d 	bl	281520 <_Z11CustomAllocjPKcii>
  2972a6:	1c06      	adds	r6, r0, #0
  2972a8:	f7f7 fc74 	bl	28eb94 <_ZN11SSegmentExtC1Ev>
  2972ac:	9a01      	ldr	r2, [sp, #4]
  2972ae:	6f3b      	ldr	r3, [r7, #112]
  2972b0:	1c28      	adds	r0, r5, #0
  2972b2:	4353      	muls	r3, r2
  2972b4:	68ba      	ldr	r2, [r7, #8]
  2972b6:	18d3      	adds	r3, r2, r3
  2972b8:	62de      	str	r6, [r3, #44]
  2972ba:	682b      	ldr	r3, [r5, #0]
  2972bc:	6d5b      	ldr	r3, [r3, #84]
  2972be:	4798      	blx	r3
  2972c0:	4653      	mov	r3, sl
  2972c2:	18e1      	adds	r1, r4, r3
  2972c4:	f7e7 eea2 	blx	27f00c <_stack+0x1ff00c>
  2972c8:	2800      	cmp	r0, #0
  2972ca:	d100      	bne.n	2972ce <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x7c2>
  2972cc:	e0b8      	b.n	297440 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x934>
  2972ce:	2307      	movs	r3, #7
  2972d0:	8033      	strh	r3, [r6, #0]
  2972d2:	682b      	ldr	r3, [r5, #0]
  2972d4:	1c28      	adds	r0, r5, #0
  2972d6:	6d5b      	ldr	r3, [r3, #84]
  2972d8:	4798      	blx	r3
  2972da:	682b      	ldr	r3, [r5, #0]
  2972dc:	4681      	mov	r9, r0
  2972de:	1c28      	adds	r0, r5, #0
  2972e0:	6d5b      	ldr	r3, [r3, #84]
  2972e2:	4798      	blx	r3
  2972e4:	4652      	mov	r2, sl
  2972e6:	18a1      	adds	r1, r4, r2
  2972e8:	f7e7 ee90 	blx	27f00c <_stack+0x1ff00c>
  2972ec:	2800      	cmp	r0, #0
  2972ee:	d100      	bne.n	2972f2 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x7e6>
  2972f0:	e086      	b.n	297400 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x8f4>
  2972f2:	682b      	ldr	r3, [r5, #0]
  2972f4:	1c28      	adds	r0, r5, #0
  2972f6:	6d5b      	ldr	r3, [r3, #84]
  2972f8:	4798      	blx	r3
  2972fa:	4642      	mov	r2, r8
  2972fc:	18a1      	adds	r1, r4, r2
  2972fe:	f7e7 ee86 	blx	27f00c <_stack+0x1ff00c>
  297302:	2800      	cmp	r0, #0
  297304:	d100      	bne.n	297308 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x7fc>
  297306:	e4ae      	b.n	296c66 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x15a>
  297308:	1c28      	adds	r0, r5, #0
  29730a:	f152 f9b1 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  29730e:	2800      	cmp	r0, #0
  297310:	d100      	bne.n	297314 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x808>
  297312:	e4a8      	b.n	296c66 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x15a>
  297314:	1c28      	adds	r0, r5, #0
  297316:	f152 f9ab 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  29731a:	f152 f9a9 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  29731e:	2800      	cmp	r0, #0
  297320:	d100      	bne.n	297324 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x818>
  297322:	e4a0      	b.n	296c66 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x15a>
  297324:	1c28      	adds	r0, r5, #0
  297326:	f152 f9a3 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  29732a:	f152 f9a1 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  29732e:	f152 f99f 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  297332:	2800      	cmp	r0, #0
  297334:	d100      	bne.n	297338 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x82c>
  297336:	e496      	b.n	296c66 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x15a>
  297338:	1c28      	adds	r0, r5, #0
  29733a:	f152 f999 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  29733e:	6803      	ldr	r3, [r0, #0]
  297340:	1c05      	adds	r5, r0, #0
  297342:	4e86      	ldr	r6, [pc, #536]	(29755c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0xa50>)
  297344:	6d5b      	ldr	r3, [r3, #84]
  297346:	4798      	blx	r3
  297348:	19a6      	adds	r6, r4, r6
  29734a:	900a      	str	r0, [sp, #40]
  29734c:	980a      	ldr	r0, [sp, #40]
  29734e:	2800      	cmp	r0, #0
  297350:	d100      	bne.n	297354 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x848>
  297352:	e488      	b.n	296c66 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x15a>
  297354:	1c31      	adds	r1, r6, #0
  297356:	f7e7 ee5a 	blx	27f00c <_stack+0x1ff00c>
  29735a:	2800      	cmp	r0, #0
  29735c:	d041      	beq.n	2973e2 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x8d6>
  29735e:	2300      	movs	r3, #0
  297360:	1c28      	adds	r0, r5, #0
  297362:	930a      	str	r3, [sp, #40]
  297364:	f152 f93e 	bl	3e95e4 <_ZNK6glitch5scene10ISceneNode11getChildrenEv>
  297368:	44a3      	add	fp, r4
  29736a:	6845      	ldr	r5, [r0, #4]
  29736c:	1d07      	adds	r7, r0, #4
  29736e:	e00e      	b.n	29738e <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x882>
  297370:	1c2e      	adds	r6, r5, #0
  297372:	1e73      	subs	r3, r6, #1
  297374:	419e      	sbcs	r6, r3
  297376:	1f28      	subs	r0, r5, #4
  297378:	4276      	negs	r6, r6
  29737a:	4030      	ands	r0, r6
  29737c:	6803      	ldr	r3, [r0, #0]
  29737e:	6d5b      	ldr	r3, [r3, #84]
  297380:	4798      	blx	r3
  297382:	4659      	mov	r1, fp
  297384:	f7e7 ee42 	blx	27f00c <_stack+0x1ff00c>
  297388:	2800      	cmp	r0, #0
  29738a:	d178      	bne.n	29747e <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x972>
  29738c:	682d      	ldr	r5, [r5, #0]
  29738e:	42af      	cmp	r7, r5
  297390:	d1ee      	bne.n	297370 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x864>
  297392:	e07a      	b.n	29748a <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x97e>
  297394:	682b      	ldr	r3, [r5, #0]
  297396:	1c28      	adds	r0, r5, #0
  297398:	6d5b      	ldr	r3, [r3, #84]
  29739a:	4798      	blx	r3
  29739c:	9b03      	ldr	r3, [sp, #12]
  29739e:	18e1      	adds	r1, r4, r3
  2973a0:	f7e7 ee34 	blx	27f00c <_stack+0x1ff00c>
  2973a4:	2800      	cmp	r0, #0
  2973a6:	d000      	beq.n	2973aa <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x89e>
  2973a8:	e76a      	b.n	297280 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x774>
  2973aa:	496d      	ldr	r1, [pc, #436]	(297560 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0xa54>)
  2973ac:	980b      	ldr	r0, [sp, #44]
  2973ae:	1861      	adds	r1, r4, r1
  2973b0:	f7e7 ee2c 	blx	27f00c <_stack+0x1ff00c>
  2973b4:	2800      	cmp	r0, #0
  2973b6:	d000      	beq.n	2973ba <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x8ae>
  2973b8:	e762      	b.n	297280 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x774>
  2973ba:	682b      	ldr	r3, [r5, #0]
  2973bc:	1c28      	adds	r0, r5, #0
  2973be:	6d5b      	ldr	r3, [r3, #84]
  2973c0:	4798      	blx	r3
  2973c2:	4968      	ldr	r1, [pc, #416]	(297564 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0xa58>)
  2973c4:	1861      	adds	r1, r4, r1
  2973c6:	f7e7 ee22 	blx	27f00c <_stack+0x1ff00c>
  2973ca:	2800      	cmp	r0, #0
  2973cc:	d000      	beq.n	2973d0 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x8c4>
  2973ce:	e757      	b.n	297280 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x774>
  2973d0:	9a01      	ldr	r2, [sp, #4]
  2973d2:	6f3b      	ldr	r3, [r7, #112]
  2973d4:	4353      	muls	r3, r2
  2973d6:	68ba      	ldr	r2, [r7, #8]
  2973d8:	18d3      	adds	r3, r2, r3
  2973da:	2200      	movs	r2, #0
  2973dc:	62da      	str	r2, [r3, #44]
  2973de:	f7ff fc42 	bl	296c66 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x15a>
  2973e2:	2d00      	cmp	r5, #0
  2973e4:	d0bb      	beq.n	29735e <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x852>
  2973e6:	1c28      	adds	r0, r5, #0
  2973e8:	f152 f942 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  2973ec:	1e05      	subs	r5, r0, #0
  2973ee:	d005      	beq.n	2973fc <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x8f0>
  2973f0:	682b      	ldr	r3, [r5, #0]
  2973f2:	1c28      	adds	r0, r5, #0
  2973f4:	6d5b      	ldr	r3, [r3, #84]
  2973f6:	4798      	blx	r3
  2973f8:	900a      	str	r0, [sp, #40]
  2973fa:	e7a7      	b.n	29734c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x840>
  2973fc:	950a      	str	r5, [sp, #40]
  2973fe:	e7a5      	b.n	29734c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x840>
  297400:	682b      	ldr	r3, [r5, #0]
  297402:	1c28      	adds	r0, r5, #0
  297404:	6d5b      	ldr	r3, [r3, #84]
  297406:	4798      	blx	r3
  297408:	9b03      	ldr	r3, [sp, #12]
  29740a:	18e1      	adds	r1, r4, r3
  29740c:	f7e7 edfe 	blx	27f00c <_stack+0x1ff00c>
  297410:	2800      	cmp	r0, #0
  297412:	d000      	beq.n	297416 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x90a>
  297414:	e76d      	b.n	2972f2 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x7e6>
  297416:	4952      	ldr	r1, [pc, #328]	(297560 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0xa54>)
  297418:	4648      	mov	r0, r9
  29741a:	1861      	adds	r1, r4, r1
  29741c:	f7e7 edf6 	blx	27f00c <_stack+0x1ff00c>
  297420:	2800      	cmp	r0, #0
  297422:	d000      	beq.n	297426 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x91a>
  297424:	e765      	b.n	2972f2 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x7e6>
  297426:	682b      	ldr	r3, [r5, #0]
  297428:	1c28      	adds	r0, r5, #0
  29742a:	6d5b      	ldr	r3, [r3, #84]
  29742c:	4798      	blx	r3
  29742e:	494d      	ldr	r1, [pc, #308]	(297564 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0xa58>)
  297430:	1861      	adds	r1, r4, r1
  297432:	f7e7 edec 	blx	27f00c <_stack+0x1ff00c>
  297436:	2800      	cmp	r0, #0
  297438:	d000      	beq.n	29743c <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x930>
  29743a:	e75a      	b.n	2972f2 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x7e6>
  29743c:	f7ff fc13 	bl	296c66 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x15a>
  297440:	2308      	movs	r3, #8
  297442:	8033      	strh	r3, [r6, #0]
  297444:	e745      	b.n	2972d2 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x7c6>
  297446:	4653      	mov	r3, sl
  297448:	46aa      	mov	sl, r5
  29744a:	1c1d      	adds	r5, r3, #0
  29744c:	4653      	mov	r3, sl
  29744e:	2b00      	cmp	r3, #0
  297450:	d000      	beq.n	297454 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x948>
  297452:	e4b3      	b.n	296dbc <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x2b0>
  297454:	f7f8 fa0a 	bl	28f86c <_ZN11SSegmentExt5AllocEv>
  297458:	1c06      	adds	r6, r0, #0
  29745a:	f7f7 fb9b 	bl	28eb94 <_ZN11SSegmentExtC1Ev>
  29745e:	9a01      	ldr	r2, [sp, #4]
  297460:	6f3b      	ldr	r3, [r7, #112]
  297462:	4640      	mov	r0, r8
  297464:	1c29      	adds	r1, r5, #0
  297466:	4353      	muls	r3, r2
  297468:	68ba      	ldr	r2, [r7, #8]
  29746a:	18d3      	adds	r3, r2, r3
  29746c:	62de      	str	r6, [r3, #44]
  29746e:	2201      	movs	r2, #1
  297470:	2301      	movs	r3, #1
  297472:	8033      	strh	r3, [r6, #0]
  297474:	4252      	negs	r2, r2
  297476:	f7fd fe5b 	bl	295130 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv>
  29747a:	6070      	str	r0, [r6, #4]
  29747c:	e4a5      	b.n	296dca <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x2be>
  29747e:	1f28      	subs	r0, r5, #4
  297480:	4030      	ands	r0, r6
  297482:	6803      	ldr	r3, [r0, #0]
  297484:	6d5b      	ldr	r3, [r3, #84]
  297486:	4798      	blx	r3
  297488:	900a      	str	r0, [sp, #40]
  29748a:	9b0a      	ldr	r3, [sp, #40]
  29748c:	2b00      	cmp	r3, #0
  29748e:	d101      	bne.n	297494 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x988>
  297490:	f7ff fbe9 	bl	296c66 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x15a>
  297494:	4b34      	ldr	r3, [pc, #208]	(297568 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0xa5c>)
  297496:	a90a      	add	r1, sp, #40
  297498:	58e5      	ldr	r5, [r4, r3]
  29749a:	469a      	mov	sl, r3
  29749c:	1c28      	adds	r0, r5, #0
  29749e:	f7fe feeb 	bl	296278 <_ZNK9stlp_priv8_Rb_treeISsSt4lessISsESt4pairIKSsSsENS_10_Select1stIS5_EENS_11_MapTraitsTIS5_EESaIS5_EE14_M_lower_boundIPKcEEPNS_18_Rb_tree_node_baseERKT_>
  2974a2:	1c06      	adds	r6, r0, #0
  2974a4:	42a8      	cmp	r0, r5
  2974a6:	d010      	beq.n	2974ca <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x9be>
  2974a8:	af2f      	add	r7, sp, #188
  2974aa:	990a      	ldr	r1, [sp, #40]
  2974ac:	aa0d      	add	r2, sp, #52
  2974ae:	1c38      	adds	r0, r7, #0
  2974b0:	f7f2 fe06 	bl	28a0c0 <_ZNSsC1EPKcRKSaIcE>
  2974b4:	1c31      	adds	r1, r6, #0
  2974b6:	3110      	adds	r1, #16
  2974b8:	1c38      	adds	r0, r7, #0
  2974ba:	f7ec fc2f 	bl	283d1c <_ZStltIcSt11char_traitsIcESaIcEEbRKSbIT_T0_T1_ES8_>
  2974be:	1c05      	adds	r5, r0, #0
  2974c0:	1c38      	adds	r0, r7, #0
  2974c2:	f7ec fb91 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  2974c6:	2d00      	cmp	r5, #0
  2974c8:	d031      	beq.n	29752e <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0xa22>
  2974ca:	aa29      	add	r2, sp, #164
  2974cc:	4690      	mov	r8, r2
  2974ce:	1c10      	adds	r0, r2, #0
  2974d0:	990a      	ldr	r1, [sp, #40]
  2974d2:	aa0c      	add	r2, sp, #48
  2974d4:	f7f2 fdf4 	bl	28a0c0 <_ZNSsC1EPKcRKSaIcE>
  2974d8:	ad23      	add	r5, sp, #140
  2974da:	ab27      	add	r3, sp, #156
  2974dc:	616b      	str	r3, [r5, #20]
  2974de:	1c28      	adds	r0, r5, #0
  2974e0:	2110      	movs	r1, #16
  2974e2:	612d      	str	r5, [r5, #16]
  2974e4:	f7f2 fb28 	bl	289b38 <_ZN9stlp_priv12_String_baseIcSaIcEE17_M_allocate_blockEj>
  2974e8:	692b      	ldr	r3, [r5, #16]
  2974ea:	2200      	movs	r2, #0
  2974ec:	af10      	add	r7, sp, #64
  2974ee:	701a      	strb	r2, [r3, #0]
  2974f0:	4641      	mov	r1, r8
  2974f2:	1c38      	adds	r0, r7, #0
  2974f4:	f7f2 fb76 	bl	289be4 <_ZNSsC1ERKSs>
  2974f8:	ab16      	add	r3, sp, #88
  2974fa:	1c18      	adds	r0, r3, #0
  2974fc:	1c29      	adds	r1, r5, #0
  2974fe:	469b      	mov	fp, r3
  297500:	f7f2 fb70 	bl	289be4 <_ZNSsC1ERKSs>
  297504:	4652      	mov	r2, sl
  297506:	58a1      	ldr	r1, [r4, r2]
  297508:	1c3b      	adds	r3, r7, #0
  29750a:	aa06      	add	r2, sp, #24
  29750c:	a807      	add	r0, sp, #28
  29750e:	9606      	str	r6, [sp, #24]
  297510:	f7fe fcb8 	bl	295e84 <_ZN9stlp_priv8_Rb_treeISsSt4lessISsESt4pairIKSsSsENS_10_Select1stIS5_EENS_11_MapTraitsTIS5_EESaIS5_EE13insert_uniqueENS_17_Rb_tree_iteratorIS5_S9_EERKS5_>
  297514:	4658      	mov	r0, fp
  297516:	9e07      	ldr	r6, [sp, #28]
  297518:	f7ec fb66 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  29751c:	1c38      	adds	r0, r7, #0
  29751e:	f7ec fb63 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  297522:	1c28      	adds	r0, r5, #0
  297524:	f7ec fb60 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  297528:	4640      	mov	r0, r8
  29752a:	f7ec fb5d 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  29752e:	4648      	mov	r0, r9
  297530:	f7e6 efae 	blx	27e490 <_stack+0x1fe490>
  297534:	3628      	adds	r6, #40
  297536:	464b      	mov	r3, r9
  297538:	181a      	adds	r2, r3, r0
  29753a:	4649      	mov	r1, r9
  29753c:	1c30      	adds	r0, r6, #0
  29753e:	f7f3 faa5 	bl	28aa8c <_ZNSs9_M_assignEPKcS0_>
  297542:	f7ff fb90 	bl	296c66 <_ZN27SCustomBatchCompileCallbackclEPN6glitch5scene10CBatchMeshEPvRKNS1_12SCompileInfoE+0x15a>
  297546:	46c0      	nop			(mov r8, r8)
  297548:	fff44a14 	.word	0xfff44a14
  29754c:	fff449b4 	.word	0xfff449b4
  297550:	fff4e644 	.word	0xfff4e644
  297554:	fff44804 	.word	0xfff44804
  297558:	0000125b 	.word	0x0000125b
  29755c:	fff449bc 	.word	0xfff449bc
  297560:	fff449a0 	.word	0xfff449a0
  297564:	fff449ac 	.word	0xfff449ac
  297568:	00001758 	.word	0x00001758
