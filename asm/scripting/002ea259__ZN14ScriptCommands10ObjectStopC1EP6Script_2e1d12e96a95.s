/* _ZN14ScriptCommands10ObjectStopC1EP6Script
 * ScriptCommands::ObjectStop::ObjectStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53903
 * Address: 0x002ea259  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53903
 * Status: analysis listing
 */

002ea258 <_ZN14ScriptCommands10ObjectStopC1EP6Script>:
  2ea258:	2200      	movs	r2, #0
  2ea25a:	4b06      	ldr	r3, [pc, #24]	(2ea274 <_ZN14ScriptCommands10ObjectStopC1EP6Script+0x1c>)
  2ea25c:	6142      	str	r2, [r0, #20]
  2ea25e:	4a06      	ldr	r2, [pc, #24]	(2ea278 <_ZN14ScriptCommands10ObjectStopC1EP6Script+0x20>)
  2ea260:	447b      	add	r3, pc
  2ea262:	6041      	str	r1, [r0, #4]
  2ea264:	589a      	ldr	r2, [r3, r2]
  2ea266:	1c13      	adds	r3, r2, #0
  2ea268:	3308      	adds	r3, #8
  2ea26a:	323c      	adds	r2, #60
  2ea26c:	6003      	str	r3, [r0, #0]
  2ea26e:	6082      	str	r2, [r0, #8]
  2ea270:	4770      	bx	lr
  2ea272:	46c0      	nop			(mov r8, r8)
  2ea274:	00389924 	.word	0x00389924
  2ea278:	00000f28 	.word	0x00000f28
