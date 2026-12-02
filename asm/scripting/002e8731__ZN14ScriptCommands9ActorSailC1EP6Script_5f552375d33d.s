/* _ZN14ScriptCommands9ActorSailC1EP6Script
 * ScriptCommands::ActorSail::ActorSail(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57631
 * Address: 0x002e8731  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57631
 * Status: analysis listing
 */

002e8730 <_ZN14ScriptCommands9ActorSailC1EP6Script>:
  2e8730:	2200      	movs	r2, #0
  2e8732:	4b06      	ldr	r3, [pc, #24]	(2e874c <_ZN14ScriptCommands9ActorSailC1EP6Script+0x1c>)
  2e8734:	6142      	str	r2, [r0, #20]
  2e8736:	4a06      	ldr	r2, [pc, #24]	(2e8750 <_ZN14ScriptCommands9ActorSailC1EP6Script+0x20>)
  2e8738:	447b      	add	r3, pc
  2e873a:	6041      	str	r1, [r0, #4]
  2e873c:	589a      	ldr	r2, [r3, r2]
  2e873e:	1c13      	adds	r3, r2, #0
  2e8740:	3308      	adds	r3, #8
  2e8742:	323c      	adds	r2, #60
  2e8744:	6003      	str	r3, [r0, #0]
  2e8746:	6082      	str	r2, [r0, #8]
  2e8748:	4770      	bx	lr
  2e874a:	46c0      	nop			(mov r8, r8)
  2e874c:	0038b44c 	.word	0x0038b44c
  2e8750:	000015cc 	.word	0x000015cc
