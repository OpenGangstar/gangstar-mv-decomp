/* _ZNK7ASprite12GetFrameRectEii
 * ASprite::GetFrameRect(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58738
 * Address: 0x003634c5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58738
 * Status: analysis listing
 */

003634c4 <_ZNK7ASprite12GetFrameRectEii>:
  3634c4:	b570      	push	{r4, r5, r6, lr}
  3634c6:	1c04      	adds	r4, r0, #0
  3634c8:	1c15      	adds	r5, r2, #0
  3634ca:	f7ff ffe5 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  3634ce:	6863      	ldr	r3, [r4, #4]
  3634d0:	6a5a      	ldr	r2, [r3, #36]
  3634d2:	189b      	adds	r3, r3, r2
  3634d4:	7d82      	ldrb	r2, [r0, #22]
  3634d6:	7dc0      	ldrb	r0, [r0, #23]
  3634d8:	0200      	lsls	r0, r0, #8
  3634da:	4310      	orrs	r0, r2
  3634dc:	0400      	lsls	r0, r0, #16
  3634de:	1400      	asrs	r0, r0, #16
  3634e0:	182d      	adds	r5, r5, r0
  3634e2:	012d      	lsls	r5, r5, #4
  3634e4:	1958      	adds	r0, r3, r5
  3634e6:	bd70      	pop	{r4, r5, r6, pc}
