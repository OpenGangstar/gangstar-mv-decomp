/* _ZNK17TouchScreenIPhone14getBottomBoundEv
 * TouchScreenIPhone::getBottomBound() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64748
 * Address: 0x0036801d  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenIPhone
 * Source file candidate: TouchScreenIPhone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64748
 * Status: analysis listing
 */

0036801c <_ZNK17TouchScreenIPhone14getBottomBoundEv>:
  36801c:	23ef      	movs	r3, #239
  36801e:	005b      	lsls	r3, r3, #1
  368020:	5ac0      	ldrh	r0, [r0, r3]
  368022:	0400      	lsls	r0, r0, #16
  368024:	1400      	asrs	r0, r0, #16
  368026:	4770      	bx	lr
