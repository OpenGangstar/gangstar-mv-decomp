/* _ZN11SideMission10inProgressEv
 * SideMission::inProgress()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50827
 * Address: 0x002e3715  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50827
 * Status: analysis listing
 */

002e3714 <_ZN11SideMission10inProgressEv>:
  2e3714:	6840      	ldr	r0, [r0, #4]
  2e3716:	1e43      	subs	r3, r0, #1
  2e3718:	4198      	sbcs	r0, r3
  2e371a:	4770      	bx	lr
