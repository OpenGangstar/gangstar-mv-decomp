/* _ZN13ScriptCommandIN4Data17VehicleStartChaseEED1Ev
 * ScriptCommand<Data::VehicleStartChase>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68218
 * Address: 0x002efafd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68218
 * Status: analysis listing
 */

002efafc <_ZN13ScriptCommandIN4Data17VehicleStartChaseEED1Ev>:
  2efafc:	b510      	push	{r4, lr}
  2efafe:	4b07      	ldr	r3, [pc, #28]	(2efb1c <_ZN13ScriptCommandIN4Data17VehicleStartChaseEED1Ev+0x20>)
  2efb00:	4a07      	ldr	r2, [pc, #28]	(2efb20 <_ZN13ScriptCommandIN4Data17VehicleStartChaseEED1Ev+0x24>)
  2efb02:	1c04      	adds	r4, r0, #0
  2efb04:	447b      	add	r3, pc
  2efb06:	589a      	ldr	r2, [r3, r2]
  2efb08:	1c13      	adds	r3, r2, #0
  2efb0a:	3308      	adds	r3, #8
  2efb0c:	323c      	adds	r2, #60
  2efb0e:	6003      	str	r3, [r0, #0]
  2efb10:	6082      	str	r2, [r0, #8]
  2efb12:	3008      	adds	r0, #8
  2efb14:	f7ff ffb2 	bl	2efa7c <_ZN4Data17VehicleStartChaseD2Ev>
  2efb18:	1c20      	adds	r0, r4, #0
  2efb1a:	bd10      	pop	{r4, pc}
  2efb1c:	00384080 	.word	0x00384080
  2efb20:	00002598 	.word	0x00002598
