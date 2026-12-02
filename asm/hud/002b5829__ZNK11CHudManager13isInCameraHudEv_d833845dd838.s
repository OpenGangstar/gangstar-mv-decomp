/* _ZNK11CHudManager13isInCameraHudEv
 * CHudManager::isInCameraHud() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69891
 * Address: 0x002b5829  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69891
 * Status: analysis listing
 */

002b5828 <_ZNK11CHudManager13isInCameraHudEv>:
  2b5828:	6983      	ldr	r3, [r0, #24]
  2b582a:	6842      	ldr	r2, [r0, #4]
  2b582c:	1ad0      	subs	r0, r2, r3
  2b582e:	4243      	negs	r3, r0
  2b5830:	4158      	adcs	r0, r3
  2b5832:	4770      	bx	lr
