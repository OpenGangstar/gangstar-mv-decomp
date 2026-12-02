/* _ZN12StoryManager11missionStopEv
 * StoryManager::missionStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64838
 * Address: 0x002ce4e5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64838
 * Status: analysis listing
 */

002ce4e4 <_ZN12StoryManager11missionStopEv>:
  2ce4e4:	b510      	push	{r4, lr}
  2ce4e6:	1c04      	adds	r4, r0, #0
  2ce4e8:	6840      	ldr	r0, [r0, #4]
  2ce4ea:	2800      	cmp	r0, #0
  2ce4ec:	d004      	beq.n	2ce4f8 <_ZN12StoryManager11missionStopEv+0x14>
  2ce4ee:	f016 ff0d 	bl	2e530c <_ZN7Mission3endEv>
  2ce4f2:	1c20      	adds	r0, r4, #0
  2ce4f4:	f7ff ffe4 	bl	2ce4c0 <_ZN12StoryManager16clearProtectListEv>
  2ce4f8:	bd10      	pop	{r4, pc}
