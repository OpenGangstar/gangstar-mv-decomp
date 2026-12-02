/* _ZN14ScriptCommands19StoryWaitCheckpointC1EP6Script
 * ScriptCommands::StoryWaitCheckpoint::StoryWaitCheckpoint(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55824
 * Address: 0x002eab65  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55824
 * Status: analysis listing
 */

002eab64 <_ZN14ScriptCommands19StoryWaitCheckpointC1EP6Script>:
  2eab64:	2200      	movs	r2, #0
  2eab66:	4b06      	ldr	r3, [pc, #24]	(2eab80 <_ZN14ScriptCommands19StoryWaitCheckpointC1EP6Script+0x1c>)
  2eab68:	6142      	str	r2, [r0, #20]
  2eab6a:	4a06      	ldr	r2, [pc, #24]	(2eab84 <_ZN14ScriptCommands19StoryWaitCheckpointC1EP6Script+0x20>)
  2eab6c:	447b      	add	r3, pc
  2eab6e:	6041      	str	r1, [r0, #4]
  2eab70:	589a      	ldr	r2, [r3, r2]
  2eab72:	1c13      	adds	r3, r2, #0
  2eab74:	3308      	adds	r3, #8
  2eab76:	323c      	adds	r2, #60
  2eab78:	6003      	str	r3, [r0, #0]
  2eab7a:	6082      	str	r2, [r0, #8]
  2eab7c:	4770      	bx	lr
  2eab7e:	46c0      	nop			(mov r8, r8)
  2eab80:	00389018 	.word	0x00389018
  2eab84:	000025bc 	.word	0x000025bc
