/* _ZN14ScriptCommands17ActorBumpManeuverC2EP6Script
 * ScriptCommands::ActorBumpManeuver::ActorBumpManeuver(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71317
 * Address: 0x002e8995  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71317
 * Status: analysis listing
 */

002e8994 <_ZN14ScriptCommands17ActorBumpManeuverC2EP6Script>:
  2e8994:	2200      	movs	r2, #0
  2e8996:	4b06      	ldr	r3, [pc, #24]	(2e89b0 <_ZN14ScriptCommands17ActorBumpManeuverC2EP6Script+0x1c>)
  2e8998:	6142      	str	r2, [r0, #20]
  2e899a:	4a06      	ldr	r2, [pc, #24]	(2e89b4 <_ZN14ScriptCommands17ActorBumpManeuverC2EP6Script+0x20>)
  2e899c:	447b      	add	r3, pc
  2e899e:	6041      	str	r1, [r0, #4]
  2e89a0:	589a      	ldr	r2, [r3, r2]
  2e89a2:	1c13      	adds	r3, r2, #0
  2e89a4:	3308      	adds	r3, #8
  2e89a6:	323c      	adds	r2, #60
  2e89a8:	6003      	str	r3, [r0, #0]
  2e89aa:	6082      	str	r2, [r0, #8]
  2e89ac:	4770      	bx	lr
  2e89ae:	46c0      	nop			(mov r8, r8)
  2e89b0:	0038b1e8 	.word	0x0038b1e8
  2e89b4:	000033ec 	.word	0x000033ec
