/* _ZN11MenuManager22resetHasTutorialActiveEv
 * MenuManager::resetHasTutorialActive()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56929
 * Address: 0x00354ab5  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56929
 * Status: analysis listing
 */

00354ab4 <_ZN11MenuManager22resetHasTutorialActiveEv>:
  354ab4:	23ee      	movs	r3, #238
  354ab6:	005b      	lsls	r3, r3, #1
  354ab8:	2200      	movs	r2, #0
  354aba:	54c2      	strb	r2, [r0, r3]
  354abc:	4770      	bx	lr
