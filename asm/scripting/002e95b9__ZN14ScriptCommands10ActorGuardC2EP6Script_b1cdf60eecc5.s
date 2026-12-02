/* _ZN14ScriptCommands10ActorGuardC2EP6Script
 * ScriptCommands::ActorGuard::ActorGuard(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52864
 * Address: 0x002e95b9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52864
 * Status: analysis listing
 */

002e95b8 <_ZN14ScriptCommands10ActorGuardC2EP6Script>:
  2e95b8:	2200      	movs	r2, #0
  2e95ba:	4b06      	ldr	r3, [pc, #24]	(2e95d4 <_ZN14ScriptCommands10ActorGuardC2EP6Script+0x1c>)
  2e95bc:	6142      	str	r2, [r0, #20]
  2e95be:	4a06      	ldr	r2, [pc, #24]	(2e95d8 <_ZN14ScriptCommands10ActorGuardC2EP6Script+0x20>)
  2e95c0:	447b      	add	r3, pc
  2e95c2:	6041      	str	r1, [r0, #4]
  2e95c4:	589a      	ldr	r2, [r3, r2]
  2e95c6:	1c13      	adds	r3, r2, #0
  2e95c8:	3308      	adds	r3, #8
  2e95ca:	323c      	adds	r2, #60
  2e95cc:	6003      	str	r3, [r0, #0]
  2e95ce:	6082      	str	r2, [r0, #8]
  2e95d0:	4770      	bx	lr
  2e95d2:	46c0      	nop			(mov r8, r8)
  2e95d4:	0038a5c4 	.word	0x0038a5c4
  2e95d8:	00000904 	.word	0x00000904
