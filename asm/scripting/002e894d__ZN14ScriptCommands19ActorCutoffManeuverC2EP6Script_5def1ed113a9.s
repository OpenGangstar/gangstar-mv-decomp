/* _ZN14ScriptCommands19ActorCutoffManeuverC2EP6Script
 * ScriptCommands::ActorCutoffManeuver::ActorCutoffManeuver(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49722
 * Address: 0x002e894d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49722
 * Status: analysis listing
 */

002e894c <_ZN14ScriptCommands19ActorCutoffManeuverC2EP6Script>:
  2e894c:	2200      	movs	r2, #0
  2e894e:	4b06      	ldr	r3, [pc, #24]	(2e8968 <_ZN14ScriptCommands19ActorCutoffManeuverC2EP6Script+0x1c>)
  2e8950:	6142      	str	r2, [r0, #20]
  2e8952:	4a06      	ldr	r2, [pc, #24]	(2e896c <_ZN14ScriptCommands19ActorCutoffManeuverC2EP6Script+0x20>)
  2e8954:	447b      	add	r3, pc
  2e8956:	6041      	str	r1, [r0, #4]
  2e8958:	589a      	ldr	r2, [r3, r2]
  2e895a:	1c13      	adds	r3, r2, #0
  2e895c:	3308      	adds	r3, #8
  2e895e:	323c      	adds	r2, #60
  2e8960:	6003      	str	r3, [r0, #0]
  2e8962:	6082      	str	r2, [r0, #8]
  2e8964:	4770      	bx	lr
  2e8966:	46c0      	nop			(mov r8, r8)
  2e8968:	0038b230 	.word	0x0038b230
  2e896c:	00002cf0 	.word	0x00002cf0
