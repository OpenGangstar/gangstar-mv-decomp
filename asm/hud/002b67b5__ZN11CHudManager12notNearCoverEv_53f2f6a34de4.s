/* _ZN11CHudManager12notNearCoverEv
 * CHudManager::notNearCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64972
 * Address: 0x002b67b5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64972
 * Status: analysis listing
 */

002b67b4 <_ZN11CHudManager12notNearCoverEv>:
  2b67b4:	b510      	push	{r4, lr}
  2b67b6:	1c04      	adds	r4, r0, #0
  2b67b8:	6840      	ldr	r0, [r0, #4]
  2b67ba:	6803      	ldr	r3, [r0, #0]
  2b67bc:	68db      	ldr	r3, [r3, #12]
  2b67be:	4798      	blx	r3
  2b67c0:	2800      	cmp	r0, #0
  2b67c2:	d002      	beq.n	2b67ca <_ZN11CHudManager12notNearCoverEv+0x16>
  2b67c4:	6860      	ldr	r0, [r4, #4]
  2b67c6:	f001 fb35 	bl	2b7e34 <_ZN11CWalkingHud12notNearCoverEv>
  2b67ca:	bd10      	pop	{r4, pc}
