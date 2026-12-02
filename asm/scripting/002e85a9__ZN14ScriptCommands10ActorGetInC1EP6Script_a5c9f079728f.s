/* _ZN14ScriptCommands10ActorGetInC1EP6Script
 * ScriptCommands::ActorGetIn::ActorGetIn(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55217
 * Address: 0x002e85a9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55217
 * Status: analysis listing
 */

002e85a8 <_ZN14ScriptCommands10ActorGetInC1EP6Script>:
  2e85a8:	2200      	movs	r2, #0
  2e85aa:	4b06      	ldr	r3, [pc, #24]	(2e85c4 <_ZN14ScriptCommands10ActorGetInC1EP6Script+0x1c>)
  2e85ac:	6182      	str	r2, [r0, #24]
  2e85ae:	6202      	str	r2, [r0, #32]
  2e85b0:	4a05      	ldr	r2, [pc, #20]	(2e85c8 <_ZN14ScriptCommands10ActorGetInC1EP6Script+0x20>)
  2e85b2:	447b      	add	r3, pc
  2e85b4:	6041      	str	r1, [r0, #4]
  2e85b6:	589a      	ldr	r2, [r3, r2]
  2e85b8:	1c13      	adds	r3, r2, #0
  2e85ba:	3308      	adds	r3, #8
  2e85bc:	323c      	adds	r2, #60
  2e85be:	6003      	str	r3, [r0, #0]
  2e85c0:	6082      	str	r2, [r0, #8]
  2e85c2:	4770      	bx	lr
  2e85c4:	0038b5d2 	.word	0x0038b5d2
  2e85c8:	00001368 	.word	0x00001368
