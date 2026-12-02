/* _ZN11CHudManager9nearCoverEv
 * CHudManager::nearCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56787
 * Address: 0x002b67cd  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56787
 * Status: analysis listing
 */

002b67cc <_ZN11CHudManager9nearCoverEv>:
  2b67cc:	b510      	push	{r4, lr}
  2b67ce:	1c04      	adds	r4, r0, #0
  2b67d0:	6840      	ldr	r0, [r0, #4]
  2b67d2:	6803      	ldr	r3, [r0, #0]
  2b67d4:	68db      	ldr	r3, [r3, #12]
  2b67d6:	4798      	blx	r3
  2b67d8:	2800      	cmp	r0, #0
  2b67da:	d002      	beq.n	2b67e2 <_ZN11CHudManager9nearCoverEv+0x16>
  2b67dc:	6860      	ldr	r0, [r4, #4]
  2b67de:	f001 fbd7 	bl	2b7f90 <_ZN11CWalkingHud9nearCoverEv>
  2b67e2:	bd10      	pop	{r4, pc}
