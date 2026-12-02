/* _ZN14ScriptCommands14ActorWaitGetInC1EP6Script
 * ScriptCommands::ActorWaitGetIn::ActorWaitGetIn(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62907
 * Address: 0x002e9625  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62907
 * Status: analysis listing
 */

002e9624 <_ZN14ScriptCommands14ActorWaitGetInC1EP6Script>:
  2e9624:	2200      	movs	r2, #0
  2e9626:	4b06      	ldr	r3, [pc, #24]	(2e9640 <_ZN14ScriptCommands14ActorWaitGetInC1EP6Script+0x1c>)
  2e9628:	6142      	str	r2, [r0, #20]
  2e962a:	61c2      	str	r2, [r0, #28]
  2e962c:	4a05      	ldr	r2, [pc, #20]	(2e9644 <_ZN14ScriptCommands14ActorWaitGetInC1EP6Script+0x20>)
  2e962e:	447b      	add	r3, pc
  2e9630:	6041      	str	r1, [r0, #4]
  2e9632:	589a      	ldr	r2, [r3, r2]
  2e9634:	1c13      	adds	r3, r2, #0
  2e9636:	3308      	adds	r3, #8
  2e9638:	323c      	adds	r2, #60
  2e963a:	6003      	str	r3, [r0, #0]
  2e963c:	6082      	str	r2, [r0, #8]
  2e963e:	4770      	bx	lr
  2e9640:	0038a556 	.word	0x0038a556
  2e9644:	00001684 	.word	0x00001684
