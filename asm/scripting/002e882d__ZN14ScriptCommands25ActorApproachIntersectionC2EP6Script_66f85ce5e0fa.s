/* _ZN14ScriptCommands25ActorApproachIntersectionC2EP6Script
 * ScriptCommands::ActorApproachIntersection::ActorApproachIntersection(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71137
 * Address: 0x002e882d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71137
 * Status: analysis listing
 */

002e882c <_ZN14ScriptCommands25ActorApproachIntersectionC2EP6Script>:
  2e882c:	2200      	movs	r2, #0
  2e882e:	4b06      	ldr	r3, [pc, #24]	(2e8848 <_ZN14ScriptCommands25ActorApproachIntersectionC2EP6Script+0x1c>)
  2e8830:	6142      	str	r2, [r0, #20]
  2e8832:	4a06      	ldr	r2, [pc, #24]	(2e884c <_ZN14ScriptCommands25ActorApproachIntersectionC2EP6Script+0x20>)
  2e8834:	447b      	add	r3, pc
  2e8836:	6041      	str	r1, [r0, #4]
  2e8838:	589a      	ldr	r2, [r3, r2]
  2e883a:	1c13      	adds	r3, r2, #0
  2e883c:	3308      	adds	r3, #8
  2e883e:	323c      	adds	r2, #60
  2e8840:	6003      	str	r3, [r0, #0]
  2e8842:	6082      	str	r2, [r0, #8]
  2e8844:	4770      	bx	lr
  2e8846:	46c0      	nop			(mov r8, r8)
  2e8848:	0038b350 	.word	0x0038b350
  2e884c:	00000acc 	.word	0x00000acc
