/* _ZN14ScriptCommands29ActorUpdateVehicleInteractionD0Ev
 * ScriptCommands::ActorUpdateVehicleInteraction::~ActorUpdateVehicleInteraction()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55564
 * Address: 0x002f51e5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55564
 * Status: analysis listing
 */

002f51e4 <_ZN14ScriptCommands29ActorUpdateVehicleInteractionD0Ev>:
  2f51e4:	b510      	push	{r4, lr}
  2f51e6:	4b09      	ldr	r3, [pc, #36]	(2f520c <_ZN14ScriptCommands29ActorUpdateVehicleInteractionD0Ev+0x28>)
  2f51e8:	4a09      	ldr	r2, [pc, #36]	(2f5210 <_ZN14ScriptCommands29ActorUpdateVehicleInteractionD0Ev+0x2c>)
  2f51ea:	1c04      	adds	r4, r0, #0
  2f51ec:	447b      	add	r3, pc
  2f51ee:	589a      	ldr	r2, [r3, r2]
  2f51f0:	1c13      	adds	r3, r2, #0
  2f51f2:	3308      	adds	r3, #8
  2f51f4:	323c      	adds	r2, #60
  2f51f6:	6003      	str	r3, [r0, #0]
  2f51f8:	6082      	str	r2, [r0, #8]
  2f51fa:	3008      	adds	r0, #8
  2f51fc:	f7f8 fc7a 	bl	2edaf4 <_ZN4Data29ActorUpdateVehicleInteractionD2Ev>
  2f5200:	1c20      	adds	r0, r4, #0
  2f5202:	f78c f90f 	bl	281424 <_ZdlPv>
  2f5206:	1c20      	adds	r0, r4, #0
  2f5208:	bd10      	pop	{r4, pc}
  2f520a:	46c0      	nop			(mov r8, r8)
  2f520c:	0037e998 	.word	0x0037e998
  2f5210:	00003024 	.word	0x00003024
