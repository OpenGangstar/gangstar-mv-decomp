/* _ZN14ScriptCommands29ActorUpdateVehicleInteractionC1EP6Script
 * ScriptCommands::ActorUpdateVehicleInteraction::ActorUpdateVehicleInteraction(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50911
 * Address: 0x002e8d19  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50911
 * Status: analysis listing
 */

002e8d18 <_ZN14ScriptCommands29ActorUpdateVehicleInteractionC1EP6Script>:
  2e8d18:	2200      	movs	r2, #0
  2e8d1a:	4b06      	ldr	r3, [pc, #24]	(2e8d34 <_ZN14ScriptCommands29ActorUpdateVehicleInteractionC1EP6Script+0x1c>)
  2e8d1c:	6182      	str	r2, [r0, #24]
  2e8d1e:	6202      	str	r2, [r0, #32]
  2e8d20:	4a05      	ldr	r2, [pc, #20]	(2e8d38 <_ZN14ScriptCommands29ActorUpdateVehicleInteractionC1EP6Script+0x20>)
  2e8d22:	447b      	add	r3, pc
  2e8d24:	6041      	str	r1, [r0, #4]
  2e8d26:	589a      	ldr	r2, [r3, r2]
  2e8d28:	1c13      	adds	r3, r2, #0
  2e8d2a:	3308      	adds	r3, #8
  2e8d2c:	323c      	adds	r2, #60
  2e8d2e:	6003      	str	r3, [r0, #0]
  2e8d30:	6082      	str	r2, [r0, #8]
  2e8d32:	4770      	bx	lr
  2e8d34:	0038ae62 	.word	0x0038ae62
  2e8d38:	000023ac 	.word	0x000023ac
