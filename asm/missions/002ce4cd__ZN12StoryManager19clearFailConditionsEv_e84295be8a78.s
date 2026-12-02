/* _ZN12StoryManager19clearFailConditionsEv
 * StoryManager::clearFailConditions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46435
 * Address: 0x002ce4cd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46435
 * Status: analysis listing
 */

002ce4cc <_ZN12StoryManager19clearFailConditionsEv>:
  2ce4cc:	b510      	push	{r4, lr}
  2ce4ce:	1c04      	adds	r4, r0, #0
  2ce4d0:	6840      	ldr	r0, [r0, #4]
  2ce4d2:	2800      	cmp	r0, #0
  2ce4d4:	d001      	beq.n	2ce4da <_ZN12StoryManager19clearFailConditionsEv+0xe>
  2ce4d6:	f016 fc23 	bl	2e4d20 <_ZN7Mission15clearConditionsEv>
  2ce4da:	1c20      	adds	r0, r4, #0
  2ce4dc:	f7ff fff0 	bl	2ce4c0 <_ZN12StoryManager16clearProtectListEv>
  2ce4e0:	bd10      	pop	{r4, pc}
