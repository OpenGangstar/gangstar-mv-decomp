/* _ZN12StoryManager15clearEscapeListEv
 * StoryManager::clearEscapeList()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55950
 * Address: 0x002ce4fd  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55950
 * Status: analysis listing
 */

002ce4fc <_ZN12StoryManager15clearEscapeListEv>:
  2ce4fc:	6983      	ldr	r3, [r0, #24]
  2ce4fe:	69c2      	ldr	r2, [r0, #28]
  2ce500:	4293      	cmp	r3, r2
  2ce502:	d000      	beq.n	2ce506 <_ZN12StoryManager15clearEscapeListEv+0xa>
  2ce504:	61c3      	str	r3, [r0, #28]
  2ce506:	4770      	bx	lr
