/* _ZN14ScriptCommands12ActorCopStopC2EP6Script
 * ScriptCommands::ActorCopStop::ActorCopStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71750
 * Address: 0x002e89dd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71750
 * Status: analysis listing
 */

002e89dc <_ZN14ScriptCommands12ActorCopStopC2EP6Script>:
  2e89dc:	2200      	movs	r2, #0
  2e89de:	4b06      	ldr	r3, [pc, #24]	(2e89f8 <_ZN14ScriptCommands12ActorCopStopC2EP6Script+0x1c>)
  2e89e0:	6142      	str	r2, [r0, #20]
  2e89e2:	4a06      	ldr	r2, [pc, #24]	(2e89fc <_ZN14ScriptCommands12ActorCopStopC2EP6Script+0x20>)
  2e89e4:	447b      	add	r3, pc
  2e89e6:	6041      	str	r1, [r0, #4]
  2e89e8:	589a      	ldr	r2, [r3, r2]
  2e89ea:	1c13      	adds	r3, r2, #0
  2e89ec:	3308      	adds	r3, #8
  2e89ee:	323c      	adds	r2, #60
  2e89f0:	6003      	str	r3, [r0, #0]
  2e89f2:	6082      	str	r2, [r0, #8]
  2e89f4:	4770      	bx	lr
  2e89f6:	46c0      	nop			(mov r8, r8)
  2e89f8:	0038b1a0 	.word	0x0038b1a0
  2e89fc:	00001598 	.word	0x00001598
