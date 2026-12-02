/* _ZN14ScriptCommands12ScriptAssignD1Ev
 * ScriptCommands::ScriptAssign::~ScriptAssign()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67252
 * Address: 0x002f0f81  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67252
 * Status: analysis listing
 */

002f0f80 <_ZN14ScriptCommands12ScriptAssignD1Ev>:
  2f0f80:	b510      	push	{r4, lr}
  2f0f82:	4b07      	ldr	r3, [pc, #28]	(2f0fa0 <_ZN14ScriptCommands12ScriptAssignD1Ev+0x20>)
  2f0f84:	4a07      	ldr	r2, [pc, #28]	(2f0fa4 <_ZN14ScriptCommands12ScriptAssignD1Ev+0x24>)
  2f0f86:	1c04      	adds	r4, r0, #0
  2f0f88:	447b      	add	r3, pc
  2f0f8a:	589a      	ldr	r2, [r3, r2]
  2f0f8c:	1c13      	adds	r3, r2, #0
  2f0f8e:	3308      	adds	r3, #8
  2f0f90:	323c      	adds	r2, #60
  2f0f92:	6003      	str	r3, [r0, #0]
  2f0f94:	6082      	str	r2, [r0, #8]
  2f0f96:	3008      	adds	r0, #8
  2f0f98:	f7ff ffd0 	bl	2f0f3c <_ZN4Data12ScriptAssignD2Ev>
  2f0f9c:	1c20      	adds	r0, r4, #0
  2f0f9e:	bd10      	pop	{r4, pc}
  2f0fa0:	00382bfc 	.word	0x00382bfc
  2f0fa4:	00002cfc 	.word	0x00002cfc
