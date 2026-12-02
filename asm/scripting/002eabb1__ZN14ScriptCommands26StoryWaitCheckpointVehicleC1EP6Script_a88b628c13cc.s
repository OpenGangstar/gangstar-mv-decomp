/* _ZN14ScriptCommands26StoryWaitCheckpointVehicleC1EP6Script
 * ScriptCommands::StoryWaitCheckpointVehicle::StoryWaitCheckpointVehicle(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56680
 * Address: 0x002eabb1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56680
 * Status: analysis listing
 */

002eabb0 <_ZN14ScriptCommands26StoryWaitCheckpointVehicleC1EP6Script>:
  2eabb0:	2200      	movs	r2, #0
  2eabb2:	4b06      	ldr	r3, [pc, #24]	(2eabcc <_ZN14ScriptCommands26StoryWaitCheckpointVehicleC1EP6Script+0x1c>)
  2eabb4:	6142      	str	r2, [r0, #20]
  2eabb6:	6242      	str	r2, [r0, #36]
  2eabb8:	4a05      	ldr	r2, [pc, #20]	(2eabd0 <_ZN14ScriptCommands26StoryWaitCheckpointVehicleC1EP6Script+0x20>)
  2eabba:	447b      	add	r3, pc
  2eabbc:	6041      	str	r1, [r0, #4]
  2eabbe:	589a      	ldr	r2, [r3, r2]
  2eabc0:	1c13      	adds	r3, r2, #0
  2eabc2:	3308      	adds	r3, #8
  2eabc4:	323c      	adds	r2, #60
  2eabc6:	6003      	str	r3, [r0, #0]
  2eabc8:	6082      	str	r2, [r0, #8]
  2eabca:	4770      	bx	lr
  2eabcc:	00388fca 	.word	0x00388fca
  2eabd0:	000026a0 	.word	0x000026a0
