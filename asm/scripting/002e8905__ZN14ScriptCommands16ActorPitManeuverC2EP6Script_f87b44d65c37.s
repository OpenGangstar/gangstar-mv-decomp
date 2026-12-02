/* _ZN14ScriptCommands16ActorPitManeuverC2EP6Script
 * ScriptCommands::ActorPitManeuver::ActorPitManeuver(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54443
 * Address: 0x002e8905  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54443
 * Status: analysis listing
 */

002e8904 <_ZN14ScriptCommands16ActorPitManeuverC2EP6Script>:
  2e8904:	2200      	movs	r2, #0
  2e8906:	4b06      	ldr	r3, [pc, #24]	(2e8920 <_ZN14ScriptCommands16ActorPitManeuverC2EP6Script+0x1c>)
  2e8908:	6142      	str	r2, [r0, #20]
  2e890a:	4a06      	ldr	r2, [pc, #24]	(2e8924 <_ZN14ScriptCommands16ActorPitManeuverC2EP6Script+0x20>)
  2e890c:	447b      	add	r3, pc
  2e890e:	6041      	str	r1, [r0, #4]
  2e8910:	589a      	ldr	r2, [r3, r2]
  2e8912:	1c13      	adds	r3, r2, #0
  2e8914:	3308      	adds	r3, #8
  2e8916:	323c      	adds	r2, #60
  2e8918:	6003      	str	r3, [r0, #0]
  2e891a:	6082      	str	r2, [r0, #8]
  2e891c:	4770      	bx	lr
  2e891e:	46c0      	nop			(mov r8, r8)
  2e8920:	0038b278 	.word	0x0038b278
  2e8924:	00002d14 	.word	0x00002d14
