/* _ZN11CHudManager18useSpyBGInSpyGaugeEv
 * CHudManager::useSpyBGInSpyGauge()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71908
 * Address: 0x002b5d1d  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71908
 * Status: analysis listing
 */

002b5d1c <_ZN11CHudManager18useSpyBGInSpyGaugeEv>:
  2b5d1c:	b510      	push	{r4, lr}
  2b5d1e:	23b0      	movs	r3, #176
  2b5d20:	58c0      	ldr	r0, [r0, r3]
  2b5d22:	f008 feef 	bl	2beb04 <_ZN8SpyGauge8useSpyBGEv>
  2b5d26:	bd10      	pop	{r4, pc}
