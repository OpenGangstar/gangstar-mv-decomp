/* _ZN15TouchScreenBase6updateEd
 * TouchScreenBase::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47485
 * Address: 0x003677a1  Size: 0xa8
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47485
 * Status: analysis listing
 */

003677a0 <_ZN15TouchScreenBase6updateEd>:
  3677a0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3677a2:	465f      	mov	r7, fp
  3677a4:	4656      	mov	r6, sl
  3677a6:	464d      	mov	r5, r9
  3677a8:	4644      	mov	r4, r8
  3677aa:	b4f0      	push	{r4, r5, r6, r7}
  3677ac:	21e4      	movs	r1, #228
  3677ae:	0049      	lsls	r1, r1, #1
  3677b0:	4689      	mov	r9, r1
  3677b2:	4680      	mov	r8, r0
  3677b4:	44c1      	add	r9, r8
  3677b6:	464f      	mov	r7, r9
  3677b8:	2501      	movs	r5, #1
  3677ba:	21ea      	movs	r1, #234
  3677bc:	603a      	str	r2, [r7, #0]
  3677be:	607b      	str	r3, [r7, #4]
  3677c0:	1c04      	adds	r4, r0, #0
  3677c2:	004a      	lsls	r2, r1, #1
  3677c4:	426b      	negs	r3, r5
  3677c6:	b083      	sub	sp, #12
  3677c8:	3420      	adds	r4, #32
  3677ca:	4692      	mov	sl, r2
  3677cc:	469b      	mov	fp, r3
  3677ce:	e01c      	b.n	36780a <_ZN15TouchScreenBase6updateEd+0x6a>
  3677d0:	4b1c      	ldr	r3, [pc, #112]	(367844 <_ZN15TouchScreenBase6updateEd+0xa4>)
  3677d2:	4a1b      	ldr	r2, [pc, #108]	(367840 <_ZN15TouchScreenBase6updateEd+0xa0>)
  3677d4:	6820      	ldr	r0, [r4, #0]
  3677d6:	6861      	ldr	r1, [r4, #4]
  3677d8:	464f      	mov	r7, r9
  3677da:	f717 ebc4 	blx	27ef64 <_stack+0x1fef64>
  3677de:	683a      	ldr	r2, [r7, #0]
  3677e0:	687b      	ldr	r3, [r7, #4]
  3677e2:	f717 ea10 	blx	27ec04 <_stack+0x1fec04>
  3677e6:	2800      	cmp	r0, #0
  3677e8:	d014      	beq.n	367814 <_ZN15TouchScreenBase6updateEd+0x74>
  3677ea:	7d23      	ldrb	r3, [r4, #20]
  3677ec:	2b00      	cmp	r3, #0
  3677ee:	d008      	beq.n	367802 <_ZN15TouchScreenBase6updateEd+0x62>
  3677f0:	4659      	mov	r1, fp
  3677f2:	4642      	mov	r2, r8
  3677f4:	7526      	strb	r6, [r4, #20]
  3677f6:	61a1      	str	r1, [r4, #24]
  3677f8:	4452      	add	r2, sl
  3677fa:	6813      	ldr	r3, [r2, #0]
  3677fc:	9f01      	ldr	r7, [sp, #4]
  3677fe:	42bb      	cmp	r3, r7
  367800:	d019      	beq.n	367836 <_ZN15TouchScreenBase6updateEd+0x96>
  367802:	3501      	adds	r5, #1
  367804:	3438      	adds	r4, #56
  367806:	2d09      	cmp	r5, #9
  367808:	d00e      	beq.n	367828 <_ZN15TouchScreenBase6updateEd+0x88>
  36780a:	1e6f      	subs	r7, r5, #1
  36780c:	9701      	str	r7, [sp, #4]
  36780e:	7a26      	ldrb	r6, [r4, #8]
  367810:	2e00      	cmp	r6, #0
  367812:	d0dd      	beq.n	3677d0 <_ZN15TouchScreenBase6updateEd+0x30>
  367814:	7d23      	ldrb	r3, [r4, #20]
  367816:	2b00      	cmp	r3, #0
  367818:	d0f3      	beq.n	367802 <_ZN15TouchScreenBase6updateEd+0x62>
  36781a:	4642      	mov	r2, r8
  36781c:	4452      	add	r2, sl
  36781e:	6015      	str	r5, [r2, #0]
  367820:	3501      	adds	r5, #1
  367822:	3438      	adds	r4, #56
  367824:	2d09      	cmp	r5, #9
  367826:	d1f0      	bne.n	36780a <_ZN15TouchScreenBase6updateEd+0x6a>
  367828:	b003      	add	sp, #12
  36782a:	bc3c      	pop	{r2, r3, r4, r5}
  36782c:	4690      	mov	r8, r2
  36782e:	4699      	mov	r9, r3
  367830:	46a2      	mov	sl, r4
  367832:	46ab      	mov	fp, r5
  367834:	bdf0      	pop	{r4, r5, r6, r7, pc}
  367836:	1eab      	subs	r3, r5, #2
  367838:	6013      	str	r3, [r2, #0]
  36783a:	e7e2      	b.n	367802 <_ZN15TouchScreenBase6updateEd+0x62>
  36783c:	46c0      	nop			(mov r8, r8)
  36783e:	46c0      	nop			(mov r8, r8)
  367840:	00000000 	.word	0x00000000
  367844:	3fe00000 	.word	0x3fe00000
