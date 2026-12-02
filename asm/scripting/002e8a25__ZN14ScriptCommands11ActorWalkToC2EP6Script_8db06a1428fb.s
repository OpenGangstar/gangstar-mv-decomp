/* _ZN14ScriptCommands11ActorWalkToC2EP6Script
 * ScriptCommands::ActorWalkTo::ActorWalkTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62833
 * Address: 0x002e8a25  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62833
 * Status: analysis listing
 */

002e8a24 <_ZN14ScriptCommands11ActorWalkToC2EP6Script>:
  2e8a24:	2200      	movs	r2, #0
  2e8a26:	4b06      	ldr	r3, [pc, #24]	(2e8a40 <_ZN14ScriptCommands11ActorWalkToC2EP6Script+0x1c>)
  2e8a28:	6142      	str	r2, [r0, #20]
  2e8a2a:	61c2      	str	r2, [r0, #28]
  2e8a2c:	4a05      	ldr	r2, [pc, #20]	(2e8a44 <_ZN14ScriptCommands11ActorWalkToC2EP6Script+0x20>)
  2e8a2e:	447b      	add	r3, pc
  2e8a30:	6041      	str	r1, [r0, #4]
  2e8a32:	589a      	ldr	r2, [r3, r2]
  2e8a34:	1c13      	adds	r3, r2, #0
  2e8a36:	3308      	adds	r3, #8
  2e8a38:	323c      	adds	r2, #60
  2e8a3a:	6003      	str	r3, [r0, #0]
  2e8a3c:	6082      	str	r2, [r0, #8]
  2e8a3e:	4770      	bx	lr
  2e8a40:	0038b156 	.word	0x0038b156
  2e8a44:	000034f4 	.word	0x000034f4
