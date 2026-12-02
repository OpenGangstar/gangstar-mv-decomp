/* _ZN14ScriptCommands13FactionStatusC2EP6Script
 * ScriptCommands::FactionStatus::FactionStatus(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68946
 * Address: 0x002e9ea5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68946
 * Status: analysis listing
 */

002e9ea4 <_ZN14ScriptCommands13FactionStatusC2EP6Script>:
  2e9ea4:	2200      	movs	r2, #0
  2e9ea6:	4b07      	ldr	r3, [pc, #28]	(2e9ec4 <_ZN14ScriptCommands13FactionStatusC2EP6Script+0x20>)
  2e9ea8:	60c2      	str	r2, [r0, #12]
  2e9eaa:	7402      	strb	r2, [r0, #16]
  2e9eac:	6142      	str	r2, [r0, #20]
  2e9eae:	4a06      	ldr	r2, [pc, #24]	(2e9ec8 <_ZN14ScriptCommands13FactionStatusC2EP6Script+0x24>)
  2e9eb0:	447b      	add	r3, pc
  2e9eb2:	6041      	str	r1, [r0, #4]
  2e9eb4:	589a      	ldr	r2, [r3, r2]
  2e9eb6:	1c13      	adds	r3, r2, #0
  2e9eb8:	3308      	adds	r3, #8
  2e9eba:	3234      	adds	r2, #52
  2e9ebc:	6003      	str	r3, [r0, #0]
  2e9ebe:	6082      	str	r2, [r0, #8]
  2e9ec0:	4770      	bx	lr
  2e9ec2:	46c0      	nop			(mov r8, r8)
  2e9ec4:	00389cd4 	.word	0x00389cd4
  2e9ec8:	000008f0 	.word	0x000008f0
