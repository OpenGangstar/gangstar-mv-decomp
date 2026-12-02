/* _ZN15TouchScreenBase13getTouchPointEl
 * TouchScreenBase::getTouchPoint(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57079
 * Address: 0x0036766d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57079
 * Status: analysis listing
 */

0036766c <_ZN15TouchScreenBase13getTouchPointEl>:
  36766c:	00cb      	lsls	r3, r1, #3
  36766e:	1a59      	subs	r1, r3, r1
  367670:	00c9      	lsls	r1, r1, #3
  367672:	1843      	adds	r3, r0, r1
  367674:	1c1a      	adds	r2, r3, #0
  367676:	3230      	adds	r2, #48
  367678:	7912      	ldrb	r2, [r2, #4]
  36767a:	2a00      	cmp	r2, #0
  36767c:	d101      	bne.n	367682 <_ZN15TouchScreenBase13getTouchPointEl+0x16>
  36767e:	2000      	movs	r0, #0
  367680:	4770      	bx	lr
  367682:	3328      	adds	r3, #40
  367684:	781b      	ldrb	r3, [r3, #0]
  367686:	2b00      	cmp	r3, #0
  367688:	d0f9      	beq.n	36767e <_ZN15TouchScreenBase13getTouchPointEl+0x12>
  36768a:	3110      	adds	r1, #16
  36768c:	1840      	adds	r0, r0, r1
  36768e:	e7f7      	b.n	367680 <_ZN15TouchScreenBase13getTouchPointEl+0x14>
