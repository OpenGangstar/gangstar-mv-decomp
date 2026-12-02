/* _ZNK11CHudManager15isWeaponVisibleEv
 * CHudManager::isWeaponVisible() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62696
 * Address: 0x002b57e9  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62696
 * Status: analysis listing
 */

002b57e8 <_ZNK11CHudManager15isWeaponVisibleEv>:
  2b57e8:	b510      	push	{r4, lr}
  2b57ea:	23d0      	movs	r3, #208
  2b57ec:	58c0      	ldr	r0, [r0, r3]
  2b57ee:	6803      	ldr	r3, [r0, #0]
  2b57f0:	695b      	ldr	r3, [r3, #20]
  2b57f2:	4798      	blx	r3
  2b57f4:	bd10      	pop	{r4, pc}
