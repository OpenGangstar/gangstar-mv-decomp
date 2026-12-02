/* _ZN14ScriptCommands15ActorFollowPathC2EP6Script
 * ScriptCommands::ActorFollowPath::ActorFollowPath(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55005
 * Address: 0x002e8345  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55005
 * Status: analysis listing
 */

002e8344 <_ZN14ScriptCommands15ActorFollowPathC2EP6Script>:
  2e8344:	2200      	movs	r2, #0
  2e8346:	4b06      	ldr	r3, [pc, #24]	(2e8360 <_ZN14ScriptCommands15ActorFollowPathC2EP6Script+0x1c>)
  2e8348:	6142      	str	r2, [r0, #20]
  2e834a:	4a06      	ldr	r2, [pc, #24]	(2e8364 <_ZN14ScriptCommands15ActorFollowPathC2EP6Script+0x20>)
  2e834c:	447b      	add	r3, pc
  2e834e:	6041      	str	r1, [r0, #4]
  2e8350:	589a      	ldr	r2, [r3, r2]
  2e8352:	1c13      	adds	r3, r2, #0
  2e8354:	3308      	adds	r3, #8
  2e8356:	323c      	adds	r2, #60
  2e8358:	6003      	str	r3, [r0, #0]
  2e835a:	6082      	str	r2, [r0, #8]
  2e835c:	4770      	bx	lr
  2e835e:	46c0      	nop			(mov r8, r8)
  2e8360:	0038b838 	.word	0x0038b838
  2e8364:	00001ba8 	.word	0x00001ba8
