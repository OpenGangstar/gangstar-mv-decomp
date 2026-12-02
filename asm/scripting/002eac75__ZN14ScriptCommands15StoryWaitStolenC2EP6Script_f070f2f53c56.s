/* _ZN14ScriptCommands15StoryWaitStolenC2EP6Script
 * ScriptCommands::StoryWaitStolen::StoryWaitStolen(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58003
 * Address: 0x002eac75  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58003
 * Status: analysis listing
 */

002eac74 <_ZN14ScriptCommands15StoryWaitStolenC2EP6Script>:
  2eac74:	2200      	movs	r2, #0
  2eac76:	4b06      	ldr	r3, [pc, #24]	(2eac90 <_ZN14ScriptCommands15StoryWaitStolenC2EP6Script+0x1c>)
  2eac78:	6142      	str	r2, [r0, #20]
  2eac7a:	4a06      	ldr	r2, [pc, #24]	(2eac94 <_ZN14ScriptCommands15StoryWaitStolenC2EP6Script+0x20>)
  2eac7c:	447b      	add	r3, pc
  2eac7e:	6041      	str	r1, [r0, #4]
  2eac80:	589a      	ldr	r2, [r3, r2]
  2eac82:	1c13      	adds	r3, r2, #0
  2eac84:	3308      	adds	r3, #8
  2eac86:	323c      	adds	r2, #60
  2eac88:	6003      	str	r3, [r0, #0]
  2eac8a:	6082      	str	r2, [r0, #8]
  2eac8c:	4770      	bx	lr
  2eac8e:	46c0      	nop			(mov r8, r8)
  2eac90:	00388f08 	.word	0x00388f08
  2eac94:	000030f0 	.word	0x000030f0
