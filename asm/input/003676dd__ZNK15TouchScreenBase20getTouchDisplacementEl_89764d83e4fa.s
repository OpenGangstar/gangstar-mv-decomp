/* _ZNK15TouchScreenBase20getTouchDisplacementEl
 * TouchScreenBase::getTouchDisplacement(long) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52322
 * Address: 0x003676dd  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52322
 * Status: analysis listing
 */

003676dc <_ZNK15TouchScreenBase20getTouchDisplacementEl>:
  3676dc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3676de:	4657      	mov	r7, sl
  3676e0:	464e      	mov	r6, r9
  3676e2:	4645      	mov	r5, r8
  3676e4:	b4e0      	push	{r5, r6, r7}
  3676e6:	00d6      	lsls	r6, r2, #3
  3676e8:	1ab5      	subs	r5, r6, r2
  3676ea:	00ec      	lsls	r4, r5, #3
  3676ec:	190c      	adds	r4, r1, r4
  3676ee:	1c27      	adds	r7, r4, #0
  3676f0:	3730      	adds	r7, #48
  3676f2:	4b20      	ldr	r3, [pc, #128]	(367774 <_ZNK15TouchScreenBase20getTouchDisplacementEl+0x98>)
  3676f4:	793f      	ldrb	r7, [r7, #4]
  3676f6:	447b      	add	r3, pc
  3676f8:	2f00      	cmp	r7, #0
  3676fa:	d004      	beq.n	367706 <_ZNK15TouchScreenBase20getTouchDisplacementEl+0x2a>
  3676fc:	1c27      	adds	r7, r4, #0
  3676fe:	3728      	adds	r7, #40
  367700:	783f      	ldrb	r7, [r7, #0]
  367702:	2f00      	cmp	r7, #0
  367704:	d10b      	bne.n	36771e <_ZNK15TouchScreenBase20getTouchDisplacementEl+0x42>
  367706:	4a1c      	ldr	r2, [pc, #112]	(367778 <_ZNK15TouchScreenBase20getTouchDisplacementEl+0x9c>)
  367708:	589a      	ldr	r2, [r3, r2]
  36770a:	2300      	movs	r3, #0
  36770c:	8083      	strh	r3, [r0, #4]
  36770e:	3208      	adds	r2, #8
  367710:	6002      	str	r2, [r0, #0]
  367712:	80c3      	strh	r3, [r0, #6]
  367714:	bc1c      	pop	{r2, r3, r4}
  367716:	4690      	mov	r8, r2
  367718:	4699      	mov	r9, r3
  36771a:	46a2      	mov	sl, r4
  36771c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36771e:	3410      	adds	r4, #16
  367720:	88a7      	ldrh	r7, [r4, #4]
  367722:	3501      	adds	r5, #1
  367724:	00ed      	lsls	r5, r5, #3
  367726:	186d      	adds	r5, r5, r1
  367728:	46ba      	mov	sl, r7
  36772a:	46a9      	mov	r9, r5
  36772c:	2704      	movs	r7, #4
  36772e:	5fed      	ldrsh	r5, [r5, r7]
  367730:	46a8      	mov	r8, r5
  367732:	4655      	mov	r5, sl
  367734:	042d      	lsls	r5, r5, #16
  367736:	142d      	asrs	r5, r5, #16
  367738:	45a8      	cmp	r8, r5
  36773a:	d010      	beq.n	36775e <_ZNK15TouchScreenBase20getTouchDisplacementEl+0x82>
  36773c:	88e4      	ldrh	r4, [r4, #6]
  36773e:	1ab2      	subs	r2, r6, r2
  367740:	00d2      	lsls	r2, r2, #3
  367742:	1889      	adds	r1, r1, r2
  367744:	3118      	adds	r1, #24
  367746:	888a      	ldrh	r2, [r1, #4]
  367748:	4655      	mov	r5, sl
  36774a:	1aaf      	subs	r7, r5, r2
  36774c:	88ca      	ldrh	r2, [r1, #6]
  36774e:	8087      	strh	r7, [r0, #4]
  367750:	1aa4      	subs	r4, r4, r2
  367752:	4a09      	ldr	r2, [pc, #36]	(367778 <_ZNK15TouchScreenBase20getTouchDisplacementEl+0x9c>)
  367754:	80c4      	strh	r4, [r0, #6]
  367756:	589a      	ldr	r2, [r3, r2]
  367758:	3208      	adds	r2, #8
  36775a:	6002      	str	r2, [r0, #0]
  36775c:	e7da      	b.n	367714 <_ZNK15TouchScreenBase20getTouchDisplacementEl+0x38>
  36775e:	88e4      	ldrh	r4, [r4, #6]
  367760:	464f      	mov	r7, r9
  367762:	2506      	movs	r5, #6
  367764:	5f7f      	ldrsh	r7, [r7, r5]
  367766:	0425      	lsls	r5, r4, #16
  367768:	142d      	asrs	r5, r5, #16
  36776a:	46bc      	mov	ip, r7
  36776c:	45ac      	cmp	ip, r5
  36776e:	d1e6      	bne.n	36773e <_ZNK15TouchScreenBase20getTouchDisplacementEl+0x62>
  367770:	e7c9      	b.n	367706 <_ZNK15TouchScreenBase20getTouchDisplacementEl+0x2a>
  367772:	46c0      	nop			(mov r8, r8)
  367774:	0030c48e 	.word	0x0030c48e
  367778:	00001940 	.word	0x00001940
