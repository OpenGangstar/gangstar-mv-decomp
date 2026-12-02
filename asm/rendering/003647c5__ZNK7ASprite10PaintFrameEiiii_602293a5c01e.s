/* _ZNK7ASprite10PaintFrameEiiii
 * ASprite::PaintFrame(int, int, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62320
 * Address: 0x003647c5  Size: 0x5e
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62320
 * Status: analysis listing
 */

003647c4 <_ZNK7ASprite10PaintFrameEiiii>:
  3647c4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3647c6:	4657      	mov	r7, sl
  3647c8:	464e      	mov	r6, r9
  3647ca:	4645      	mov	r5, r8
  3647cc:	b4e0      	push	{r5, r6, r7}
  3647ce:	b082      	sub	sp, #8
  3647d0:	1c0f      	adds	r7, r1, #0
  3647d2:	4698      	mov	r8, r3
  3647d4:	6841      	ldr	r1, [r0, #4]
  3647d6:	9b0a      	ldr	r3, [sp, #40]
  3647d8:	4692      	mov	sl, r2
  3647da:	00fa      	lsls	r2, r7, #3
  3647dc:	4699      	mov	r9, r3
  3647de:	1bd2      	subs	r2, r2, r7
  3647e0:	6a8b      	ldr	r3, [r1, #40]
  3647e2:	0092      	lsls	r2, r2, #2
  3647e4:	188a      	adds	r2, r1, r2
  3647e6:	5cd1      	ldrb	r1, [r2, r3]
  3647e8:	18d3      	adds	r3, r2, r3
  3647ea:	785d      	ldrb	r5, [r3, #1]
  3647ec:	1c06      	adds	r6, r0, #0
  3647ee:	022d      	lsls	r5, r5, #8
  3647f0:	430d      	orrs	r5, r1
  3647f2:	042d      	lsls	r5, r5, #16
  3647f4:	142d      	asrs	r5, r5, #16
  3647f6:	2d00      	cmp	r5, #0
  3647f8:	dd0d      	ble.n	364816 <_ZNK7ASprite10PaintFrameEiiii+0x52>
  3647fa:	2400      	movs	r4, #0
  3647fc:	4643      	mov	r3, r8
  3647fe:	9300      	str	r3, [sp, #0]
  364800:	464b      	mov	r3, r9
  364802:	9301      	str	r3, [sp, #4]
  364804:	1c22      	adds	r2, r4, #0
  364806:	1c30      	adds	r0, r6, #0
  364808:	1c39      	adds	r1, r7, #0
  36480a:	4653      	mov	r3, sl
  36480c:	3401      	adds	r4, #1
  36480e:	f7ff ff37 	bl	364680 <_ZNK7ASprite12PaintFModuleEiiiii>
  364812:	42a5      	cmp	r5, r4
  364814:	dcf2      	bgt.n	3647fc <_ZNK7ASprite10PaintFrameEiiii+0x38>
  364816:	b002      	add	sp, #8
  364818:	bc1c      	pop	{r2, r3, r4}
  36481a:	4690      	mov	r8, r2
  36481c:	4699      	mov	r9, r3
  36481e:	46a2      	mov	sl, r4
  364820:	bdf0      	pop	{r4, r5, r6, r7, pc}
