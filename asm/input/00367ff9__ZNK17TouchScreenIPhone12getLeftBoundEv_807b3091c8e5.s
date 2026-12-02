/* _ZNK17TouchScreenIPhone12getLeftBoundEv
 * TouchScreenIPhone::getLeftBound() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68602
 * Address: 0x00367ff9  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenIPhone
 * Source file candidate: TouchScreenIPhone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68602
 * Status: analysis listing
 */

00367ff8 <_ZNK17TouchScreenIPhone12getLeftBoundEv>:
  367ff8:	23ec      	movs	r3, #236
  367ffa:	005b      	lsls	r3, r3, #1
  367ffc:	5ac0      	ldrh	r0, [r0, r3]
  367ffe:	0400      	lsls	r0, r0, #16
  368000:	1400      	asrs	r0, r0, #16
  368002:	4770      	bx	lr
