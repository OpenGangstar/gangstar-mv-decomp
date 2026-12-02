/* _ZN11CHudManager10notNearCarEv
 * CHudManager::notNearCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65560
 * Address: 0x002b67e5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65560
 * Status: analysis listing
 */

002b67e4 <_ZN11CHudManager10notNearCarEv>:
  2b67e4:	b510      	push	{r4, lr}
  2b67e6:	1c04      	adds	r4, r0, #0
  2b67e8:	6840      	ldr	r0, [r0, #4]
  2b67ea:	6803      	ldr	r3, [r0, #0]
  2b67ec:	68db      	ldr	r3, [r3, #12]
  2b67ee:	4798      	blx	r3
  2b67f0:	2800      	cmp	r0, #0
  2b67f2:	d002      	beq.n	2b67fa <_ZN11CHudManager10notNearCarEv+0x16>
  2b67f4:	6860      	ldr	r0, [r4, #4]
  2b67f6:	f001 fb11 	bl	2b7e1c <_ZN11CWalkingHud10notNearCarEv>
  2b67fa:	bd10      	pop	{r4, pc}
