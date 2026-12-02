/* _ZN14ScriptCommands13ItemRemoveAllC1EP6Script
 * ScriptCommands::ItemRemoveAll::ItemRemoveAll(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66367
 * Address: 0x002e9e81  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66367
 * Status: analysis listing
 */

002e9e80 <_ZN14ScriptCommands13ItemRemoveAllC1EP6Script>:
  2e9e80:	2200      	movs	r2, #0
  2e9e82:	4b06      	ldr	r3, [pc, #24]	(2e9e9c <_ZN14ScriptCommands13ItemRemoveAllC1EP6Script+0x1c>)
  2e9e84:	60c2      	str	r2, [r0, #12]
  2e9e86:	4a06      	ldr	r2, [pc, #24]	(2e9ea0 <_ZN14ScriptCommands13ItemRemoveAllC1EP6Script+0x20>)
  2e9e88:	447b      	add	r3, pc
  2e9e8a:	6041      	str	r1, [r0, #4]
  2e9e8c:	589a      	ldr	r2, [r3, r2]
  2e9e8e:	1c13      	adds	r3, r2, #0
  2e9e90:	3308      	adds	r3, #8
  2e9e92:	3234      	adds	r2, #52
  2e9e94:	6003      	str	r3, [r0, #0]
  2e9e96:	6082      	str	r2, [r0, #8]
  2e9e98:	4770      	bx	lr
  2e9e9a:	46c0      	nop			(mov r8, r8)
  2e9e9c:	00389cfc 	.word	0x00389cfc
  2e9ea0:	00000ac0 	.word	0x00000ac0
