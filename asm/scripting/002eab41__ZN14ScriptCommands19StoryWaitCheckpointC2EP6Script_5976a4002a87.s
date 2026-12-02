/* _ZN14ScriptCommands19StoryWaitCheckpointC2EP6Script
 * ScriptCommands::StoryWaitCheckpoint::StoryWaitCheckpoint(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54309
 * Address: 0x002eab41  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54309
 * Status: analysis listing
 */

002eab40 <_ZN14ScriptCommands19StoryWaitCheckpointC2EP6Script>:
  2eab40:	2200      	movs	r2, #0
  2eab42:	4b06      	ldr	r3, [pc, #24]	(2eab5c <_ZN14ScriptCommands19StoryWaitCheckpointC2EP6Script+0x1c>)
  2eab44:	6142      	str	r2, [r0, #20]
  2eab46:	4a06      	ldr	r2, [pc, #24]	(2eab60 <_ZN14ScriptCommands19StoryWaitCheckpointC2EP6Script+0x20>)
  2eab48:	447b      	add	r3, pc
  2eab4a:	6041      	str	r1, [r0, #4]
  2eab4c:	589a      	ldr	r2, [r3, r2]
  2eab4e:	1c13      	adds	r3, r2, #0
  2eab50:	3308      	adds	r3, #8
  2eab52:	323c      	adds	r2, #60
  2eab54:	6003      	str	r3, [r0, #0]
  2eab56:	6082      	str	r2, [r0, #8]
  2eab58:	4770      	bx	lr
  2eab5a:	46c0      	nop			(mov r8, r8)
  2eab5c:	0038903c 	.word	0x0038903c
  2eab60:	000025bc 	.word	0x000025bc
