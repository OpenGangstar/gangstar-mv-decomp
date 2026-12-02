/* _ZNK7ASprite23GetNumberOfFrameMarkersEi
 * ASprite::GetNumberOfFrameMarkers(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66501
 * Address: 0x003634e9  Size: 0x76
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66501
 * Status: analysis listing
 */

003634e8 <_ZNK7ASprite23GetNumberOfFrameMarkersEi>:
  3634e8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3634ea:	4647      	mov	r7, r8
  3634ec:	b480      	push	{r7}
  3634ee:	1c06      	adds	r6, r0, #0
  3634f0:	f7ff ffd2 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  3634f4:	7843      	ldrb	r3, [r0, #1]
  3634f6:	7802      	ldrb	r2, [r0, #0]
  3634f8:	1c04      	adds	r4, r0, #0
  3634fa:	021b      	lsls	r3, r3, #8
  3634fc:	4313      	orrs	r3, r2
  3634fe:	041b      	lsls	r3, r3, #16
  363500:	2200      	movs	r2, #0
  363502:	4690      	mov	r8, r2
  363504:	2b00      	cmp	r3, #0
  363506:	dd26      	ble.n	363556 <_ZNK7ASprite23GetNumberOfFrameMarkersEi+0x6e>
  363508:	2500      	movs	r5, #0
  36350a:	2780      	movs	r7, #128
  36350c:	e008      	b.n	363520 <_ZNK7ASprite23GetNumberOfFrameMarkersEi+0x38>
  36350e:	7863      	ldrb	r3, [r4, #1]
  363510:	7822      	ldrb	r2, [r4, #0]
  363512:	3501      	adds	r5, #1
  363514:	021b      	lsls	r3, r3, #8
  363516:	4313      	orrs	r3, r2
  363518:	041b      	lsls	r3, r3, #16
  36351a:	141b      	asrs	r3, r3, #16
  36351c:	42ab      	cmp	r3, r5
  36351e:	dd1a      	ble.n	363556 <_ZNK7ASprite23GetNumberOfFrameMarkersEi+0x6e>
  363520:	7d61      	ldrb	r1, [r4, #21]
  363522:	7d23      	ldrb	r3, [r4, #20]
  363524:	1c30      	adds	r0, r6, #0
  363526:	0209      	lsls	r1, r1, #8
  363528:	4319      	orrs	r1, r3
  36352a:	0409      	lsls	r1, r1, #16
  36352c:	1409      	asrs	r1, r1, #16
  36352e:	1869      	adds	r1, r5, r1
  363530:	f7ff ffba 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  363534:	79c3      	ldrb	r3, [r0, #7]
  363536:	011b      	lsls	r3, r3, #4
  363538:	423b      	tst	r3, r7
  36353a:	d1e8      	bne.n	36350e <_ZNK7ASprite23GetNumberOfFrameMarkersEi+0x26>
  36353c:	7841      	ldrb	r1, [r0, #1]
  36353e:	7803      	ldrb	r3, [r0, #0]
  363540:	1c30      	adds	r0, r6, #0
  363542:	0209      	lsls	r1, r1, #8
  363544:	4319      	orrs	r1, r3
  363546:	f7ff ffb5 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  36354a:	7803      	ldrb	r3, [r0, #0]
  36354c:	3b05      	subs	r3, #5
  36354e:	425a      	negs	r2, r3
  363550:	4153      	adcs	r3, r2
  363552:	4498      	add	r8, r3
  363554:	e7db      	b.n	36350e <_ZNK7ASprite23GetNumberOfFrameMarkersEi+0x26>
  363556:	4640      	mov	r0, r8
  363558:	bc04      	pop	{r2}
  36355a:	4690      	mov	r8, r2
  36355c:	bdf0      	pop	{r4, r5, r6, r7, pc}
