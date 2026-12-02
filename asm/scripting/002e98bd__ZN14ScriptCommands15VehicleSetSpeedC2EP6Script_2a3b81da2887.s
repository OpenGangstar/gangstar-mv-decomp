/* _ZN14ScriptCommands15VehicleSetSpeedC2EP6Script
 * ScriptCommands::VehicleSetSpeed::VehicleSetSpeed(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48076
 * Address: 0x002e98bd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48076
 * Status: analysis listing
 */

002e98bc <_ZN14ScriptCommands15VehicleSetSpeedC2EP6Script>:
  2e98bc:	2200      	movs	r2, #0
  2e98be:	4b06      	ldr	r3, [pc, #24]	(2e98d8 <_ZN14ScriptCommands15VehicleSetSpeedC2EP6Script+0x1c>)
  2e98c0:	6182      	str	r2, [r0, #24]
  2e98c2:	4a06      	ldr	r2, [pc, #24]	(2e98dc <_ZN14ScriptCommands15VehicleSetSpeedC2EP6Script+0x20>)
  2e98c4:	447b      	add	r3, pc
  2e98c6:	6041      	str	r1, [r0, #4]
  2e98c8:	589a      	ldr	r2, [r3, r2]
  2e98ca:	1c13      	adds	r3, r2, #0
  2e98cc:	3308      	adds	r3, #8
  2e98ce:	323c      	adds	r2, #60
  2e98d0:	6003      	str	r3, [r0, #0]
  2e98d2:	6082      	str	r2, [r0, #8]
  2e98d4:	4770      	bx	lr
  2e98d6:	46c0      	nop			(mov r8, r8)
  2e98d8:	0038a2c0 	.word	0x0038a2c0
  2e98dc:	00002e08 	.word	0x00002e08
