/* _ZNK11MenuManager17hasTutorialActiveEv
 * MenuManager::hasTutorialActive() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60200
 * Address: 0x00354aad  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60200
 * Status: analysis listing
 */

00354aac <_ZNK11MenuManager17hasTutorialActiveEv>:
  354aac:	23ee      	movs	r3, #238
  354aae:	005b      	lsls	r3, r3, #1
  354ab0:	5cc0      	ldrb	r0, [r0, r3]
  354ab2:	4770      	bx	lr
