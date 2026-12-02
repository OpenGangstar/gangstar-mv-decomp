/* _ZN4Data13ObjectSetPathD2Ev
 * Data::ObjectSetPath::~ObjectSetPath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64795
 * Address: 0x002f0acd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetPath
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64795
 * Status: analysis listing
 */

002f0acc <_ZN4Data13ObjectSetPathD2Ev>:
  2f0acc:	b510      	push	{r4, lr}
  2f0ace:	4b09      	ldr	r3, [pc, #36]	(2f0af4 <_ZN4Data13ObjectSetPathD2Ev+0x28>)
  2f0ad0:	4a09      	ldr	r2, [pc, #36]	(2f0af8 <_ZN4Data13ObjectSetPathD2Ev+0x2c>)
  2f0ad2:	1c04      	adds	r4, r0, #0
  2f0ad4:	447b      	add	r3, pc
  2f0ad6:	589a      	ldr	r2, [r3, r2]
  2f0ad8:	3208      	adds	r2, #8
  2f0ada:	6002      	str	r2, [r0, #0]
  2f0adc:	6900      	ldr	r0, [r0, #16]
  2f0ade:	2800      	cmp	r0, #0
  2f0ae0:	d001      	beq.n	2f0ae6 <_ZN4Data13ObjectSetPathD2Ev+0x1a>
  2f0ae2:	f790 fc99 	bl	281418 <_ZdaPv>
  2f0ae6:	69a0      	ldr	r0, [r4, #24]
  2f0ae8:	2800      	cmp	r0, #0
  2f0aea:	d001      	beq.n	2f0af0 <_ZN4Data13ObjectSetPathD2Ev+0x24>
  2f0aec:	f790 fc94 	bl	281418 <_ZdaPv>
  2f0af0:	1c20      	adds	r0, r4, #0
  2f0af2:	bd10      	pop	{r4, pc}
  2f0af4:	003830b0 	.word	0x003830b0
  2f0af8:	00001e20 	.word	0x00001e20
