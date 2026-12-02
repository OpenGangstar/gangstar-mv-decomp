/* _ZN14ScriptCommands17ActorBumpManeuverC1EP6Script
 * ScriptCommands::ActorBumpManeuver::ActorBumpManeuver(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58152
 * Address: 0x002e89b9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58152
 * Status: analysis listing
 */

002e89b8 <_ZN14ScriptCommands17ActorBumpManeuverC1EP6Script>:
  2e89b8:	2200      	movs	r2, #0
  2e89ba:	4b06      	ldr	r3, [pc, #24]	(2e89d4 <_ZN14ScriptCommands17ActorBumpManeuverC1EP6Script+0x1c>)
  2e89bc:	6142      	str	r2, [r0, #20]
  2e89be:	4a06      	ldr	r2, [pc, #24]	(2e89d8 <_ZN14ScriptCommands17ActorBumpManeuverC1EP6Script+0x20>)
  2e89c0:	447b      	add	r3, pc
  2e89c2:	6041      	str	r1, [r0, #4]
  2e89c4:	589a      	ldr	r2, [r3, r2]
  2e89c6:	1c13      	adds	r3, r2, #0
  2e89c8:	3308      	adds	r3, #8
  2e89ca:	323c      	adds	r2, #60
  2e89cc:	6003      	str	r3, [r0, #0]
  2e89ce:	6082      	str	r2, [r0, #8]
  2e89d0:	4770      	bx	lr
  2e89d2:	46c0      	nop			(mov r8, r8)
  2e89d4:	0038b1c4 	.word	0x0038b1c4
  2e89d8:	000033ec 	.word	0x000033ec
