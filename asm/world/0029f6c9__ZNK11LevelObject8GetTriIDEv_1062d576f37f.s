/* _ZNK11LevelObject8GetTriIDEv
 * LevelObject::GetTriID() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60505
 * Address: 0x0029f6c9  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60505
 * Status: analysis listing
 */

0029f6c8 <_ZNK11LevelObject8GetTriIDEv>:
  29f6c8:	6983      	ldr	r3, [r0, #24]
  29f6ca:	6b1b      	ldr	r3, [r3, #48]
  29f6cc:	8858      	ldrh	r0, [r3, #2]
  29f6ce:	4770      	bx	lr
