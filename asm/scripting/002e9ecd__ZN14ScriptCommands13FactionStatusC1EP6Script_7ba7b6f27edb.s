/* _ZN14ScriptCommands13FactionStatusC1EP6Script
 * ScriptCommands::FactionStatus::FactionStatus(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56987
 * Address: 0x002e9ecd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56987
 * Status: analysis listing
 */

002e9ecc <_ZN14ScriptCommands13FactionStatusC1EP6Script>:
  2e9ecc:	2200      	movs	r2, #0
  2e9ece:	4b07      	ldr	r3, [pc, #28]	(2e9eec <_ZN14ScriptCommands13FactionStatusC1EP6Script+0x20>)
  2e9ed0:	60c2      	str	r2, [r0, #12]
  2e9ed2:	7402      	strb	r2, [r0, #16]
  2e9ed4:	6142      	str	r2, [r0, #20]
  2e9ed6:	4a06      	ldr	r2, [pc, #24]	(2e9ef0 <_ZN14ScriptCommands13FactionStatusC1EP6Script+0x24>)
  2e9ed8:	447b      	add	r3, pc
  2e9eda:	6041      	str	r1, [r0, #4]
  2e9edc:	589a      	ldr	r2, [r3, r2]
  2e9ede:	1c13      	adds	r3, r2, #0
  2e9ee0:	3308      	adds	r3, #8
  2e9ee2:	3234      	adds	r2, #52
  2e9ee4:	6003      	str	r3, [r0, #0]
  2e9ee6:	6082      	str	r2, [r0, #8]
  2e9ee8:	4770      	bx	lr
  2e9eea:	46c0      	nop			(mov r8, r8)
  2e9eec:	00389cac 	.word	0x00389cac
  2e9ef0:	000008f0 	.word	0x000008f0
