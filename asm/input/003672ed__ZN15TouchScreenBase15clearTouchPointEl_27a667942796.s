/* _ZN15TouchScreenBase15clearTouchPointEl
 * TouchScreenBase::clearTouchPoint(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59884
 * Address: 0x003672ed  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59884
 * Status: analysis listing
 */

003672ec <_ZN15TouchScreenBase15clearTouchPointEl>:
  3672ec:	00cb      	lsls	r3, r1, #3
  3672ee:	1a59      	subs	r1, r3, r1
  3672f0:	00c9      	lsls	r1, r1, #3
  3672f2:	1840      	adds	r0, r0, r1
  3672f4:	3030      	adds	r0, #48
  3672f6:	2300      	movs	r3, #0
  3672f8:	7103      	strb	r3, [r0, #4]
  3672fa:	4770      	bx	lr
