/* _ZN14ScriptCommands15ActorFaceTargetC2EP6Script
 * ScriptCommands::ActorFaceTarget::ActorFaceTarget(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46164
 * Address: 0x002e9529  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46164
 * Status: analysis listing
 */

002e9528 <_ZN14ScriptCommands15ActorFaceTargetC2EP6Script>:
  2e9528:	2200      	movs	r2, #0
  2e952a:	4b06      	ldr	r3, [pc, #24]	(2e9544 <_ZN14ScriptCommands15ActorFaceTargetC2EP6Script+0x1c>)
  2e952c:	6182      	str	r2, [r0, #24]
  2e952e:	4a06      	ldr	r2, [pc, #24]	(2e9548 <_ZN14ScriptCommands15ActorFaceTargetC2EP6Script+0x20>)
  2e9530:	447b      	add	r3, pc
  2e9532:	6041      	str	r1, [r0, #4]
  2e9534:	589a      	ldr	r2, [r3, r2]
  2e9536:	1c13      	adds	r3, r2, #0
  2e9538:	3308      	adds	r3, #8
  2e953a:	323c      	adds	r2, #60
  2e953c:	6003      	str	r3, [r0, #0]
  2e953e:	6082      	str	r2, [r0, #8]
  2e9540:	4770      	bx	lr
  2e9542:	46c0      	nop			(mov r8, r8)
  2e9544:	0038a654 	.word	0x0038a654
  2e9548:	00003610 	.word	0x00003610
