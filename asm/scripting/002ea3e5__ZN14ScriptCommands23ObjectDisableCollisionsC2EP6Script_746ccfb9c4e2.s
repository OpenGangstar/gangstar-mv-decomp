/* _ZN14ScriptCommands23ObjectDisableCollisionsC2EP6Script
 * ScriptCommands::ObjectDisableCollisions::ObjectDisableCollisions(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63576
 * Address: 0x002ea3e5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63576
 * Status: analysis listing
 */

002ea3e4 <_ZN14ScriptCommands23ObjectDisableCollisionsC2EP6Script>:
  2ea3e4:	2200      	movs	r2, #0
  2ea3e6:	4b06      	ldr	r3, [pc, #24]	(2ea400 <_ZN14ScriptCommands23ObjectDisableCollisionsC2EP6Script+0x1c>)
  2ea3e8:	6142      	str	r2, [r0, #20]
  2ea3ea:	4a06      	ldr	r2, [pc, #24]	(2ea404 <_ZN14ScriptCommands23ObjectDisableCollisionsC2EP6Script+0x20>)
  2ea3ec:	447b      	add	r3, pc
  2ea3ee:	6041      	str	r1, [r0, #4]
  2ea3f0:	589a      	ldr	r2, [r3, r2]
  2ea3f2:	1c13      	adds	r3, r2, #0
  2ea3f4:	3308      	adds	r3, #8
  2ea3f6:	323c      	adds	r2, #60
  2ea3f8:	6003      	str	r3, [r0, #0]
  2ea3fa:	6082      	str	r2, [r0, #8]
  2ea3fc:	4770      	bx	lr
  2ea3fe:	46c0      	nop			(mov r8, r8)
  2ea400:	00389798 	.word	0x00389798
  2ea404:	0000151c 	.word	0x0000151c
