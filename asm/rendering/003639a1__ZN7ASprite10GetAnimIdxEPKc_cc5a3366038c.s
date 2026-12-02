/* _ZN7ASprite10GetAnimIdxEPKc
 * ASprite::GetAnimIdx(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70655
 * Address: 0x003639a1  Size: 0x5a
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70655
 * Status: analysis listing
 */

003639a0 <_ZN7ASprite10GetAnimIdxEPKc>:
  3639a0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3639a2:	4657      	mov	r7, sl
  3639a4:	4646      	mov	r6, r8
  3639a6:	b4c0      	push	{r6, r7}
  3639a8:	6846      	ldr	r6, [r0, #4]
  3639aa:	4688      	mov	r8, r1
  3639ac:	6977      	ldr	r7, [r6, #20]
  3639ae:	2f00      	cmp	r7, #0
  3639b0:	dd20      	ble.n	3639f4 <_ZN7ASprite10GetAnimIdxEPKc+0x54>
  3639b2:	6b33      	ldr	r3, [r6, #48]
  3639b4:	2500      	movs	r5, #0
  3639b6:	2400      	movs	r4, #0
  3639b8:	199b      	adds	r3, r3, r6
  3639ba:	469a      	mov	sl, r3
  3639bc:	e003      	b.n	3639c6 <_ZN7ASprite10GetAnimIdxEPKc+0x26>
  3639be:	3401      	adds	r4, #1
  3639c0:	350c      	adds	r5, #12
  3639c2:	42a7      	cmp	r7, r4
  3639c4:	dd16      	ble.n	3639f4 <_ZN7ASprite10GetAnimIdxEPKc+0x54>
  3639c6:	4652      	mov	r2, sl
  3639c8:	1953      	adds	r3, r2, r5
  3639ca:	7a59      	ldrb	r1, [r3, #9]
  3639cc:	7a1a      	ldrb	r2, [r3, #8]
  3639ce:	4640      	mov	r0, r8
  3639d0:	0209      	lsls	r1, r1, #8
  3639d2:	4311      	orrs	r1, r2
  3639d4:	7a9a      	ldrb	r2, [r3, #10]
  3639d6:	7adb      	ldrb	r3, [r3, #11]
  3639d8:	0412      	lsls	r2, r2, #16
  3639da:	4311      	orrs	r1, r2
  3639dc:	061b      	lsls	r3, r3, #24
  3639de:	4319      	orrs	r1, r3
  3639e0:	1871      	adds	r1, r6, r1
  3639e2:	f71a ef3c 	blx	27e85c <_stack+0x1fe85c>
  3639e6:	2800      	cmp	r0, #0
  3639e8:	d1e9      	bne.n	3639be <_ZN7ASprite10GetAnimIdxEPKc+0x1e>
  3639ea:	1c20      	adds	r0, r4, #0
  3639ec:	bc0c      	pop	{r2, r3}
  3639ee:	4690      	mov	r8, r2
  3639f0:	469a      	mov	sl, r3
  3639f2:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3639f4:	2401      	movs	r4, #1
  3639f6:	4264      	negs	r4, r4
  3639f8:	e7f7      	b.n	3639ea <_ZN7ASprite10GetAnimIdxEPKc+0x4a>
