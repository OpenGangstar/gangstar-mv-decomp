/* _ZN13ScriptCommandIN4Data13ObjectSetPathEED0Ev
 * ScriptCommand<Data::ObjectSetPath>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59804
 * Address: 0x002f4cd9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59804
 * Status: analysis listing
 */

002f4cd8 <_ZN13ScriptCommandIN4Data13ObjectSetPathEED0Ev>:
  2f4cd8:	b510      	push	{r4, lr}
  2f4cda:	4b09      	ldr	r3, [pc, #36]	(2f4d00 <_ZN13ScriptCommandIN4Data13ObjectSetPathEED0Ev+0x28>)
  2f4cdc:	4a09      	ldr	r2, [pc, #36]	(2f4d04 <_ZN13ScriptCommandIN4Data13ObjectSetPathEED0Ev+0x2c>)
  2f4cde:	1c04      	adds	r4, r0, #0
  2f4ce0:	447b      	add	r3, pc
  2f4ce2:	589a      	ldr	r2, [r3, r2]
  2f4ce4:	1c13      	adds	r3, r2, #0
  2f4ce6:	3308      	adds	r3, #8
  2f4ce8:	323c      	adds	r2, #60
  2f4cea:	6003      	str	r3, [r0, #0]
  2f4cec:	6082      	str	r2, [r0, #8]
  2f4cee:	3008      	adds	r0, #8
  2f4cf0:	f7fb feec 	bl	2f0acc <_ZN4Data13ObjectSetPathD2Ev>
  2f4cf4:	1c20      	adds	r0, r4, #0
  2f4cf6:	f78c fb95 	bl	281424 <_ZdlPv>
  2f4cfa:	1c20      	adds	r0, r4, #0
  2f4cfc:	bd10      	pop	{r4, pc}
  2f4cfe:	46c0      	nop			(mov r8, r8)
  2f4d00:	0037eea4 	.word	0x0037eea4
  2f4d04:	00000da4 	.word	0x00000da4
