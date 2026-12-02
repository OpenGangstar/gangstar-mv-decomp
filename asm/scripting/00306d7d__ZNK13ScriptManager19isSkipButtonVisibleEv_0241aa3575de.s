/* _ZNK13ScriptManager19isSkipButtonVisibleEv
 * ScriptManager::isSkipButtonVisible() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50325
 * Address: 0x00306d7d  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50325
 * Status: analysis listing
 */

00306d7c <_ZNK13ScriptManager19isSkipButtonVisibleEv>:
  306d7c:	b510      	push	{r4, lr}
  306d7e:	6ac2      	ldr	r2, [r0, #44]
  306d80:	2000      	movs	r0, #0
  306d82:	2a00      	cmp	r2, #0
  306d84:	d003      	beq.n	306d8e <_ZNK13ScriptManager19isSkipButtonVisibleEv+0x12>
  306d86:	6813      	ldr	r3, [r2, #0]
  306d88:	1c10      	adds	r0, r2, #0
  306d8a:	695b      	ldr	r3, [r3, #20]
  306d8c:	4798      	blx	r3
  306d8e:	bd10      	pop	{r4, pc}
