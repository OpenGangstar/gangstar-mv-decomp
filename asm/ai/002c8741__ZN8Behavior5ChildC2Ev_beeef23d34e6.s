/* _ZN8Behavior5ChildC2Ev
 * Behavior::Child::Child()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61304
 * Address: 0x002c8741  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61304
 * Status: analysis listing
 */

002c8740 <_ZN8Behavior5ChildC2Ev>:
  2c8740:	2301      	movs	r3, #1
  2c8742:	425b      	negs	r3, r3
  2c8744:	6003      	str	r3, [r0, #0]
  2c8746:	6043      	str	r3, [r0, #4]
  2c8748:	2300      	movs	r3, #0
  2c874a:	6083      	str	r3, [r0, #8]
  2c874c:	60c3      	str	r3, [r0, #12]
  2c874e:	6103      	str	r3, [r0, #16]
  2c8750:	4770      	bx	lr
