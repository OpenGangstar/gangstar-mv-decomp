/* _ZN14ScriptCommands13VehicleBounceC2EP6Script
 * ScriptCommands::VehicleBounce::VehicleBounce(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48803
 * Address: 0x002e9a25  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48803
 * Status: analysis listing
 */

002e9a24 <_ZN14ScriptCommands13VehicleBounceC2EP6Script>:
  2e9a24:	2200      	movs	r2, #0
  2e9a26:	4b06      	ldr	r3, [pc, #24]	(2e9a40 <_ZN14ScriptCommands13VehicleBounceC2EP6Script+0x1c>)
  2e9a28:	61c2      	str	r2, [r0, #28]
  2e9a2a:	4a06      	ldr	r2, [pc, #24]	(2e9a44 <_ZN14ScriptCommands13VehicleBounceC2EP6Script+0x20>)
  2e9a2c:	447b      	add	r3, pc
  2e9a2e:	6041      	str	r1, [r0, #4]
  2e9a30:	589a      	ldr	r2, [r3, r2]
  2e9a32:	1c13      	adds	r3, r2, #0
  2e9a34:	3308      	adds	r3, #8
  2e9a36:	323c      	adds	r2, #60
  2e9a38:	6003      	str	r3, [r0, #0]
  2e9a3a:	6082      	str	r2, [r0, #8]
  2e9a3c:	4770      	bx	lr
  2e9a3e:	46c0      	nop			(mov r8, r8)
  2e9a40:	0038a158 	.word	0x0038a158
  2e9a44:	000024ac 	.word	0x000024ac
