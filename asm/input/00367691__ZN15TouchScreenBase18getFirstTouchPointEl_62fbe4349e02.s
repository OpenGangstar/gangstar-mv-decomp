/* _ZN15TouchScreenBase18getFirstTouchPointEl
 * TouchScreenBase::getFirstTouchPoint(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65774
 * Address: 0x00367691  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65774
 * Status: analysis listing
 */

00367690 <_ZN15TouchScreenBase18getFirstTouchPointEl>:
  367690:	00cb      	lsls	r3, r1, #3
  367692:	1a59      	subs	r1, r3, r1
  367694:	00cb      	lsls	r3, r1, #3
  367696:	18c3      	adds	r3, r0, r3
  367698:	1c1a      	adds	r2, r3, #0
  36769a:	3230      	adds	r2, #48
  36769c:	7912      	ldrb	r2, [r2, #4]
  36769e:	2a00      	cmp	r2, #0
  3676a0:	d101      	bne.n	3676a6 <_ZN15TouchScreenBase18getFirstTouchPointEl+0x16>
  3676a2:	2000      	movs	r0, #0
  3676a4:	4770      	bx	lr
  3676a6:	3328      	adds	r3, #40
  3676a8:	781b      	ldrb	r3, [r3, #0]
  3676aa:	2b00      	cmp	r3, #0
  3676ac:	d0f9      	beq.n	3676a2 <_ZN15TouchScreenBase18getFirstTouchPointEl+0x12>
  3676ae:	3101      	adds	r1, #1
  3676b0:	00c9      	lsls	r1, r1, #3
  3676b2:	1840      	adds	r0, r0, r1
  3676b4:	e7f6      	b.n	3676a4 <_ZN15TouchScreenBase18getFirstTouchPointEl+0x14>
