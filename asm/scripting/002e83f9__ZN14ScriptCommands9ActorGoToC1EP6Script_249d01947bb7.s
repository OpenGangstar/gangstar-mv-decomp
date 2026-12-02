/* _ZN14ScriptCommands9ActorGoToC1EP6Script
 * ScriptCommands::ActorGoTo::ActorGoTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64556
 * Address: 0x002e83f9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64556
 * Status: analysis listing
 */

002e83f8 <_ZN14ScriptCommands9ActorGoToC1EP6Script>:
  2e83f8:	2200      	movs	r2, #0
  2e83fa:	4b06      	ldr	r3, [pc, #24]	(2e8414 <_ZN14ScriptCommands9ActorGoToC1EP6Script+0x1c>)
  2e83fc:	6142      	str	r2, [r0, #20]
  2e83fe:	4a06      	ldr	r2, [pc, #24]	(2e8418 <_ZN14ScriptCommands9ActorGoToC1EP6Script+0x20>)
  2e8400:	447b      	add	r3, pc
  2e8402:	6041      	str	r1, [r0, #4]
  2e8404:	589a      	ldr	r2, [r3, r2]
  2e8406:	1c13      	adds	r3, r2, #0
  2e8408:	3308      	adds	r3, #8
  2e840a:	323c      	adds	r2, #60
  2e840c:	6003      	str	r3, [r0, #0]
  2e840e:	6082      	str	r2, [r0, #8]
  2e8410:	4770      	bx	lr
  2e8412:	46c0      	nop			(mov r8, r8)
  2e8414:	0038b784 	.word	0x0038b784
  2e8418:	000030d4 	.word	0x000030d4
