/* _ZNK11LevelObject8GetMatIDEv
 * LevelObject::GetMatID() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70093
 * Address: 0x0029f6c1  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70093
 * Status: analysis listing
 */

0029f6c0 <_ZNK11LevelObject8GetMatIDEv>:
  29f6c0:	6983      	ldr	r3, [r0, #24]
  29f6c2:	6b1b      	ldr	r3, [r3, #48]
  29f6c4:	8818      	ldrh	r0, [r3, #0]
  29f6c6:	4770      	bx	lr
