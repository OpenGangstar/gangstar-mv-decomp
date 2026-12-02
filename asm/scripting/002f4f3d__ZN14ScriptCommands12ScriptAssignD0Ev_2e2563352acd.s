/* _ZN14ScriptCommands12ScriptAssignD0Ev
 * ScriptCommands::ScriptAssign::~ScriptAssign()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62471
 * Address: 0x002f4f3d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62471
 * Status: analysis listing
 */

002f4f3c <_ZN14ScriptCommands12ScriptAssignD0Ev>:
  2f4f3c:	b510      	push	{r4, lr}
  2f4f3e:	4b09      	ldr	r3, [pc, #36]	(2f4f64 <_ZN14ScriptCommands12ScriptAssignD0Ev+0x28>)
  2f4f40:	4a09      	ldr	r2, [pc, #36]	(2f4f68 <_ZN14ScriptCommands12ScriptAssignD0Ev+0x2c>)
  2f4f42:	1c04      	adds	r4, r0, #0
  2f4f44:	447b      	add	r3, pc
  2f4f46:	589a      	ldr	r2, [r3, r2]
  2f4f48:	1c13      	adds	r3, r2, #0
  2f4f4a:	3308      	adds	r3, #8
  2f4f4c:	323c      	adds	r2, #60
  2f4f4e:	6003      	str	r3, [r0, #0]
  2f4f50:	6082      	str	r2, [r0, #8]
  2f4f52:	3008      	adds	r0, #8
  2f4f54:	f7fb fff2 	bl	2f0f3c <_ZN4Data12ScriptAssignD2Ev>
  2f4f58:	1c20      	adds	r0, r4, #0
  2f4f5a:	f78c fa63 	bl	281424 <_ZdlPv>
  2f4f5e:	1c20      	adds	r0, r4, #0
  2f4f60:	bd10      	pop	{r4, pc}
  2f4f62:	46c0      	nop			(mov r8, r8)
  2f4f64:	0037ec40 	.word	0x0037ec40
  2f4f68:	00002cfc 	.word	0x00002cfc
