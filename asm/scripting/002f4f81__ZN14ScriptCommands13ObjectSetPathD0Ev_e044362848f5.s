/* _ZN14ScriptCommands13ObjectSetPathD0Ev
 * ScriptCommands::ObjectSetPath::~ObjectSetPath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66731
 * Address: 0x002f4f81  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66731
 * Status: analysis listing
 */

002f4f80 <_ZN14ScriptCommands13ObjectSetPathD0Ev>:
  2f4f80:	b510      	push	{r4, lr}
  2f4f82:	4b09      	ldr	r3, [pc, #36]	(2f4fa8 <_ZN14ScriptCommands13ObjectSetPathD0Ev+0x28>)
  2f4f84:	4a09      	ldr	r2, [pc, #36]	(2f4fac <_ZN14ScriptCommands13ObjectSetPathD0Ev+0x2c>)
  2f4f86:	1c04      	adds	r4, r0, #0
  2f4f88:	447b      	add	r3, pc
  2f4f8a:	589a      	ldr	r2, [r3, r2]
  2f4f8c:	1c13      	adds	r3, r2, #0
  2f4f8e:	3308      	adds	r3, #8
  2f4f90:	323c      	adds	r2, #60
  2f4f92:	6003      	str	r3, [r0, #0]
  2f4f94:	6082      	str	r2, [r0, #8]
  2f4f96:	3008      	adds	r0, #8
  2f4f98:	f7fb fd98 	bl	2f0acc <_ZN4Data13ObjectSetPathD2Ev>
  2f4f9c:	1c20      	adds	r0, r4, #0
  2f4f9e:	f78c fa41 	bl	281424 <_ZdlPv>
  2f4fa2:	1c20      	adds	r0, r4, #0
  2f4fa4:	bd10      	pop	{r4, pc}
  2f4fa6:	46c0      	nop			(mov r8, r8)
  2f4fa8:	0037ebfc 	.word	0x0037ebfc
  2f4fac:	00000da4 	.word	0x00000da4
