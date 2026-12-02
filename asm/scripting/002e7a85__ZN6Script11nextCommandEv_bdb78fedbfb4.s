/* _ZN6Script11nextCommandEv
 * Script::nextCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55143
 * Address: 0x002e7a85  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55143
 * Status: analysis listing
 */

002e7a84 <_ZN6Script11nextCommandEv>:
  2e7a84:	b510      	push	{r4, lr}
  2e7a86:	6882      	ldr	r2, [r0, #8]
  2e7a88:	6841      	ldr	r1, [r0, #4]
  2e7a8a:	1c03      	adds	r3, r0, #0
  2e7a8c:	3201      	adds	r2, #1
  2e7a8e:	6082      	str	r2, [r0, #8]
  2e7a90:	2000      	movs	r0, #0
  2e7a92:	428a      	cmp	r2, r1
  2e7a94:	da06      	bge.n	2e7aa4 <_ZN6Script11nextCommandEv+0x20>
  2e7a96:	691b      	ldr	r3, [r3, #16]
  2e7a98:	0092      	lsls	r2, r2, #2
  2e7a9a:	58d0      	ldr	r0, [r2, r3]
  2e7a9c:	6803      	ldr	r3, [r0, #0]
  2e7a9e:	681b      	ldr	r3, [r3, #0]
  2e7aa0:	4798      	blx	r3
  2e7aa2:	2001      	movs	r0, #1
  2e7aa4:	bd10      	pop	{r4, pc}
