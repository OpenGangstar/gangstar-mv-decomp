/* _ZN14ScriptCommands15VehicleSetSpeedC1EP6Script
 * ScriptCommands::VehicleSetSpeed::VehicleSetSpeed(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64373
 * Address: 0x002e98e1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64373
 * Status: analysis listing
 */

002e98e0 <_ZN14ScriptCommands15VehicleSetSpeedC1EP6Script>:
  2e98e0:	2200      	movs	r2, #0
  2e98e2:	4b06      	ldr	r3, [pc, #24]	(2e98fc <_ZN14ScriptCommands15VehicleSetSpeedC1EP6Script+0x1c>)
  2e98e4:	6182      	str	r2, [r0, #24]
  2e98e6:	4a06      	ldr	r2, [pc, #24]	(2e9900 <_ZN14ScriptCommands15VehicleSetSpeedC1EP6Script+0x20>)
  2e98e8:	447b      	add	r3, pc
  2e98ea:	6041      	str	r1, [r0, #4]
  2e98ec:	589a      	ldr	r2, [r3, r2]
  2e98ee:	1c13      	adds	r3, r2, #0
  2e98f0:	3308      	adds	r3, #8
  2e98f2:	323c      	adds	r2, #60
  2e98f4:	6003      	str	r3, [r0, #0]
  2e98f6:	6082      	str	r2, [r0, #8]
  2e98f8:	4770      	bx	lr
  2e98fa:	46c0      	nop			(mov r8, r8)
  2e98fc:	0038a29c 	.word	0x0038a29c
  2e9900:	00002e08 	.word	0x00002e08
