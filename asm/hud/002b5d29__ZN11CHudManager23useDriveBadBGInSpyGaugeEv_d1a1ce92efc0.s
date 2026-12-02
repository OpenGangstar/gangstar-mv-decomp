/* _ZN11CHudManager23useDriveBadBGInSpyGaugeEv
 * CHudManager::useDriveBadBGInSpyGauge()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63636
 * Address: 0x002b5d29  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63636
 * Status: analysis listing
 */

002b5d28 <_ZN11CHudManager23useDriveBadBGInSpyGaugeEv>:
  2b5d28:	b510      	push	{r4, lr}
  2b5d2a:	23b0      	movs	r3, #176
  2b5d2c:	58c0      	ldr	r0, [r0, r3]
  2b5d2e:	f008 fee3 	bl	2beaf8 <_ZN8SpyGauge13useDriveBadBGEv>
  2b5d32:	bd10      	pop	{r4, pc}
