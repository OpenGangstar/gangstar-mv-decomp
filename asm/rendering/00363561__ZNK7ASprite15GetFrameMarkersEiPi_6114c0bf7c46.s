/* _ZNK7ASprite15GetFrameMarkersEiPi
 * ASprite::GetFrameMarkers(int, int*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63390
 * Address: 0x00363561  Size: 0x9e
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63390
 * Status: analysis listing
 */

00363560 <_ZNK7ASprite15GetFrameMarkersEiPi>:
  363560:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  363562:	4657      	mov	r7, sl
  363564:	4646      	mov	r6, r8
  363566:	b4c0      	push	{r6, r7}
  363568:	1c15      	adds	r5, r2, #0
  36356a:	1c07      	adds	r7, r0, #0
  36356c:	f7ff ff94 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  363570:	7843      	ldrb	r3, [r0, #1]
  363572:	7802      	ldrb	r2, [r0, #0]
  363574:	1c04      	adds	r4, r0, #0
  363576:	021b      	lsls	r3, r3, #8
  363578:	4313      	orrs	r3, r2
  36357a:	041b      	lsls	r3, r3, #16
  36357c:	2b00      	cmp	r3, #0
  36357e:	dd3a      	ble.n	3635f6 <_ZNK7ASprite15GetFrameMarkersEiPi+0x96>
  363580:	2180      	movs	r1, #128
  363582:	46aa      	mov	sl, r5
  363584:	4688      	mov	r8, r1
  363586:	2500      	movs	r5, #0
  363588:	e008      	b.n	36359c <_ZNK7ASprite15GetFrameMarkersEiPi+0x3c>
  36358a:	7863      	ldrb	r3, [r4, #1]
  36358c:	7822      	ldrb	r2, [r4, #0]
  36358e:	3501      	adds	r5, #1
  363590:	021b      	lsls	r3, r3, #8
  363592:	4313      	orrs	r3, r2
  363594:	041b      	lsls	r3, r3, #16
  363596:	141b      	asrs	r3, r3, #16
  363598:	42ab      	cmp	r3, r5
  36359a:	dd2c      	ble.n	3635f6 <_ZNK7ASprite15GetFrameMarkersEiPi+0x96>
  36359c:	7d61      	ldrb	r1, [r4, #21]
  36359e:	7d23      	ldrb	r3, [r4, #20]
  3635a0:	1c38      	adds	r0, r7, #0
  3635a2:	0209      	lsls	r1, r1, #8
  3635a4:	4319      	orrs	r1, r3
  3635a6:	0409      	lsls	r1, r1, #16
  3635a8:	1409      	asrs	r1, r1, #16
  3635aa:	1869      	adds	r1, r5, r1
  3635ac:	f7ff ff7c 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  3635b0:	79c3      	ldrb	r3, [r0, #7]
  3635b2:	4642      	mov	r2, r8
  3635b4:	1c06      	adds	r6, r0, #0
  3635b6:	011b      	lsls	r3, r3, #4
  3635b8:	4213      	tst	r3, r2
  3635ba:	d1e6      	bne.n	36358a <_ZNK7ASprite15GetFrameMarkersEiPi+0x2a>
  3635bc:	7841      	ldrb	r1, [r0, #1]
  3635be:	7803      	ldrb	r3, [r0, #0]
  3635c0:	1c38      	adds	r0, r7, #0
  3635c2:	0209      	lsls	r1, r1, #8
  3635c4:	4319      	orrs	r1, r3
  3635c6:	f7ff ff75 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  3635ca:	7803      	ldrb	r3, [r0, #0]
  3635cc:	2b05      	cmp	r3, #5
  3635ce:	d1dc      	bne.n	36358a <_ZNK7ASprite15GetFrameMarkersEiPi+0x2a>
  3635d0:	78f2      	ldrb	r2, [r6, #3]
  3635d2:	78b3      	ldrb	r3, [r6, #2]
  3635d4:	0212      	lsls	r2, r2, #8
  3635d6:	431a      	orrs	r2, r3
  3635d8:	0412      	lsls	r2, r2, #16
  3635da:	4653      	mov	r3, sl
  3635dc:	1412      	asrs	r2, r2, #16
  3635de:	c304      	stmia	r3!, {r2}
  3635e0:	7972      	ldrb	r2, [r6, #5]
  3635e2:	7931      	ldrb	r1, [r6, #4]
  3635e4:	3304      	adds	r3, #4
  3635e6:	0212      	lsls	r2, r2, #8
  3635e8:	430a      	orrs	r2, r1
  3635ea:	0412      	lsls	r2, r2, #16
  3635ec:	4651      	mov	r1, sl
  3635ee:	1412      	asrs	r2, r2, #16
  3635f0:	604a      	str	r2, [r1, #4]
  3635f2:	469a      	mov	sl, r3
  3635f4:	e7c9      	b.n	36358a <_ZNK7ASprite15GetFrameMarkersEiPi+0x2a>
  3635f6:	bc0c      	pop	{r2, r3}
  3635f8:	4690      	mov	r8, r2
  3635fa:	469a      	mov	sl, r3
  3635fc:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
