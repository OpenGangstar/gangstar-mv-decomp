/* _ZNK11CHudManager19isCoverButtonActiveEv
 * CHudManager::isCoverButtonActive() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52946
 * Address: 0x002b5899  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52946
 * Status: analysis listing
 */

002b5898 <_ZNK11CHudManager19isCoverButtonActiveEv>:
  2b5898:	b510      	push	{r4, lr}
  2b589a:	6ec0      	ldr	r0, [r0, #108]
  2b589c:	6803      	ldr	r3, [r0, #0]
  2b589e:	695b      	ldr	r3, [r3, #20]
  2b58a0:	4798      	blx	r3
  2b58a2:	bd10      	pop	{r4, pc}
