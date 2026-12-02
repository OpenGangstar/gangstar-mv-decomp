/* _ZN6Script5resetENS_6eStateE
 * Script::reset(Script::eState)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47633
 * Address: 0x002e7ab5  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47633
 * Status: analysis listing
 */

002e7ab4 <_ZN6Script5resetENS_6eStateE>:
  2e7ab4:	2301      	movs	r3, #1
  2e7ab6:	425b      	negs	r3, r3
  2e7ab8:	6083      	str	r3, [r0, #8]
  2e7aba:	6181      	str	r1, [r0, #24]
  2e7abc:	4770      	bx	lr
