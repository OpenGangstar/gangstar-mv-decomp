/* _ZNK17TouchScreenIPhone11getTopBoundEv
 * TouchScreenIPhone::getTopBound() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65494
 * Address: 0x00368011  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenIPhone
 * Source file candidate: TouchScreenIPhone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65494
 * Status: analysis listing
 */

00368010 <_ZNK17TouchScreenIPhone11getTopBoundEv>:
  368010:	23ee      	movs	r3, #238
  368012:	005b      	lsls	r3, r3, #1
  368014:	5ac0      	ldrh	r0, [r0, r3]
  368016:	0400      	lsls	r0, r0, #16
  368018:	1400      	asrs	r0, r0, #16
  36801a:	4770      	bx	lr
