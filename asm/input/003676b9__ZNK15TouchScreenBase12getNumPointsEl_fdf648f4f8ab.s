/* _ZNK15TouchScreenBase12getNumPointsEl
 * TouchScreenBase::getNumPoints(long) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66695
 * Address: 0x003676b9  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66695
 * Status: analysis listing
 */

003676b8 <_ZNK15TouchScreenBase12getNumPointsEl>:
  3676b8:	00cb      	lsls	r3, r1, #3
  3676ba:	1a59      	subs	r1, r3, r1
  3676bc:	00c9      	lsls	r1, r1, #3
  3676be:	1840      	adds	r0, r0, r1
  3676c0:	1c03      	adds	r3, r0, #0
  3676c2:	3330      	adds	r3, #48
  3676c4:	791b      	ldrb	r3, [r3, #4]
  3676c6:	2b00      	cmp	r3, #0
  3676c8:	d005      	beq.n	3676d6 <_ZNK15TouchScreenBase12getNumPointsEl+0x1e>
  3676ca:	3028      	adds	r0, #40
  3676cc:	7803      	ldrb	r3, [r0, #0]
  3676ce:	2b00      	cmp	r3, #0
  3676d0:	d001      	beq.n	3676d6 <_ZNK15TouchScreenBase12getNumPointsEl+0x1e>
  3676d2:	6840      	ldr	r0, [r0, #4]
  3676d4:	e000      	b.n	3676d8 <_ZNK15TouchScreenBase12getNumPointsEl+0x20>
  3676d6:	2000      	movs	r0, #0
  3676d8:	4770      	bx	lr
