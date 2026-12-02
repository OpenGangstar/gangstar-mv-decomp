/* _Z18getFrameModuleRectP7ASpriteiii
 * getFrameModuleRect(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49550
 * Address: 0x002e5949  Size: 0xf4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:getFrameModuleRect; source-marker subsystem differs:missions
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49550
 * Status: analysis listing
 */

002e5948 <_Z18getFrameModuleRectP7ASpriteiii>:
  2e5948:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e594a:	4657      	mov	r7, sl
  2e594c:	464e      	mov	r6, r9
  2e594e:	4645      	mov	r5, r8
  2e5950:	b4e0      	push	{r5, r6, r7}
  2e5952:	4c38      	ldr	r4, [pc, #224]	(2e5a34 <_Z18getFrameModuleRectP7ASpriteiii+0xec>)
  2e5954:	4698      	mov	r8, r3
  2e5956:	4b38      	ldr	r3, [pc, #224]	(2e5a38 <_Z18getFrameModuleRectP7ASpriteiii+0xf0>)
  2e5958:	447c      	add	r4, pc
  2e595a:	4682      	mov	sl, r0
  2e595c:	58e3      	ldr	r3, [r4, r3]
  2e595e:	9808      	ldr	r0, [sp, #32]
  2e5960:	1c0f      	adds	r7, r1, #0
  2e5962:	3308      	adds	r3, #8
  2e5964:	4651      	mov	r1, sl
  2e5966:	600b      	str	r3, [r1, #0]
  2e5968:	2300      	movs	r3, #0
  2e596a:	604b      	str	r3, [r1, #4]
  2e596c:	608b      	str	r3, [r1, #8]
  2e596e:	60cb      	str	r3, [r1, #12]
  2e5970:	610b      	str	r3, [r1, #16]
  2e5972:	4681      	mov	r9, r0
  2e5974:	1c11      	adds	r1, r2, #0
  2e5976:	1c38      	adds	r0, r7, #0
  2e5978:	f07d fd8e 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2e597c:	7d45      	ldrb	r5, [r0, #21]
  2e597e:	7d03      	ldrb	r3, [r0, #20]
  2e5980:	7802      	ldrb	r2, [r0, #0]
  2e5982:	022d      	lsls	r5, r5, #8
  2e5984:	431d      	orrs	r5, r3
  2e5986:	7843      	ldrb	r3, [r0, #1]
  2e5988:	042d      	lsls	r5, r5, #16
  2e598a:	142d      	asrs	r5, r5, #16
  2e598c:	021b      	lsls	r3, r3, #8
  2e598e:	4313      	orrs	r3, r2
  2e5990:	041b      	lsls	r3, r3, #16
  2e5992:	141b      	asrs	r3, r3, #16
  2e5994:	195b      	adds	r3, r3, r5
  2e5996:	1c04      	adds	r4, r0, #0
  2e5998:	429d      	cmp	r5, r3
  2e599a:	db10      	blt.n	2e59be <_Z18getFrameModuleRectP7ASpriteiii+0x76>
  2e599c:	e044      	b.n	2e5a28 <_Z18getFrameModuleRectP7ASpriteiii+0xe0>
  2e599e:	7862      	ldrb	r2, [r4, #1]
  2e59a0:	7821      	ldrb	r1, [r4, #0]
  2e59a2:	7d63      	ldrb	r3, [r4, #21]
  2e59a4:	0212      	lsls	r2, r2, #8
  2e59a6:	430a      	orrs	r2, r1
  2e59a8:	7d21      	ldrb	r1, [r4, #20]
  2e59aa:	021b      	lsls	r3, r3, #8
  2e59ac:	0412      	lsls	r2, r2, #16
  2e59ae:	430b      	orrs	r3, r1
  2e59b0:	041b      	lsls	r3, r3, #16
  2e59b2:	1412      	asrs	r2, r2, #16
  2e59b4:	141b      	asrs	r3, r3, #16
  2e59b6:	3501      	adds	r5, #1
  2e59b8:	18d3      	adds	r3, r2, r3
  2e59ba:	42ab      	cmp	r3, r5
  2e59bc:	dd34      	ble.n	2e5a28 <_Z18getFrameModuleRectP7ASpriteiii+0xe0>
  2e59be:	1c38      	adds	r0, r7, #0
  2e59c0:	1c29      	adds	r1, r5, #0
  2e59c2:	f07d fd71 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2e59c6:	7843      	ldrb	r3, [r0, #1]
  2e59c8:	7802      	ldrb	r2, [r0, #0]
  2e59ca:	1c06      	adds	r6, r0, #0
  2e59cc:	021b      	lsls	r3, r3, #8
  2e59ce:	4313      	orrs	r3, r2
  2e59d0:	4543      	cmp	r3, r8
  2e59d2:	d1e4      	bne.n	2e599e <_Z18getFrameModuleRectP7ASpriteiii+0x56>
  2e59d4:	464a      	mov	r2, r9
  2e59d6:	2a00      	cmp	r2, #0
  2e59d8:	dd03      	ble.n	2e59e2 <_Z18getFrameModuleRectP7ASpriteiii+0x9a>
  2e59da:	2301      	movs	r3, #1
  2e59dc:	425b      	negs	r3, r3
  2e59de:	4499      	add	r9, r3
  2e59e0:	e7dd      	b.n	2e599e <_Z18getFrameModuleRectP7ASpriteiii+0x56>
  2e59e2:	4641      	mov	r1, r8
  2e59e4:	1c38      	adds	r0, r7, #0
  2e59e6:	f07d fd65 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2e59ea:	78f2      	ldrb	r2, [r6, #3]
  2e59ec:	78b3      	ldrb	r3, [r6, #2]
  2e59ee:	79c4      	ldrb	r4, [r0, #7]
  2e59f0:	0212      	lsls	r2, r2, #8
  2e59f2:	431a      	orrs	r2, r3
  2e59f4:	7983      	ldrb	r3, [r0, #6]
  2e59f6:	0224      	lsls	r4, r4, #8
  2e59f8:	7931      	ldrb	r1, [r6, #4]
  2e59fa:	431c      	orrs	r4, r3
  2e59fc:	7973      	ldrb	r3, [r6, #5]
  2e59fe:	7a05      	ldrb	r5, [r0, #8]
  2e5a00:	0412      	lsls	r2, r2, #16
  2e5a02:	021b      	lsls	r3, r3, #8
  2e5a04:	430b      	orrs	r3, r1
  2e5a06:	7a41      	ldrb	r1, [r0, #9]
  2e5a08:	0424      	lsls	r4, r4, #16
  2e5a0a:	041b      	lsls	r3, r3, #16
  2e5a0c:	0209      	lsls	r1, r1, #8
  2e5a0e:	4329      	orrs	r1, r5
  2e5a10:	0409      	lsls	r1, r1, #16
  2e5a12:	1412      	asrs	r2, r2, #16
  2e5a14:	141b      	asrs	r3, r3, #16
  2e5a16:	1424      	asrs	r4, r4, #16
  2e5a18:	1409      	asrs	r1, r1, #16
  2e5a1a:	4650      	mov	r0, sl
  2e5a1c:	1914      	adds	r4, r2, r4
  2e5a1e:	1859      	adds	r1, r3, r1
  2e5a20:	6042      	str	r2, [r0, #4]
  2e5a22:	6083      	str	r3, [r0, #8]
  2e5a24:	60c4      	str	r4, [r0, #12]
  2e5a26:	6101      	str	r1, [r0, #16]
  2e5a28:	4650      	mov	r0, sl
  2e5a2a:	bc1c      	pop	{r2, r3, r4}
  2e5a2c:	4690      	mov	r8, r2
  2e5a2e:	4699      	mov	r9, r3
  2e5a30:	46a2      	mov	sl, r4
  2e5a32:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e5a34:	0038e22c 	.word	0x0038e22c
  2e5a38:	000019bc 	.word	0x000019bc
