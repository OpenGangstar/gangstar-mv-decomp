/* _ZNK11CHudManager11isInWalkHudEv
 * CHudManager::isInWalkHud() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56792
 * Address: 0x002b57f9  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56792
 * Status: analysis listing
 */

002b57f8 <_ZNK11CHudManager11isInWalkHudEv>:
  2b57f8:	6883      	ldr	r3, [r0, #8]
  2b57fa:	6842      	ldr	r2, [r0, #4]
  2b57fc:	1ad0      	subs	r0, r2, r3
  2b57fe:	4243      	negs	r3, r0
  2b5800:	4158      	adcs	r0, r3
  2b5802:	4770      	bx	lr
