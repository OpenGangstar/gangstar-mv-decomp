/* _ZN14ScriptCommands17VehicleStartChaseD1Ev
 * ScriptCommands::VehicleStartChase::~VehicleStartChase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53082
 * Address: 0x002efac1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53082
 * Status: analysis listing
 */

002efac0 <_ZN14ScriptCommands17VehicleStartChaseD1Ev>:
  2efac0:	b510      	push	{r4, lr}
  2efac2:	4b07      	ldr	r3, [pc, #28]	(2efae0 <_ZN14ScriptCommands17VehicleStartChaseD1Ev+0x20>)
  2efac4:	4a07      	ldr	r2, [pc, #28]	(2efae4 <_ZN14ScriptCommands17VehicleStartChaseD1Ev+0x24>)
  2efac6:	1c04      	adds	r4, r0, #0
  2efac8:	447b      	add	r3, pc
  2efaca:	589a      	ldr	r2, [r3, r2]
  2efacc:	1c13      	adds	r3, r2, #0
  2eface:	3308      	adds	r3, #8
  2efad0:	323c      	adds	r2, #60
  2efad2:	6003      	str	r3, [r0, #0]
  2efad4:	6082      	str	r2, [r0, #8]
  2efad6:	3008      	adds	r0, #8
  2efad8:	f7ff ffd0 	bl	2efa7c <_ZN4Data17VehicleStartChaseD2Ev>
  2efadc:	1c20      	adds	r0, r4, #0
  2efade:	bd10      	pop	{r4, pc}
  2efae0:	003840bc 	.word	0x003840bc
  2efae4:	00002598 	.word	0x00002598
