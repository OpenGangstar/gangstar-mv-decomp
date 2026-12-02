/* _ZN12StoryManager16clearProtectListEv
 * StoryManager::clearProtectList()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64527
 * Address: 0x002ce4c1  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64527
 * Status: analysis listing
 */

002ce4c0 <_ZN12StoryManager16clearProtectListEv>:
  2ce4c0:	6a43      	ldr	r3, [r0, #36]
  2ce4c2:	6a82      	ldr	r2, [r0, #40]
  2ce4c4:	4293      	cmp	r3, r2
  2ce4c6:	d000      	beq.n	2ce4ca <_ZN12StoryManager16clearProtectListEv+0xa>
  2ce4c8:	6283      	str	r3, [r0, #40]
  2ce4ca:	4770      	bx	lr
