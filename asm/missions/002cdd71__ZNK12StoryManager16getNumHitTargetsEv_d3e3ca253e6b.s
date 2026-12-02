/* _ZNK12StoryManager16getNumHitTargetsEv
 * StoryManager::getNumHitTargets() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63436
 * Address: 0x002cdd71  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63436
 * Status: analysis listing
 */

002cdd70 <_ZNK12StoryManager16getNumHitTargetsEv>:
  2cdd70:	6902      	ldr	r2, [r0, #16]
  2cdd72:	68c3      	ldr	r3, [r0, #12]
  2cdd74:	1ad0      	subs	r0, r2, r3
  2cdd76:	1080      	asrs	r0, r0, #2
  2cdd78:	4770      	bx	lr
