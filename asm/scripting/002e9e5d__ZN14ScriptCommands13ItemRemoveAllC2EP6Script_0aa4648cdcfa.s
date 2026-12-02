/* _ZN14ScriptCommands13ItemRemoveAllC2EP6Script
 * ScriptCommands::ItemRemoveAll::ItemRemoveAll(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61403
 * Address: 0x002e9e5d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61403
 * Status: analysis listing
 */

002e9e5c <_ZN14ScriptCommands13ItemRemoveAllC2EP6Script>:
  2e9e5c:	2200      	movs	r2, #0
  2e9e5e:	4b06      	ldr	r3, [pc, #24]	(2e9e78 <_ZN14ScriptCommands13ItemRemoveAllC2EP6Script+0x1c>)
  2e9e60:	60c2      	str	r2, [r0, #12]
  2e9e62:	4a06      	ldr	r2, [pc, #24]	(2e9e7c <_ZN14ScriptCommands13ItemRemoveAllC2EP6Script+0x20>)
  2e9e64:	447b      	add	r3, pc
  2e9e66:	6041      	str	r1, [r0, #4]
  2e9e68:	589a      	ldr	r2, [r3, r2]
  2e9e6a:	1c13      	adds	r3, r2, #0
  2e9e6c:	3308      	adds	r3, #8
  2e9e6e:	3234      	adds	r2, #52
  2e9e70:	6003      	str	r3, [r0, #0]
  2e9e72:	6082      	str	r2, [r0, #8]
  2e9e74:	4770      	bx	lr
  2e9e76:	46c0      	nop			(mov r8, r8)
  2e9e78:	00389d20 	.word	0x00389d20
  2e9e7c:	00000ac0 	.word	0x00000ac0
