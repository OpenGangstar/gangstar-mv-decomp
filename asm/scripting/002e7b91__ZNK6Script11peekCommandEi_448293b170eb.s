/* _ZNK6Script11peekCommandEi
 * Script::peekCommand(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58165
 * Address: 0x002e7b91  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58165
 * Status: analysis listing
 */

002e7b90 <_ZNK6Script11peekCommandEi>:
  2e7b90:	6882      	ldr	r2, [r0, #8]
  2e7b92:	1c03      	adds	r3, r0, #0
  2e7b94:	1889      	adds	r1, r1, r2
  2e7b96:	43ca      	mvns	r2, r1
  2e7b98:	17d2      	asrs	r2, r2, #31
  2e7b9a:	4011      	ands	r1, r2
  2e7b9c:	6842      	ldr	r2, [r0, #4]
  2e7b9e:	2000      	movs	r0, #0
  2e7ba0:	428a      	cmp	r2, r1
  2e7ba2:	dd02      	ble.n	2e7baa <_ZNK6Script11peekCommandEi+0x1a>
  2e7ba4:	691b      	ldr	r3, [r3, #16]
  2e7ba6:	0089      	lsls	r1, r1, #2
  2e7ba8:	58c8      	ldr	r0, [r1, r3]
  2e7baa:	4770      	bx	lr
