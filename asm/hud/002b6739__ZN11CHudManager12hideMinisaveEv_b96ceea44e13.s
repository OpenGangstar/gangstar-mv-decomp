/* _ZN11CHudManager12hideMinisaveEv
 * CHudManager::hideMinisave()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46007
 * Address: 0x002b6739  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46007
 * Status: analysis listing
 */

002b6738 <_ZN11CHudManager12hideMinisaveEv>:
  2b6738:	b510      	push	{r4, lr}
  2b673a:	1c04      	adds	r4, r0, #0
  2b673c:	2100      	movs	r1, #0
  2b673e:	6880      	ldr	r0, [r0, #8]
  2b6740:	f001 fbae 	bl	2b7ea0 <_ZN11CWalkingHud12showMinisaveEb>
  2b6744:	68e0      	ldr	r0, [r4, #12]
  2b6746:	2100      	movs	r1, #0
  2b6748:	f7fe fb34 	bl	2b4db4 <_ZN11CDrivingHud12showMinisaveEb>
  2b674c:	bd10      	pop	{r4, pc}
