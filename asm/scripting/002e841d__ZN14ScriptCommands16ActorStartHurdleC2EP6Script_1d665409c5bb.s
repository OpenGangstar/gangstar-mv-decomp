/* _ZN14ScriptCommands16ActorStartHurdleC2EP6Script
 * ScriptCommands::ActorStartHurdle::ActorStartHurdle(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50868
 * Address: 0x002e841d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50868
 * Status: analysis listing
 */

002e841c <_ZN14ScriptCommands16ActorStartHurdleC2EP6Script>:
  2e841c:	2200      	movs	r2, #0
  2e841e:	4b06      	ldr	r3, [pc, #24]	(2e8438 <_ZN14ScriptCommands16ActorStartHurdleC2EP6Script+0x1c>)
  2e8420:	6142      	str	r2, [r0, #20]
  2e8422:	4a06      	ldr	r2, [pc, #24]	(2e843c <_ZN14ScriptCommands16ActorStartHurdleC2EP6Script+0x20>)
  2e8424:	447b      	add	r3, pc
  2e8426:	6041      	str	r1, [r0, #4]
  2e8428:	589a      	ldr	r2, [r3, r2]
  2e842a:	1c13      	adds	r3, r2, #0
  2e842c:	3308      	adds	r3, #8
  2e842e:	323c      	adds	r2, #60
  2e8430:	6003      	str	r3, [r0, #0]
  2e8432:	6082      	str	r2, [r0, #8]
  2e8434:	4770      	bx	lr
  2e8436:	46c0      	nop			(mov r8, r8)
  2e8438:	0038b760 	.word	0x0038b760
  2e843c:	000035f8 	.word	0x000035f8
