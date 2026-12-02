/* _ZN14ScriptCommands15ControlsSetLockC2EP6Script
 * ScriptCommands::ControlsSetLock::ControlsSetLock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62018
 * Address: 0x002e9b45  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62018
 * Status: analysis listing
 */

002e9b44 <_ZN14ScriptCommands15ControlsSetLockC2EP6Script>:
  2e9b44:	2200      	movs	r2, #0
  2e9b46:	4b06      	ldr	r3, [pc, #24]	(2e9b60 <_ZN14ScriptCommands15ControlsSetLockC2EP6Script+0x1c>)
  2e9b48:	60c2      	str	r2, [r0, #12]
  2e9b4a:	7402      	strb	r2, [r0, #16]
  2e9b4c:	4a05      	ldr	r2, [pc, #20]	(2e9b64 <_ZN14ScriptCommands15ControlsSetLockC2EP6Script+0x20>)
  2e9b4e:	447b      	add	r3, pc
  2e9b50:	6041      	str	r1, [r0, #4]
  2e9b52:	589a      	ldr	r2, [r3, r2]
  2e9b54:	1c13      	adds	r3, r2, #0
  2e9b56:	3308      	adds	r3, #8
  2e9b58:	3234      	adds	r2, #52
  2e9b5a:	6003      	str	r3, [r0, #0]
  2e9b5c:	6082      	str	r2, [r0, #8]
  2e9b5e:	4770      	bx	lr
  2e9b60:	0038a036 	.word	0x0038a036
  2e9b64:	00002ed4 	.word	0x00002ed4
