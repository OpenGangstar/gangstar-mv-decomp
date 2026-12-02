/* _ZN14ScriptCommands14ActorWaitGetInC2EP6Script
 * ScriptCommands::ActorWaitGetIn::ActorWaitGetIn(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61461
 * Address: 0x002e9601  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61461
 * Status: analysis listing
 */

002e9600 <_ZN14ScriptCommands14ActorWaitGetInC2EP6Script>:
  2e9600:	2200      	movs	r2, #0
  2e9602:	4b06      	ldr	r3, [pc, #24]	(2e961c <_ZN14ScriptCommands14ActorWaitGetInC2EP6Script+0x1c>)
  2e9604:	6142      	str	r2, [r0, #20]
  2e9606:	61c2      	str	r2, [r0, #28]
  2e9608:	4a05      	ldr	r2, [pc, #20]	(2e9620 <_ZN14ScriptCommands14ActorWaitGetInC2EP6Script+0x20>)
  2e960a:	447b      	add	r3, pc
  2e960c:	6041      	str	r1, [r0, #4]
  2e960e:	589a      	ldr	r2, [r3, r2]
  2e9610:	1c13      	adds	r3, r2, #0
  2e9612:	3308      	adds	r3, #8
  2e9614:	323c      	adds	r2, #60
  2e9616:	6003      	str	r3, [r0, #0]
  2e9618:	6082      	str	r2, [r0, #8]
  2e961a:	4770      	bx	lr
  2e961c:	0038a57a 	.word	0x0038a57a
  2e9620:	00001684 	.word	0x00001684
