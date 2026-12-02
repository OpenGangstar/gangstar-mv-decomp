/* _ZN13ScriptCommandIN4Data17VehicleStartChaseEED0Ev
 * ScriptCommand<Data::VehicleStartChase>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47047
 * Address: 0x002f4bc9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47047
 * Status: analysis listing
 */

002f4bc8 <_ZN13ScriptCommandIN4Data17VehicleStartChaseEED0Ev>:
  2f4bc8:	b510      	push	{r4, lr}
  2f4bca:	4b09      	ldr	r3, [pc, #36]	(2f4bf0 <_ZN13ScriptCommandIN4Data17VehicleStartChaseEED0Ev+0x28>)
  2f4bcc:	4a09      	ldr	r2, [pc, #36]	(2f4bf4 <_ZN13ScriptCommandIN4Data17VehicleStartChaseEED0Ev+0x2c>)
  2f4bce:	1c04      	adds	r4, r0, #0
  2f4bd0:	447b      	add	r3, pc
  2f4bd2:	589a      	ldr	r2, [r3, r2]
  2f4bd4:	1c13      	adds	r3, r2, #0
  2f4bd6:	3308      	adds	r3, #8
  2f4bd8:	323c      	adds	r2, #60
  2f4bda:	6003      	str	r3, [r0, #0]
  2f4bdc:	6082      	str	r2, [r0, #8]
  2f4bde:	3008      	adds	r0, #8
  2f4be0:	f7fa ff4c 	bl	2efa7c <_ZN4Data17VehicleStartChaseD2Ev>
  2f4be4:	1c20      	adds	r0, r4, #0
  2f4be6:	f78c fc1d 	bl	281424 <_ZdlPv>
  2f4bea:	1c20      	adds	r0, r4, #0
  2f4bec:	bd10      	pop	{r4, pc}
  2f4bee:	46c0      	nop			(mov r8, r8)
  2f4bf0:	0037efb4 	.word	0x0037efb4
  2f4bf4:	00002598 	.word	0x00002598
