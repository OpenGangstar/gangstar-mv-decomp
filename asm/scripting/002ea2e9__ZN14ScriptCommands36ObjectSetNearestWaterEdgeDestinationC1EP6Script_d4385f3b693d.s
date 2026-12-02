/* _ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC1EP6Script
 * ScriptCommands::ObjectSetNearestWaterEdgeDestination::ObjectSetNearestWaterEdgeDestination(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62967
 * Address: 0x002ea2e9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62967
 * Status: analysis listing
 */

002ea2e8 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC1EP6Script>:
  2ea2e8:	2200      	movs	r2, #0
  2ea2ea:	4b06      	ldr	r3, [pc, #24]	(2ea304 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC1EP6Script+0x1c>)
  2ea2ec:	6142      	str	r2, [r0, #20]
  2ea2ee:	4a06      	ldr	r2, [pc, #24]	(2ea308 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC1EP6Script+0x20>)
  2ea2f0:	447b      	add	r3, pc
  2ea2f2:	6041      	str	r1, [r0, #4]
  2ea2f4:	589a      	ldr	r2, [r3, r2]
  2ea2f6:	1c13      	adds	r3, r2, #0
  2ea2f8:	3308      	adds	r3, #8
  2ea2fa:	323c      	adds	r2, #60
  2ea2fc:	6003      	str	r3, [r0, #0]
  2ea2fe:	6082      	str	r2, [r0, #8]
  2ea300:	4770      	bx	lr
  2ea302:	46c0      	nop			(mov r8, r8)
  2ea304:	00389894 	.word	0x00389894
  2ea308:	00002cd0 	.word	0x00002cd0
