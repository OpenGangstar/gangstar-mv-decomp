/* _ZN11CHudManager12showSpyGaugeEb
 * CHudManager::showSpyGauge(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61408
 * Address: 0x002b5d41  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61408
 * Status: analysis listing
 */

002b5d40 <_ZN11CHudManager12showSpyGaugeEb>:
  2b5d40:	b570      	push	{r4, r5, r6, lr}
  2b5d42:	1c05      	adds	r5, r0, #0
  2b5d44:	1c0c      	adds	r4, r1, #0
  2b5d46:	6880      	ldr	r0, [r0, #8]
  2b5d48:	f002 f8c8 	bl	2b7edc <_ZN11CWalkingHud12showSpyGaugeEb>
  2b5d4c:	68e8      	ldr	r0, [r5, #12]
  2b5d4e:	1c21      	adds	r1, r4, #0
  2b5d50:	f7ff f812 	bl	2b4d78 <_ZN11CDrivingHud12showSpyGaugeEb>
  2b5d54:	bd70      	pop	{r4, r5, r6, pc}
