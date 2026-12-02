/* _ZNK11CHudManager12isInDriveHudEv
 * CHudManager::isInDriveHud() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60086
 * Address: 0x002b5805  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60086
 * Status: analysis listing
 */

002b5804 <_ZNK11CHudManager12isInDriveHudEv>:
  2b5804:	68c3      	ldr	r3, [r0, #12]
  2b5806:	6842      	ldr	r2, [r0, #4]
  2b5808:	1ad0      	subs	r0, r2, r3
  2b580a:	4243      	negs	r3, r0
  2b580c:	4158      	adcs	r0, r3
  2b580e:	4770      	bx	lr
