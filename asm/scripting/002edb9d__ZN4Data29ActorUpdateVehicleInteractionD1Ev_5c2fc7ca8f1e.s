/* _ZN4Data29ActorUpdateVehicleInteractionD1Ev
 * Data::ActorUpdateVehicleInteraction::~ActorUpdateVehicleInteraction()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72479
 * Address: 0x002edb9d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorUpdateVehicleInteraction
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72479
 * Status: analysis listing
 */

002edb9c <_ZN4Data29ActorUpdateVehicleInteractionD1Ev>:
  2edb9c:	b510      	push	{r4, lr}
  2edb9e:	4b09      	ldr	r3, [pc, #36]	(2edbc4 <_ZN4Data29ActorUpdateVehicleInteractionD1Ev+0x28>)
  2edba0:	4a09      	ldr	r2, [pc, #36]	(2edbc8 <_ZN4Data29ActorUpdateVehicleInteractionD1Ev+0x2c>)
  2edba2:	1c04      	adds	r4, r0, #0
  2edba4:	447b      	add	r3, pc
  2edba6:	589a      	ldr	r2, [r3, r2]
  2edba8:	3208      	adds	r2, #8
  2edbaa:	6002      	str	r2, [r0, #0]
  2edbac:	6900      	ldr	r0, [r0, #16]
  2edbae:	2800      	cmp	r0, #0
  2edbb0:	d001      	beq.n	2edbb6 <_ZN4Data29ActorUpdateVehicleInteractionD1Ev+0x1a>
  2edbb2:	f793 fc31 	bl	281418 <_ZdaPv>
  2edbb6:	69a0      	ldr	r0, [r4, #24]
  2edbb8:	2800      	cmp	r0, #0
  2edbba:	d001      	beq.n	2edbc0 <_ZN4Data29ActorUpdateVehicleInteractionD1Ev+0x24>
  2edbbc:	f793 fc2c 	bl	281418 <_ZdaPv>
  2edbc0:	1c20      	adds	r0, r4, #0
  2edbc2:	bd10      	pop	{r4, pc}
  2edbc4:	00385fe0 	.word	0x00385fe0
  2edbc8:	00001178 	.word	0x00001178
