/* _ZN4Data6DialogD0Ev
 * Data::Dialog::~Dialog()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63764
 * Address: 0x002f5ec1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::Dialog
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63764
 * Status: analysis listing
 */

002f5ec0 <_ZN4Data6DialogD0Ev>:
  2f5ec0:	b510      	push	{r4, lr}
  2f5ec2:	4b08      	ldr	r3, [pc, #32]	(2f5ee4 <_ZN4Data6DialogD0Ev+0x24>)
  2f5ec4:	4a08      	ldr	r2, [pc, #32]	(2f5ee8 <_ZN4Data6DialogD0Ev+0x28>)
  2f5ec6:	1c04      	adds	r4, r0, #0
  2f5ec8:	447b      	add	r3, pc
  2f5eca:	589a      	ldr	r2, [r3, r2]
  2f5ecc:	3208      	adds	r2, #8
  2f5ece:	6002      	str	r2, [r0, #0]
  2f5ed0:	6940      	ldr	r0, [r0, #20]
  2f5ed2:	2800      	cmp	r0, #0
  2f5ed4:	d001      	beq.n	2f5eda <_ZN4Data6DialogD0Ev+0x1a>
  2f5ed6:	f78b fa9f 	bl	281418 <_ZdaPv>
  2f5eda:	1c20      	adds	r0, r4, #0
  2f5edc:	f78b faa2 	bl	281424 <_ZdlPv>
  2f5ee0:	1c20      	adds	r0, r4, #0
  2f5ee2:	bd10      	pop	{r4, pc}
  2f5ee4:	0037dcbc 	.word	0x0037dcbc
  2f5ee8:	00001ec0 	.word	0x00001ec0
