/* _ZN13ScriptCommandIN4Data18VehicleChasePlayerEED1Ev
 * ScriptCommand<Data::VehicleChasePlayer>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52011
 * Address: 0x002efa25  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52011
 * Status: analysis listing
 */

002efa24 <_ZN13ScriptCommandIN4Data18VehicleChasePlayerEED1Ev>:
  2efa24:	b510      	push	{r4, lr}
  2efa26:	4b07      	ldr	r3, [pc, #28]	(2efa44 <_ZN13ScriptCommandIN4Data18VehicleChasePlayerEED1Ev+0x20>)
  2efa28:	4a07      	ldr	r2, [pc, #28]	(2efa48 <_ZN13ScriptCommandIN4Data18VehicleChasePlayerEED1Ev+0x24>)
  2efa2a:	1c04      	adds	r4, r0, #0
  2efa2c:	447b      	add	r3, pc
  2efa2e:	589a      	ldr	r2, [r3, r2]
  2efa30:	1c13      	adds	r3, r2, #0
  2efa32:	3308      	adds	r3, #8
  2efa34:	323c      	adds	r2, #60
  2efa36:	6003      	str	r3, [r0, #0]
  2efa38:	6082      	str	r2, [r0, #8]
  2efa3a:	3008      	adds	r0, #8
  2efa3c:	f7ff ffb2 	bl	2ef9a4 <_ZN4Data18VehicleChasePlayerD2Ev>
  2efa40:	1c20      	adds	r0, r4, #0
  2efa42:	bd10      	pop	{r4, pc}
  2efa44:	00384158 	.word	0x00384158
  2efa48:	000026bc 	.word	0x000026bc
