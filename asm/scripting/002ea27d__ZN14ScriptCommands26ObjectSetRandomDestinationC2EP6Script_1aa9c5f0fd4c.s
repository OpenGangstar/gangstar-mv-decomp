/* _ZN14ScriptCommands26ObjectSetRandomDestinationC2EP6Script
 * ScriptCommands::ObjectSetRandomDestination::ObjectSetRandomDestination(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61463
 * Address: 0x002ea27d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61463
 * Status: analysis listing
 */

002ea27c <_ZN14ScriptCommands26ObjectSetRandomDestinationC2EP6Script>:
  2ea27c:	2200      	movs	r2, #0
  2ea27e:	4b06      	ldr	r3, [pc, #24]	(2ea298 <_ZN14ScriptCommands26ObjectSetRandomDestinationC2EP6Script+0x1c>)
  2ea280:	6142      	str	r2, [r0, #20]
  2ea282:	4a06      	ldr	r2, [pc, #24]	(2ea29c <_ZN14ScriptCommands26ObjectSetRandomDestinationC2EP6Script+0x20>)
  2ea284:	447b      	add	r3, pc
  2ea286:	6041      	str	r1, [r0, #4]
  2ea288:	589a      	ldr	r2, [r3, r2]
  2ea28a:	1c13      	adds	r3, r2, #0
  2ea28c:	3308      	adds	r3, #8
  2ea28e:	323c      	adds	r2, #60
  2ea290:	6003      	str	r3, [r0, #0]
  2ea292:	6082      	str	r2, [r0, #8]
  2ea294:	4770      	bx	lr
  2ea296:	46c0      	nop			(mov r8, r8)
  2ea298:	00389900 	.word	0x00389900
  2ea29c:	00001ef4 	.word	0x00001ef4
