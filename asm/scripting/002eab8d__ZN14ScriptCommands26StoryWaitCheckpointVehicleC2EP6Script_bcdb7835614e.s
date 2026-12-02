/* _ZN14ScriptCommands26StoryWaitCheckpointVehicleC2EP6Script
 * ScriptCommands::StoryWaitCheckpointVehicle::StoryWaitCheckpointVehicle(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50324
 * Address: 0x002eab8d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50324
 * Status: analysis listing
 */

002eab8c <_ZN14ScriptCommands26StoryWaitCheckpointVehicleC2EP6Script>:
  2eab8c:	2200      	movs	r2, #0
  2eab8e:	4b06      	ldr	r3, [pc, #24]	(2eaba8 <_ZN14ScriptCommands26StoryWaitCheckpointVehicleC2EP6Script+0x1c>)
  2eab90:	6142      	str	r2, [r0, #20]
  2eab92:	6242      	str	r2, [r0, #36]
  2eab94:	4a05      	ldr	r2, [pc, #20]	(2eabac <_ZN14ScriptCommands26StoryWaitCheckpointVehicleC2EP6Script+0x20>)
  2eab96:	447b      	add	r3, pc
  2eab98:	6041      	str	r1, [r0, #4]
  2eab9a:	589a      	ldr	r2, [r3, r2]
  2eab9c:	1c13      	adds	r3, r2, #0
  2eab9e:	3308      	adds	r3, #8
  2eaba0:	323c      	adds	r2, #60
  2eaba2:	6003      	str	r3, [r0, #0]
  2eaba4:	6082      	str	r2, [r0, #8]
  2eaba6:	4770      	bx	lr
  2eaba8:	00388fee 	.word	0x00388fee
  2eabac:	000026a0 	.word	0x000026a0
