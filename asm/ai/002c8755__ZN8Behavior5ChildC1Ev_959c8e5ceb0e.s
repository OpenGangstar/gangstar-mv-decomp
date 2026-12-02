/* _ZN8Behavior5ChildC1Ev
 * Behavior::Child::Child()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59504
 * Address: 0x002c8755  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59504
 * Status: analysis listing
 */

002c8754 <_ZN8Behavior5ChildC1Ev>:
  2c8754:	2301      	movs	r3, #1
  2c8756:	425b      	negs	r3, r3
  2c8758:	6003      	str	r3, [r0, #0]
  2c875a:	6043      	str	r3, [r0, #4]
  2c875c:	2300      	movs	r3, #0
  2c875e:	6083      	str	r3, [r0, #8]
  2c8760:	60c3      	str	r3, [r0, #12]
  2c8762:	6103      	str	r3, [r0, #16]
  2c8764:	4770      	bx	lr
