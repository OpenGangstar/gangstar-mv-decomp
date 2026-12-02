/* _ZN14ScriptCommands13VehicleBounceC1EP6Script
 * ScriptCommands::VehicleBounce::VehicleBounce(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59574
 * Address: 0x002e9a49  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59574
 * Status: analysis listing
 */

002e9a48 <_ZN14ScriptCommands13VehicleBounceC1EP6Script>:
  2e9a48:	2200      	movs	r2, #0
  2e9a4a:	4b06      	ldr	r3, [pc, #24]	(2e9a64 <_ZN14ScriptCommands13VehicleBounceC1EP6Script+0x1c>)
  2e9a4c:	61c2      	str	r2, [r0, #28]
  2e9a4e:	4a06      	ldr	r2, [pc, #24]	(2e9a68 <_ZN14ScriptCommands13VehicleBounceC1EP6Script+0x20>)
  2e9a50:	447b      	add	r3, pc
  2e9a52:	6041      	str	r1, [r0, #4]
  2e9a54:	589a      	ldr	r2, [r3, r2]
  2e9a56:	1c13      	adds	r3, r2, #0
  2e9a58:	3308      	adds	r3, #8
  2e9a5a:	323c      	adds	r2, #60
  2e9a5c:	6003      	str	r3, [r0, #0]
  2e9a5e:	6082      	str	r2, [r0, #8]
  2e9a60:	4770      	bx	lr
  2e9a62:	46c0      	nop			(mov r8, r8)
  2e9a64:	0038a134 	.word	0x0038a134
  2e9a68:	000024ac 	.word	0x000024ac
