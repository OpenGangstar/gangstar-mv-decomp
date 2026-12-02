/* _ZNK7Vehicle12turningRightEv
 * Vehicle::turningRight() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55093
 * Address: 0x00335c3d  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55093
 * Status: analysis listing
 */

00335c3c <_ZNK7Vehicle12turningRightEv>:
  335c3c:	b510      	push	{r4, lr}
  335c3e:	23ba      	movs	r3, #186
  335c40:	005b      	lsls	r3, r3, #1
  335c42:	5cc0      	ldrb	r0, [r0, r3]
  335c44:	f748 edec 	blx	27e820 <_stack+0x1fe820>
  335c48:	bd10      	pop	{r4, pc}
