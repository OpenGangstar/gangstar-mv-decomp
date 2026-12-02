/* _ZN14ScriptCommands18ActorAcquireTargetC1EP6Script
 * ScriptCommands::ActorAcquireTarget::ActorAcquireTarget(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57363
 * Address: 0x002e9355  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57363
 * Status: analysis listing
 */

002e9354 <_ZN14ScriptCommands18ActorAcquireTargetC1EP6Script>:
  2e9354:	2200      	movs	r2, #0
  2e9356:	4b06      	ldr	r3, [pc, #24]	(2e9370 <_ZN14ScriptCommands18ActorAcquireTargetC1EP6Script+0x1c>)
  2e9358:	6142      	str	r2, [r0, #20]
  2e935a:	4a06      	ldr	r2, [pc, #24]	(2e9374 <_ZN14ScriptCommands18ActorAcquireTargetC1EP6Script+0x20>)
  2e935c:	447b      	add	r3, pc
  2e935e:	6041      	str	r1, [r0, #4]
  2e9360:	589a      	ldr	r2, [r3, r2]
  2e9362:	1c13      	adds	r3, r2, #0
  2e9364:	3308      	adds	r3, #8
  2e9366:	323c      	adds	r2, #60
  2e9368:	6003      	str	r3, [r0, #0]
  2e936a:	6082      	str	r2, [r0, #8]
  2e936c:	4770      	bx	lr
  2e936e:	46c0      	nop			(mov r8, r8)
  2e9370:	0038a828 	.word	0x0038a828
  2e9374:	00003294 	.word	0x00003294
