/* _ZN14ScriptCommands25ActorSetTargetDestinationC1EP6Script
 * ScriptCommands::ActorSetTargetDestination::ActorSetTargetDestination(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60298
 * Address: 0x002e8f1d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60298
 * Status: analysis listing
 */

002e8f1c <_ZN14ScriptCommands25ActorSetTargetDestinationC1EP6Script>:
  2e8f1c:	2200      	movs	r2, #0
  2e8f1e:	4b06      	ldr	r3, [pc, #24]	(2e8f38 <_ZN14ScriptCommands25ActorSetTargetDestinationC1EP6Script+0x1c>)
  2e8f20:	6142      	str	r2, [r0, #20]
  2e8f22:	4a06      	ldr	r2, [pc, #24]	(2e8f3c <_ZN14ScriptCommands25ActorSetTargetDestinationC1EP6Script+0x20>)
  2e8f24:	447b      	add	r3, pc
  2e8f26:	6041      	str	r1, [r0, #4]
  2e8f28:	589a      	ldr	r2, [r3, r2]
  2e8f2a:	1c13      	adds	r3, r2, #0
  2e8f2c:	3308      	adds	r3, #8
  2e8f2e:	323c      	adds	r2, #60
  2e8f30:	6003      	str	r3, [r0, #0]
  2e8f32:	6082      	str	r2, [r0, #8]
  2e8f34:	4770      	bx	lr
  2e8f36:	46c0      	nop			(mov r8, r8)
  2e8f38:	0038ac60 	.word	0x0038ac60
  2e8f3c:	000004d0 	.word	0x000004d0
