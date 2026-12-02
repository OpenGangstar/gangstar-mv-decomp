/* _ZN14ScriptCommands29ActorUpdateVehicleInteractionC2EP6Script
 * ScriptCommands::ActorUpdateVehicleInteraction::ActorUpdateVehicleInteraction(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56534
 * Address: 0x002e8cf5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56534
 * Status: analysis listing
 */

002e8cf4 <_ZN14ScriptCommands29ActorUpdateVehicleInteractionC2EP6Script>:
  2e8cf4:	2200      	movs	r2, #0
  2e8cf6:	4b06      	ldr	r3, [pc, #24]	(2e8d10 <_ZN14ScriptCommands29ActorUpdateVehicleInteractionC2EP6Script+0x1c>)
  2e8cf8:	6182      	str	r2, [r0, #24]
  2e8cfa:	6202      	str	r2, [r0, #32]
  2e8cfc:	4a05      	ldr	r2, [pc, #20]	(2e8d14 <_ZN14ScriptCommands29ActorUpdateVehicleInteractionC2EP6Script+0x20>)
  2e8cfe:	447b      	add	r3, pc
  2e8d00:	6041      	str	r1, [r0, #4]
  2e8d02:	589a      	ldr	r2, [r3, r2]
  2e8d04:	1c13      	adds	r3, r2, #0
  2e8d06:	3308      	adds	r3, #8
  2e8d08:	323c      	adds	r2, #60
  2e8d0a:	6003      	str	r3, [r0, #0]
  2e8d0c:	6082      	str	r2, [r0, #8]
  2e8d0e:	4770      	bx	lr
  2e8d10:	0038ae86 	.word	0x0038ae86
  2e8d14:	000023ac 	.word	0x000023ac
