/* _ZNK11MenuManager14getTutorialIdsERiS0_
 * MenuManager::getTutorialIds(int&, int&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54704
 * Address: 0x003548e1  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54704
 * Status: analysis listing
 */

003548e0 <_ZNK11MenuManager14getTutorialIdsERiS0_>:
  3548e0:	6c83      	ldr	r3, [r0, #72]
  3548e2:	600b      	str	r3, [r1, #0]
  3548e4:	6cc3      	ldr	r3, [r0, #76]
  3548e6:	2000      	movs	r0, #0
  3548e8:	6013      	str	r3, [r2, #0]
  3548ea:	680a      	ldr	r2, [r1, #0]
  3548ec:	3201      	adds	r2, #1
  3548ee:	d002      	beq.n	3548f6 <_ZNK11MenuManager14getTutorialIdsERiS0_+0x16>
  3548f0:	1c58      	adds	r0, r3, #1
  3548f2:	1e43      	subs	r3, r0, #1
  3548f4:	4198      	sbcs	r0, r3
  3548f6:	4770      	bx	lr
