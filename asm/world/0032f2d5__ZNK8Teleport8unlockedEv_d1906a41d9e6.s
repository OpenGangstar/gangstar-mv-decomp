/* _ZNK8Teleport8unlockedEv
 * Teleport::unlocked() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71487
 * Address: 0x0032f2d5  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: Teleport.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71487
 * Status: analysis listing
 */

0032f2d4 <_ZNK8Teleport8unlockedEv>:
  32f2d4:	8880      	ldrh	r0, [r0, #4]
  32f2d6:	2301      	movs	r3, #1
  32f2d8:	4018      	ands	r0, r3
  32f2da:	4770      	bx	lr
