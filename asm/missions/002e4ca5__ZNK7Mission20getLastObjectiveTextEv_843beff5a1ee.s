/* _ZNK7Mission20getLastObjectiveTextEv
 * Mission::getLastObjectiveText() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67179
 * Address: 0x002e4ca5  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67179
 * Status: analysis listing
 */

002e4ca4 <_ZNK7Mission20getLastObjectiveTextEv>:
  2e4ca4:	69c3      	ldr	r3, [r0, #28]
  2e4ca6:	2b04      	cmp	r3, #4
  2e4ca8:	d002      	beq.n	2e4cb0 <_ZNK7Mission20getLastObjectiveTextEv+0xc>
  2e4caa:	2001      	movs	r0, #1
  2e4cac:	4240      	negs	r0, r0
  2e4cae:	4770      	bx	lr
  2e4cb0:	6980      	ldr	r0, [r0, #24]
  2e4cb2:	e7fc      	b.n	2e4cae <_ZNK7Mission20getLastObjectiveTextEv+0xa>
