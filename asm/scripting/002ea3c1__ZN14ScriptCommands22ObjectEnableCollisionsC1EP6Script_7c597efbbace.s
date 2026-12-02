/* _ZN14ScriptCommands22ObjectEnableCollisionsC1EP6Script
 * ScriptCommands::ObjectEnableCollisions::ObjectEnableCollisions(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58075
 * Address: 0x002ea3c1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58075
 * Status: analysis listing
 */

002ea3c0 <_ZN14ScriptCommands22ObjectEnableCollisionsC1EP6Script>:
  2ea3c0:	2200      	movs	r2, #0
  2ea3c2:	4b06      	ldr	r3, [pc, #24]	(2ea3dc <_ZN14ScriptCommands22ObjectEnableCollisionsC1EP6Script+0x1c>)
  2ea3c4:	6142      	str	r2, [r0, #20]
  2ea3c6:	4a06      	ldr	r2, [pc, #24]	(2ea3e0 <_ZN14ScriptCommands22ObjectEnableCollisionsC1EP6Script+0x20>)
  2ea3c8:	447b      	add	r3, pc
  2ea3ca:	6041      	str	r1, [r0, #4]
  2ea3cc:	589a      	ldr	r2, [r3, r2]
  2ea3ce:	1c13      	adds	r3, r2, #0
  2ea3d0:	3308      	adds	r3, #8
  2ea3d2:	323c      	adds	r2, #60
  2ea3d4:	6003      	str	r3, [r0, #0]
  2ea3d6:	6082      	str	r2, [r0, #8]
  2ea3d8:	4770      	bx	lr
  2ea3da:	46c0      	nop			(mov r8, r8)
  2ea3dc:	003897bc 	.word	0x003897bc
  2ea3e0:	00001148 	.word	0x00001148
