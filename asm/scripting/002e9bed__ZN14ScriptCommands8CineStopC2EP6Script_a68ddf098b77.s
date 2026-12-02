/* _ZN14ScriptCommands8CineStopC2EP6Script
 * ScriptCommands::CineStop::CineStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54322
 * Address: 0x002e9bed  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54322
 * Status: analysis listing
 */

002e9bec <_ZN14ScriptCommands8CineStopC2EP6Script>:
  2e9bec:	2200      	movs	r2, #0
  2e9bee:	4b06      	ldr	r3, [pc, #24]	(2e9c08 <_ZN14ScriptCommands8CineStopC2EP6Script+0x1c>)
  2e9bf0:	60c2      	str	r2, [r0, #12]
  2e9bf2:	4a06      	ldr	r2, [pc, #24]	(2e9c0c <_ZN14ScriptCommands8CineStopC2EP6Script+0x20>)
  2e9bf4:	447b      	add	r3, pc
  2e9bf6:	6041      	str	r1, [r0, #4]
  2e9bf8:	589a      	ldr	r2, [r3, r2]
  2e9bfa:	1c13      	adds	r3, r2, #0
  2e9bfc:	3308      	adds	r3, #8
  2e9bfe:	3234      	adds	r2, #52
  2e9c00:	6003      	str	r3, [r0, #0]
  2e9c02:	6082      	str	r2, [r0, #8]
  2e9c04:	4770      	bx	lr
  2e9c06:	46c0      	nop			(mov r8, r8)
  2e9c08:	00389f90 	.word	0x00389f90
  2e9c0c:	00002d80 	.word	0x00002d80
