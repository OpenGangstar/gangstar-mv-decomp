/* _ZN11CHudManager6unlockEv
 * CHudManager::unlock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48202
 * Address: 0x002b574d  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48202
 * Status: analysis listing
 */

002b574c <_ZN11CHudManager6unlockEv>:
  2b574c:	2200      	movs	r2, #0
  2b574e:	23e8      	movs	r3, #232
  2b5750:	54c2      	strb	r2, [r0, r3]
  2b5752:	4770      	bx	lr
