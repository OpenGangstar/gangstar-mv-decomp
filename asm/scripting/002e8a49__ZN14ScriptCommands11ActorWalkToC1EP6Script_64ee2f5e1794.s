/* _ZN14ScriptCommands11ActorWalkToC1EP6Script
 * ScriptCommands::ActorWalkTo::ActorWalkTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48240
 * Address: 0x002e8a49  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48240
 * Status: analysis listing
 */

002e8a48 <_ZN14ScriptCommands11ActorWalkToC1EP6Script>:
  2e8a48:	2200      	movs	r2, #0
  2e8a4a:	4b06      	ldr	r3, [pc, #24]	(2e8a64 <_ZN14ScriptCommands11ActorWalkToC1EP6Script+0x1c>)
  2e8a4c:	6142      	str	r2, [r0, #20]
  2e8a4e:	61c2      	str	r2, [r0, #28]
  2e8a50:	4a05      	ldr	r2, [pc, #20]	(2e8a68 <_ZN14ScriptCommands11ActorWalkToC1EP6Script+0x20>)
  2e8a52:	447b      	add	r3, pc
  2e8a54:	6041      	str	r1, [r0, #4]
  2e8a56:	589a      	ldr	r2, [r3, r2]
  2e8a58:	1c13      	adds	r3, r2, #0
  2e8a5a:	3308      	adds	r3, #8
  2e8a5c:	323c      	adds	r2, #60
  2e8a5e:	6003      	str	r3, [r0, #0]
  2e8a60:	6082      	str	r2, [r0, #8]
  2e8a62:	4770      	bx	lr
  2e8a64:	0038b132 	.word	0x0038b132
  2e8a68:	000034f4 	.word	0x000034f4
