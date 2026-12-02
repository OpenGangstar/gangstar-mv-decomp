/* _ZN14ScriptCommands8GameSaveC2EP6Script
 * ScriptCommands::GameSave::GameSave(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54374
 * Address: 0x002e9d7d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54374
 * Status: analysis listing
 */

002e9d7c <_ZN14ScriptCommands8GameSaveC2EP6Script>:
  2e9d7c:	2200      	movs	r2, #0
  2e9d7e:	4b06      	ldr	r3, [pc, #24]	(2e9d98 <_ZN14ScriptCommands8GameSaveC2EP6Script+0x1c>)
  2e9d80:	60c2      	str	r2, [r0, #12]
  2e9d82:	4a06      	ldr	r2, [pc, #24]	(2e9d9c <_ZN14ScriptCommands8GameSaveC2EP6Script+0x20>)
  2e9d84:	447b      	add	r3, pc
  2e9d86:	6041      	str	r1, [r0, #4]
  2e9d88:	589a      	ldr	r2, [r3, r2]
  2e9d8a:	1c13      	adds	r3, r2, #0
  2e9d8c:	3308      	adds	r3, #8
  2e9d8e:	3234      	adds	r2, #52
  2e9d90:	6003      	str	r3, [r0, #0]
  2e9d92:	6082      	str	r2, [r0, #8]
  2e9d94:	4770      	bx	lr
  2e9d96:	46c0      	nop			(mov r8, r8)
  2e9d98:	00389e00 	.word	0x00389e00
  2e9d9c:	00000924 	.word	0x00000924
