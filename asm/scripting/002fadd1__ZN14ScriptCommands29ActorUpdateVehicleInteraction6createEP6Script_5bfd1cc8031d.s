/* _ZN14ScriptCommands29ActorUpdateVehicleInteraction6createEP6Script
 * ScriptCommands::ActorUpdateVehicleInteraction::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67504
 * Address: 0x002fadd1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67504
 * Status: analysis listing
 */

002fadd0 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction6createEP6Script>:
  2fadd0:	b570      	push	{r4, r5, r6, lr}
  2fadd2:	4b08      	ldr	r3, [pc, #32]	(2fadf4 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction6createEP6Script+0x24>)
  2fadd4:	4908      	ldr	r1, [pc, #32]	(2fadf8 <_ZN14ScriptCommands29ActorUpdateVehicleInteraction6createEP6Script+0x28>)
  2fadd6:	1c05      	adds	r5, r0, #0
  2fadd8:	447b      	add	r3, pc
  2fadda:	1859      	adds	r1, r3, r1
  2faddc:	4a07      	ldr	r2, [pc, #28]	(2fadfc <_ZN14ScriptCommands29ActorUpdateVehicleInteraction6createEP6Script+0x2c>)
  2fadde:	2024      	movs	r0, #36
  2fade0:	2301      	movs	r3, #1
  2fade2:	f786 fb9d 	bl	281520 <_Z11CustomAllocjPKcii>
  2fade6:	1c29      	adds	r1, r5, #0
  2fade8:	1c04      	adds	r4, r0, #0
  2fadea:	f7ed ff95 	bl	2e8d18 <_ZN14ScriptCommands29ActorUpdateVehicleInteractionC1EP6Script>
  2fadee:	1c20      	adds	r0, r4, #0
  2fadf0:	bd70      	pop	{r4, r5, r6, pc}
  2fadf2:	46c0      	nop			(mov r8, r8)
  2fadf4:	00378dac 	.word	0x00378dac
  2fadf8:	fff48c28 	.word	0xfff48c28
  2fadfc:	0000056b 	.word	0x0000056b
