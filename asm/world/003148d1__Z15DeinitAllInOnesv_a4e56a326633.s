/* _Z15DeinitAllInOnesv
 * DeinitAllInOnes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55163
 * Address: 0x003148d1  Size: 0x120
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DeinitAllInOnes; source-marker subsystem differs:characters
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55163
 * Status: analysis listing
 */

003148d0 <_Z15DeinitAllInOnesv>:
  3148d0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3148d2:	465f      	mov	r7, fp
  3148d4:	4656      	mov	r6, sl
  3148d6:	464d      	mov	r5, r9
  3148d8:	4644      	mov	r4, r8
  3148da:	b4f0      	push	{r4, r5, r6, r7}
  3148dc:	4a3f      	ldr	r2, [pc, #252]	(3149dc <_Z15DeinitAllInOnesv+0x10c>)
  3148de:	4b40      	ldr	r3, [pc, #256]	(3149e0 <_Z15DeinitAllInOnesv+0x110>)
  3148e0:	b089      	sub	sp, #36
  3148e2:	447a      	add	r2, pc
  3148e4:	58d3      	ldr	r3, [r2, r3]
  3148e6:	9201      	str	r2, [sp, #4]
  3148e8:	2200      	movs	r2, #0
  3148ea:	4691      	mov	r9, r2
  3148ec:	466a      	mov	r2, sp
  3148ee:	1d1e      	adds	r6, r3, #4
  3148f0:	321c      	adds	r2, #28
  3148f2:	9303      	str	r3, [sp, #12]
  3148f4:	2300      	movs	r3, #0
  3148f6:	9202      	str	r2, [sp, #8]
  3148f8:	469a      	mov	sl, r3
  3148fa:	464a      	mov	r2, r9
  3148fc:	0053      	lsls	r3, r2, #1
  3148fe:	9a03      	ldr	r2, [sp, #12]
  314900:	444b      	add	r3, r9
  314902:	009b      	lsls	r3, r3, #2
  314904:	18d2      	adds	r2, r2, r3
  314906:	1f33      	subs	r3, r6, #4
  314908:	4693      	mov	fp, r2
  31490a:	4698      	mov	r8, r3
  31490c:	6832      	ldr	r2, [r6, #0]
  31490e:	681b      	ldr	r3, [r3, #0]
  314910:	1ad2      	subs	r2, r2, r3
  314912:	1092      	asrs	r2, r2, #2
  314914:	2a00      	cmp	r2, #0
  314916:	d017      	beq.n	314948 <_Z15DeinitAllInOnesv+0x78>
  314918:	2500      	movs	r5, #0
  31491a:	2700      	movs	r7, #0
  31491c:	00ad      	lsls	r5, r5, #2
  31491e:	195d      	adds	r5, r3, r5
  314920:	682c      	ldr	r4, [r5, #0]
  314922:	2c00      	cmp	r4, #0
  314924:	d005      	beq.n	314932 <_Z15DeinitAllInOnesv+0x62>
  314926:	1c20      	adds	r0, r4, #0
  314928:	f7f8 fa02 	bl	30cd30 <_ZN12AllInOneInfoD1Ev>
  31492c:	1c20      	adds	r0, r4, #0
  31492e:	f76c fd79 	bl	281424 <_ZdlPv>
  314932:	4652      	mov	r2, sl
  314934:	602a      	str	r2, [r5, #0]
  314936:	4642      	mov	r2, r8
  314938:	6813      	ldr	r3, [r2, #0]
  31493a:	6832      	ldr	r2, [r6, #0]
  31493c:	3701      	adds	r7, #1
  31493e:	1c3d      	adds	r5, r7, #0
  314940:	1ad2      	subs	r2, r2, r3
  314942:	1092      	asrs	r2, r2, #2
  314944:	42ba      	cmp	r2, r7
  314946:	d8e9      	bhi.n	31491c <_Z15DeinitAllInOnesv+0x4c>
  314948:	2300      	movs	r3, #0
  31494a:	9a02      	ldr	r2, [sp, #8]
  31494c:	4658      	mov	r0, fp
  31494e:	2100      	movs	r1, #0
  314950:	9307      	str	r3, [sp, #28]
  314952:	f7ff ffa9 	bl	3148a8 <_ZNSt6vectorIP12AllInOneInfoSaIS1_EE6resizeEjRKS1_>
  314956:	2201      	movs	r2, #1
  314958:	4491      	add	r9, r2
  31495a:	464b      	mov	r3, r9
  31495c:	360c      	adds	r6, #12
  31495e:	2b04      	cmp	r3, #4
  314960:	d1cb      	bne.n	3148fa <_Z15DeinitAllInOnesv+0x2a>
  314962:	9a01      	ldr	r2, [sp, #4]
  314964:	4b1f      	ldr	r3, [pc, #124]	(3149e4 <_Z15DeinitAllInOnesv+0x114>)
  314966:	2500      	movs	r5, #0
  314968:	ae04      	add	r6, sp, #16
  31496a:	58d3      	ldr	r3, [r2, r3]
  31496c:	2700      	movs	r7, #0
  31496e:	1c1c      	adds	r4, r3, #0
  314970:	4698      	mov	r8, r3
  314972:	4b1d      	ldr	r3, [pc, #116]	(3149e8 <_Z15DeinitAllInOnesv+0x118>)
  314974:	3418      	adds	r4, #24
  314976:	58d3      	ldr	r3, [r2, r3]
  314978:	469a      	mov	sl, r3
  31497a:	ab06      	add	r3, sp, #24
  31497c:	4699      	mov	r9, r3
  31497e:	0168      	lsls	r0, r5, #5
  314980:	4652      	mov	r2, sl
  314982:	4440      	add	r0, r8
  314984:	6072      	str	r2, [r6, #4]
  314986:	1c31      	adds	r1, r6, #0
  314988:	300c      	adds	r0, #12
  31498a:	6037      	str	r7, [r6, #0]
  31498c:	f79e fea2 	bl	2b36d4 <_ZN6glitch7collada16CColladaDatabaseaSERKS1_>
  314990:	1c30      	adds	r0, r6, #0
  314992:	f15f fb89 	bl	4740a8 <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  314996:	9706      	str	r7, [sp, #24]
  314998:	1f23      	subs	r3, r4, #4
  31499a:	6821      	ldr	r1, [r4, #0]
  31499c:	681b      	ldr	r3, [r3, #0]
  31499e:	1aca      	subs	r2, r1, r3
  3149a0:	1092      	asrs	r2, r2, #2
  3149a2:	2a00      	cmp	r2, #0
  3149a4:	d012      	beq.n	3149cc <_Z15DeinitAllInOnesv+0xfc>
  3149a6:	4299      	cmp	r1, r3
  3149a8:	d000      	beq.n	3149ac <_Z15DeinitAllInOnesv+0xdc>
  3149aa:	6023      	str	r3, [r4, #0]
  3149ac:	3501      	adds	r5, #1
  3149ae:	3420      	adds	r4, #32
  3149b0:	2d04      	cmp	r5, #4
  3149b2:	d1e4      	bne.n	31497e <_Z15DeinitAllInOnesv+0xae>
  3149b4:	9a01      	ldr	r2, [sp, #4]
  3149b6:	4b0d      	ldr	r3, [pc, #52]	(3149ec <_Z15DeinitAllInOnesv+0x11c>)
  3149b8:	b009      	add	sp, #36
  3149ba:	58d3      	ldr	r3, [r2, r3]
  3149bc:	2201      	movs	r2, #1
  3149be:	701a      	strb	r2, [r3, #0]
  3149c0:	bc3c      	pop	{r2, r3, r4, r5}
  3149c2:	4690      	mov	r8, r2
  3149c4:	4699      	mov	r9, r3
  3149c6:	46a2      	mov	sl, r4
  3149c8:	46ab      	mov	fp, r5
  3149ca:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3149cc:	0168      	lsls	r0, r5, #5
  3149ce:	4440      	add	r0, r8
  3149d0:	3014      	adds	r0, #20
  3149d2:	2200      	movs	r2, #0
  3149d4:	464b      	mov	r3, r9
  3149d6:	f7ff fef3 	bl	3147c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE14_M_fill_insertEPS1_jRKS1_>
  3149da:	e7e7      	b.n	3149ac <_Z15DeinitAllInOnesv+0xdc>
  3149dc:	0035f2a2 	.word	0x0035f2a2
  3149e0:	00000f48 	.word	0x00000f48
  3149e4:	000023f4 	.word	0x000023f4
  3149e8:	00003310 	.word	0x00003310
  3149ec:	00002b04 	.word	0x00002b04
