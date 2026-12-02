/* _ZN14ScriptCommands18ActorAcquireTargetC2EP6Script
 * ScriptCommands::ActorAcquireTarget::ActorAcquireTarget(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64223
 * Address: 0x002e9331  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64223
 * Status: analysis listing
 */

002e9330 <_ZN14ScriptCommands18ActorAcquireTargetC2EP6Script>:
  2e9330:	2200      	movs	r2, #0
  2e9332:	4b06      	ldr	r3, [pc, #24]	(2e934c <_ZN14ScriptCommands18ActorAcquireTargetC2EP6Script+0x1c>)
  2e9334:	6142      	str	r2, [r0, #20]
  2e9336:	4a06      	ldr	r2, [pc, #24]	(2e9350 <_ZN14ScriptCommands18ActorAcquireTargetC2EP6Script+0x20>)
  2e9338:	447b      	add	r3, pc
  2e933a:	6041      	str	r1, [r0, #4]
  2e933c:	589a      	ldr	r2, [r3, r2]
  2e933e:	1c13      	adds	r3, r2, #0
  2e9340:	3308      	adds	r3, #8
  2e9342:	323c      	adds	r2, #60
  2e9344:	6003      	str	r3, [r0, #0]
  2e9346:	6082      	str	r2, [r0, #8]
  2e9348:	4770      	bx	lr
  2e934a:	46c0      	nop			(mov r8, r8)
  2e934c:	0038a84c 	.word	0x0038a84c
  2e9350:	00003294 	.word	0x00003294
