/* _ZNK11CHudManager13isInSniperHudEv
 * CHudManager::isInSniperHud() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57184
 * Address: 0x002b581d  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57184
 * Status: analysis listing
 */

002b581c <_ZNK11CHudManager13isInSniperHudEv>:
  2b581c:	6943      	ldr	r3, [r0, #20]
  2b581e:	6842      	ldr	r2, [r0, #4]
  2b5820:	1ad0      	subs	r0, r2, r3
  2b5822:	4243      	negs	r3, r0
  2b5824:	4158      	adcs	r0, r3
  2b5826:	4770      	bx	lr
