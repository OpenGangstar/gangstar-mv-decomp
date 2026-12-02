/* _ZN14ScriptCommands25ActorSetTargetDestinationC2EP6Script
 * ScriptCommands::ActorSetTargetDestination::ActorSetTargetDestination(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67571
 * Address: 0x002e8ef9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67571
 * Status: analysis listing
 */

002e8ef8 <_ZN14ScriptCommands25ActorSetTargetDestinationC2EP6Script>:
  2e8ef8:	2200      	movs	r2, #0
  2e8efa:	4b06      	ldr	r3, [pc, #24]	(2e8f14 <_ZN14ScriptCommands25ActorSetTargetDestinationC2EP6Script+0x1c>)
  2e8efc:	6142      	str	r2, [r0, #20]
  2e8efe:	4a06      	ldr	r2, [pc, #24]	(2e8f18 <_ZN14ScriptCommands25ActorSetTargetDestinationC2EP6Script+0x20>)
  2e8f00:	447b      	add	r3, pc
  2e8f02:	6041      	str	r1, [r0, #4]
  2e8f04:	589a      	ldr	r2, [r3, r2]
  2e8f06:	1c13      	adds	r3, r2, #0
  2e8f08:	3308      	adds	r3, #8
  2e8f0a:	323c      	adds	r2, #60
  2e8f0c:	6003      	str	r3, [r0, #0]
  2e8f0e:	6082      	str	r2, [r0, #8]
  2e8f10:	4770      	bx	lr
  2e8f12:	46c0      	nop			(mov r8, r8)
  2e8f14:	0038ac84 	.word	0x0038ac84
  2e8f18:	000004d0 	.word	0x000004d0
