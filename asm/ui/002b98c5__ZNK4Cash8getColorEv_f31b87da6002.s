/* _ZNK4Cash8getColorEv
 * Cash::getColor() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53696
 * Address: 0x002b98c5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: Cash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53696
 * Status: analysis listing
 */

002b98c4 <_ZNK4Cash8getColorEv>:
  2b98c4:	6b03      	ldr	r3, [r0, #48]
  2b98c6:	2b42      	cmp	r3, #66
  2b98c8:	d005      	beq.n	2b98d6 <_ZNK4Cash8getColorEv+0x12>
  2b98ca:	2001      	movs	r0, #1
  2b98cc:	2b4f      	cmp	r3, #79
  2b98ce:	d003      	beq.n	2b98d8 <_ZNK4Cash8getColorEv+0x14>
  2b98d0:	2002      	movs	r0, #2
  2b98d2:	2b5d      	cmp	r3, #93
  2b98d4:	d000      	beq.n	2b98d8 <_ZNK4Cash8getColorEv+0x14>
  2b98d6:	2000      	movs	r0, #0
  2b98d8:	4770      	bx	lr
