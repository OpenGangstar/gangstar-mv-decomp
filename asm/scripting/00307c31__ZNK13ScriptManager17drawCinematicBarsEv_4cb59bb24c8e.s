/* _ZNK13ScriptManager17drawCinematicBarsEv
 * ScriptManager::drawCinematicBars() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63247
 * Address: 0x00307c31  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63247
 * Status: analysis listing
 */

00307c30 <_ZNK13ScriptManager17drawCinematicBarsEv>:
  307c30:	b510      	push	{r4, lr}
  307c32:	6a40      	ldr	r0, [r0, #36]
  307c34:	f05b fae4 	bl	363200 <_ZN10AnimObject4DrawEv>
  307c38:	bd10      	pop	{r4, pc}
