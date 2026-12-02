/* _ZN4Data12ObjectMoveToD2Ev
 * Data::ObjectMoveTo::~ObjectMoveTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48098
 * Address: 0x002f020d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectMoveTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48098
 * Status: analysis listing
 */

002f020c <_ZN4Data12ObjectMoveToD2Ev>:
  2f020c:	b510      	push	{r4, lr}
  2f020e:	4b09      	ldr	r3, [pc, #36]	(2f0234 <_ZN4Data12ObjectMoveToD2Ev+0x28>)
  2f0210:	4a09      	ldr	r2, [pc, #36]	(2f0238 <_ZN4Data12ObjectMoveToD2Ev+0x2c>)
  2f0212:	1c04      	adds	r4, r0, #0
  2f0214:	447b      	add	r3, pc
  2f0216:	589a      	ldr	r2, [r3, r2]
  2f0218:	3208      	adds	r2, #8
  2f021a:	6002      	str	r2, [r0, #0]
  2f021c:	68c0      	ldr	r0, [r0, #12]
  2f021e:	2800      	cmp	r0, #0
  2f0220:	d001      	beq.n	2f0226 <_ZN4Data12ObjectMoveToD2Ev+0x1a>
  2f0222:	f791 f8f9 	bl	281418 <_ZdaPv>
  2f0226:	6960      	ldr	r0, [r4, #20]
  2f0228:	2800      	cmp	r0, #0
  2f022a:	d001      	beq.n	2f0230 <_ZN4Data12ObjectMoveToD2Ev+0x24>
  2f022c:	f791 f8f4 	bl	281418 <_ZdaPv>
  2f0230:	1c20      	adds	r0, r4, #0
  2f0232:	bd10      	pop	{r4, pc}
  2f0234:	00383970 	.word	0x00383970
  2f0238:	000015d8 	.word	0x000015d8
