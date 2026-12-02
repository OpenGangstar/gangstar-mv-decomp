/* _ZN14ScriptCommands14ObjectToEscapeC2EP6Script
 * ScriptCommands::ObjectToEscape::ObjectToEscape(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59735
 * Address: 0x002ea30d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59735
 * Status: analysis listing
 */

002ea30c <_ZN14ScriptCommands14ObjectToEscapeC2EP6Script>:
  2ea30c:	2200      	movs	r2, #0
  2ea30e:	4b06      	ldr	r3, [pc, #24]	(2ea328 <_ZN14ScriptCommands14ObjectToEscapeC2EP6Script+0x1c>)
  2ea310:	61c2      	str	r2, [r0, #28]
  2ea312:	4a06      	ldr	r2, [pc, #24]	(2ea32c <_ZN14ScriptCommands14ObjectToEscapeC2EP6Script+0x20>)
  2ea314:	447b      	add	r3, pc
  2ea316:	6041      	str	r1, [r0, #4]
  2ea318:	589a      	ldr	r2, [r3, r2]
  2ea31a:	1c13      	adds	r3, r2, #0
  2ea31c:	3308      	adds	r3, #8
  2ea31e:	323c      	adds	r2, #60
  2ea320:	6003      	str	r3, [r0, #0]
  2ea322:	6082      	str	r2, [r0, #8]
  2ea324:	4770      	bx	lr
  2ea326:	46c0      	nop			(mov r8, r8)
  2ea328:	00389870 	.word	0x00389870
  2ea32c:	000018b0 	.word	0x000018b0
