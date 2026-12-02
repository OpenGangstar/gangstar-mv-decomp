/* _ZN14ScriptCommands12ActorCopStopC1EP6Script
 * ScriptCommands::ActorCopStop::ActorCopStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58230
 * Address: 0x002e8a01  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58230
 * Status: analysis listing
 */

002e8a00 <_ZN14ScriptCommands12ActorCopStopC1EP6Script>:
  2e8a00:	2200      	movs	r2, #0
  2e8a02:	4b06      	ldr	r3, [pc, #24]	(2e8a1c <_ZN14ScriptCommands12ActorCopStopC1EP6Script+0x1c>)
  2e8a04:	6142      	str	r2, [r0, #20]
  2e8a06:	4a06      	ldr	r2, [pc, #24]	(2e8a20 <_ZN14ScriptCommands12ActorCopStopC1EP6Script+0x20>)
  2e8a08:	447b      	add	r3, pc
  2e8a0a:	6041      	str	r1, [r0, #4]
  2e8a0c:	589a      	ldr	r2, [r3, r2]
  2e8a0e:	1c13      	adds	r3, r2, #0
  2e8a10:	3308      	adds	r3, #8
  2e8a12:	323c      	adds	r2, #60
  2e8a14:	6003      	str	r3, [r0, #0]
  2e8a16:	6082      	str	r2, [r0, #8]
  2e8a18:	4770      	bx	lr
  2e8a1a:	46c0      	nop			(mov r8, r8)
  2e8a1c:	0038b17c 	.word	0x0038b17c
  2e8a20:	00001598 	.word	0x00001598
