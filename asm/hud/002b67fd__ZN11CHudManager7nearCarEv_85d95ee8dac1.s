/* _ZN11CHudManager7nearCarEv
 * CHudManager::nearCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66711
 * Address: 0x002b67fd  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66711
 * Status: analysis listing
 */

002b67fc <_ZN11CHudManager7nearCarEv>:
  2b67fc:	b510      	push	{r4, lr}
  2b67fe:	1c04      	adds	r4, r0, #0
  2b6800:	6840      	ldr	r0, [r0, #4]
  2b6802:	6803      	ldr	r3, [r0, #0]
  2b6804:	68db      	ldr	r3, [r3, #12]
  2b6806:	4798      	blx	r3
  2b6808:	2800      	cmp	r0, #0
  2b680a:	d002      	beq.n	2b6812 <_ZN11CHudManager7nearCarEv+0x16>
  2b680c:	6860      	ldr	r0, [r4, #4]
  2b680e:	f001 faf3 	bl	2b7df8 <_ZN11CWalkingHud7nearCarEv>
  2b6812:	bd10      	pop	{r4, pc}
