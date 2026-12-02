/* _ZNK7ASprite13GetAFrameTimeEii
 * ASprite::GetAFrameTime(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58930
 * Address: 0x00363685  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58930
 * Status: analysis listing
 */

00363684 <_ZNK7ASprite13GetAFrameTimeEii>:
  363684:	b510      	push	{r4, lr}
  363686:	6843      	ldr	r3, [r0, #4]
  363688:	004c      	lsls	r4, r1, #1
  36368a:	1861      	adds	r1, r4, r1
  36368c:	6b18      	ldr	r0, [r3, #48]
  36368e:	0089      	lsls	r1, r1, #2
  363690:	1859      	adds	r1, r3, r1
  363692:	1809      	adds	r1, r1, r0
  363694:	7888      	ldrb	r0, [r1, #2]
  363696:	78c9      	ldrb	r1, [r1, #3]
  363698:	0209      	lsls	r1, r1, #8
  36369a:	4301      	orrs	r1, r0
  36369c:	0409      	lsls	r1, r1, #16
  36369e:	1409      	asrs	r1, r1, #16
  3636a0:	1852      	adds	r2, r2, r1
  3636a2:	00d0      	lsls	r0, r2, #3
  3636a4:	6b59      	ldr	r1, [r3, #52]
  3636a6:	1882      	adds	r2, r0, r2
  3636a8:	189b      	adds	r3, r3, r2
  3636aa:	185b      	adds	r3, r3, r1
  3636ac:	78d8      	ldrb	r0, [r3, #3]
  3636ae:	789a      	ldrb	r2, [r3, #2]
  3636b0:	0200      	lsls	r0, r0, #8
  3636b2:	4310      	orrs	r0, r2
  3636b4:	bd10      	pop	{r4, pc}
