/* _ZN13ScriptCommandIN4Data15VehicleSetSpeedEED0Ev
 * ScriptCommand<Data::VehicleSetSpeed>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59238
 * Address: 0x002f7bbd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59238
 * Status: analysis listing
 */

002f7bbc <_ZN13ScriptCommandIN4Data15VehicleSetSpeedEED0Ev>:
  2f7bbc:	b510      	push	{r4, lr}
  2f7bbe:	4b0a      	ldr	r3, [pc, #40]	(2f7be8 <_ZN13ScriptCommandIN4Data15VehicleSetSpeedEED0Ev+0x2c>)
  2f7bc0:	4a0a      	ldr	r2, [pc, #40]	(2f7bec <_ZN13ScriptCommandIN4Data15VehicleSetSpeedEED0Ev+0x30>)
  2f7bc2:	1c04      	adds	r4, r0, #0
  2f7bc4:	447b      	add	r3, pc
  2f7bc6:	589a      	ldr	r2, [r3, r2]
  2f7bc8:	3208      	adds	r2, #8
  2f7bca:	6002      	str	r2, [r0, #0]
  2f7bcc:	4a08      	ldr	r2, [pc, #32]	(2f7bf0 <_ZN13ScriptCommandIN4Data15VehicleSetSpeedEED0Ev+0x34>)
  2f7bce:	589a      	ldr	r2, [r3, r2]
  2f7bd0:	3208      	adds	r2, #8
  2f7bd2:	6082      	str	r2, [r0, #8]
  2f7bd4:	6980      	ldr	r0, [r0, #24]
  2f7bd6:	2800      	cmp	r0, #0
  2f7bd8:	d001      	beq.n	2f7bde <_ZN13ScriptCommandIN4Data15VehicleSetSpeedEED0Ev+0x22>
  2f7bda:	f789 fc1d 	bl	281418 <_ZdaPv>
  2f7bde:	1c20      	adds	r0, r4, #0
  2f7be0:	f789 fc20 	bl	281424 <_ZdlPv>
  2f7be4:	1c20      	adds	r0, r4, #0
  2f7be6:	bd10      	pop	{r4, pc}
  2f7be8:	0037bfc0 	.word	0x0037bfc0
  2f7bec:	00003300 	.word	0x00003300
  2f7bf0:	00001904 	.word	0x00001904
