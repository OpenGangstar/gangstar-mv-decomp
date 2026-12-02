/* _ZN14ScriptCommands17ActorFollowTargetC2EP6Script
 * ScriptCommands::ActorFollowTarget::ActorFollowTarget(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65278
 * Address: 0x002e838d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65278
 * Status: analysis listing
 */

002e838c <_ZN14ScriptCommands17ActorFollowTargetC2EP6Script>:
  2e838c:	2200      	movs	r2, #0
  2e838e:	4b06      	ldr	r3, [pc, #24]	(2e83a8 <_ZN14ScriptCommands17ActorFollowTargetC2EP6Script+0x1c>)
  2e8390:	6142      	str	r2, [r0, #20]
  2e8392:	4a06      	ldr	r2, [pc, #24]	(2e83ac <_ZN14ScriptCommands17ActorFollowTargetC2EP6Script+0x20>)
  2e8394:	447b      	add	r3, pc
  2e8396:	6041      	str	r1, [r0, #4]
  2e8398:	589a      	ldr	r2, [r3, r2]
  2e839a:	1c13      	adds	r3, r2, #0
  2e839c:	3308      	adds	r3, #8
  2e839e:	323c      	adds	r2, #60
  2e83a0:	6003      	str	r3, [r0, #0]
  2e83a2:	6082      	str	r2, [r0, #8]
  2e83a4:	4770      	bx	lr
  2e83a6:	46c0      	nop			(mov r8, r8)
  2e83a8:	0038b7f0 	.word	0x0038b7f0
  2e83ac:	00003580 	.word	0x00003580
