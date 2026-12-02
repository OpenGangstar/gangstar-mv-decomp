/* _Z16SwfTextureLoaderPKcii
 * SwfTextureLoader(char const*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50913
 * Address: 0x00356829  Size: 0x154
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SwfTextureLoader
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50913
 * Status: analysis listing
 */

00356828 <_Z16SwfTextureLoaderPKcii>:
  356828:	b5f0      	push	{r4, r5, r6, r7, lr}
  35682a:	465f      	mov	r7, fp
  35682c:	4656      	mov	r6, sl
  35682e:	464d      	mov	r5, r9
  356830:	4644      	mov	r4, r8
  356832:	b4f0      	push	{r4, r5, r6, r7}
  356834:	4d4e      	ldr	r5, [pc, #312]	(356970 <_Z16SwfTextureLoaderPKcii+0x148>)
  356836:	b083      	sub	sp, #12
  356838:	1c04      	adds	r4, r0, #0
  35683a:	447d      	add	r5, pc
  35683c:	f7fe f95a 	bl	354af4 <_Z16isChapterTexturePKc>
  356840:	2800      	cmp	r0, #0
  356842:	d12e      	bne.n	3568a2 <_Z16SwfTextureLoaderPKcii+0x7a>
  356844:	f72b fdf4 	bl	282430 <_Z17GetTextureManagerv>
  356848:	1c22      	adds	r2, r4, #0
  35684a:	1c01      	adds	r1, r0, #0
  35684c:	2300      	movs	r3, #0
  35684e:	4668      	mov	r0, sp
  356850:	f0f2 f9c4 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  356854:	9c00      	ldr	r4, [sp, #0]
  356856:	2c00      	cmp	r4, #0
  356858:	d01b      	beq.n	356892 <_Z16SwfTextureLoaderPKcii+0x6a>
  35685a:	6863      	ldr	r3, [r4, #4]
  35685c:	3301      	adds	r3, #1
  35685e:	6063      	str	r3, [r4, #4]
  356860:	9800      	ldr	r0, [sp, #0]
  356862:	2800      	cmp	r0, #0
  356864:	d001      	beq.n	35686a <_Z16SwfTextureLoaderPKcii+0x42>
  356866:	f72b fc41 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  35686a:	2c00      	cmp	r4, #0
  35686c:	d00c      	beq.n	356888 <_Z16SwfTextureLoaderPKcii+0x60>
  35686e:	4f41      	ldr	r7, [pc, #260]	(356974 <_Z16SwfTextureLoaderPKcii+0x14c>)
  356870:	19eb      	adds	r3, r5, r7
  356872:	6dde      	ldr	r6, [r3, #92]
  356874:	6e1a      	ldr	r2, [r3, #96]
  356876:	4296      	cmp	r6, r2
  356878:	d02f      	beq.n	3568da <_Z16SwfTextureLoaderPKcii+0xb2>
  35687a:	6034      	str	r4, [r6, #0]
  35687c:	6862      	ldr	r2, [r4, #4]
  35687e:	3201      	adds	r2, #1
  356880:	6062      	str	r2, [r4, #4]
  356882:	6dda      	ldr	r2, [r3, #92]
  356884:	3204      	adds	r2, #4
  356886:	65da      	str	r2, [r3, #92]
  356888:	2c00      	cmp	r4, #0
  35688a:	d002      	beq.n	356892 <_Z16SwfTextureLoaderPKcii+0x6a>
  35688c:	1c20      	adds	r0, r4, #0
  35688e:	f72b fc2d 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  356892:	b003      	add	sp, #12
  356894:	1c20      	adds	r0, r4, #0
  356896:	bc3c      	pop	{r2, r3, r4, r5}
  356898:	4690      	mov	r8, r2
  35689a:	4699      	mov	r9, r3
  35689c:	46a2      	mov	sl, r4
  35689e:	46ab      	mov	fp, r5
  3568a0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3568a2:	f7ff fb1b 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3568a6:	23fe      	movs	r3, #254
  3568a8:	005b      	lsls	r3, r3, #1
  3568aa:	58c3      	ldr	r3, [r0, r3]
  3568ac:	2b00      	cmp	r3, #0
  3568ae:	d1c9      	bne.n	356844 <_Z16SwfTextureLoaderPKcii+0x1c>
  3568b0:	f72b fdbe 	bl	282430 <_Z17GetTextureManagerv>
  3568b4:	4a30      	ldr	r2, [pc, #192]	(356978 <_Z16SwfTextureLoaderPKcii+0x150>)
  3568b6:	1c01      	adds	r1, r0, #0
  3568b8:	2300      	movs	r3, #0
  3568ba:	18aa      	adds	r2, r5, r2
  3568bc:	a801      	add	r0, sp, #4
  3568be:	f0f2 f98d 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  3568c2:	9c01      	ldr	r4, [sp, #4]
  3568c4:	2c00      	cmp	r4, #0
  3568c6:	d0e4      	beq.n	356892 <_Z16SwfTextureLoaderPKcii+0x6a>
  3568c8:	6863      	ldr	r3, [r4, #4]
  3568ca:	3301      	adds	r3, #1
  3568cc:	6063      	str	r3, [r4, #4]
  3568ce:	9801      	ldr	r0, [sp, #4]
  3568d0:	2800      	cmp	r0, #0
  3568d2:	d0d9      	beq.n	356888 <_Z16SwfTextureLoaderPKcii+0x60>
  3568d4:	f72b fc0a 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3568d8:	e7d6      	b.n	356888 <_Z16SwfTextureLoaderPKcii+0x60>
  3568da:	6d9b      	ldr	r3, [r3, #88]
  3568dc:	2201      	movs	r2, #1
  3568de:	1af3      	subs	r3, r6, r3
  3568e0:	109b      	asrs	r3, r3, #2
  3568e2:	2b00      	cmp	r3, #0
  3568e4:	d000      	beq.n	3568e8 <_Z16SwfTextureLoaderPKcii+0xc0>
  3568e6:	1c1a      	adds	r2, r3, #0
  3568e8:	18d3      	adds	r3, r2, r3
  3568ea:	009b      	lsls	r3, r3, #2
  3568ec:	1c18      	adds	r0, r3, #0
  3568ee:	4699      	mov	r9, r3
  3568f0:	f72a feda 	bl	2816a8 <_Z11CustomAllocj>
  3568f4:	19eb      	adds	r3, r5, r7
  3568f6:	6d9b      	ldr	r3, [r3, #88]
  3568f8:	4680      	mov	r8, r0
  3568fa:	1af6      	subs	r6, r6, r3
  3568fc:	10b6      	asrs	r6, r6, #2
  3568fe:	469c      	mov	ip, r3
  356900:	1c03      	adds	r3, r0, #0
  356902:	2e00      	cmp	r6, #0
  356904:	dd10      	ble.n	356928 <_Z16SwfTextureLoaderPKcii+0x100>
  356906:	1c31      	adds	r1, r6, #0
  356908:	2200      	movs	r2, #0
  35690a:	4660      	mov	r0, ip
  35690c:	5883      	ldr	r3, [r0, r2]
  35690e:	4640      	mov	r0, r8
  356910:	5083      	str	r3, [r0, r2]
  356912:	2b00      	cmp	r3, #0
  356914:	d002      	beq.n	35691c <_Z16SwfTextureLoaderPKcii+0xf4>
  356916:	6858      	ldr	r0, [r3, #4]
  356918:	3001      	adds	r0, #1
  35691a:	6058      	str	r0, [r3, #4]
  35691c:	3901      	subs	r1, #1
  35691e:	3204      	adds	r2, #4
  356920:	2900      	cmp	r1, #0
  356922:	d1f2      	bne.n	35690a <_Z16SwfTextureLoaderPKcii+0xe2>
  356924:	00b3      	lsls	r3, r6, #2
  356926:	4443      	add	r3, r8
  356928:	1c1a      	adds	r2, r3, #0
  35692a:	3204      	adds	r2, #4
  35692c:	4693      	mov	fp, r2
  35692e:	3a04      	subs	r2, #4
  356930:	c210      	stmia	r2!, {r4}
  356932:	6863      	ldr	r3, [r4, #4]
  356934:	3301      	adds	r3, #1
  356936:	6063      	str	r3, [r4, #4]
  356938:	19eb      	adds	r3, r5, r7
  35693a:	6dde      	ldr	r6, [r3, #92]
  35693c:	6d9b      	ldr	r3, [r3, #88]
  35693e:	469a      	mov	sl, r3
  356940:	4556      	cmp	r6, sl
  356942:	d009      	beq.n	356958 <_Z16SwfTextureLoaderPKcii+0x130>
  356944:	3e04      	subs	r6, #4
  356946:	6830      	ldr	r0, [r6, #0]
  356948:	2800      	cmp	r0, #0
  35694a:	d001      	beq.n	356950 <_Z16SwfTextureLoaderPKcii+0x128>
  35694c:	f72b fbce 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  356950:	45b2      	cmp	sl, r6
  356952:	d1f7      	bne.n	356944 <_Z16SwfTextureLoaderPKcii+0x11c>
  356954:	19eb      	adds	r3, r5, r7
  356956:	6d9e      	ldr	r6, [r3, #88]
  356958:	1c30      	adds	r0, r6, #0
  35695a:	2100      	movs	r1, #0
  35695c:	f72a fd2c 	bl	2813b8 <_Z10CustomFreePvi>
  356960:	19ed      	adds	r5, r5, r7
  356962:	4643      	mov	r3, r8
  356964:	65ab      	str	r3, [r5, #88]
  356966:	4658      	mov	r0, fp
  356968:	444b      	add	r3, r9
  35696a:	65e8      	str	r0, [r5, #92]
  35696c:	662b      	str	r3, [r5, #96]
  35696e:	e78b      	b.n	356888 <_Z16SwfTextureLoaderPKcii+0x60>
  356970:	0031d34a 	.word	0x0031d34a
  356974:	00434db4 	.word	0x00434db4
  356978:	fff4f770 	.word	0xfff4f770
