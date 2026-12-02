/* _ZNK4Race13getCheckpointEv
 * Race::getCheckpoint() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72104
 * Address: 0x002e7109  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: Race.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72104
 * Status: analysis listing
 */

002e7108 <_ZNK4Race13getCheckpointEv>:
  2e7108:	6843      	ldr	r3, [r0, #4]
  2e710a:	2b00      	cmp	r3, #0
  2e710c:	d001      	beq.n	2e7112 <_ZNK4Race13getCheckpointEv+0xa>
  2e710e:	1c18      	adds	r0, r3, #0
  2e7110:	4770      	bx	lr
  2e7112:	6883      	ldr	r3, [r0, #8]
  2e7114:	e7fb      	b.n	2e710e <_ZNK4Race13getCheckpointEv+0x6>
