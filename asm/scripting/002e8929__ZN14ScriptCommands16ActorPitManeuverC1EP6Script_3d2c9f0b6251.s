/* _ZN14ScriptCommands16ActorPitManeuverC1EP6Script
 * ScriptCommands::ActorPitManeuver::ActorPitManeuver(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47258
 * Address: 0x002e8929  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47258
 * Status: analysis listing
 */

002e8928 <_ZN14ScriptCommands16ActorPitManeuverC1EP6Script>:
  2e8928:	2200      	movs	r2, #0
  2e892a:	4b06      	ldr	r3, [pc, #24]	(2e8944 <_ZN14ScriptCommands16ActorPitManeuverC1EP6Script+0x1c>)
  2e892c:	6142      	str	r2, [r0, #20]
  2e892e:	4a06      	ldr	r2, [pc, #24]	(2e8948 <_ZN14ScriptCommands16ActorPitManeuverC1EP6Script+0x20>)
  2e8930:	447b      	add	r3, pc
  2e8932:	6041      	str	r1, [r0, #4]
  2e8934:	589a      	ldr	r2, [r3, r2]
  2e8936:	1c13      	adds	r3, r2, #0
  2e8938:	3308      	adds	r3, #8
  2e893a:	323c      	adds	r2, #60
  2e893c:	6003      	str	r3, [r0, #0]
  2e893e:	6082      	str	r2, [r0, #8]
  2e8940:	4770      	bx	lr
  2e8942:	46c0      	nop			(mov r8, r8)
  2e8944:	0038b254 	.word	0x0038b254
  2e8948:	00002d14 	.word	0x00002d14
