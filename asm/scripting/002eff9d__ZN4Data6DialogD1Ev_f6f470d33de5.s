/* _ZN4Data6DialogD1Ev
 * Data::Dialog::~Dialog()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53621
 * Address: 0x002eff9d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::Dialog
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53621
 * Status: analysis listing
 */

002eff9c <_ZN4Data6DialogD1Ev>:
  2eff9c:	b510      	push	{r4, lr}
  2eff9e:	4b07      	ldr	r3, [pc, #28]	(2effbc <_ZN4Data6DialogD1Ev+0x20>)
  2effa0:	4a07      	ldr	r2, [pc, #28]	(2effc0 <_ZN4Data6DialogD1Ev+0x24>)
  2effa2:	1c04      	adds	r4, r0, #0
  2effa4:	447b      	add	r3, pc
  2effa6:	589a      	ldr	r2, [r3, r2]
  2effa8:	3208      	adds	r2, #8
  2effaa:	6002      	str	r2, [r0, #0]
  2effac:	6940      	ldr	r0, [r0, #20]
  2effae:	2800      	cmp	r0, #0
  2effb0:	d001      	beq.n	2effb6 <_ZN4Data6DialogD1Ev+0x1a>
  2effb2:	f791 fa31 	bl	281418 <_ZdaPv>
  2effb6:	1c20      	adds	r0, r4, #0
  2effb8:	bd10      	pop	{r4, pc}
  2effba:	46c0      	nop			(mov r8, r8)
  2effbc:	00383be0 	.word	0x00383be0
  2effc0:	00001ec0 	.word	0x00001ec0
