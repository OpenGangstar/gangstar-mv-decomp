/* _ZN14ScriptCommands22ObjectEnableCollisionsC2EP6Script
 * ScriptCommands::ObjectEnableCollisions::ObjectEnableCollisions(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50369
 * Address: 0x002ea39d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50369
 * Status: analysis listing
 */

002ea39c <_ZN14ScriptCommands22ObjectEnableCollisionsC2EP6Script>:
  2ea39c:	2200      	movs	r2, #0
  2ea39e:	4b06      	ldr	r3, [pc, #24]	(2ea3b8 <_ZN14ScriptCommands22ObjectEnableCollisionsC2EP6Script+0x1c>)
  2ea3a0:	6142      	str	r2, [r0, #20]
  2ea3a2:	4a06      	ldr	r2, [pc, #24]	(2ea3bc <_ZN14ScriptCommands22ObjectEnableCollisionsC2EP6Script+0x20>)
  2ea3a4:	447b      	add	r3, pc
  2ea3a6:	6041      	str	r1, [r0, #4]
  2ea3a8:	589a      	ldr	r2, [r3, r2]
  2ea3aa:	1c13      	adds	r3, r2, #0
  2ea3ac:	3308      	adds	r3, #8
  2ea3ae:	323c      	adds	r2, #60
  2ea3b0:	6003      	str	r3, [r0, #0]
  2ea3b2:	6082      	str	r2, [r0, #8]
  2ea3b4:	4770      	bx	lr
  2ea3b6:	46c0      	nop			(mov r8, r8)
  2ea3b8:	003897e0 	.word	0x003897e0
  2ea3bc:	00001148 	.word	0x00001148
