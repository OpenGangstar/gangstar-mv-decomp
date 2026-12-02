/* _ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEji
 * CCustomBatchGridSceneNode::CCustomBatchGridSceneNode(glitch::core::dimension2d<unsigned int> const&, unsigned int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59226
 * Address: 0x002d4961  Size: 0x1c8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59226
 * Status: analysis listing
 */

002d4960 <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEji>:
  2d4960:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d4962:	465f      	mov	r7, fp
  2d4964:	4656      	mov	r6, sl
  2d4966:	464d      	mov	r5, r9
  2d4968:	4644      	mov	r4, r8
  2d496a:	b4f0      	push	{r4, r5, r6, r7}
  2d496c:	b089      	sub	sp, #36
  2d496e:	1c17      	adds	r7, r2, #0
  2d4970:	9a12      	ldr	r2, [sp, #72]
  2d4972:	1c0c      	adds	r4, r1, #0
  2d4974:	3104      	adds	r1, #4
  2d4976:	9200      	str	r2, [sp, #0]
  2d4978:	1c3a      	adds	r2, r7, #0
  2d497a:	4681      	mov	r9, r0
  2d497c:	f7fe fc34 	bl	2d31e8 <_ZN6glitch5scene23CBatchGridSceneNodeTmplINS0_15CBatchSceneNodeENS0_10CBatchMeshEEC2ERKNS_4core11dimension2dIjEEji>
  2d4980:	6823      	ldr	r3, [r4, #0]
  2d4982:	4648      	mov	r0, r9
  2d4984:	4d64      	ldr	r5, [pc, #400]	(2d4b18 <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEji+0x1b8>)
  2d4986:	6003      	str	r3, [r0, #0]
  2d4988:	3b1c      	subs	r3, #28
  2d498a:	681b      	ldr	r3, [r3, #0]
  2d498c:	6b62      	ldr	r2, [r4, #52]
  2d498e:	447d      	add	r5, pc
  2d4990:	2100      	movs	r1, #0
  2d4992:	50c2      	str	r2, [r0, r3]
  2d4994:	6803      	ldr	r3, [r0, #0]
  2d4996:	6ba2      	ldr	r2, [r4, #56]
  2d4998:	3b0c      	subs	r3, #12
  2d499a:	681b      	ldr	r3, [r3, #0]
  2d499c:	50c2      	str	r2, [r0, r3]
  2d499e:	4a5f      	ldr	r2, [pc, #380]	(2d4b1c <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEji+0x1bc>)
  2d49a0:	23c4      	movs	r3, #196
  2d49a2:	005b      	lsls	r3, r3, #1
  2d49a4:	58aa      	ldr	r2, [r5, r2]
  2d49a6:	3208      	adds	r2, #8
  2d49a8:	50c2      	str	r2, [r0, r3]
  2d49aa:	4a5d      	ldr	r2, [pc, #372]	(2d4b20 <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEji+0x1c0>)
  2d49ac:	23ca      	movs	r3, #202
  2d49ae:	005b      	lsls	r3, r3, #1
  2d49b0:	58aa      	ldr	r2, [r5, r2]
  2d49b2:	3208      	adds	r2, #8
  2d49b4:	50c2      	str	r2, [r0, r3]
  2d49b6:	22d0      	movs	r2, #208
  2d49b8:	2300      	movs	r3, #0
  2d49ba:	0052      	lsls	r2, r2, #1
  2d49bc:	5083      	str	r3, [r0, r2]
  2d49be:	22d2      	movs	r2, #210
  2d49c0:	0052      	lsls	r2, r2, #1
  2d49c2:	5083      	str	r3, [r0, r2]
  2d49c4:	22d4      	movs	r2, #212
  2d49c6:	0052      	lsls	r2, r2, #1
  2d49c8:	5083      	str	r3, [r0, r2]
  2d49ca:	22d6      	movs	r2, #214
  2d49cc:	0052      	lsls	r2, r2, #1
  2d49ce:	5083      	str	r3, [r0, r2]
  2d49d0:	22d8      	movs	r2, #216
  2d49d2:	0052      	lsls	r2, r2, #1
  2d49d4:	5083      	str	r3, [r0, r2]
  2d49d6:	22da      	movs	r2, #218
  2d49d8:	0052      	lsls	r2, r2, #1
  2d49da:	5083      	str	r3, [r0, r2]
  2d49dc:	22dc      	movs	r2, #220
  2d49de:	0052      	lsls	r2, r2, #1
  2d49e0:	5081      	str	r1, [r0, r2]
  2d49e2:	22de      	movs	r2, #222
  2d49e4:	0052      	lsls	r2, r2, #1
  2d49e6:	5081      	str	r1, [r0, r2]
  2d49e8:	22e0      	movs	r2, #224
  2d49ea:	0052      	lsls	r2, r2, #1
  2d49ec:	5081      	str	r1, [r0, r2]
  2d49ee:	22e2      	movs	r2, #226
  2d49f0:	0052      	lsls	r2, r2, #1
  2d49f2:	5083      	str	r3, [r0, r2]
  2d49f4:	22e4      	movs	r2, #228
  2d49f6:	0052      	lsls	r2, r2, #1
  2d49f8:	5083      	str	r3, [r0, r2]
  2d49fa:	22e6      	movs	r2, #230
  2d49fc:	0052      	lsls	r2, r2, #1
  2d49fe:	5083      	str	r3, [r0, r2]
  2d4a00:	22e8      	movs	r2, #232
  2d4a02:	0052      	lsls	r2, r2, #1
  2d4a04:	5083      	str	r3, [r0, r2]
  2d4a06:	22ea      	movs	r2, #234
  2d4a08:	0052      	lsls	r2, r2, #1
  2d4a0a:	5083      	str	r3, [r0, r2]
  2d4a0c:	22ec      	movs	r2, #236
  2d4a0e:	0052      	lsls	r2, r2, #1
  2d4a10:	5083      	str	r3, [r0, r2]
  2d4a12:	22ee      	movs	r2, #238
  2d4a14:	0052      	lsls	r2, r2, #1
  2d4a16:	5083      	str	r3, [r0, r2]
  2d4a18:	22f0      	movs	r2, #240
  2d4a1a:	0052      	lsls	r2, r2, #1
  2d4a1c:	5083      	str	r3, [r0, r2]
  2d4a1e:	22f2      	movs	r2, #242
  2d4a20:	0052      	lsls	r2, r2, #1
  2d4a22:	5083      	str	r3, [r0, r2]
  2d4a24:	22f4      	movs	r2, #244
  2d4a26:	0052      	lsls	r2, r2, #1
  2d4a28:	5083      	str	r3, [r0, r2]
  2d4a2a:	22f6      	movs	r2, #246
  2d4a2c:	493d      	ldr	r1, [pc, #244]	(2d4b24 <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEji+0x1c4>)
  2d4a2e:	0052      	lsls	r2, r2, #1
  2d4a30:	5083      	str	r3, [r0, r2]
  2d4a32:	22f8      	movs	r2, #248
  2d4a34:	0052      	lsls	r2, r2, #1
  2d4a36:	5081      	str	r1, [r0, r2]
  2d4a38:	22fa      	movs	r2, #250
  2d4a3a:	0052      	lsls	r2, r2, #1
  2d4a3c:	5081      	str	r1, [r0, r2]
  2d4a3e:	22fc      	movs	r2, #252
  2d4a40:	0052      	lsls	r2, r2, #1
  2d4a42:	5083      	str	r3, [r0, r2]
  2d4a44:	22fe      	movs	r2, #254
  2d4a46:	0052      	lsls	r2, r2, #1
  2d4a48:	5083      	str	r3, [r0, r2]
  2d4a4a:	2280      	movs	r2, #128
  2d4a4c:	0092      	lsls	r2, r2, #2
  2d4a4e:	5083      	str	r3, [r0, r2]
  2d4a50:	2281      	movs	r2, #129
  2d4a52:	0092      	lsls	r2, r2, #2
  2d4a54:	5083      	str	r3, [r0, r2]
  2d4a56:	2282      	movs	r2, #130
  2d4a58:	0092      	lsls	r2, r2, #2
  2d4a5a:	5083      	str	r3, [r0, r2]
  2d4a5c:	2283      	movs	r2, #131
  2d4a5e:	0092      	lsls	r2, r2, #2
  2d4a60:	5083      	str	r3, [r0, r2]
  2d4a62:	23b0      	movs	r3, #176
  2d4a64:	005b      	lsls	r3, r3, #1
  2d4a66:	58c3      	ldr	r3, [r0, r3]
  2d4a68:	9303      	str	r3, [sp, #12]
  2d4a6a:	23ae      	movs	r3, #174
  2d4a6c:	005b      	lsls	r3, r3, #1
  2d4a6e:	58c3      	ldr	r3, [r0, r3]
  2d4a70:	9903      	ldr	r1, [sp, #12]
  2d4a72:	4698      	mov	r8, r3
  2d4a74:	2900      	cmp	r1, #0
  2d4a76:	d020      	beq.n	2d4aba <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEji+0x15a>
  2d4a78:	22ec      	movs	r2, #236
  2d4a7a:	0052      	lsls	r2, r2, #1
  2d4a7c:	4692      	mov	sl, r2
  2d4a7e:	2300      	movs	r3, #0
  2d4a80:	44ca      	add	sl, r9
  2d4a82:	469b      	mov	fp, r3
  2d4a84:	2600      	movs	r6, #0
  2d4a86:	ac05      	add	r4, sp, #20
  2d4a88:	4642      	mov	r2, r8
  2d4a8a:	2500      	movs	r5, #0
  2d4a8c:	2a00      	cmp	r2, #0
  2d4a8e:	d00f      	beq.n	2d4ab0 <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEji+0x150>
  2d4a90:	4650      	mov	r0, sl
  2d4a92:	6026      	str	r6, [r4, #0]
  2d4a94:	6066      	str	r6, [r4, #4]
  2d4a96:	60a6      	str	r6, [r4, #8]
  2d4a98:	1c21      	adds	r1, r4, #0
  2d4a9a:	f7fb fa07 	bl	2cfeac <_ZNSt6vectorIS_IPN6glitch5scene10CBatchMesh8SSegmentE13GameAllocatorIS4_EES5_IS7_EE9push_backERKS7_>
  2d4a9e:	6820      	ldr	r0, [r4, #0]
  2d4aa0:	2800      	cmp	r0, #0
  2d4aa2:	d002      	beq.n	2d4aaa <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEji+0x14a>
  2d4aa4:	2100      	movs	r1, #0
  2d4aa6:	f7ac fc87 	bl	2813b8 <_Z10CustomFreePvi>
  2d4aaa:	3501      	adds	r5, #1
  2d4aac:	4545      	cmp	r5, r8
  2d4aae:	d3ef      	bcc.n	2d4a90 <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEji+0x130>
  2d4ab0:	9903      	ldr	r1, [sp, #12]
  2d4ab2:	2001      	movs	r0, #1
  2d4ab4:	4483      	add	fp, r0
  2d4ab6:	458b      	cmp	fp, r1
  2d4ab8:	d3e6      	bcc.n	2d4a88 <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEji+0x128>
  2d4aba:	687a      	ldr	r2, [r7, #4]
  2d4abc:	464d      	mov	r5, r9
  2d4abe:	35c5      	adds	r5, #197
  2d4ac0:	35ff      	adds	r5, #255
  2d4ac2:	2a00      	cmp	r2, #0
  2d4ac4:	d00f      	beq.n	2d4ae6 <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEji+0x186>
  2d4ac6:	683b      	ldr	r3, [r7, #0]
  2d4ac8:	2600      	movs	r6, #0
  2d4aca:	2400      	movs	r4, #0
  2d4acc:	2b00      	cmp	r3, #0
  2d4ace:	d007      	beq.n	2d4ae0 <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEji+0x180>
  2d4ad0:	1c28      	adds	r0, r5, #0
  2d4ad2:	f7ff febf 	bl	2d4854 <_ZNSt6vectorIbSaIbEE9push_backEb.clone.4>
  2d4ad6:	683b      	ldr	r3, [r7, #0]
  2d4ad8:	3401      	adds	r4, #1
  2d4ada:	42a3      	cmp	r3, r4
  2d4adc:	d8f8      	bhi.n	2d4ad0 <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEji+0x170>
  2d4ade:	687a      	ldr	r2, [r7, #4]
  2d4ae0:	3601      	adds	r6, #1
  2d4ae2:	42b2      	cmp	r2, r6
  2d4ae4:	d8f1      	bhi.n	2d4aca <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEji+0x16a>
  2d4ae6:	464a      	mov	r2, r9
  2d4ae8:	23c8      	movs	r3, #200
  2d4aea:	32a1      	adds	r2, #161
  2d4aec:	4648      	mov	r0, r9
  2d4aee:	005b      	lsls	r3, r3, #1
  2d4af0:	32ff      	adds	r2, #255
  2d4af2:	50c2      	str	r2, [r0, r3]
  2d4af4:	23c6      	movs	r3, #198
  2d4af6:	005b      	lsls	r3, r3, #1
  2d4af8:	50c5      	str	r5, [r0, r3]
  2d4afa:	23ce      	movs	r3, #206
  2d4afc:	005b      	lsls	r3, r3, #1
  2d4afe:	320c      	adds	r2, #12
  2d4b00:	50c2      	str	r2, [r0, r3]
  2d4b02:	23cc      	movs	r3, #204
  2d4b04:	005b      	lsls	r3, r3, #1
  2d4b06:	b009      	add	sp, #36
  2d4b08:	50c5      	str	r5, [r0, r3]
  2d4b0a:	bc3c      	pop	{r2, r3, r4, r5}
  2d4b0c:	4690      	mov	r8, r2
  2d4b0e:	4699      	mov	r9, r3
  2d4b10:	46a2      	mov	sl, r4
  2d4b12:	46ab      	mov	fp, r5
  2d4b14:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d4b16:	46c0      	nop			(mov r8, r8)
  2d4b18:	0039f1f6 	.word	0x0039f1f6
  2d4b1c:	00001e64 	.word	0x00001e64
  2d4b20:	00001228 	.word	0x00001228
  2d4b24:	0000ffff 	.word	0x0000ffff
