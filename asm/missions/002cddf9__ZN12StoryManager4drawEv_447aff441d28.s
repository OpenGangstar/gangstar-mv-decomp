/* _ZN12StoryManager4drawEv
 * StoryManager::draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46267
 * Address: 0x002cddf9  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46267
 * Status: analysis listing
 */

002cddf8 <_ZN12StoryManager4drawEv>:
  2cddf8:	b510      	push	{r4, lr}
  2cddfa:	6840      	ldr	r0, [r0, #4]
  2cddfc:	2800      	cmp	r0, #0
  2cddfe:	d001      	beq.n	2cde04 <_ZN12StoryManager4drawEv+0xc>
  2cde00:	f016 ffd6 	bl	2e4db0 <_ZN7Mission4drawEv>
  2cde04:	bd10      	pop	{r4, pc}
