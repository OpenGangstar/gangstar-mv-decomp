/* _ZN14ScriptCommands29ActorUpdateVehicleInteractionD1Ev
 * ScriptCommands::ActorUpdateVehicleInteraction::~ActorUpdateVehicleInteraction()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59139
 * Address: 0x002edb39  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59139
 * Status: analysis listing
 */

002edb38 <_ZN14ScriptCommands29ActorUpdateVehicleInteractionD1Ev>:
  2edb38:	b510      	push	{r4, lr}
  2edb3a:	4b07      	ldr	r3, [pc, #28]	(2edb58 <_ZN14ScriptCommands29ActorUpdateVehicleInteractionD1Ev+0x20>)
  2edb3c:	4a07      	ldr	r2, [pc, #28]	(2edb5c <_ZN14ScriptCommands29ActorUpdateVehicleInteractionD1Ev+0x24>)
  2edb3e:	1c04      	adds	r4, r0, #0
  2edb40:	447b      	add	r3, pc
  2edb42:	589a      	ldr	r2, [r3, r2]
  2edb44:	1c13      	adds	r3, r2, #0
  2edb46:	3308      	adds	r3, #8
  2edb48:	323c      	adds	r2, #60
  2edb4a:	6003      	str	r3, [r0, #0]
  2edb4c:	6082      	str	r2, [r0, #8]
  2edb4e:	3008      	adds	r0, #8
  2edb50:	f7ff ffd0 	bl	2edaf4 <_ZN4Data29ActorUpdateVehicleInteractionD2Ev>
  2edb54:	1c20      	adds	r0, r4, #0
  2edb56:	bd10      	pop	{r4, pc}
  2edb58:	00386044 	.word	0x00386044
  2edb5c:	00003024 	.word	0x00003024
