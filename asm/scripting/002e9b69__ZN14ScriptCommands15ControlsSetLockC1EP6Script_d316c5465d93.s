/* _ZN14ScriptCommands15ControlsSetLockC1EP6Script
 * ScriptCommands::ControlsSetLock::ControlsSetLock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50431
 * Address: 0x002e9b69  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50431
 * Status: analysis listing
 */

002e9b68 <_ZN14ScriptCommands15ControlsSetLockC1EP6Script>:
  2e9b68:	2200      	movs	r2, #0
  2e9b6a:	4b06      	ldr	r3, [pc, #24]	(2e9b84 <_ZN14ScriptCommands15ControlsSetLockC1EP6Script+0x1c>)
  2e9b6c:	60c2      	str	r2, [r0, #12]
  2e9b6e:	7402      	strb	r2, [r0, #16]
  2e9b70:	4a05      	ldr	r2, [pc, #20]	(2e9b88 <_ZN14ScriptCommands15ControlsSetLockC1EP6Script+0x20>)
  2e9b72:	447b      	add	r3, pc
  2e9b74:	6041      	str	r1, [r0, #4]
  2e9b76:	589a      	ldr	r2, [r3, r2]
  2e9b78:	1c13      	adds	r3, r2, #0
  2e9b7a:	3308      	adds	r3, #8
  2e9b7c:	3234      	adds	r2, #52
  2e9b7e:	6003      	str	r3, [r0, #0]
  2e9b80:	6082      	str	r2, [r0, #8]
  2e9b82:	4770      	bx	lr
  2e9b84:	0038a012 	.word	0x0038a012
  2e9b88:	00002ed4 	.word	0x00002ed4
