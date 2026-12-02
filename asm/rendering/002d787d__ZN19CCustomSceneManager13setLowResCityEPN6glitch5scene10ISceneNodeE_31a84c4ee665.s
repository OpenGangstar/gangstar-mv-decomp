/* _ZN19CCustomSceneManager13setLowResCityEPN6glitch5scene10ISceneNodeE
 * CCustomSceneManager::setLowResCity(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46010
 * Address: 0x002d787d  Size: 0x158
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46010
 * Status: analysis listing
 */

002d787c <_ZN19CCustomSceneManager13setLowResCityEPN6glitch5scene10ISceneNodeE>:
  2d787c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d787e:	4657      	mov	r7, sl
  2d7880:	464e      	mov	r6, r9
  2d7882:	4645      	mov	r5, r8
  2d7884:	b4e0      	push	{r5, r6, r7}
  2d7886:	25a3      	movs	r5, #163
  2d7888:	00ad      	lsls	r5, r5, #2
  2d788a:	4c4f      	ldr	r4, [pc, #316]	(2d79c8 <_ZN19CCustomSceneManager13setLowResCityEPN6glitch5scene10ISceneNodeE+0x14c>)
  2d788c:	5943      	ldr	r3, [r0, r5]
  2d788e:	b08a      	sub	sp, #40
  2d7890:	447c      	add	r4, pc
  2d7892:	1c06      	adds	r6, r0, #0
  2d7894:	1c0f      	adds	r7, r1, #0
  2d7896:	2b00      	cmp	r3, #0
  2d7898:	d005      	beq.n	2d78a6 <_ZN19CCustomSceneManager13setLowResCityEPN6glitch5scene10ISceneNodeE+0x2a>
  2d789a:	b00a      	add	sp, #40
  2d789c:	bc1c      	pop	{r2, r3, r4}
  2d789e:	4690      	mov	r8, r2
  2d78a0:	4699      	mov	r9, r3
  2d78a2:	46a2      	mov	sl, r4
  2d78a4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d78a6:	4a49      	ldr	r2, [pc, #292]	(2d79cc <_ZN19CCustomSceneManager13setLowResCityEPN6glitch5scene10ISceneNodeE+0x150>)
  2d78a8:	46a2      	mov	sl, r4
  2d78aa:	20b0      	movs	r0, #176
  2d78ac:	4691      	mov	r9, r2
  2d78ae:	44ca      	add	sl, r9
  2d78b0:	2299      	movs	r2, #153
  2d78b2:	4651      	mov	r1, sl
  2d78b4:	0052      	lsls	r2, r2, #1
  2d78b6:	2301      	movs	r3, #1
  2d78b8:	0080      	lsls	r0, r0, #2
  2d78ba:	f7a9 fe31 	bl	281520 <_Z11CustomAllocjPKcii>
  2d78be:	4680      	mov	r8, r0
  2d78c0:	20b8      	movs	r0, #184
  2d78c2:	0040      	lsls	r0, r0, #1
  2d78c4:	5830      	ldr	r0, [r6, r0]
  2d78c6:	1c32      	adds	r2, r6, #0
  2d78c8:	3220      	adds	r2, #32
  2d78ca:	9000      	str	r0, [sp, #0]
  2d78cc:	6a70      	ldr	r0, [r6, #36]
  2d78ce:	6ab3      	ldr	r3, [r6, #40]
  2d78d0:	6971      	ldr	r1, [r6, #20]
  2d78d2:	9001      	str	r0, [sp, #4]
  2d78d4:	4640      	mov	r0, r8
  2d78d6:	f7ff ff35 	bl	2d7744 <_ZN23CLowResCitySceneManagerC1EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE>
  2d78da:	4b3d      	ldr	r3, [pc, #244]	(2d79d0 <_ZN19CCustomSceneManager13setLowResCityEPN6glitch5scene10ISceneNodeE+0x154>)
  2d78dc:	4642      	mov	r2, r8
  2d78de:	5172      	str	r2, [r6, r5]
  2d78e0:	58e3      	ldr	r3, [r4, r3]
  2d78e2:	781b      	ldrb	r3, [r3, #0]
  2d78e4:	2b00      	cmp	r3, #0
  2d78e6:	d067      	beq.n	2d79b8 <_ZN19CCustomSceneManager13setLowResCityEPN6glitch5scene10ISceneNodeE+0x13c>
  2d78e8:	239b      	movs	r3, #155
  2d78ea:	005b      	lsls	r3, r3, #1
  2d78ec:	9300      	str	r3, [sp, #0]
  2d78ee:	2100      	movs	r1, #0
  2d78f0:	2200      	movs	r2, #0
  2d78f2:	4653      	mov	r3, sl
  2d78f4:	207c      	movs	r0, #124
  2d78f6:	f7a9 fecf 	bl	281698 <_ZnwjiiPKci>
  2d78fa:	1c05      	adds	r5, r0, #0
  2d78fc:	f117 fa4e 	bl	3eed9c <_ZN6glitch5scene10CBatchMeshC1Ev>
  2d7900:	9509      	str	r5, [sp, #36]
  2d7902:	2d00      	cmp	r5, #0
  2d7904:	d002      	beq.n	2d790c <_ZN19CCustomSceneManager13setLowResCityEPN6glitch5scene10ISceneNodeE+0x90>
  2d7906:	686b      	ldr	r3, [r5, #4]
  2d7908:	3301      	adds	r3, #1
  2d790a:	606b      	str	r3, [r5, #4]
  2d790c:	ad07      	add	r5, sp, #28
  2d790e:	2330      	movs	r3, #48
  2d7910:	464a      	mov	r2, r9
  2d7912:	606b      	str	r3, [r5, #4]
  2d7914:	9307      	str	r3, [sp, #28]
  2d7916:	18a3      	adds	r3, r4, r2
  2d7918:	229d      	movs	r2, #157
  2d791a:	0052      	lsls	r2, r2, #1
  2d791c:	2086      	movs	r0, #134
  2d791e:	9200      	str	r2, [sp, #0]
  2d7920:	2100      	movs	r1, #0
  2d7922:	2200      	movs	r2, #0
  2d7924:	0080      	lsls	r0, r0, #2
  2d7926:	f7a9 feb7 	bl	281698 <_ZnwjiiPKci>
  2d792a:	ab09      	add	r3, sp, #36
  2d792c:	1c29      	adds	r1, r5, #0
  2d792e:	9300      	str	r3, [sp, #0]
  2d7930:	25a3      	movs	r5, #163
  2d7932:	2301      	movs	r3, #1
  2d7934:	2202      	movs	r2, #2
  2d7936:	00ad      	lsls	r5, r5, #2
  2d7938:	425b      	negs	r3, r3
  2d793a:	1c04      	adds	r4, r0, #0
  2d793c:	f7fd fabc 	bl	2d4eb8 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE>
  2d7940:	5973      	ldr	r3, [r6, r5]
  2d7942:	1c21      	adds	r1, r4, #0
  2d7944:	6858      	ldr	r0, [r3, #4]
  2d7946:	6803      	ldr	r3, [r0, #0]
  2d7948:	6ddb      	ldr	r3, [r3, #92]
  2d794a:	4798      	blx	r3
  2d794c:	6823      	ldr	r3, [r4, #0]
  2d794e:	3b0c      	subs	r3, #12
  2d7950:	6818      	ldr	r0, [r3, #0]
  2d7952:	1820      	adds	r0, r4, r0
  2d7954:	f7aa fbca 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2d7958:	2394      	movs	r3, #148
  2d795a:	009a      	lsls	r2, r3, #2
  2d795c:	2300      	movs	r3, #0
  2d795e:	54b3      	strb	r3, [r6, r2]
  2d7960:	469a      	mov	sl, r3
  2d7962:	5973      	ldr	r3, [r6, r5]
  2d7964:	1c39      	adds	r1, r7, #0
  2d7966:	4690      	mov	r8, r2
  2d7968:	6858      	ldr	r0, [r3, #4]
  2d796a:	6803      	ldr	r3, [r0, #0]
  2d796c:	6ddb      	ldr	r3, [r3, #92]
  2d796e:	4798      	blx	r3
  2d7970:	683b      	ldr	r3, [r7, #0]
  2d7972:	3b0c      	subs	r3, #12
  2d7974:	6818      	ldr	r0, [r3, #0]
  2d7976:	1838      	adds	r0, r7, r0
  2d7978:	f7aa fbb8 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2d797c:	5970      	ldr	r0, [r6, r5]
  2d797e:	2200      	movs	r2, #0
  2d7980:	1c39      	adds	r1, r7, #0
  2d7982:	6803      	ldr	r3, [r0, #0]
  2d7984:	6d9d      	ldr	r5, [r3, #88]
  2d7986:	ab04      	add	r3, sp, #16
  2d7988:	605a      	str	r2, [r3, #4]
  2d798a:	609a      	str	r2, [r3, #8]
  2d798c:	9204      	str	r2, [sp, #16]
  2d798e:	4652      	mov	r2, sl
  2d7990:	9200      	str	r2, [sp, #0]
  2d7992:	9201      	str	r2, [sp, #4]
  2d7994:	9302      	str	r3, [sp, #8]
  2d7996:	1c22      	adds	r2, r4, #0
  2d7998:	2300      	movs	r3, #0
  2d799a:	47a8      	blx	r5
  2d799c:	2301      	movs	r3, #1
  2d799e:	4642      	mov	r2, r8
  2d79a0:	54b3      	strb	r3, [r6, r2]
  2d79a2:	683b      	ldr	r3, [r7, #0]
  2d79a4:	1c38      	adds	r0, r7, #0
  2d79a6:	6e9b      	ldr	r3, [r3, #104]
  2d79a8:	4798      	blx	r3
  2d79aa:	9809      	ldr	r0, [sp, #36]
  2d79ac:	2800      	cmp	r0, #0
  2d79ae:	d100      	bne.n	2d79b2 <_ZN19CCustomSceneManager13setLowResCityEPN6glitch5scene10ISceneNodeE+0x136>
  2d79b0:	e773      	b.n	2d789a <_ZN19CCustomSceneManager13setLowResCityEPN6glitch5scene10ISceneNodeE+0x1e>
  2d79b2:	f7aa fb9b 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2d79b6:	e770      	b.n	2d789a <_ZN19CCustomSceneManager13setLowResCityEPN6glitch5scene10ISceneNodeE+0x1e>
  2d79b8:	4643      	mov	r3, r8
  2d79ba:	6858      	ldr	r0, [r3, #4]
  2d79bc:	1c39      	adds	r1, r7, #0
  2d79be:	6803      	ldr	r3, [r0, #0]
  2d79c0:	6ddb      	ldr	r3, [r3, #92]
  2d79c2:	4798      	blx	r3
  2d79c4:	e769      	b.n	2d789a <_ZN19CCustomSceneManager13setLowResCityEPN6glitch5scene10ISceneNodeE+0x1e>
  2d79c6:	46c0      	nop			(mov r8, r8)
  2d79c8:	0039c2f4 	.word	0x0039c2f4
  2d79cc:	fff476c4 	.word	0xfff476c4
  2d79d0:	00000df4 	.word	0x00000df4
