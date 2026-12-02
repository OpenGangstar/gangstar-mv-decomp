/* _ZNK7ASprite11PaintAFrameEiiiii
 * ASprite::PaintAFrame(int, int, int, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59664
 * Address: 0x00364825  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59664
 * Status: analysis listing
 */

00364824 <_ZNK7ASprite11PaintAFrameEiiiii>:
  364824:	b5f0      	push	{r4, r5, r6, r7, lr}
  364826:	6844      	ldr	r4, [r0, #4]
  364828:	004f      	lsls	r7, r1, #1
  36482a:	1879      	adds	r1, r7, r1
  36482c:	6b65      	ldr	r5, [r4, #52]
  36482e:	6b26      	ldr	r6, [r4, #48]
  364830:	0089      	lsls	r1, r1, #2
  364832:	1965      	adds	r5, r4, r5
  364834:	1864      	adds	r4, r4, r1
  364836:	19a4      	adds	r4, r4, r6
  364838:	78e1      	ldrb	r1, [r4, #3]
  36483a:	78a6      	ldrb	r6, [r4, #2]
  36483c:	b083      	sub	sp, #12
  36483e:	0209      	lsls	r1, r1, #8
  364840:	4331      	orrs	r1, r6
  364842:	0409      	lsls	r1, r1, #16
  364844:	1409      	asrs	r1, r1, #16
  364846:	1852      	adds	r2, r2, r1
  364848:	00d1      	lsls	r1, r2, #3
  36484a:	188a      	adds	r2, r1, r2
  36484c:	18aa      	adds	r2, r5, r2
  36484e:	7851      	ldrb	r1, [r2, #1]
  364850:	7814      	ldrb	r4, [r2, #0]
  364852:	7a12      	ldrb	r2, [r2, #8]
  364854:	0209      	lsls	r1, r1, #8
  364856:	4321      	orrs	r1, r4
  364858:	0112      	lsls	r2, r2, #4
  36485a:	24ff      	movs	r4, #255
  36485c:	4022      	ands	r2, r4
  36485e:	9c09      	ldr	r4, [sp, #36]
  364860:	4062      	eors	r2, r4
  364862:	9200      	str	r2, [sp, #0]
  364864:	1c1a      	adds	r2, r3, #0
  364866:	9b08      	ldr	r3, [sp, #32]
  364868:	f7ff ffac 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  36486c:	b003      	add	sp, #12
  36486e:	bdf0      	pop	{r4, r5, r6, r7, pc}
