/* _ZN14ScriptCommands8GameSaveC1EP6Script
 * ScriptCommands::GameSave::GameSave(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46682
 * Address: 0x002e9da1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46682
 * Status: analysis listing
 */

002e9da0 <_ZN14ScriptCommands8GameSaveC1EP6Script>:
  2e9da0:	2200      	movs	r2, #0
  2e9da2:	4b06      	ldr	r3, [pc, #24]	(2e9dbc <_ZN14ScriptCommands8GameSaveC1EP6Script+0x1c>)
  2e9da4:	60c2      	str	r2, [r0, #12]
  2e9da6:	4a06      	ldr	r2, [pc, #24]	(2e9dc0 <_ZN14ScriptCommands8GameSaveC1EP6Script+0x20>)
  2e9da8:	447b      	add	r3, pc
  2e9daa:	6041      	str	r1, [r0, #4]
  2e9dac:	589a      	ldr	r2, [r3, r2]
  2e9dae:	1c13      	adds	r3, r2, #0
  2e9db0:	3308      	adds	r3, #8
  2e9db2:	3234      	adds	r2, #52
  2e9db4:	6003      	str	r3, [r0, #0]
  2e9db6:	6082      	str	r2, [r0, #8]
  2e9db8:	4770      	bx	lr
  2e9dba:	46c0      	nop			(mov r8, r8)
  2e9dbc:	00389ddc 	.word	0x00389ddc
  2e9dc0:	00000924 	.word	0x00000924
