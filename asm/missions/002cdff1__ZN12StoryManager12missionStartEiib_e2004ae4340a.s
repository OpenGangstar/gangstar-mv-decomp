/* _ZN12StoryManager12missionStartEiib
 * StoryManager::missionStart(int, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46606
 * Address: 0x002cdff1  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46606
 * Status: analysis listing
 */

002cdff0 <_ZN12StoryManager12missionStartEiib>:
  2cdff0:	b510      	push	{r4, lr}
  2cdff2:	1c04      	adds	r4, r0, #0
  2cdff4:	6840      	ldr	r0, [r0, #4]
  2cdff6:	2800      	cmp	r0, #0
  2cdff8:	d005      	beq.n	2ce006 <_ZN12StoryManager12missionStartEiib+0x16>
  2cdffa:	f017 fa27 	bl	2e544c <_ZN7Mission5startEiib>
  2cdffe:	1c20      	adds	r0, r4, #0
  2ce000:	2100      	movs	r1, #0
  2ce002:	f7ff fecb 	bl	2cdd9c <_ZN12StoryManager11setDetectedEb>
  2ce006:	bd10      	pop	{r4, pc}
