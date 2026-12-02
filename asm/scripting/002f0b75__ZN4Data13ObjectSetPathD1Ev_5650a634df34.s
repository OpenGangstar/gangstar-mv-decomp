/* _ZN4Data13ObjectSetPathD1Ev
 * Data::ObjectSetPath::~ObjectSetPath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60361
 * Address: 0x002f0b75  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetPath
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60361
 * Status: analysis listing
 */

002f0b74 <_ZN4Data13ObjectSetPathD1Ev>:
  2f0b74:	b510      	push	{r4, lr}
  2f0b76:	4b09      	ldr	r3, [pc, #36]	(2f0b9c <_ZN4Data13ObjectSetPathD1Ev+0x28>)
  2f0b78:	4a09      	ldr	r2, [pc, #36]	(2f0ba0 <_ZN4Data13ObjectSetPathD1Ev+0x2c>)
  2f0b7a:	1c04      	adds	r4, r0, #0
  2f0b7c:	447b      	add	r3, pc
  2f0b7e:	589a      	ldr	r2, [r3, r2]
  2f0b80:	3208      	adds	r2, #8
  2f0b82:	6002      	str	r2, [r0, #0]
  2f0b84:	6900      	ldr	r0, [r0, #16]
  2f0b86:	2800      	cmp	r0, #0
  2f0b88:	d001      	beq.n	2f0b8e <_ZN4Data13ObjectSetPathD1Ev+0x1a>
  2f0b8a:	f790 fc45 	bl	281418 <_ZdaPv>
  2f0b8e:	69a0      	ldr	r0, [r4, #24]
  2f0b90:	2800      	cmp	r0, #0
  2f0b92:	d001      	beq.n	2f0b98 <_ZN4Data13ObjectSetPathD1Ev+0x24>
  2f0b94:	f790 fc40 	bl	281418 <_ZdaPv>
  2f0b98:	1c20      	adds	r0, r4, #0
  2f0b9a:	bd10      	pop	{r4, pc}
  2f0b9c:	00383008 	.word	0x00383008
  2f0ba0:	00001e20 	.word	0x00001e20
