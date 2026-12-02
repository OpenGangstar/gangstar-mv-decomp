/* _ZN3NPC6UpdateEi
 * NPC::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59625
 * Address: 0x00326279  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59625
 * Status: analysis listing
 */

00326278 <_ZN3NPC6UpdateEi>:
  326278:	b5f0      	push	{r4, r5, r6, r7, lr}
  32627a:	4657      	mov	r7, sl
  32627c:	4646      	mov	r6, r8
  32627e:	b4c0      	push	{r6, r7}
  326280:	b089      	sub	sp, #36
  326282:	1c04      	adds	r4, r0, #0
  326284:	1c0f      	adds	r7, r1, #0
  326286:	2501      	movs	r5, #1
  326288:	f7f3 fba4 	bl	3199d4 <_ZN9Character6UpdateEi>
  32628c:	222c      	movs	r2, #44
  32628e:	1912      	adds	r2, r2, r4
  326290:	426d      	negs	r5, r5
  326292:	1c10      	adds	r0, r2, #0
  326294:	1c29      	adds	r1, r5, #0
  326296:	4690      	mov	r8, r2
  326298:	f00f f9be 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  32629c:	1e06      	subs	r6, r0, #0
  32629e:	d10d      	bne.n	3262bc <_ZN3NPC6UpdateEi+0x44>
  3262a0:	6922      	ldr	r2, [r4, #16]
  3262a2:	2a00      	cmp	r2, #0
  3262a4:	d00a      	beq.n	3262bc <_ZN3NPC6UpdateEi+0x44>
  3262a6:	238e      	movs	r3, #142
  3262a8:	005b      	lsls	r3, r3, #1
  3262aa:	58d3      	ldr	r3, [r2, r3]
  3262ac:	07da      	lsls	r2, r3, #31
  3262ae:	d505      	bpl.n	3262bc <_ZN3NPC6UpdateEi+0x44>
  3262b0:	4640      	mov	r0, r8
  3262b2:	1c39      	adds	r1, r7, #0
  3262b4:	f00e fd4a 	bl	334d4c <_ZN17CharacterAnimator15updateAnimationEi>
  3262b8:	2800      	cmp	r0, #0
  3262ba:	d11c      	bne.n	3262f6 <_ZN3NPC6UpdateEi+0x7e>
  3262bc:	4d23      	ldr	r5, [pc, #140]	(32634c <_ZN3NPC6UpdateEi+0xd4>)
  3262be:	5963      	ldr	r3, [r4, r5]
  3262c0:	2b00      	cmp	r3, #0
  3262c2:	db0d      	blt.n	3262e0 <_ZN3NPC6UpdateEi+0x68>
  3262c4:	26e2      	movs	r6, #226
  3262c6:	00f6      	lsls	r6, r6, #3
  3262c8:	f75e fe68 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3262cc:	5961      	ldr	r1, [r4, r5]
  3262ce:	59a2      	ldr	r2, [r4, r6]
  3262d0:	f048 fdd6 	bl	36ee80 <_ZN12SoundManager14isSoundPlayingEii>
  3262d4:	2800      	cmp	r0, #0
  3262d6:	d125      	bne.n	326324 <_ZN3NPC6UpdateEi+0xac>
  3262d8:	2301      	movs	r3, #1
  3262da:	425b      	negs	r3, r3
  3262dc:	5163      	str	r3, [r4, r5]
  3262de:	51a3      	str	r3, [r4, r6]
  3262e0:	6822      	ldr	r2, [r4, #0]
  3262e2:	23fc      	movs	r3, #252
  3262e4:	1c39      	adds	r1, r7, #0
  3262e6:	58d3      	ldr	r3, [r2, r3]
  3262e8:	1c20      	adds	r0, r4, #0
  3262ea:	4798      	blx	r3
  3262ec:	b009      	add	sp, #36
  3262ee:	bc0c      	pop	{r2, r3}
  3262f0:	4690      	mov	r8, r2
  3262f2:	469a      	mov	sl, r3
  3262f4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3262f6:	23dc      	movs	r3, #220
  3262f8:	00da      	lsls	r2, r3, #3
  3262fa:	58a1      	ldr	r1, [r4, r2]
  3262fc:	4690      	mov	r8, r2
  3262fe:	1c4b      	adds	r3, r1, #1
  326300:	d0dc      	beq.n	3262bc <_ZN3NPC6UpdateEi+0x44>
  326302:	6822      	ldr	r2, [r4, #0]
  326304:	2007      	movs	r0, #7
  326306:	9000      	str	r0, [sp, #0]
  326308:	23c2      	movs	r3, #194
  32630a:	207d      	movs	r0, #125
  32630c:	9001      	str	r0, [sp, #4]
  32630e:	005b      	lsls	r3, r3, #1
  326310:	9602      	str	r6, [sp, #8]
  326312:	58d6      	ldr	r6, [r2, r3]
  326314:	22fe      	movs	r2, #254
  326316:	0592      	lsls	r2, r2, #22
  326318:	1c20      	adds	r0, r4, #0
  32631a:	2301      	movs	r3, #1
  32631c:	47b0      	blx	r6
  32631e:	4642      	mov	r2, r8
  326320:	50a5      	str	r5, [r4, r2]
  326322:	e7cb      	b.n	3262bc <_ZN3NPC6UpdateEi+0x44>
  326324:	f75e fe3a 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  326328:	5965      	ldr	r5, [r4, r5]
  32632a:	6823      	ldr	r3, [r4, #0]
  32632c:	59a6      	ldr	r6, [r4, r6]
  32632e:	46a8      	mov	r8, r5
  326330:	ad05      	add	r5, sp, #20
  326332:	4682      	mov	sl, r0
  326334:	1c21      	adds	r1, r4, #0
  326336:	1c28      	adds	r0, r5, #0
  326338:	6ddb      	ldr	r3, [r3, #92]
  32633a:	4798      	blx	r3
  32633c:	4650      	mov	r0, sl
  32633e:	4641      	mov	r1, r8
  326340:	1c32      	adds	r2, r6, #0
  326342:	1c2b      	adds	r3, r5, #0
  326344:	f048 f8ee 	bl	36e524 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE>
  326348:	e7ca      	b.n	3262e0 <_ZN3NPC6UpdateEi+0x68>
  32634a:	46c0      	nop			(mov r8, r8)
  32634c:	0000070c 	.word	0x0000070c
