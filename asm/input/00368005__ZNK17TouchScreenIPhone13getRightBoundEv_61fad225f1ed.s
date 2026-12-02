/* _ZNK17TouchScreenIPhone13getRightBoundEv
 * TouchScreenIPhone::getRightBound() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69448
 * Address: 0x00368005  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenIPhone
 * Source file candidate: TouchScreenIPhone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69448
 * Status: analysis listing
 */

00368004 <_ZNK17TouchScreenIPhone13getRightBoundEv>:
  368004:	23ed      	movs	r3, #237
  368006:	005b      	lsls	r3, r3, #1
  368008:	5ac0      	ldrh	r0, [r0, r3]
  36800a:	0400      	lsls	r0, r0, #16
  36800c:	1400      	asrs	r0, r0, #16
  36800e:	4770      	bx	lr
