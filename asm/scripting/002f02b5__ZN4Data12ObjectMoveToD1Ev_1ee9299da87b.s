/* _ZN4Data12ObjectMoveToD1Ev
 * Data::ObjectMoveTo::~ObjectMoveTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46357
 * Address: 0x002f02b5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectMoveTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46357
 * Status: analysis listing
 */

002f02b4 <_ZN4Data12ObjectMoveToD1Ev>:
  2f02b4:	b510      	push	{r4, lr}
  2f02b6:	4b09      	ldr	r3, [pc, #36]	(2f02dc <_ZN4Data12ObjectMoveToD1Ev+0x28>)
  2f02b8:	4a09      	ldr	r2, [pc, #36]	(2f02e0 <_ZN4Data12ObjectMoveToD1Ev+0x2c>)
  2f02ba:	1c04      	adds	r4, r0, #0
  2f02bc:	447b      	add	r3, pc
  2f02be:	589a      	ldr	r2, [r3, r2]
  2f02c0:	3208      	adds	r2, #8
  2f02c2:	6002      	str	r2, [r0, #0]
  2f02c4:	68c0      	ldr	r0, [r0, #12]
  2f02c6:	2800      	cmp	r0, #0
  2f02c8:	d001      	beq.n	2f02ce <_ZN4Data12ObjectMoveToD1Ev+0x1a>
  2f02ca:	f791 f8a5 	bl	281418 <_ZdaPv>
  2f02ce:	6960      	ldr	r0, [r4, #20]
  2f02d0:	2800      	cmp	r0, #0
  2f02d2:	d001      	beq.n	2f02d8 <_ZN4Data12ObjectMoveToD1Ev+0x24>
  2f02d4:	f791 f8a0 	bl	281418 <_ZdaPv>
  2f02d8:	1c20      	adds	r0, r4, #0
  2f02da:	bd10      	pop	{r4, pc}
  2f02dc:	003838c8 	.word	0x003838c8
  2f02e0:	000015d8 	.word	0x000015d8
