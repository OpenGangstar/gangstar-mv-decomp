/* _ZN4Data29ActorUpdateVehicleInteractionD2Ev
 * Data::ActorUpdateVehicleInteraction::~ActorUpdateVehicleInteraction()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66155
 * Address: 0x002edaf5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorUpdateVehicleInteraction
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66155
 * Status: analysis listing
 */

002edaf4 <_ZN4Data29ActorUpdateVehicleInteractionD2Ev>:
  2edaf4:	b510      	push	{r4, lr}
  2edaf6:	4b09      	ldr	r3, [pc, #36]	(2edb1c <_ZN4Data29ActorUpdateVehicleInteractionD2Ev+0x28>)
  2edaf8:	4a09      	ldr	r2, [pc, #36]	(2edb20 <_ZN4Data29ActorUpdateVehicleInteractionD2Ev+0x2c>)
  2edafa:	1c04      	adds	r4, r0, #0
  2edafc:	447b      	add	r3, pc
  2edafe:	589a      	ldr	r2, [r3, r2]
  2edb00:	3208      	adds	r2, #8
  2edb02:	6002      	str	r2, [r0, #0]
  2edb04:	6900      	ldr	r0, [r0, #16]
  2edb06:	2800      	cmp	r0, #0
  2edb08:	d001      	beq.n	2edb0e <_ZN4Data29ActorUpdateVehicleInteractionD2Ev+0x1a>
  2edb0a:	f793 fc85 	bl	281418 <_ZdaPv>
  2edb0e:	69a0      	ldr	r0, [r4, #24]
  2edb10:	2800      	cmp	r0, #0
  2edb12:	d001      	beq.n	2edb18 <_ZN4Data29ActorUpdateVehicleInteractionD2Ev+0x24>
  2edb14:	f793 fc80 	bl	281418 <_ZdaPv>
  2edb18:	1c20      	adds	r0, r4, #0
  2edb1a:	bd10      	pop	{r4, pc}
  2edb1c:	00386088 	.word	0x00386088
  2edb20:	00001178 	.word	0x00001178
