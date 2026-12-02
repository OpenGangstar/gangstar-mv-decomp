/* _ZN14ScriptCommands16VehicleStopChaseC1EP6Script
 * ScriptCommands::VehicleStopChase::VehicleStopChase(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66701
 * Address: 0x002e99b9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66701
 * Status: analysis listing
 */

002e99b8 <_ZN14ScriptCommands16VehicleStopChaseC1EP6Script>:
  2e99b8:	2200      	movs	r2, #0
  2e99ba:	4b06      	ldr	r3, [pc, #24]	(2e99d4 <_ZN14ScriptCommands16VehicleStopChaseC1EP6Script+0x1c>)
  2e99bc:	6142      	str	r2, [r0, #20]
  2e99be:	4a06      	ldr	r2, [pc, #24]	(2e99d8 <_ZN14ScriptCommands16VehicleStopChaseC1EP6Script+0x20>)
  2e99c0:	447b      	add	r3, pc
  2e99c2:	6041      	str	r1, [r0, #4]
  2e99c4:	589a      	ldr	r2, [r3, r2]
  2e99c6:	1c13      	adds	r3, r2, #0
  2e99c8:	3308      	adds	r3, #8
  2e99ca:	323c      	adds	r2, #60
  2e99cc:	6003      	str	r3, [r0, #0]
  2e99ce:	6082      	str	r2, [r0, #8]
  2e99d0:	4770      	bx	lr
  2e99d2:	46c0      	nop			(mov r8, r8)
  2e99d4:	0038a1c4 	.word	0x0038a1c4
  2e99d8:	00003094 	.word	0x00003094
