/* _ZN8Behavior5ChildD1Ev
 * Behavior::Child::~Child()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70472
 * Address: 0x002c8ebd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70472
 * Status: analysis listing
 */

002c8ebc <_ZN8Behavior5ChildD1Ev>:
  2c8ebc:	b510      	push	{r4, lr}
  2c8ebe:	1c04      	adds	r4, r0, #0
  2c8ec0:	68c0      	ldr	r0, [r0, #12]
  2c8ec2:	2800      	cmp	r0, #0
  2c8ec4:	d001      	beq.n	2c8eca <_ZN8Behavior5ChildD1Ev+0xe>
  2c8ec6:	f7b8 faa7 	bl	281418 <_ZdaPv>
  2c8eca:	2300      	movs	r3, #0
  2c8ecc:	1c20      	adds	r0, r4, #0
  2c8ece:	60e3      	str	r3, [r4, #12]
  2c8ed0:	bd10      	pop	{r4, pc}
