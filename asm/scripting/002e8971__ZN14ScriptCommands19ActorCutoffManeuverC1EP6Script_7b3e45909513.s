/* _ZN14ScriptCommands19ActorCutoffManeuverC1EP6Script
 * ScriptCommands::ActorCutoffManeuver::ActorCutoffManeuver(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60421
 * Address: 0x002e8971  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60421
 * Status: analysis listing
 */

002e8970 <_ZN14ScriptCommands19ActorCutoffManeuverC1EP6Script>:
  2e8970:	2200      	movs	r2, #0
  2e8972:	4b06      	ldr	r3, [pc, #24]	(2e898c <_ZN14ScriptCommands19ActorCutoffManeuverC1EP6Script+0x1c>)
  2e8974:	6142      	str	r2, [r0, #20]
  2e8976:	4a06      	ldr	r2, [pc, #24]	(2e8990 <_ZN14ScriptCommands19ActorCutoffManeuverC1EP6Script+0x20>)
  2e8978:	447b      	add	r3, pc
  2e897a:	6041      	str	r1, [r0, #4]
  2e897c:	589a      	ldr	r2, [r3, r2]
  2e897e:	1c13      	adds	r3, r2, #0
  2e8980:	3308      	adds	r3, #8
  2e8982:	323c      	adds	r2, #60
  2e8984:	6003      	str	r3, [r0, #0]
  2e8986:	6082      	str	r2, [r0, #8]
  2e8988:	4770      	bx	lr
  2e898a:	46c0      	nop			(mov r8, r8)
  2e898c:	0038b20c 	.word	0x0038b20c
  2e8990:	00002cf0 	.word	0x00002cf0
