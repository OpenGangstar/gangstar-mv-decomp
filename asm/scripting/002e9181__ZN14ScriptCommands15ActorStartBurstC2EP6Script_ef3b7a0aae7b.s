/* _ZN14ScriptCommands15ActorStartBurstC2EP6Script
 * ScriptCommands::ActorStartBurst::ActorStartBurst(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71959
 * Address: 0x002e9181  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71959
 * Status: analysis listing
 */

002e9180 <_ZN14ScriptCommands15ActorStartBurstC2EP6Script>:
  2e9180:	2200      	movs	r2, #0
  2e9182:	4b06      	ldr	r3, [pc, #24]	(2e919c <_ZN14ScriptCommands15ActorStartBurstC2EP6Script+0x1c>)
  2e9184:	6142      	str	r2, [r0, #20]
  2e9186:	4a06      	ldr	r2, [pc, #24]	(2e91a0 <_ZN14ScriptCommands15ActorStartBurstC2EP6Script+0x20>)
  2e9188:	447b      	add	r3, pc
  2e918a:	6041      	str	r1, [r0, #4]
  2e918c:	589a      	ldr	r2, [r3, r2]
  2e918e:	1c13      	adds	r3, r2, #0
  2e9190:	3308      	adds	r3, #8
  2e9192:	323c      	adds	r2, #60
  2e9194:	6003      	str	r3, [r0, #0]
  2e9196:	6082      	str	r2, [r0, #8]
  2e9198:	4770      	bx	lr
  2e919a:	46c0      	nop			(mov r8, r8)
  2e919c:	0038a9fc 	.word	0x0038a9fc
  2e91a0:	00002184 	.word	0x00002184
