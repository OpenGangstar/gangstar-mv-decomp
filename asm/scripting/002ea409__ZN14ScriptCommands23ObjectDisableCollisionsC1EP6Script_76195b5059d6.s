/* _ZN14ScriptCommands23ObjectDisableCollisionsC1EP6Script
 * ScriptCommands::ObjectDisableCollisions::ObjectDisableCollisions(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55000
 * Address: 0x002ea409  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55000
 * Status: analysis listing
 */

002ea408 <_ZN14ScriptCommands23ObjectDisableCollisionsC1EP6Script>:
  2ea408:	2200      	movs	r2, #0
  2ea40a:	4b06      	ldr	r3, [pc, #24]	(2ea424 <_ZN14ScriptCommands23ObjectDisableCollisionsC1EP6Script+0x1c>)
  2ea40c:	6142      	str	r2, [r0, #20]
  2ea40e:	4a06      	ldr	r2, [pc, #24]	(2ea428 <_ZN14ScriptCommands23ObjectDisableCollisionsC1EP6Script+0x20>)
  2ea410:	447b      	add	r3, pc
  2ea412:	6041      	str	r1, [r0, #4]
  2ea414:	589a      	ldr	r2, [r3, r2]
  2ea416:	1c13      	adds	r3, r2, #0
  2ea418:	3308      	adds	r3, #8
  2ea41a:	323c      	adds	r2, #60
  2ea41c:	6003      	str	r3, [r0, #0]
  2ea41e:	6082      	str	r2, [r0, #8]
  2ea420:	4770      	bx	lr
  2ea422:	46c0      	nop			(mov r8, r8)
  2ea424:	00389774 	.word	0x00389774
  2ea428:	0000151c 	.word	0x0000151c
