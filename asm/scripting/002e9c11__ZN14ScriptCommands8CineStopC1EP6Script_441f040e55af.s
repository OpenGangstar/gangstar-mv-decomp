/* _ZN14ScriptCommands8CineStopC1EP6Script
 * ScriptCommands::CineStop::CineStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58169
 * Address: 0x002e9c11  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58169
 * Status: analysis listing
 */

002e9c10 <_ZN14ScriptCommands8CineStopC1EP6Script>:
  2e9c10:	2200      	movs	r2, #0
  2e9c12:	4b06      	ldr	r3, [pc, #24]	(2e9c2c <_ZN14ScriptCommands8CineStopC1EP6Script+0x1c>)
  2e9c14:	60c2      	str	r2, [r0, #12]
  2e9c16:	4a06      	ldr	r2, [pc, #24]	(2e9c30 <_ZN14ScriptCommands8CineStopC1EP6Script+0x20>)
  2e9c18:	447b      	add	r3, pc
  2e9c1a:	6041      	str	r1, [r0, #4]
  2e9c1c:	589a      	ldr	r2, [r3, r2]
  2e9c1e:	1c13      	adds	r3, r2, #0
  2e9c20:	3308      	adds	r3, #8
  2e9c22:	3234      	adds	r2, #52
  2e9c24:	6003      	str	r3, [r0, #0]
  2e9c26:	6082      	str	r2, [r0, #8]
  2e9c28:	4770      	bx	lr
  2e9c2a:	46c0      	nop			(mov r8, r8)
  2e9c2c:	00389f6c 	.word	0x00389f6c
  2e9c30:	00002d80 	.word	0x00002d80
