/* _ZN14ScriptCommands12ObjectMoveToD0Ev
 * ScriptCommands::ObjectMoveTo::~ObjectMoveTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61170
 * Address: 0x002f4fc5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61170
 * Status: analysis listing
 */

002f4fc4 <_ZN14ScriptCommands12ObjectMoveToD0Ev>:
  2f4fc4:	b510      	push	{r4, lr}
  2f4fc6:	4b09      	ldr	r3, [pc, #36]	(2f4fec <_ZN14ScriptCommands12ObjectMoveToD0Ev+0x28>)
  2f4fc8:	4a09      	ldr	r2, [pc, #36]	(2f4ff0 <_ZN14ScriptCommands12ObjectMoveToD0Ev+0x2c>)
  2f4fca:	1c04      	adds	r4, r0, #0
  2f4fcc:	447b      	add	r3, pc
  2f4fce:	589a      	ldr	r2, [r3, r2]
  2f4fd0:	1c13      	adds	r3, r2, #0
  2f4fd2:	3308      	adds	r3, #8
  2f4fd4:	323c      	adds	r2, #60
  2f4fd6:	6003      	str	r3, [r0, #0]
  2f4fd8:	6082      	str	r2, [r0, #8]
  2f4fda:	3008      	adds	r0, #8
  2f4fdc:	f7fb f916 	bl	2f020c <_ZN4Data12ObjectMoveToD2Ev>
  2f4fe0:	1c20      	adds	r0, r4, #0
  2f4fe2:	f78c fa1f 	bl	281424 <_ZdlPv>
  2f4fe6:	1c20      	adds	r0, r4, #0
  2f4fe8:	bd10      	pop	{r4, pc}
  2f4fea:	46c0      	nop			(mov r8, r8)
  2f4fec:	0037ebb8 	.word	0x0037ebb8
  2f4ff0:	000007d4 	.word	0x000007d4
