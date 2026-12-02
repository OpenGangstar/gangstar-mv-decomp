/* _ZN13ScriptCommandIN4Data29ActorUpdateVehicleInteractionEED1Ev
 * ScriptCommand<Data::ActorUpdateVehicleInteraction>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67346
 * Address: 0x002edb75  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67346
 * Status: analysis listing
 */

002edb74 <_ZN13ScriptCommandIN4Data29ActorUpdateVehicleInteractionEED1Ev>:
  2edb74:	b510      	push	{r4, lr}
  2edb76:	4b07      	ldr	r3, [pc, #28]	(2edb94 <_ZN13ScriptCommandIN4Data29ActorUpdateVehicleInteractionEED1Ev+0x20>)
  2edb78:	4a07      	ldr	r2, [pc, #28]	(2edb98 <_ZN13ScriptCommandIN4Data29ActorUpdateVehicleInteractionEED1Ev+0x24>)
  2edb7a:	1c04      	adds	r4, r0, #0
  2edb7c:	447b      	add	r3, pc
  2edb7e:	589a      	ldr	r2, [r3, r2]
  2edb80:	1c13      	adds	r3, r2, #0
  2edb82:	3308      	adds	r3, #8
  2edb84:	323c      	adds	r2, #60
  2edb86:	6003      	str	r3, [r0, #0]
  2edb88:	6082      	str	r2, [r0, #8]
  2edb8a:	3008      	adds	r0, #8
  2edb8c:	f7ff ffb2 	bl	2edaf4 <_ZN4Data29ActorUpdateVehicleInteractionD2Ev>
  2edb90:	1c20      	adds	r0, r4, #0
  2edb92:	bd10      	pop	{r4, pc}
  2edb94:	00386008 	.word	0x00386008
  2edb98:	00003024 	.word	0x00003024
