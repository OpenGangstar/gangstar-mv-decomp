/* _ZN11CHudManager16isMinimapVisibleEv
 * CHudManager::isMinimapVisible()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60463
 * Address: 0x002b57d9  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60463
 * Status: analysis listing
 */

002b57d8 <_ZN11CHudManager16isMinimapVisibleEv>:
  2b57d8:	b510      	push	{r4, lr}
  2b57da:	239c      	movs	r3, #156
  2b57dc:	58c0      	ldr	r0, [r0, r3]
  2b57de:	6803      	ldr	r3, [r0, #0]
  2b57e0:	695b      	ldr	r3, [r3, #20]
  2b57e2:	4798      	blx	r3
  2b57e4:	bd10      	pop	{r4, pc}
