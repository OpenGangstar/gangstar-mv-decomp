/* _ZN7ASprite11GetFrameIdxEPKc
 * ASprite::GetFrameIdx(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65470
 * Address: 0x003639fd  Size: 0x5a
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65470
 * Status: analysis listing
 */

003639fc <_ZN7ASprite11GetFrameIdxEPKc>:
  3639fc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3639fe:	4657      	mov	r7, sl
  363a00:	4646      	mov	r6, r8
  363a02:	b4c0      	push	{r6, r7}
  363a04:	6846      	ldr	r6, [r0, #4]
  363a06:	4688      	mov	r8, r1
  363a08:	68f7      	ldr	r7, [r6, #12]
  363a0a:	2f00      	cmp	r7, #0
  363a0c:	dd20      	ble.n	363a50 <_ZN7ASprite11GetFrameIdxEPKc+0x54>
  363a0e:	6ab3      	ldr	r3, [r6, #40]
  363a10:	2500      	movs	r5, #0
  363a12:	2400      	movs	r4, #0
  363a14:	199b      	adds	r3, r3, r6
  363a16:	469a      	mov	sl, r3
  363a18:	e003      	b.n	363a22 <_ZN7ASprite11GetFrameIdxEPKc+0x26>
  363a1a:	3401      	adds	r4, #1
  363a1c:	351c      	adds	r5, #28
  363a1e:	42a7      	cmp	r7, r4
  363a20:	dd16      	ble.n	363a50 <_ZN7ASprite11GetFrameIdxEPKc+0x54>
  363a22:	4652      	mov	r2, sl
  363a24:	1953      	adds	r3, r2, r5
  363a26:	7e59      	ldrb	r1, [r3, #25]
  363a28:	7e1a      	ldrb	r2, [r3, #24]
  363a2a:	4640      	mov	r0, r8
  363a2c:	0209      	lsls	r1, r1, #8
  363a2e:	4311      	orrs	r1, r2
  363a30:	7e9a      	ldrb	r2, [r3, #26]
  363a32:	7edb      	ldrb	r3, [r3, #27]
  363a34:	0412      	lsls	r2, r2, #16
  363a36:	4311      	orrs	r1, r2
  363a38:	061b      	lsls	r3, r3, #24
  363a3a:	4319      	orrs	r1, r3
  363a3c:	1871      	adds	r1, r6, r1
  363a3e:	f71a ef0e 	blx	27e85c <_stack+0x1fe85c>
  363a42:	2800      	cmp	r0, #0
  363a44:	d1e9      	bne.n	363a1a <_ZN7ASprite11GetFrameIdxEPKc+0x1e>
  363a46:	1c20      	adds	r0, r4, #0
  363a48:	bc0c      	pop	{r2, r3}
  363a4a:	4690      	mov	r8, r2
  363a4c:	469a      	mov	sl, r3
  363a4e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  363a50:	2401      	movs	r4, #1
  363a52:	4264      	negs	r4, r4
  363a54:	e7f7      	b.n	363a46 <_ZN7ASprite11GetFrameIdxEPKc+0x4a>
