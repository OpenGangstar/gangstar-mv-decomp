/* _ZNK11CHudManager9isVisibleEv
 * CHudManager::isVisible() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70327
 * Address: 0x002b5739  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70327
 * Status: analysis listing
 */

002b5738 <_ZNK11CHudManager9isVisibleEv>:
  2b5738:	b510      	push	{r4, lr}
  2b573a:	6840      	ldr	r0, [r0, #4]
  2b573c:	6803      	ldr	r3, [r0, #0]
  2b573e:	689b      	ldr	r3, [r3, #8]
  2b5740:	4798      	blx	r3
  2b5742:	bd10      	pop	{r4, pc}
