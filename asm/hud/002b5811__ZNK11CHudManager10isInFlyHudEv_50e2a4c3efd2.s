/* _ZNK11CHudManager10isInFlyHudEv
 * CHudManager::isInFlyHud() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61072
 * Address: 0x002b5811  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61072
 * Status: analysis listing
 */

002b5810 <_ZNK11CHudManager10isInFlyHudEv>:
  2b5810:	6903      	ldr	r3, [r0, #16]
  2b5812:	6842      	ldr	r2, [r0, #4]
  2b5814:	1ad0      	subs	r0, r2, r3
  2b5816:	4243      	negs	r3, r0
  2b5818:	4158      	adcs	r0, r3
  2b581a:	4770      	bx	lr
