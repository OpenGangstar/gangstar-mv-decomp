/* _ZN8Behavior5ChildD2Ev
 * Behavior::Child::~Child()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67817
 * Address: 0x002c8ea5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67817
 * Status: analysis listing
 */

002c8ea4 <_ZN8Behavior5ChildD2Ev>:
  2c8ea4:	b510      	push	{r4, lr}
  2c8ea6:	1c04      	adds	r4, r0, #0
  2c8ea8:	68c0      	ldr	r0, [r0, #12]
  2c8eaa:	2800      	cmp	r0, #0
  2c8eac:	d001      	beq.n	2c8eb2 <_ZN8Behavior5ChildD2Ev+0xe>
  2c8eae:	f7b8 fab3 	bl	281418 <_ZdaPv>
  2c8eb2:	2300      	movs	r3, #0
  2c8eb4:	1c20      	adds	r0, r4, #0
  2c8eb6:	60e3      	str	r3, [r4, #12]
  2c8eb8:	bd10      	pop	{r4, pc}
