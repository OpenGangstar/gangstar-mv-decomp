/* _ZN13ScriptCommandIN4Data12ScriptAssignEED1Ev
 * ScriptCommand<Data::ScriptAssign>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61435
 * Address: 0x002f0fbd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61435
 * Status: analysis listing
 */

002f0fbc <_ZN13ScriptCommandIN4Data12ScriptAssignEED1Ev>:
  2f0fbc:	b510      	push	{r4, lr}
  2f0fbe:	4b07      	ldr	r3, [pc, #28]	(2f0fdc <_ZN13ScriptCommandIN4Data12ScriptAssignEED1Ev+0x20>)
  2f0fc0:	4a07      	ldr	r2, [pc, #28]	(2f0fe0 <_ZN13ScriptCommandIN4Data12ScriptAssignEED1Ev+0x24>)
  2f0fc2:	1c04      	adds	r4, r0, #0
  2f0fc4:	447b      	add	r3, pc
  2f0fc6:	589a      	ldr	r2, [r3, r2]
  2f0fc8:	1c13      	adds	r3, r2, #0
  2f0fca:	3308      	adds	r3, #8
  2f0fcc:	323c      	adds	r2, #60
  2f0fce:	6003      	str	r3, [r0, #0]
  2f0fd0:	6082      	str	r2, [r0, #8]
  2f0fd2:	3008      	adds	r0, #8
  2f0fd4:	f7ff ffb2 	bl	2f0f3c <_ZN4Data12ScriptAssignD2Ev>
  2f0fd8:	1c20      	adds	r0, r4, #0
  2f0fda:	bd10      	pop	{r4, pc}
  2f0fdc:	00382bc0 	.word	0x00382bc0
  2f0fe0:	00002cfc 	.word	0x00002cfc
