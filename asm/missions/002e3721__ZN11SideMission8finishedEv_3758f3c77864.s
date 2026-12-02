/* _ZN11SideMission8finishedEv
 * SideMission::finished()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50884
 * Address: 0x002e3721  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50884
 * Status: analysis listing
 */

002e3720 <_ZN11SideMission8finishedEv>:
  2e3720:	6940      	ldr	r0, [r0, #20]
  2e3722:	2201      	movs	r2, #1
  2e3724:	2300      	movs	r3, #0
  2e3726:	3801      	subs	r0, #1
  2e3728:	4282      	cmp	r2, r0
  2e372a:	415b      	adcs	r3, r3
  2e372c:	1c18      	adds	r0, r3, #0
  2e372e:	4770      	bx	lr
