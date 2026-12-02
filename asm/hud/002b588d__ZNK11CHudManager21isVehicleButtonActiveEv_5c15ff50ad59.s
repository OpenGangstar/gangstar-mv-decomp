/* _ZNK11CHudManager21isVehicleButtonActiveEv
 * CHudManager::isVehicleButtonActive() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49083
 * Address: 0x002b588d  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49083
 * Status: analysis listing
 */

002b588c <_ZNK11CHudManager21isVehicleButtonActiveEv>:
  2b588c:	b510      	push	{r4, lr}
  2b588e:	6c80      	ldr	r0, [r0, #72]
  2b5890:	6803      	ldr	r3, [r0, #0]
  2b5892:	695b      	ldr	r3, [r3, #20]
  2b5894:	4798      	blx	r3
  2b5896:	bd10      	pop	{r4, pc}
