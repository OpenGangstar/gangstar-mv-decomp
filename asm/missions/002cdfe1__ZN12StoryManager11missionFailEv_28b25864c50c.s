/* _ZN12StoryManager11missionFailEv
 * StoryManager::missionFail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55388
 * Address: 0x002cdfe1  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55388
 * Status: analysis listing
 */

002cdfe0 <_ZN12StoryManager11missionFailEv>:
  2cdfe0:	b510      	push	{r4, lr}
  2cdfe2:	6840      	ldr	r0, [r0, #4]
  2cdfe4:	2800      	cmp	r0, #0
  2cdfe6:	d001      	beq.n	2cdfec <_ZN12StoryManager11missionFailEv+0xc>
  2cdfe8:	f016 ff8c 	bl	2e4f04 <_ZN7Mission4failEv>
  2cdfec:	bd10      	pop	{r4, pc}
