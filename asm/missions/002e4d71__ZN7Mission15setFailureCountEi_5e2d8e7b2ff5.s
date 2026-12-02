/* _ZN7Mission15setFailureCountEi
 * Mission::setFailureCount(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50001
 * Address: 0x002e4d71  Size: 0x6
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50001
 * Status: analysis listing
 */

002e4d70 <_ZN7Mission15setFailureCountEi>:
  2e4d70:	2380      	movs	r3, #128
  2e4d72:	50c1      	str	r1, [r0, r3]
  2e4d74:	4770      	bx	lr
