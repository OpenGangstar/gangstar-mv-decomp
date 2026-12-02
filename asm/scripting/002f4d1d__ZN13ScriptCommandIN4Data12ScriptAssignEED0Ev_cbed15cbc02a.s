/* _ZN13ScriptCommandIN4Data12ScriptAssignEED0Ev
 * ScriptCommand<Data::ScriptAssign>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60614
 * Address: 0x002f4d1d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60614
 * Status: analysis listing
 */

002f4d1c <_ZN13ScriptCommandIN4Data12ScriptAssignEED0Ev>:
  2f4d1c:	b510      	push	{r4, lr}
  2f4d1e:	4b09      	ldr	r3, [pc, #36]	(2f4d44 <_ZN13ScriptCommandIN4Data12ScriptAssignEED0Ev+0x28>)
  2f4d20:	4a09      	ldr	r2, [pc, #36]	(2f4d48 <_ZN13ScriptCommandIN4Data12ScriptAssignEED0Ev+0x2c>)
  2f4d22:	1c04      	adds	r4, r0, #0
  2f4d24:	447b      	add	r3, pc
  2f4d26:	589a      	ldr	r2, [r3, r2]
  2f4d28:	1c13      	adds	r3, r2, #0
  2f4d2a:	3308      	adds	r3, #8
  2f4d2c:	323c      	adds	r2, #60
  2f4d2e:	6003      	str	r3, [r0, #0]
  2f4d30:	6082      	str	r2, [r0, #8]
  2f4d32:	3008      	adds	r0, #8
  2f4d34:	f7fc f902 	bl	2f0f3c <_ZN4Data12ScriptAssignD2Ev>
  2f4d38:	1c20      	adds	r0, r4, #0
  2f4d3a:	f78c fb73 	bl	281424 <_ZdlPv>
  2f4d3e:	1c20      	adds	r0, r4, #0
  2f4d40:	bd10      	pop	{r4, pc}
  2f4d42:	46c0      	nop			(mov r8, r8)
  2f4d44:	0037ee60 	.word	0x0037ee60
  2f4d48:	00002cfc 	.word	0x00002cfc
