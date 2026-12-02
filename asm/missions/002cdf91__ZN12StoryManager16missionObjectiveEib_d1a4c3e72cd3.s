/* _ZN12StoryManager16missionObjectiveEib
 * StoryManager::missionObjective(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64330
 * Address: 0x002cdf91  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64330
 * Status: analysis listing
 */

002cdf90 <_ZN12StoryManager16missionObjectiveEib>:
  2cdf90:	b510      	push	{r4, lr}
  2cdf92:	6840      	ldr	r0, [r0, #4]
  2cdf94:	2800      	cmp	r0, #0
  2cdf96:	d001      	beq.n	2cdf9c <_ZN12StoryManager16missionObjectiveEib+0xc>
  2cdf98:	f017 f954 	bl	2e5244 <_ZN7Mission9objectiveEib>
  2cdf9c:	bd10      	pop	{r4, pc}
