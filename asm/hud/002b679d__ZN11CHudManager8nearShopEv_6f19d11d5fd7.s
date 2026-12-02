/* _ZN11CHudManager8nearShopEv
 * CHudManager::nearShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55533
 * Address: 0x002b679d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55533
 * Status: analysis listing
 */

002b679c <_ZN11CHudManager8nearShopEv>:
  2b679c:	b510      	push	{r4, lr}
  2b679e:	1c04      	adds	r4, r0, #0
  2b67a0:	6840      	ldr	r0, [r0, #4]
  2b67a2:	6803      	ldr	r3, [r0, #0]
  2b67a4:	68db      	ldr	r3, [r3, #12]
  2b67a6:	4798      	blx	r3
  2b67a8:	2800      	cmp	r0, #0
  2b67aa:	d002      	beq.n	2b67b2 <_ZN11CHudManager8nearShopEv+0x16>
  2b67ac:	6860      	ldr	r0, [r4, #4]
  2b67ae:	f001 fb4f 	bl	2b7e50 <_ZN11CWalkingHud8nearShopEv>
  2b67b2:	bd10      	pop	{r4, pc}
