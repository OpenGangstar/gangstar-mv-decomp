/* _ZNK6Script5endedEv
 * Script::ended() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49474
 * Address: 0x002e7aa9  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49474
 * Status: analysis listing
 */

002e7aa8 <_ZNK6Script5endedEv>:
  2e7aa8:	6843      	ldr	r3, [r0, #4]
  2e7aaa:	6882      	ldr	r2, [r0, #8]
  2e7aac:	1ad0      	subs	r0, r2, r3
  2e7aae:	4243      	negs	r3, r0
  2e7ab0:	4158      	adcs	r0, r3
  2e7ab2:	4770      	bx	lr
