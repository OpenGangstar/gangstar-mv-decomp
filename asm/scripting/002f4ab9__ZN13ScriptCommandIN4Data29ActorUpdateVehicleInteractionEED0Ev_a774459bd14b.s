/* _ZN13ScriptCommandIN4Data29ActorUpdateVehicleInteractionEED0Ev
 * ScriptCommand<Data::ActorUpdateVehicleInteraction>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71961
 * Address: 0x002f4ab9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71961
 * Status: analysis listing
 */

002f4ab8 <_ZN13ScriptCommandIN4Data29ActorUpdateVehicleInteractionEED0Ev>:
  2f4ab8:	b510      	push	{r4, lr}
  2f4aba:	4b09      	ldr	r3, [pc, #36]	(2f4ae0 <_ZN13ScriptCommandIN4Data29ActorUpdateVehicleInteractionEED0Ev+0x28>)
  2f4abc:	4a09      	ldr	r2, [pc, #36]	(2f4ae4 <_ZN13ScriptCommandIN4Data29ActorUpdateVehicleInteractionEED0Ev+0x2c>)
  2f4abe:	1c04      	adds	r4, r0, #0
  2f4ac0:	447b      	add	r3, pc
  2f4ac2:	589a      	ldr	r2, [r3, r2]
  2f4ac4:	1c13      	adds	r3, r2, #0
  2f4ac6:	3308      	adds	r3, #8
  2f4ac8:	323c      	adds	r2, #60
  2f4aca:	6003      	str	r3, [r0, #0]
  2f4acc:	6082      	str	r2, [r0, #8]
  2f4ace:	3008      	adds	r0, #8
  2f4ad0:	f7f9 f810 	bl	2edaf4 <_ZN4Data29ActorUpdateVehicleInteractionD2Ev>
  2f4ad4:	1c20      	adds	r0, r4, #0
  2f4ad6:	f78c fca5 	bl	281424 <_ZdlPv>
  2f4ada:	1c20      	adds	r0, r4, #0
  2f4adc:	bd10      	pop	{r4, pc}
  2f4ade:	46c0      	nop			(mov r8, r8)
  2f4ae0:	0037f0c4 	.word	0x0037f0c4
  2f4ae4:	00003024 	.word	0x00003024
