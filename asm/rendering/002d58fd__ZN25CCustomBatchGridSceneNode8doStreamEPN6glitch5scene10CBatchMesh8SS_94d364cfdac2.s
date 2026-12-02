/* _ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE
 * CCustomBatchGridSceneNode::doStream(glitch::scene::CBatchMesh::SSegment*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61639
 * Address: 0x002d58fd  Size: 0x108
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61639
 * Status: analysis listing
 */

002d58fc <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE>:
  2d58fc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d58fe:	4647      	mov	r7, r8
  2d5900:	b480      	push	{r7}
  2d5902:	b086      	sub	sp, #24
  2d5904:	2396      	movs	r3, #150
  2d5906:	9103      	str	r1, [sp, #12]
  2d5908:	005b      	lsls	r3, r3, #1
  2d590a:	1c05      	adds	r5, r0, #0
  2d590c:	58c0      	ldr	r0, [r0, r3]
  2d590e:	684b      	ldr	r3, [r1, #4]
  2d5910:	1c0a      	adds	r2, r1, #0
  2d5912:	6f04      	ldr	r4, [r0, #112]
  2d5914:	6880      	ldr	r0, [r0, #8]
  2d5916:	435c      	muls	r4, r3
  2d5918:	1900      	adds	r0, r0, r4
  2d591a:	6ac4      	ldr	r4, [r0, #44]
  2d591c:	2c00      	cmp	r4, #0
  2d591e:	d028      	beq.n	2d5972 <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0x76>
  2d5920:	8822      	ldrh	r2, [r4, #0]
  2d5922:	0410      	lsls	r0, r2, #16
  2d5924:	2a02      	cmp	r2, #2
  2d5926:	d02a      	beq.n	2d597e <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0x82>
  2d5928:	1403      	asrs	r3, r0, #16
  2d592a:	2b08      	cmp	r3, #8
  2d592c:	d055      	beq.n	2d59da <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0xde>
  2d592e:	2b07      	cmp	r3, #7
  2d5930:	d053      	beq.n	2d59da <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0xde>
  2d5932:	1400      	asrs	r0, r0, #16
  2d5934:	2806      	cmp	r0, #6
  2d5936:	d050      	beq.n	2d59da <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0xde>
  2d5938:	2809      	cmp	r0, #9
  2d593a:	d04e      	beq.n	2d59da <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0xde>
  2d593c:	280a      	cmp	r0, #10
  2d593e:	d04c      	beq.n	2d59da <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0xde>
  2d5940:	2803      	cmp	r0, #3
  2d5942:	d04a      	beq.n	2d59da <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0xde>
  2d5944:	2805      	cmp	r0, #5
  2d5946:	d048      	beq.n	2d59da <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0xde>
  2d5948:	2804      	cmp	r0, #4
  2d594a:	d046      	beq.n	2d59da <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0xde>
  2d594c:	6863      	ldr	r3, [r4, #4]
  2d594e:	1c0a      	adds	r2, r1, #0
  2d5950:	2b00      	cmp	r3, #0
  2d5952:	d00e      	beq.n	2d5972 <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0x76>
  2d5954:	685a      	ldr	r2, [r3, #4]
  2d5956:	681b      	ldr	r3, [r3, #0]
  2d5958:	1ad3      	subs	r3, r2, r3
  2d595a:	109b      	asrs	r3, r3, #2
  2d595c:	1c0a      	adds	r2, r1, #0
  2d595e:	2b00      	cmp	r3, #0
  2d5960:	d107      	bne.n	2d5972 <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0x76>
  2d5962:	2801      	cmp	r0, #1
  2d5964:	d105      	bne.n	2d5972 <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0x76>
  2d5966:	2200      	movs	r2, #0
  2d5968:	6849      	ldr	r1, [r1, #4]
  2d596a:	2000      	movs	r0, #0
  2d596c:	f7ff ffa4 	bl	2d58b8 <_Z23CreateCollisionCallbackiPvS_>
  2d5970:	9a03      	ldr	r2, [sp, #12]
  2d5972:	2320      	movs	r3, #32
  2d5974:	5cd0      	ldrb	r0, [r2, r3]
  2d5976:	b006      	add	sp, #24
  2d5978:	bc04      	pop	{r2}
  2d597a:	4690      	mov	r8, r2
  2d597c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d597e:	22ae      	movs	r2, #174
  2d5980:	0052      	lsls	r2, r2, #1
  2d5982:	58aa      	ldr	r2, [r5, r2]
  2d5984:	4690      	mov	r8, r2
  2d5986:	22f8      	movs	r2, #248
  2d5988:	0052      	lsls	r2, r2, #1
  2d598a:	58af      	ldr	r7, [r5, r2]
  2d598c:	22fa      	movs	r2, #250
  2d598e:	0052      	lsls	r2, r2, #1
  2d5990:	58ae      	ldr	r6, [r5, r2]
  2d5992:	4a1b      	ldr	r2, [pc, #108]	(2d5a00 <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0x104>)
  2d5994:	4296      	cmp	r6, r2
  2d5996:	d0cc      	beq.n	2d5932 <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0x36>
  2d5998:	4297      	cmp	r7, r2
  2d599a:	d0ca      	beq.n	2d5932 <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0x36>
  2d599c:	1c19      	adds	r1, r3, #0
  2d599e:	2000      	movs	r0, #0
  2d59a0:	2200      	movs	r2, #0
  2d59a2:	f7ff ff89 	bl	2d58b8 <_Z23CreateCollisionCallbackiPvS_>
  2d59a6:	1c32      	adds	r2, r6, #0
  2d59a8:	4646      	mov	r6, r8
  2d59aa:	4356      	muls	r6, r2
  2d59ac:	23ec      	movs	r3, #236
  2d59ae:	19f7      	adds	r7, r6, r7
  2d59b0:	005b      	lsls	r3, r3, #1
  2d59b2:	0078      	lsls	r0, r7, #1
  2d59b4:	19c7      	adds	r7, r0, r7
  2d59b6:	58e8      	ldr	r0, [r5, r3]
  2d59b8:	00bf      	lsls	r7, r7, #2
  2d59ba:	19c0      	adds	r0, r0, r7
  2d59bc:	6841      	ldr	r1, [r0, #4]
  2d59be:	6883      	ldr	r3, [r0, #8]
  2d59c0:	4299      	cmp	r1, r3
  2d59c2:	d011      	beq.n	2d59e8 <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0xec>
  2d59c4:	9b03      	ldr	r3, [sp, #12]
  2d59c6:	600b      	str	r3, [r1, #0]
  2d59c8:	6843      	ldr	r3, [r0, #4]
  2d59ca:	3304      	adds	r3, #4
  2d59cc:	6043      	str	r3, [r0, #4]
  2d59ce:	8822      	ldrh	r2, [r4, #0]
  2d59d0:	9903      	ldr	r1, [sp, #12]
  2d59d2:	0410      	lsls	r0, r2, #16
  2d59d4:	1403      	asrs	r3, r0, #16
  2d59d6:	2b08      	cmp	r3, #8
  2d59d8:	d1a9      	bne.n	2d592e <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0x32>
  2d59da:	2000      	movs	r0, #0
  2d59dc:	6849      	ldr	r1, [r1, #4]
  2d59de:	2200      	movs	r2, #0
  2d59e0:	f7ff ff6a 	bl	2d58b8 <_Z23CreateCollisionCallbackiPvS_>
  2d59e4:	2001      	movs	r0, #1
  2d59e6:	e7c6      	b.n	2d5976 <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0x7a>
  2d59e8:	2301      	movs	r3, #1
  2d59ea:	9300      	str	r3, [sp, #0]
  2d59ec:	9301      	str	r3, [sp, #4]
  2d59ee:	aa03      	add	r2, sp, #12
  2d59f0:	ab05      	add	r3, sp, #20
  2d59f2:	f7fb fa3d 	bl	2d0e70 <_ZNSt6vectorIPN6glitch5scene10CBatchMesh8SSegmentE13GameAllocatorIS4_EE18_M_insert_overflowEPS4_RKS4_RKSt11__true_typejb>
  2d59f6:	8822      	ldrh	r2, [r4, #0]
  2d59f8:	9903      	ldr	r1, [sp, #12]
  2d59fa:	0410      	lsls	r0, r2, #16
  2d59fc:	e794      	b.n	2d5928 <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE+0x2c>
  2d59fe:	46c0      	nop			(mov r8, r8)
  2d5a00:	0000ffff 	.word	0x0000ffff
