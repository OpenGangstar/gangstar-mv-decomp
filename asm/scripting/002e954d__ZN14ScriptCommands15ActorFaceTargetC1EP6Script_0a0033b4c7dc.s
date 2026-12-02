/* _ZN14ScriptCommands15ActorFaceTargetC1EP6Script
 * ScriptCommands::ActorFaceTarget::ActorFaceTarget(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66697
 * Address: 0x002e954d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66697
 * Status: analysis listing
 */

002e954c <_ZN14ScriptCommands15ActorFaceTargetC1EP6Script>:
  2e954c:	2200      	movs	r2, #0
  2e954e:	4b06      	ldr	r3, [pc, #24]	(2e9568 <_ZN14ScriptCommands15ActorFaceTargetC1EP6Script+0x1c>)
  2e9550:	6182      	str	r2, [r0, #24]
  2e9552:	4a06      	ldr	r2, [pc, #24]	(2e956c <_ZN14ScriptCommands15ActorFaceTargetC1EP6Script+0x20>)
  2e9554:	447b      	add	r3, pc
  2e9556:	6041      	str	r1, [r0, #4]
  2e9558:	589a      	ldr	r2, [r3, r2]
  2e955a:	1c13      	adds	r3, r2, #0
  2e955c:	3308      	adds	r3, #8
  2e955e:	323c      	adds	r2, #60
  2e9560:	6003      	str	r3, [r0, #0]
  2e9562:	6082      	str	r2, [r0, #8]
  2e9564:	4770      	bx	lr
  2e9566:	46c0      	nop			(mov r8, r8)
  2e9568:	0038a630 	.word	0x0038a630
  2e956c:	00003610 	.word	0x00003610
