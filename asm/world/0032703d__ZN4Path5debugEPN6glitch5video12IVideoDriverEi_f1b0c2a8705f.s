/* _ZN4Path5debugEPN6glitch5video12IVideoDriverEi
 * Path::debug(glitch::video::IVideoDriver*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60050
 * Address: 0x0032703d  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: Path.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60050
 * Status: analysis listing
 */

0032703c <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi>:
  32703c:	b5f0      	push	{r4, r5, r6, r7, lr}
  32703e:	465f      	mov	r7, fp
  327040:	4656      	mov	r6, sl
  327042:	464d      	mov	r5, r9
  327044:	4644      	mov	r4, r8
  327046:	b4f0      	push	{r4, r5, r6, r7}
  327048:	4692      	mov	sl, r2
  32704a:	6ec3      	ldr	r3, [r0, #108]
  32704c:	6e82      	ldr	r2, [r0, #104]
  32704e:	4928      	ldr	r1, [pc, #160]	(3270f0 <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi+0xb4>)
  327050:	b085      	sub	sp, #20
  327052:	1a9b      	subs	r3, r3, r2
  327054:	109b      	asrs	r3, r3, #2
  327056:	434b      	muls	r3, r1
  327058:	1c06      	adds	r6, r0, #0
  32705a:	2b00      	cmp	r3, #0
  32705c:	d040      	beq.n	3270e0 <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi+0xa4>
  32705e:	2001      	movs	r0, #1
  327060:	2400      	movs	r4, #0
  327062:	4240      	negs	r0, r0
  327064:	2300      	movs	r3, #0
  327066:	ad03      	add	r5, sp, #12
  327068:	466f      	mov	r7, sp
  32706a:	4680      	mov	r8, r0
  32706c:	46a3      	mov	fp, r4
  32706e:	4689      	mov	r9, r1
  327070:	e00a      	b.n	327088 <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi+0x4c>
  327072:	6ef1      	ldr	r1, [r6, #108]
  327074:	6eb2      	ldr	r2, [r6, #104]
  327076:	3401      	adds	r4, #1
  327078:	1c23      	adds	r3, r4, #0
  32707a:	1a89      	subs	r1, r1, r2
  32707c:	1089      	asrs	r1, r1, #2
  32707e:	1c08      	adds	r0, r1, #0
  327080:	4649      	mov	r1, r9
  327082:	4341      	muls	r1, r0
  327084:	42a1      	cmp	r1, r4
  327086:	d92b      	bls.n	3270e0 <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi+0xa4>
  327088:	4554      	cmp	r4, sl
  32708a:	d022      	beq.n	3270d2 <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi+0x96>
  32708c:	4641      	mov	r1, r8
  32708e:	70e9      	strb	r1, [r5, #3]
  327090:	7029      	strb	r1, [r5, #0]
  327092:	7069      	strb	r1, [r5, #1]
  327094:	70a9      	strb	r1, [r5, #2]
  327096:	0059      	lsls	r1, r3, #1
  327098:	18cb      	adds	r3, r1, r3
  32709a:	009b      	lsls	r3, r3, #2
  32709c:	18d3      	adds	r3, r2, r3
  32709e:	681a      	ldr	r2, [r3, #0]
  3270a0:	6898      	ldr	r0, [r3, #8]
  3270a2:	4914      	ldr	r1, [pc, #80]	(3270f4 <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi+0xb8>)
  3270a4:	603a      	str	r2, [r7, #0]
  3270a6:	685a      	ldr	r2, [r3, #4]
  3270a8:	607a      	str	r2, [r7, #4]
  3270aa:	f757 ef98 	blx	27efdc <_stack+0x1fefdc>
  3270ae:	22b4      	movs	r2, #180
  3270b0:	60b8      	str	r0, [r7, #8]
  3270b2:	4911      	ldr	r1, [pc, #68]	(3270f8 <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi+0xbc>)
  3270b4:	4668      	mov	r0, sp
  3270b6:	0052      	lsls	r2, r2, #1
  3270b8:	1c2b      	adds	r3, r5, #0
  3270ba:	f76b ffad 	bl	293018 <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  3270be:	2c00      	cmp	r4, #0
  3270c0:	d1d7      	bne.n	327072 <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi+0x36>
  3270c2:	22b4      	movs	r2, #180
  3270c4:	4668      	mov	r0, sp
  3270c6:	490d      	ldr	r1, [pc, #52]	(3270fc <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi+0xc0>)
  3270c8:	0052      	lsls	r2, r2, #1
  3270ca:	1c2b      	adds	r3, r5, #0
  3270cc:	f76b ffa4 	bl	293018 <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  3270d0:	e7cf      	b.n	327072 <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi+0x36>
  3270d2:	4641      	mov	r1, r8
  3270d4:	4658      	mov	r0, fp
  3270d6:	70e9      	strb	r1, [r5, #3]
  3270d8:	7029      	strb	r1, [r5, #0]
  3270da:	7068      	strb	r0, [r5, #1]
  3270dc:	70a8      	strb	r0, [r5, #2]
  3270de:	e7da      	b.n	327096 <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi+0x5a>
  3270e0:	b005      	add	sp, #20
  3270e2:	bc3c      	pop	{r2, r3, r4, r5}
  3270e4:	4690      	mov	r8, r2
  3270e6:	4699      	mov	r9, r3
  3270e8:	46a2      	mov	sl, r4
  3270ea:	46ab      	mov	fp, r5
  3270ec:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3270ee:	46c0      	nop			(mov r8, r8)
  3270f0:	aaaaaaab 	.word	0xaaaaaaab
  3270f4:	42480000 	.word	0x42480000
  3270f8:	42c80000 	.word	0x42c80000
  3270fc:	41200000 	.word	0x41200000
