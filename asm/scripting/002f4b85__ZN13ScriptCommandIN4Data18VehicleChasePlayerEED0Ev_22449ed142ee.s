/* _ZN13ScriptCommandIN4Data18VehicleChasePlayerEED0Ev
 * ScriptCommand<Data::VehicleChasePlayer>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47855
 * Address: 0x002f4b85  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47855
 * Status: analysis listing
 */

002f4b84 <_ZN13ScriptCommandIN4Data18VehicleChasePlayerEED0Ev>:
  2f4b84:	b510      	push	{r4, lr}
  2f4b86:	4b09      	ldr	r3, [pc, #36]	(2f4bac <_ZN13ScriptCommandIN4Data18VehicleChasePlayerEED0Ev+0x28>)
  2f4b88:	4a09      	ldr	r2, [pc, #36]	(2f4bb0 <_ZN13ScriptCommandIN4Data18VehicleChasePlayerEED0Ev+0x2c>)
  2f4b8a:	1c04      	adds	r4, r0, #0
  2f4b8c:	447b      	add	r3, pc
  2f4b8e:	589a      	ldr	r2, [r3, r2]
  2f4b90:	1c13      	adds	r3, r2, #0
  2f4b92:	3308      	adds	r3, #8
  2f4b94:	323c      	adds	r2, #60
  2f4b96:	6003      	str	r3, [r0, #0]
  2f4b98:	6082      	str	r2, [r0, #8]
  2f4b9a:	3008      	adds	r0, #8
  2f4b9c:	f7fa ff02 	bl	2ef9a4 <_ZN4Data18VehicleChasePlayerD2Ev>
  2f4ba0:	1c20      	adds	r0, r4, #0
  2f4ba2:	f78c fc3f 	bl	281424 <_ZdlPv>
  2f4ba6:	1c20      	adds	r0, r4, #0
  2f4ba8:	bd10      	pop	{r4, pc}
  2f4baa:	46c0      	nop			(mov r8, r8)
  2f4bac:	0037eff8 	.word	0x0037eff8
  2f4bb0:	000026bc 	.word	0x000026bc
