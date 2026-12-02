/* _ZN11CHudManager12showMinisaveEv
 * CHudManager::showMinisave()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47461
 * Address: 0x002b6751  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47461
 * Status: analysis listing
 */

002b6750 <_ZN11CHudManager12showMinisaveEv>:
  2b6750:	b510      	push	{r4, lr}
  2b6752:	1c04      	adds	r4, r0, #0
  2b6754:	2101      	movs	r1, #1
  2b6756:	6880      	ldr	r0, [r0, #8]
  2b6758:	f001 fba2 	bl	2b7ea0 <_ZN11CWalkingHud12showMinisaveEb>
  2b675c:	68e0      	ldr	r0, [r4, #12]
  2b675e:	2101      	movs	r1, #1
  2b6760:	f7fe fb28 	bl	2b4db4 <_ZN11CDrivingHud12showMinisaveEb>
  2b6764:	bd10      	pop	{r4, pc}
