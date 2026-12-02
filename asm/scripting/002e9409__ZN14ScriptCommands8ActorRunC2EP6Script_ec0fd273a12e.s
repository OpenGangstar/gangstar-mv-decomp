/* _ZN14ScriptCommands8ActorRunC2EP6Script
 * ScriptCommands::ActorRun::ActorRun(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70781
 * Address: 0x002e9409  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70781
 * Status: analysis listing
 */

002e9408 <_ZN14ScriptCommands8ActorRunC2EP6Script>:
  2e9408:	2200      	movs	r2, #0
  2e940a:	4b06      	ldr	r3, [pc, #24]	(2e9424 <_ZN14ScriptCommands8ActorRunC2EP6Script+0x1c>)
  2e940c:	6182      	str	r2, [r0, #24]
  2e940e:	4a06      	ldr	r2, [pc, #24]	(2e9428 <_ZN14ScriptCommands8ActorRunC2EP6Script+0x20>)
  2e9410:	447b      	add	r3, pc
  2e9412:	6041      	str	r1, [r0, #4]
  2e9414:	589a      	ldr	r2, [r3, r2]
  2e9416:	1c13      	adds	r3, r2, #0
  2e9418:	3308      	adds	r3, #8
  2e941a:	323c      	adds	r2, #60
  2e941c:	6003      	str	r3, [r0, #0]
  2e941e:	6082      	str	r2, [r0, #8]
  2e9420:	4770      	bx	lr
  2e9422:	46c0      	nop			(mov r8, r8)
  2e9424:	0038a774 	.word	0x0038a774
  2e9428:	00000920 	.word	0x00000920
