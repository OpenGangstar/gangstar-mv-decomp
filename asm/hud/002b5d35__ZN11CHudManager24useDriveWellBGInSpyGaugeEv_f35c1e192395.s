/* _ZN11CHudManager24useDriveWellBGInSpyGaugeEv
 * CHudManager::useDriveWellBGInSpyGauge()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62669
 * Address: 0x002b5d35  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62669
 * Status: analysis listing
 */

002b5d34 <_ZN11CHudManager24useDriveWellBGInSpyGaugeEv>:
  2b5d34:	b510      	push	{r4, lr}
  2b5d36:	23b0      	movs	r3, #176
  2b5d38:	58c0      	ldr	r0, [r0, r3]
  2b5d3a:	f008 fed7 	bl	2beaec <_ZN8SpyGauge14useDriveWellBGEv>
  2b5d3e:	bd10      	pop	{r4, pc}
