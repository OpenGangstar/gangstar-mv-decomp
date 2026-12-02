/* _ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC2EP6Script
 * ScriptCommands::ObjectSetNearestWaterEdgeDestination::ObjectSetNearestWaterEdgeDestination(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51369
 * Address: 0x002ea2c5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51369
 * Status: analysis listing
 */

002ea2c4 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC2EP6Script>:
  2ea2c4:	2200      	movs	r2, #0
  2ea2c6:	4b06      	ldr	r3, [pc, #24]	(2ea2e0 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC2EP6Script+0x1c>)
  2ea2c8:	6142      	str	r2, [r0, #20]
  2ea2ca:	4a06      	ldr	r2, [pc, #24]	(2ea2e4 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC2EP6Script+0x20>)
  2ea2cc:	447b      	add	r3, pc
  2ea2ce:	6041      	str	r1, [r0, #4]
  2ea2d0:	589a      	ldr	r2, [r3, r2]
  2ea2d2:	1c13      	adds	r3, r2, #0
  2ea2d4:	3308      	adds	r3, #8
  2ea2d6:	323c      	adds	r2, #60
  2ea2d8:	6003      	str	r3, [r0, #0]
  2ea2da:	6082      	str	r2, [r0, #8]
  2ea2dc:	4770      	bx	lr
  2ea2de:	46c0      	nop			(mov r8, r8)
  2ea2e0:	003898b8 	.word	0x003898b8
  2ea2e4:	00002cd0 	.word	0x00002cd0
