/* _ZNK7ASprite12PaintFModuleEiiiii
 * ASprite::PaintFModule(int, int, int, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67498
 * Address: 0x00364681  Size: 0x142
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67498
 * Status: analysis listing
 */

00364680 <_ZNK7ASprite12PaintFModuleEiiiii>:
  364680:	b5f0      	push	{r4, r5, r6, r7, lr}
  364682:	4657      	mov	r7, sl
  364684:	464e      	mov	r6, r9
  364686:	4645      	mov	r5, r8
  364688:	b4e0      	push	{r5, r6, r7}
  36468a:	6845      	ldr	r5, [r0, #4]
  36468c:	00cf      	lsls	r7, r1, #3
  36468e:	1a79      	subs	r1, r7, r1
  364690:	6aae      	ldr	r6, [r5, #40]
  364692:	0089      	lsls	r1, r1, #2
  364694:	1869      	adds	r1, r5, r1
  364696:	46b0      	mov	r8, r6
  364698:	4441      	add	r1, r8
  36469a:	7d0f      	ldrb	r7, [r1, #20]
  36469c:	7d49      	ldrb	r1, [r1, #21]
  36469e:	b082      	sub	sp, #8
  3646a0:	9c0b      	ldr	r4, [sp, #44]
  3646a2:	0209      	lsls	r1, r1, #8
  3646a4:	4339      	orrs	r1, r7
  3646a6:	46a1      	mov	r9, r4
  3646a8:	0409      	lsls	r1, r1, #16
  3646aa:	6aec      	ldr	r4, [r5, #44]
  3646ac:	1409      	asrs	r1, r1, #16
  3646ae:	1852      	adds	r2, r2, r1
  3646b0:	00d2      	lsls	r2, r2, #3
  3646b2:	192c      	adds	r4, r5, r4
  3646b4:	18a4      	adds	r4, r4, r2
  3646b6:	7861      	ldrb	r1, [r4, #1]
  3646b8:	79e7      	ldrb	r7, [r4, #7]
  3646ba:	7822      	ldrb	r2, [r4, #0]
  3646bc:	0209      	lsls	r1, r1, #8
  3646be:	013f      	lsls	r7, r7, #4
  3646c0:	4311      	orrs	r1, r2
  3646c2:	063a      	lsls	r2, r7, #24
  3646c4:	d466      	bmi.n	364794 <_ZNK7ASprite12PaintFModuleEiiiii+0x114>
  3646c6:	2210      	movs	r2, #16
  3646c8:	464e      	mov	r6, r9
  3646ca:	4016      	ands	r6, r2
  3646cc:	46b0      	mov	r8, r6
  3646ce:	d14c      	bne.n	36476a <_ZNK7ASprite12PaintFModuleEiiiii+0xea>
  3646d0:	78e6      	ldrb	r6, [r4, #3]
  3646d2:	78a2      	ldrb	r2, [r4, #2]
  3646d4:	0236      	lsls	r6, r6, #8
  3646d6:	4332      	orrs	r2, r6
  3646d8:	0412      	lsls	r2, r2, #16
  3646da:	1412      	asrs	r2, r2, #16
  3646dc:	189a      	adds	r2, r3, r2
  3646de:	464e      	mov	r6, r9
  3646e0:	2320      	movs	r3, #32
  3646e2:	401e      	ands	r6, r3
  3646e4:	46b4      	mov	ip, r6
  3646e6:	d04c      	beq.n	364782 <_ZNK7ASprite12PaintFModuleEiiiii+0x102>
  3646e8:	7923      	ldrb	r3, [r4, #4]
  3646ea:	7964      	ldrb	r4, [r4, #5]
  3646ec:	0224      	lsls	r4, r4, #8
  3646ee:	4323      	orrs	r3, r4
  3646f0:	9c0a      	ldr	r4, [sp, #40]
  3646f2:	041b      	lsls	r3, r3, #16
  3646f4:	141b      	asrs	r3, r3, #16
  3646f6:	1ae3      	subs	r3, r4, r3
  3646f8:	4644      	mov	r4, r8
  3646fa:	2c00      	cmp	r4, #0
  3646fc:	d014      	beq.n	364728 <_ZNK7ASprite12PaintFModuleEiiiii+0xa8>
  3646fe:	6a2e      	ldr	r6, [r5, #32]
  364700:	008c      	lsls	r4, r1, #2
  364702:	46a0      	mov	r8, r4
  364704:	4488      	add	r8, r1
  364706:	46b2      	mov	sl, r6
  364708:	4646      	mov	r6, r8
  36470a:	0076      	lsls	r6, r6, #1
  36470c:	46b0      	mov	r8, r6
  36470e:	44a8      	add	r8, r5
  364710:	44c2      	add	sl, r8
  364712:	4654      	mov	r4, sl
  364714:	79a4      	ldrb	r4, [r4, #6]
  364716:	4656      	mov	r6, sl
  364718:	46a0      	mov	r8, r4
  36471a:	79f4      	ldrb	r4, [r6, #7]
  36471c:	4646      	mov	r6, r8
  36471e:	0224      	lsls	r4, r4, #8
  364720:	4334      	orrs	r4, r6
  364722:	0424      	lsls	r4, r4, #16
  364724:	1424      	asrs	r4, r4, #16
  364726:	1b12      	subs	r2, r2, r4
  364728:	4664      	mov	r4, ip
  36472a:	2c00      	cmp	r4, #0
  36472c:	d010      	beq.n	364750 <_ZNK7ASprite12PaintFModuleEiiiii+0xd0>
  36472e:	6a2e      	ldr	r6, [r5, #32]
  364730:	008c      	lsls	r4, r1, #2
  364732:	46a4      	mov	ip, r4
  364734:	448c      	add	ip, r1
  364736:	46b0      	mov	r8, r6
  364738:	4666      	mov	r6, ip
  36473a:	0076      	lsls	r6, r6, #1
  36473c:	46b4      	mov	ip, r6
  36473e:	4465      	add	r5, ip
  364740:	4445      	add	r5, r8
  364742:	7a2c      	ldrb	r4, [r5, #8]
  364744:	7a6d      	ldrb	r5, [r5, #9]
  364746:	022d      	lsls	r5, r5, #8
  364748:	432c      	orrs	r4, r5
  36474a:	0424      	lsls	r4, r4, #16
  36474c:	1424      	asrs	r4, r4, #16
  36474e:	1b1b      	subs	r3, r3, r4
  364750:	24ff      	movs	r4, #255
  364752:	4027      	ands	r7, r4
  364754:	464e      	mov	r6, r9
  364756:	407e      	eors	r6, r7
  364758:	9600      	str	r6, [sp, #0]
  36475a:	f7ff fbeb 	bl	363f34 <_ZNK7ASprite11PaintModuleEiiii>
  36475e:	b002      	add	sp, #8
  364760:	bc1c      	pop	{r2, r3, r4}
  364762:	4690      	mov	r8, r2
  364764:	4699      	mov	r9, r3
  364766:	46a2      	mov	sl, r4
  364768:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36476a:	78e6      	ldrb	r6, [r4, #3]
  36476c:	78a2      	ldrb	r2, [r4, #2]
  36476e:	0236      	lsls	r6, r6, #8
  364770:	4332      	orrs	r2, r6
  364772:	0412      	lsls	r2, r2, #16
  364774:	1412      	asrs	r2, r2, #16
  364776:	1a9a      	subs	r2, r3, r2
  364778:	464e      	mov	r6, r9
  36477a:	2320      	movs	r3, #32
  36477c:	401e      	ands	r6, r3
  36477e:	46b4      	mov	ip, r6
  364780:	d1b2      	bne.n	3646e8 <_ZNK7ASprite12PaintFModuleEiiiii+0x68>
  364782:	7923      	ldrb	r3, [r4, #4]
  364784:	7964      	ldrb	r4, [r4, #5]
  364786:	9e0a      	ldr	r6, [sp, #40]
  364788:	0224      	lsls	r4, r4, #8
  36478a:	4323      	orrs	r3, r4
  36478c:	041b      	lsls	r3, r3, #16
  36478e:	141b      	asrs	r3, r3, #16
  364790:	18f3      	adds	r3, r6, r3
  364792:	e7b1      	b.n	3646f8 <_ZNK7ASprite12PaintFModuleEiiiii+0x78>
  364794:	78e2      	ldrb	r2, [r4, #3]
  364796:	78a5      	ldrb	r5, [r4, #2]
  364798:	464e      	mov	r6, r9
  36479a:	0212      	lsls	r2, r2, #8
  36479c:	432a      	orrs	r2, r5
  36479e:	0412      	lsls	r2, r2, #16
  3647a0:	1412      	asrs	r2, r2, #16
  3647a2:	189a      	adds	r2, r3, r2
  3647a4:	7963      	ldrb	r3, [r4, #5]
  3647a6:	7925      	ldrb	r5, [r4, #4]
  3647a8:	9c0a      	ldr	r4, [sp, #40]
  3647aa:	021b      	lsls	r3, r3, #8
  3647ac:	432b      	orrs	r3, r5
  3647ae:	041b      	lsls	r3, r3, #16
  3647b0:	141b      	asrs	r3, r3, #16
  3647b2:	18e3      	adds	r3, r4, r3
  3647b4:	24ff      	movs	r4, #255
  3647b6:	4027      	ands	r7, r4
  3647b8:	407e      	eors	r6, r7
  3647ba:	9600      	str	r6, [sp, #0]
  3647bc:	f000 f802 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  3647c0:	e7cd      	b.n	36475e <_ZNK7ASprite12PaintFModuleEiiiii+0xde>
