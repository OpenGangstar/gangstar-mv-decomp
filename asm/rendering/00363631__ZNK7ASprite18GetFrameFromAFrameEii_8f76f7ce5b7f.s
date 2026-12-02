/* _ZNK7ASprite18GetFrameFromAFrameEii
 * ASprite::GetFrameFromAFrame(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69405
 * Address: 0x00363631  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69405
 * Status: analysis listing
 */

00363630 <_ZNK7ASprite18GetFrameFromAFrameEii>:
  363630:	b510      	push	{r4, lr}
  363632:	6843      	ldr	r3, [r0, #4]
  363634:	004c      	lsls	r4, r1, #1
  363636:	1861      	adds	r1, r4, r1
  363638:	6b18      	ldr	r0, [r3, #48]
  36363a:	0089      	lsls	r1, r1, #2
  36363c:	1859      	adds	r1, r3, r1
  36363e:	1809      	adds	r1, r1, r0
  363640:	7888      	ldrb	r0, [r1, #2]
  363642:	78c9      	ldrb	r1, [r1, #3]
  363644:	0209      	lsls	r1, r1, #8
  363646:	4301      	orrs	r1, r0
  363648:	0409      	lsls	r1, r1, #16
  36364a:	1409      	asrs	r1, r1, #16
  36364c:	1852      	adds	r2, r2, r1
  36364e:	00d0      	lsls	r0, r2, #3
  363650:	6b59      	ldr	r1, [r3, #52]
  363652:	1882      	adds	r2, r0, r2
  363654:	189b      	adds	r3, r3, r2
  363656:	5c5a      	ldrb	r2, [r3, r1]
  363658:	185b      	adds	r3, r3, r1
  36365a:	7858      	ldrb	r0, [r3, #1]
  36365c:	0200      	lsls	r0, r0, #8
  36365e:	4310      	orrs	r0, r2
  363660:	bd10      	pop	{r4, pc}
