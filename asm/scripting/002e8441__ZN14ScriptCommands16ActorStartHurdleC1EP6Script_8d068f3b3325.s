/* _ZN14ScriptCommands16ActorStartHurdleC1EP6Script
 * ScriptCommands::ActorStartHurdle::ActorStartHurdle(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51569
 * Address: 0x002e8441  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51569
 * Status: analysis listing
 */

002e8440 <_ZN14ScriptCommands16ActorStartHurdleC1EP6Script>:
  2e8440:	2200      	movs	r2, #0
  2e8442:	4b06      	ldr	r3, [pc, #24]	(2e845c <_ZN14ScriptCommands16ActorStartHurdleC1EP6Script+0x1c>)
  2e8444:	6142      	str	r2, [r0, #20]
  2e8446:	4a06      	ldr	r2, [pc, #24]	(2e8460 <_ZN14ScriptCommands16ActorStartHurdleC1EP6Script+0x20>)
  2e8448:	447b      	add	r3, pc
  2e844a:	6041      	str	r1, [r0, #4]
  2e844c:	589a      	ldr	r2, [r3, r2]
  2e844e:	1c13      	adds	r3, r2, #0
  2e8450:	3308      	adds	r3, #8
  2e8452:	323c      	adds	r2, #60
  2e8454:	6003      	str	r3, [r0, #0]
  2e8456:	6082      	str	r2, [r0, #8]
  2e8458:	4770      	bx	lr
  2e845a:	46c0      	nop			(mov r8, r8)
  2e845c:	0038b73c 	.word	0x0038b73c
  2e8460:	000035f8 	.word	0x000035f8
