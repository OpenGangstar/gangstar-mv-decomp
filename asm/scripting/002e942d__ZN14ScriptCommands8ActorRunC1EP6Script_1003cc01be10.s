/* _ZN14ScriptCommands8ActorRunC1EP6Script
 * ScriptCommands::ActorRun::ActorRun(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66627
 * Address: 0x002e942d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66627
 * Status: analysis listing
 */

002e942c <_ZN14ScriptCommands8ActorRunC1EP6Script>:
  2e942c:	2200      	movs	r2, #0
  2e942e:	4b06      	ldr	r3, [pc, #24]	(2e9448 <_ZN14ScriptCommands8ActorRunC1EP6Script+0x1c>)
  2e9430:	6182      	str	r2, [r0, #24]
  2e9432:	4a06      	ldr	r2, [pc, #24]	(2e944c <_ZN14ScriptCommands8ActorRunC1EP6Script+0x20>)
  2e9434:	447b      	add	r3, pc
  2e9436:	6041      	str	r1, [r0, #4]
  2e9438:	589a      	ldr	r2, [r3, r2]
  2e943a:	1c13      	adds	r3, r2, #0
  2e943c:	3308      	adds	r3, #8
  2e943e:	323c      	adds	r2, #60
  2e9440:	6003      	str	r3, [r0, #0]
  2e9442:	6082      	str	r2, [r0, #8]
  2e9444:	4770      	bx	lr
  2e9446:	46c0      	nop			(mov r8, r8)
  2e9448:	0038a750 	.word	0x0038a750
  2e944c:	00000920 	.word	0x00000920
